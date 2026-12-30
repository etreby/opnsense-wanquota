#!/usr/local/bin/python3
"""Rank LAN consumers and DNS-attributed domains from OPNsense Insight flows."""

import csv
import datetime as dt
import fcntl
import glob
import ipaddress
import json
import math
import os
import re
import sqlite3
import subprocess
import sys
import tempfile
import time
import xml.etree.ElementTree as ET


CONFIG_PATH = "/conf/config.xml"
FLOW_DB_PATTERN = "/var/netflow/src_addr_details_*.sqlite"
STATE_DIR = "/var/db/wanquota"
DOMAIN_DB = os.path.join(STATE_DIR, "domains.sqlite")
NTOP_RRD_PATTERN = "/var/db/ntopng/*/rrd"
DNSMASQ_LEASES = "/var/db/dnsmasq.leases"
KEA_LEASES = "/var/db/kea/kea-leases4.csv"
ARP_COMMAND = ["/usr/sbin/arp", "-an"]
# A thirty-day report needs over 2 GB, and every open dashboard asks for one.
REPORT_CACHE_SECONDS = 600
REPORT_LOCK_WAIT_SECONDS = 100


def dnsmasq_leases(path=None):
    """Map address -> (hostname, mac) from dnsmasq. Absence is normal."""
    result = {}
    try:
        with open(path or DNSMASQ_LEASES, encoding="utf-8", errors="replace") as handle:
            for line in handle:
                parts = line.split()
                # expiry mac address hostname client-id
                if len(parts) < 4:
                    continue
                hostname = parts[3] if parts[3] != "*" else ""
                result[parts[2]] = (hostname, parts[1].lower())
    except OSError:
        return {}
    return result


def kea_leases(path=None):
    """Map address -> (hostname, mac) from Kea. OPNsense is mid-migration, so
    both this and dnsmasq can be present, empty, or missing."""
    result = {}
    try:
        with open(path or KEA_LEASES, encoding="utf-8", errors="replace") as handle:
            for row in csv.DictReader(handle):
                address = (row.get("address") or "").strip()
                if not address:
                    continue
                result[address] = (
                    (row.get("hostname") or "").strip().rstrip("."),
                    (row.get("hwaddr") or "").strip().lower(),
                )
    except (OSError, csv.Error):
        return {}
    return result


def arp_macs(runner=None):
    """Map address -> mac from the live neighbour table."""
    try:
        output = (runner or _run_arp)()
    except (OSError, subprocess.SubprocessError):
        return {}
    macs = {}
    for line in output.splitlines():
        match = re.search(r"\((\d+\.\d+\.\d+\.\d+)\) at ([0-9a-fA-F:]+)", line)
        if match and "permanent" not in line:
            macs[match.group(1)] = match.group(2).lower()
    return macs


def _run_arp():
    return subprocess.check_output(ARP_COMMAND, text=True, timeout=15)


def identities(static_names, leases, macs):
    """Resolve a display name and a stable key for every known address.

    Static config wins, then a DHCP hostname, then the bare address. Naming from
    config alone left devices showing as raw IPs even though the firewall's own
    lease knew them.

    The stable key is the MAC when one is known. Addresses are not identity: DHCP
    reassigns them, and a device using a randomised MAC per network appears under
    several. Anything keyed to an address alone silently stops matching the device
    it was set for.
    """
    result = {}
    for address in set(static_names) | set(leases) | set(macs):
        lease_name, lease_mac = leases.get(address, ("", ""))
        mac = macs.get(address) or lease_mac or ""
        result[address] = {
            "name": static_names.get(address) or lease_name or address,
            "mac": mac,
            "hostname": lease_name,
            "key": mac or address,
            "name_source": (
                "static" if static_names.get(address)
                else "dhcp" if lease_name
                else "address"
            ),
        }
    return result


def node_text(node, name, default=""):
    child = node.find(name) if node is not None else None
    return child.text.strip() if child is not None and child.text else default


def settings_and_names():
    root = ET.parse(CONFIG_PATH).getroot()
    settings = root.find("./OPNsense/WanQuota/general")
    names = {}
    for host in root.findall(".//hosts"):
        address = node_text(host, "ip")
        if address:
            names[address] = node_text(host, "descr") or node_text(host, "host") or address
    lan_ip = node_text(root, "./interfaces/lan/ipaddr", "192.168.1.1")
    prefix = int(node_text(root, "./interfaces/lan/subnet", "24"))
    lan_interface = node_text(root, "./interfaces/lan/if", "lan")
    providers = {}
    for index in range(1, 5):
        if node_text(settings, f"provider{index}_enabled", "1" if index <= 2 else "0") != "1":
            continue
        logical = node_text(settings, f"provider{index}_interface", "opt1" if index == 2 else "wan")
        physical = node_text(root, f"./interfaces/{logical}/if", logical)
        providers[physical] = {
            "name": node_text(settings, f"provider{index}_name", f"ISP {index}"),
            "logical_interface": logical,
            "interface": physical,
        }
    return {
        "enabled": node_text(settings, "consumers_enabled", "1") == "1",
        "domain_enabled": node_text(settings, "domain_enabled", "1") == "1",
        "top_limit": max(5, min(100, int(node_text(settings, "top_limit", "20")))),
        "default_period": node_text(settings, "default_period", "thirty"),
        "retention_days": max(7, min(365, int(node_text(settings, "domain_retention_days", "90")))),
        "network": ipaddress.ip_network(f"{lan_ip}/{prefix}", strict=False),
        "router": lan_ip,
        "lan_interface": lan_interface,
        "providers": providers,
    }, names


def database():
    os.makedirs(STATE_DIR, mode=0o750, exist_ok=True)
    connection = sqlite3.connect(DOMAIN_DB)
    connection.execute("""CREATE TABLE IF NOT EXISTS ip_domains (
        ip TEXT NOT NULL,
        domain TEXT NOT NULL,
        first_seen INTEGER NOT NULL,
        last_seen INTEGER NOT NULL,
        expires_at INTEGER NOT NULL,
        PRIMARY KEY (ip, domain)
    )""")
    connection.execute("CREATE INDEX IF NOT EXISTS ip_domains_recent ON ip_domains(ip, last_seen DESC)")
    return connection


def normalize_domain(value):
    return value.rstrip(".").lower()


def collect_dns():
    settings, _ = settings_and_names()
    if not settings["domain_enabled"]:
        return {"status": "disabled", "collected": 0}
    raw = subprocess.check_output(
        ["/usr/local/opnsense/scripts/unbound/wrapper.py", "-c"], text=True, timeout=30
    )
    records = json.loads(raw)
    now = int(dt.datetime.now().timestamp())
    collected = 0
    with database() as connection:
        for record in records:
            if record.get("rrtype") not in {"A", "AAAA"}:
                continue
            try:
                ipaddress.ip_address(record.get("value", ""))
            except ValueError:
                continue
            domain = normalize_domain(record.get("host", ""))
            if not domain:
                continue
            ttl = max(300, int(record.get("ttl") or 0))
            connection.execute(
                """INSERT INTO ip_domains(ip,domain,first_seen,last_seen,expires_at)
                   VALUES(?,?,?,?,?) ON CONFLICT(ip,domain) DO UPDATE SET
                   last_seen=excluded.last_seen, expires_at=excluded.expires_at""",
                (record["value"], domain, now, now, now + ttl),
            )
            collected += 1
        cutoff = now - settings["retention_days"] * 86400
        connection.execute("DELETE FROM ip_domains WHERE last_seen < ?", (cutoff,))
    return {"status": "ok", "collected": collected, "timestamp": now}


def period_start(period):
    today = dt.date.today()
    if period == "today":
        return today
    if period == "week":
        return today - dt.timedelta(days=6)
    if period == "thirty":
        return today - dt.timedelta(days=29)
    if period == "month":
        return today.replace(day=1)
    if re.match(r"^\d{4}-\d{2}-\d{2}$", str(period)):
        return dt.date.fromisoformat(str(period))
    raise ValueError(f"unsupported reporting period: {period}")


def is_local(value, network):
    try:
        return ipaddress.ip_address(value) in network
    except ValueError:
        return False


def flow_database():
    candidates = glob.glob(FLOW_DB_PATTERN)
    if not candidates:
        return None
    preferred = [path for path in candidates if path.endswith("_086400.sqlite")]
    return (preferred or sorted(candidates))[0]


def flow_rows(start, end=None):
    flow_db = flow_database()
    if flow_db is None:
        raise RuntimeError("Insight daily flow database is unavailable")
    connection = sqlite3.connect(f"file:{flow_db}?mode=ro", uri=True)
    connection.row_factory = sqlite3.Row
    try:
        if end:
            return connection.execute(
                "SELECT mtime,if,direction,src_addr,dst_addr,octets,protocol,service_port "
                "FROM timeserie WHERE date(mtime) >= date(?) AND date(mtime) <= date(?)",
                (start.isoformat(), end.isoformat()),
            ).fetchall()
        return connection.execute(
            "SELECT mtime,if,direction,src_addr,dst_addr,octets,protocol,service_port "
            "FROM timeserie WHERE date(mtime) >= date(?)",
            (start.isoformat(),),
        ).fetchall()
    finally:
        connection.close()


def domain_map():
    if not os.path.exists(DOMAIN_DB):
        return {}
    connection = sqlite3.connect(f"file:{DOMAIN_DB}?mode=ro", uri=True)
    try:
        rows = connection.execute(
            """SELECT ip,domain FROM ip_domains d WHERE last_seen=(
                   SELECT max(last_seen) FROM ip_domains WHERE ip=d.ip)"""
        ).fetchall()
        return dict(rows)
    finally:
        connection.close()


def host_rrds(network):
    for root in glob.glob(NTOP_RRD_PATTERN):
        for directory, _, files in os.walk(root):
            if "bytes.rrd" not in files:
                continue
            relative = os.path.relpath(directory, root)
            parts = relative.split(os.sep)
            if len(parts) != 4 or not all(part.isdigit() for part in parts):
                continue
            address = ".".join(parts)
            if is_local(address, network):
                yield address, os.path.join(directory, "bytes.rrd")


def rrd_totals(path, start, end=None):
    start_epoch = int(dt.datetime.combine(start, dt.time.min).astimezone().timestamp())
    end_epoch = int(dt.datetime.combine(end, dt.time.max).astimezone().timestamp()) if end else int(dt.datetime.now().timestamp())
    output = subprocess.check_output(
        ["/usr/local/bin/rrdtool", "fetch", path, "AVERAGE", "--start", str(start_epoch), "--end", str(end_epoch)],
        text=True,
        timeout=30,
    )
    samples = []
    for line in output.splitlines():
        match = re.match(r"\s*(\d+):\s+(\S+)\s+(\S+)", line)
        if not match:
            continue
        timestamp = int(match.group(1))
        try:
            sent, received = float(match.group(2)), float(match.group(3))
        except ValueError:
            continue
        samples.append((timestamp, sent, received))
    steps = [samples[index][0] - samples[index - 1][0] for index in range(1, len(samples)) if samples[index][0] > samples[index - 1][0]]
    step = min(steps) if steps else 300
    sent = sum(value * step for _, value, _ in samples if math.isfinite(value))
    received = sum(value * step for _, _, value in samples if math.isfinite(value))
    return sent, received


def _row_value(row, key):
    """Read an optional column. Older flow databases lack protocol and port."""
    try:
        return row[key]
    except (KeyError, IndexError, TypeError):
        return None


def wan_counter(interfaces, start, end):
    """Bytes the WAN interfaces really carried, from vnStat's kernel counters.

    This is the same figure the quota uses, and it never contains LAN traffic,
    so it is the reference every per-device number is reconciled against.
    Returns None when vnStat cannot answer rather than a misleading zero.
    """
    total = 0
    for interface in interfaces:
        try:
            output = subprocess.check_output(
                ["/usr/local/bin/vnstat", "--json", "d", "-i", interface],
                stderr=subprocess.STDOUT, text=True, timeout=15,
            )
            rows = json.loads(output)["interfaces"][0]["traffic"].get("day", [])
        except (OSError, subprocess.SubprocessError, ValueError, KeyError, IndexError):
            return None
        for row in rows:
            stamp = row["date"]
            day = dt.date(stamp["year"], stamp["month"], stamp.get("day", 1))
            if start <= day <= end:
                total += int(row.get("rx", 0)) + int(row.get("tx", 0))
    return total


def wan_counter_utc_day(interfaces, utc_day):
    """WAN bytes in the hours that fall inside one UTC calendar day.

    Insight's daily flow table is bucketed by UTC date, so on a Cairo day the
    first two hours (00:00-02:00, three in summer) are in the previous bucket.
    Comparing devices against the same window keeps the comparison honest.
    Returns None when vnStat's hourly table cannot answer.
    """
    total = 0
    for interface in interfaces:
        try:
            output = subprocess.check_output(
                ["/usr/local/bin/vnstat", "--json", "h", "-i", interface],
                stderr=subprocess.STDOUT, text=True, timeout=15,
            )
            rows = json.loads(output)["interfaces"][0]["traffic"].get("hour", [])
        except (OSError, subprocess.SubprocessError, ValueError, KeyError, IndexError):
            return None
        for row in rows:
            stamp = row["date"]
            clock = row.get("time", {})
            local = dt.datetime(stamp["year"], stamp["month"], stamp["day"],
                                clock.get("hour", 0), clock.get("minute", 0))
            if local.astimezone(dt.timezone.utc).date() == utc_day:
                total += int(row.get("rx", 0)) + int(row.get("tx", 0))
    return total


def reconciliation(wan_bytes, device_bytes, single_day, outside_window=0):
    """Explain the gap between the WAN counter and the per-device total."""
    if wan_bytes is None:
        return {"available": False, "note": "vnStat counters could not be read."}
    remainder = max(0, wan_bytes - device_bytes)
    note = ("Devices are counted from internet-bound flows only; traffic between your own "
            "machines is excluded. The remainder is the router's own traffic (DNS over TLS, "
            "tunnels, VPN, monitoring) plus anything the flow records did not capture.")
    if single_day and outside_window:
        note += (" Flow records are bucketed by UTC day, so the hours before the UTC "
                 "midnight are in the previous bucket; those bytes are listed separately "
                 "and not counted as unexplained.")
    return {
        "available": True,
        "outside_window": outside_window,
        "wan_counter": wan_bytes,
        "devices_total": device_bytes,
        "remainder": remainder,
        "remainder_percent": remainder / wan_bytes * 100 if wan_bytes else 0,
        "note": note,
    }


def classify_flow(row, settings):
    amount = float(row["octets"] or 0)
    if row["if"] == settings["lan_interface"] and row["direction"] == "out":
        if is_local(row["src_addr"], settings["network"]) and not is_local(row["dst_addr"], settings["network"]):
            if row["src_addr"] != settings["router"]:
                return {"host": row["src_addr"], "remote": row["dst_addr"], "amount": amount,
                        "scope": "lan", "provider": None,
                        "protocol": _row_value(row, "protocol"), "port": _row_value(row, "service_port")}
    elif row["if"] in settings["providers"] and row["direction"] == "in":
        if not is_local(row["src_addr"], settings["network"]) and is_local(row["dst_addr"], settings["network"]):
            if row["dst_addr"] != settings["router"]:
                return {"host": row["dst_addr"], "remote": row["src_addr"], "amount": amount,
                        "scope": "provider", "provider": row["if"],
                        "protocol": _row_value(row, "protocol"), "port": _row_value(row, "service_port")}
    return None


QUIC_PORTS = {443, 80}

# The flow database stores the IANA protocol number while pf reports a name, so
# both forms reach this module. Treating "6" as a protocol name produced entries
# labelled "Other 6" for what was plainly HTTPS.
PROTOCOL_NUMBERS = {
    1: "icmp", 6: "tcp", 17: "udp", 41: "ipv6", 47: "gre",
    50: "esp", 51: "ah", 58: "icmp6", 132: "sctp",
}


def protocol_name(protocol):
    """A lowercase protocol name from either a name or an IANA number."""
    value = str(protocol if protocol is not None else "").strip().lower()
    if not value:
        return ""
    if value.isdigit():
        return PROTOCOL_NUMBERS.get(int(value), value)
    return value


def transport_label(protocol, port):
    """Name traffic by how it was carried, when no domain is known for it.

    Unattributed bytes are otherwise one anonymous lump. Naming the transport at
    least distinguishes "a browser talking QUIC to something we could not name"
    from "some other protocol entirely", which is the difference between an
    expected blind spot and something worth investigating.
    """
    name = protocol_name(protocol)
    try:
        number = int(port)
    except (TypeError, ValueError):
        number = None
    if name == "udp" and number in QUIC_PORTS:
        return "Quic UDP Connection"
    if name == "tcp" and number == 443:
        return "Secure Web Browsing"
    if name == "tcp" and number == 80:
        return "Web Browsing"
    if not name:
        return "Unknown transport"
    if name.isdigit():
        # An unmapped IANA number: say so rather than pretending it is a name.
        return f"Other IP protocol {name}"
    return f"Other {name.upper()}"


def cap_matrix(rows, limit):
    """Bound the device/domain matrix without truncating either drill-down.

    A plain global top-N breaks the per-device view: a device's own top domains
    can all rank below the global cut, leaving its drill-down empty or partial.
    Keep the union of each device's top domains and each domain's top devices so
    both directions stay complete to `limit` rows.
    """
    by_device = {}
    by_domain = {}
    for row in rows:
        by_device.setdefault(row["device"], []).append(row)
        by_domain.setdefault(row["domain"], []).append(row)
    keep = {}
    for grouping in (by_device, by_domain):
        for members in grouping.values():
            for row in sorted(members, key=lambda item: item["total"], reverse=True)[:limit]:
                keep[(row["device"], row["domain"])] = row
    return sorted(keep.values(), key=lambda item: item["total"], reverse=True)


UNATTRIBUTABLE_MIN_BYTES = 50_000_000
UNATTRIBUTABLE_MAX_PERCENT = 20


def attribution_rows(external, attributed, names, ident=None):
    """Per-device attributed share of external traffic.

    The denominator is external flow bytes, not the ntopng RRD total: the RRD
    counts all traffic including LAN-local, so dividing by it would understate
    coverage against a different measurement entirely.

    A device moving real traffic that almost none of resolves to a domain is
    reported with `likely_unattributable`. That pattern is what encrypted DNS, a
    VPN tunnel or ECH looks like from here, and saying so is more useful than
    letting the reader assume the device was idle or the collector broken. Small
    talkers are excluded because a low percentage of very little traffic says
    nothing.
    """
    rows = []
    for device, total in external.items():
        covered = attributed.get(device, 0)
        percent = covered / total * 100 if total else 0
        flagged = total >= UNATTRIBUTABLE_MIN_BYTES and percent < UNATTRIBUTABLE_MAX_PERCENT
        entry = (ident or {}).get(device, {})
        rows.append({
            "device": device,
            "name": names.get(device, device),
            "mac": entry.get("mac", ""),
            "device_key": entry.get("key", device),
            "external": total,
            "attributed": covered,
            "unattributed": max(0, total - covered),
            "coverage_percent": percent,
            "likely_unattributable": flagged,
            # A bare boolean tells a reader nothing about why, or what would have
            # to change for it to clear. Ship the reason and the thresholds with
            # it, so an API consumer sees what the interface explains in words.
            "unattributable_reason": (
                "Most of this device's external traffic could not be matched to a domain. "
                "That is what encrypted DNS (DoH/DoT), a VPN tunnel, or ECH looks like from "
                "the firewall: the traffic is real and counts against the quota, only the "
                "destination names are hidden."
            ) if flagged else None,
            "unattributable_thresholds": {
                "min_bytes": UNATTRIBUTABLE_MIN_BYTES,
                "max_coverage_percent": UNATTRIBUTABLE_MAX_PERCENT,
            },
        })
    rows.sort(key=lambda item: item["external"], reverse=True)
    return rows


def build_reconciliation(settings, start, is_date, period, device_bytes):
    interfaces = list(settings["providers"])
    end = start if is_date else dt.date.today()
    day_total = wan_counter(interfaces, start, end)
    single_day = is_date or period == "today"
    outside = 0
    if single_day and day_total is not None:
        # The flow table's "today" is the UTC date; compare against that window.
        utc_day = dt.datetime.now(dt.timezone.utc).date() if period == "today" else start
        aligned = wan_counter_utc_day(interfaces, utc_day)
        if aligned is not None:
            outside = max(0, day_total - aligned)
            day_total = aligned
    return reconciliation(day_total, device_bytes, single_day, outside)


def report(period):
    settings, static_names = settings_and_names()
    if not settings["enabled"]:
        return {"status": "disabled", "period": period, "hosts": [], "domains": []}
    # One identity map for the whole report: display name, MAC, and a stable key.
    leases = {**kea_leases(), **dnsmasq_leases()}
    ident = identities(static_names, leases, arp_macs())
    names = {address: entry["name"] for address, entry in ident.items()}
    for address, name in static_names.items():
        names.setdefault(address, name)
    is_date = bool(re.match(r"^\d{4}-\d{2}-\d{2}$", str(period)))
    start = period_start(period)
    end = start if is_date else None
    hosts = []
    external_flows = []
    provider_flows = []
    for address, path in host_rrds(settings["network"]):
        if address == settings["router"]:
            continue
        if end is not None:
            try:
                upload, download = rrd_totals(path, start, end)
            except TypeError:
                upload, download = rrd_totals(path, start)
        else:
            upload, download = rrd_totals(path, start)
        total = upload + download
        if total > 0:
            entry = ident.get(address, {})
            hosts.append({
                "ip": address,
                "name": names.get(address, address),
                "mac": entry.get("mac", ""),
                "device_key": entry.get("key", address),
                "name_source": entry.get("name_source", "address"),
                "download": download, "upload": upload, "total": total,
            })
    flow_error = None
    if settings["domain_enabled"]:
        try:
            if end is not None:
                try:
                    rows = flow_rows(start, end)
                except TypeError:
                    rows = flow_rows(start)
            else:
                rows = flow_rows(start)

        except (OSError, RuntimeError, sqlite3.Error) as error:
            rows = []
            flow_error = str(error)
        for row in rows:
            classified = classify_flow(row, settings)
            if classified:
                (provider_flows if classified["scope"] == "provider" else external_flows).append(classified)
    external_by_host = {}
    for flow in external_flows:
        external_by_host[flow["host"]] = external_by_host.get(flow["host"], 0) + flow["amount"]
    for item in hosts:
        # "total" is ntopng's figure and includes LAN-to-LAN traffic. "wan_total" is
        # internet-bound flow bytes only, which is what costs quota.
        item["wan_total"] = external_by_host.get(item["ip"], 0)
    host_rows = sorted(hosts, key=lambda item: (item["wan_total"], item["total"]), reverse=True)[: settings["top_limit"]]

    mappings = domain_map() if settings["domain_enabled"] else {}
    domains = {}
    device_domains = {}
    wan_devices = {interface: {} for interface in settings["providers"]}
    wan_domains = {interface: {} for interface in settings["providers"]}
    attributed = 0
    total_external = 0
    device_external = {}
    device_attributed = {}
    transports = {}
    for flow in external_flows:
        remote, amount = flow["remote"], flow["amount"]
        total_external += amount
        device_external[flow["host"]] = device_external.get(flow["host"], 0) + amount
        domain = mappings.get(remote)
        if not domain:
            key = transport_label(flow.get("protocol"), flow.get("port"))
            transports[key] = transports.get(key, 0) + amount
            continue
        attributed += amount
        device_attributed[flow["host"]] = device_attributed.get(flow["host"], 0) + amount
        entry = domains.setdefault(domain, {"domain": domain, "total": 0, "ips": set()})
        entry["total"] += amount
        entry["ips"].add(remote)
        device_key = (flow["host"], domain)
        matrix = device_domains.setdefault(device_key, {"device": flow["host"], "domain": domain, "total": 0})
        matrix["total"] += amount
    for flow in provider_flows:
        interface, amount = flow["provider"], flow["amount"]
        devices = wan_devices[interface]
        devices[flow["host"]] = devices.get(flow["host"], 0) + amount
        domain = mappings.get(flow["remote"])
        if domain:
            provider_domains = wan_domains[interface]
            provider_domains[domain] = provider_domains.get(domain, 0) + amount
    domain_rows = []
    for entry in domains.values():
        domain_rows.append({
            "domain": entry["domain"],
            "total": entry["total"],
            "ip_count": len(entry["ips"]),
        })
    domain_rows.sort(key=lambda item: item["total"], reverse=True)
    matrix_rows = cap_matrix(list(device_domains.values()), settings["top_limit"])
    for item in matrix_rows:
        item["name"] = names.get(item["device"], item["device"])
    provider_rows = []
    for interface, provider in settings["providers"].items():
        device_rows = [
            {"ip": address, "name": names.get(address, address), "total": amount}
            for address, amount in wan_devices[interface].items()
        ]
        device_rows.sort(key=lambda item: item["total"], reverse=True)
        provider_domain_rows = [
            {"domain": domain, "total": amount}
            for domain, amount in wan_domains[interface].items()
        ]
        provider_domain_rows.sort(key=lambda item: item["total"], reverse=True)
        provider_rows.append({
            **provider,
            "devices": device_rows[: settings["top_limit"]],
            "domains": provider_domain_rows[: settings["top_limit"]],
            "total": sum(wan_devices[interface].values()),
            "direction_attribution": "Unavailable: Insight interface direction does not represent download versus upload bytes",
        })
    return {
        "status": "ok",
        "period": period,
        "is_date": is_date,
        "date": start.isoformat() if is_date else None,
        "start": start.isoformat(),
        "end": (start if is_date else dt.date.today()).isoformat(),
        "generated_at": dt.datetime.now().astimezone().isoformat(timespec="seconds"),
        "hosts": host_rows,
        "domains": domain_rows[: settings["top_limit"]],
        "hosts_note": (
            "hosts[].total comes from ntopng and includes LAN-to-LAN traffic. "
            "hosts[].wan_total is internet-bound traffic only, and the list is ordered by it."
        ),
        "device_domains": matrix_rows,
        "device_attribution": attribution_rows(device_external, device_attributed, names, ident),
        "reconciliation": build_reconciliation(settings, start, is_date, period, sum(device_external.values())),
        "transports": [
            {"name": key, "total": amount}
            for key, amount in sorted(transports.items(), key=lambda item: item[1], reverse=True)
        ],
        "providers": provider_rows,
        "domain_attribution": {
            "attributed_bytes": attributed,
            "total_external_bytes": total_external,
            "coverage_percent": attributed / total_external * 100 if total_external else 0,
            "method": "Deduplicated LAN flows correlated with recently observed Unbound DNS answers",
            "error": flow_error,
        },
    }


def read_cached_report(path, max_age=None):
    """Return today's cached report, or None. max_age=None accepts any age today."""
    try:
        modified = os.stat(path).st_mtime
        if dt.date.fromtimestamp(modified) != dt.date.today():
            return None
        if max_age is not None and not 0 <= time.time() - modified < max_age:
            return None
        with open(path, encoding="utf-8") as handle:
            return json.load(handle)
    except (OSError, ValueError):
        return None


def prune_report_cache(max_age=2 * 86400):
    """Reports for single dates are cached too, and would otherwise pile up."""
    for path in glob.glob(os.path.join(STATE_DIR, "consumers-cache-*.json")):
        try:
            if time.time() - os.stat(path).st_mtime > max_age:
                os.unlink(path)
        except OSError:
            pass


def cached_report(period):
    """Build one report at a time and share the result between callers.

    The command line and the dashboards use this. Quota enforcement and blocking
    call report() directly and still get a fresh calculation.
    """
    path = os.path.join(STATE_DIR, f"consumers-cache-{period}.json")
    cached = read_cached_report(path, REPORT_CACHE_SECONDS)
    if cached is not None:
        return cached
    try:
        os.makedirs(STATE_DIR, mode=0o750, exist_ok=True)
        lock_file = open(os.path.join(STATE_DIR, "consumers.lock"), "a", encoding="utf-8")
    except OSError:
        return report(period)  # no state directory: slower, but still an answer
    with lock_file as lock:
        deadline = time.monotonic() + REPORT_LOCK_WAIT_SECONDS
        while True:
            try:
                fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
                break
            except BlockingIOError:
                stale = read_cached_report(path)
                if stale is not None:
                    return stale
                if time.monotonic() >= deadline:
                    return {"status": "busy", "period": period, "hosts": [], "domains": []}
                time.sleep(0.5)
        cached = read_cached_report(path, REPORT_CACHE_SECONDS)
        if cached is not None:
            return cached
        result = report(period)
        failed = (result.get("domain_attribution") or {}).get("error")
        if result.get("status") != "disabled" and not failed:
            descriptor, temporary = tempfile.mkstemp(dir=STATE_DIR, prefix=".consumers-cache-")
            try:
                with os.fdopen(descriptor, "w", encoding="utf-8") as handle:
                    json.dump(result, handle, separators=(",", ":"))
                os.replace(temporary, path)
                prune_report_cache()
            except OSError:
                if os.path.exists(temporary):
                    os.unlink(temporary)
        return result


def main():
    if "collect-dns" in sys.argv:
        result = collect_dns()
    else:
        period = next((value for value in ("today", "week", "thirty", "month") if value in sys.argv), None)
        if period is None:
            for arg in sys.argv[1:]:
                clean_arg = arg.strip("'\"")
                if re.match(r"^\d{4}-\d{2}-\d{2}$", clean_arg):
                    period = clean_arg
                    break
        if period is None:
            period = settings_and_names()[0]["default_period"]
        result = cached_report(period)
    print(json.dumps(result, separators=(",", ":")))


if __name__ == "__main__":
    main()
