# os-wanquota

Community preview of an OPNsense plugin for configurable multi-WAN billing-cycle
quota reporting and top-consumer visibility.

## Features

- One to four independently enabled providers, resolved from OPNsense logical interfaces.
- Downloadable CSV and JSON quota summaries and consumer/domain attribution reports.
- Responsive Chart.js dashboard with quota cards, provider comparisons, traffic mix,
  top-consumer/domain bars, daily/monthly trends, and visual source-health status.
- Decimal-GB quota, billing-cycle day, warning threshold, remaining allowance,
  daily budget, projection, and vnStat-backed history.
- Six dashboard widgets: quota cards, top consumers, top domains, which WAN is
  carrying traffic and why, live per-WAN throughput, and any device currently kept
  off the internet.
- Top LAN consumers from ntopng host RRDs.
- Estimated domain bandwidth by correlating Insight flow bytes with recently
  observed Unbound A/AAAA answers, including a visible coverage percentage.
- Configurable reporting period, result count, and DNS mapping retention.
- Clickable dashboard widgets that open the full report or Consumers tab.
- Dedicated Top WAN Domains widget with visible attribution coverage.
- Color-coded quota progress meters and projected-overage warnings.
- Deduplicated quota alerts in the system log with configurable repeat timing.
- Data Health tab covering vnStat, ntopng, Insight, DNS mappings, and alert freshness.
- Device-to-domain drill-down using a single deduplicated LAN flow source.
- Exact per-WAN flow-total rankings for devices and domains when Insight retains the post-NAT internal address. Direction splits remain explicitly unavailable because Insight interface direction is not equivalent to download versus upload bytes.
- Persistent completed-cycle archive, imported ISP baselines, previous-cycle comparisons,
  exhaustion forecasts, daily budgets, and provider cost-per-GB metrics.
- Gateway latency, loss, availability and traffic-versus-quality views.
- Device groups discovered from OPNsense aliases, optional group budgets, domain
  service categories, first/last-seen metadata, and search/filter drill-downs.
- Conservative anomaly detection for device totals, unusual uploads, new devices,
  quiet-hours traffic, provider spikes, and gateway health.
- Multi-level quota guardrails with dry-run recommendations, emergency reserves,
  expiring overrides, reversible weight/tier changes and an optional quota cutoff.
- HTTPS webhook alerts and scheduled summaries, native authenticated JSON API,
  Prometheus-compatible metrics, wallboard mode, high-contrast mode, and clickable charts.
- Model Context Protocol server so AI agents can query quota status, consumers,
  forecasts and data-source health, and can cap a service or a device, over stdio or
  the authenticated API. Five named tools write; every other tool declares itself
  read-only, and routing guardrails stay off the surface entirely.
- Device names resolved from DHCP leases as well as static mappings, and device
  identity tracked by MAC so budgets and history survive an address change.
- Per-device monthly data quotas, set from the interface, with optional enforcement
  that blocks a device over its quota. Disabled and dry-run by default.
- Blocking a named device from the internet outright, immediately or until a
  deadline, while its LAN traffic and the firewall's own DNS and NTP keep working.
- Service & gaming blocks: 1-click blocking for PlayStation Network, Xbox Live, Steam,
  Epic Games, YouTube, Netflix, TikTok, Twitch, and custom platforms, with timed deadlines
  (1h, 2h, 6h, 12h, 24h, 7d, permanent) and instant active connection termination.
- Interactive daily traffic drill-down: click any date in the Daily Trends table to open an
  executive view of active client devices, attributed domains, gateway volume, and device-to-site activity matrix.
- Renewal-aware WAN balancing: whichever provider has the most remaining allowance
  per day left before its billing cycle renews receives the largest share of new
  connections, so allowance is spent rather than lost. The firewall's guardrails
  still take precedence on a link running out.
- Optional drain mode, for when sharing is itself what wastes the allowance: if a
  provider could absorb the household's entire daily demand and still not spend its
  allowance before renewal, it is made the sole primary and the others become live
  failover. It engages and releases on its own — the release happens at cycle
  renewal with nothing scheduled.
- Per-service bandwidth limits for streaming services, using the OPNsense traffic
  shaper, disabled and dry-run by default. Per-service and per-device limits combine.
- Optional experimental upload shaping through ipfw's layer2 hook, off by default, for
  firewalls where a netmap capture engine makes upload caps otherwise impossible.
- Live per-WAN download and upload rates, and a per-WAN ranking of the devices using
  it most.
- Service discovery: proposes services the catalogue does not know yet from observed
  DNS and attributed traffic, says whether each could actually be capped, spots new
  delivery domains for services already known, and makes an accepted candidate
  limitable.
- Apps breakdown: share per application as a pie chart and table, with unnamed
  traffic grouped by transport rather than hidden in one remainder.
- Live sessions tab showing conversations open right now, read from the firewall
  state table, including destinations DNS never named.
- Installed plugin version shown in the header and the Data Health tab.
- App categories breakdown: share of attributed traffic per category as a pie
  chart with a ranked Top 10, an explicit Uncategorised slice, and the tail rolled
  into Others.

## Screenshots

![Apps breakdown and domain identification](docs/screenshots/apps-breakdown.png)

![Per-service bandwidth limits](docs/screenshots/limits.png)

![Per-device limits, with upload shaping refused and Verify showing what each rule matched](docs/screenshots/limits-devices.png)

![Per-device monthly quotas and internet blocks](docs/screenshots/limits-quota-access.png)

![Renewal-aware WAN balance, favouring the provider whose allowance expires soonest](docs/screenshots/wan-balance.png)

![Live sessions with per-device rates](docs/screenshots/live-sessions.png)

![Guided settings wizard](docs/screenshots/settings-wizard.png)

![WAN quota summary](docs/screenshots/dashboard-widgets.png)

![Consumer and attributed-domain report](docs/screenshots/consumer-report.png)

![WAN intelligence, forecasts and guardrails](docs/screenshots/intelligence-report.png)

![Data-source health report](docs/screenshots/data-health.png)

The figures shown are real measurements from a running installation, not
placeholders. They are rendered from the mockups in `docs/mockups/`, which is why
they stay in step with the interface as tabs are added.

## Installation & Quick Start

### Prerequisites
Before installing `os-wanquota`, ensure the following packages and services are configured on your OPNsense firewall:
- **`os-vnstat`** (installed via **System → Firmware → Plugins**) - provides persistent physical WAN kernel byte accounting.
- **`os-ntopng`** (optional, recommended) - provides per-host RRD traffic metrics for LAN consumer rankings.
- **Unbound DNS** - enabled as the local recursive resolver with query logging for domain attribution.
- **Insight / NetFlow** - enabled on the internal LAN interface for flow volume correlation.

---

### Method 1: Install Pre-Built Binary Package (Fastest)

If you have downloaded the release package (`os-wanquota-0.24.pkg`):

1. **Transfer the package to your OPNsense firewall**:
   ```bash
   scp os-wanquota-0.24.pkg root@<opnsense-ip>:/tmp/
   ```

2. **Log into OPNsense via SSH or console and install**:
   ```bash
   ssh root@<opnsense-ip>
   pkg add -f /tmp/os-wanquota-0.24.pkg
   ```

3. **Initialize the plugin runtime & firewall rules**:
   ```bash
   # Run the early boot setup script to register pf tables and rules
   php /usr/local/opnsense/scripts/OPNsense/WanQuota/setup.php
   
   # Trigger the initial background sync
   configctl wanquota blockrun
   ```

4. **Access the Web Interface**:
   In your browser, navigate to:
   **Reporting → WAN Quotas**

---

### Method 2: Build and Install from Source

If you are developing or compiling directly from this repository:

1. **Clone the repository**:
   ```bash
   git clone https://github.com/etreby/os-wanquota.git
   cd os-wanquota
   ```

2. **Run test suite to verify integrity**:
   ```bash
   sh tests/run.sh
   ```

3. **Build the FreeBSD package**:
   ```bash
   make package
   ```
   The built package will be located at `work/pkg/os-wanquota-0.24.pkg`.

4. **Install on the firewall**:
   ```bash
   pkg add -f work/pkg/os-wanquota-0.24.pkg
   php /usr/local/opnsense/scripts/OPNsense/WanQuota/setup.php
   ```

---

### Verifying the Installation

Run the built-in diagnostic and health commands:

```bash
# Verify plugin service action in configd
configctl wanquota status

# Check that the pf access control tables are active
pfctl -s Tables | grep wanquota
# Output should show:
# wanquota_blocked
# wanquota_blocked_services
# wanquota_over_budget

# Test background quota collection
configctl wanquota collect
```

---

## Client & Service Access Control

The **Client & Service Blocks** tab (`Reporting → WAN Quotas → Client & Service Blocks`) provides executive-grade, 1-click access control for home and office networks.

### 1. Service & Gaming Blocking (PlayStation, Xbox, Streaming)
Block bandwidth-heavy platforms or gaming consoles instantly from accessing online services without affecting the rest of the household.

- **Featured Platform Support**:
  - **PlayStation Network (PSN)**: Blocks PS5/PS4 matchmaking, PlayStation Store, cloud gaming, updates, and voice chat (`playstation.com`, `playstation.net`, `sonyentertainmentnetwork.com`, `gaikai.com`, etc.).
  - **Xbox Live**: Matchmaking, game downloads, and telemetry (`xboxlive.com`, `xbox.com`, `gamepass.com`).
  - **PC Gaming**: Steam (`steampowered.com`, `steamcontent.com`) and Epic Games Store (`epicgames.com`).
  - **Streaming & Social**: YouTube, Netflix, TikTok, Twitch, and more.
- **Flexible Timed Durations**:
  - `1 Hour` (e.g. dinner time or study session)
  - `2 Hours`, `6 Hours`, `12 Hours`, `24 Hours`
  - `7 Days`
  - `Permanent` (until manually released)
- **Immediate State Severing**:
  When a service is blocked, the engine immediately terminates all active connection states matching the service's destination IPs (`pfctl -k <ip>`), severing ongoing games or streams in real time.
- **Top-of-LAN Protection**:
  A dedicated firewall rule (`block in log on lan inet46 from any to <wanquota_blocked_services>`) drops traffic immediately on ingress before it reaches WAN NAT or routing, guaranteeing zero quota waste on your upstream providers.

### 2. Client Device Internet Blocking
Block specific computers, phones, consoles, or IoT devices from accessing the public internet while preserving all local network services.

- **Local Bypass Preservation**:
  Blocked devices can still access local file shares (TrueNAS, Samba), media servers (Plex, Jellyfin), smart home automation (Home Assistant), and the firewall's local DNS and NTP.
- **Identification by IP, MAC, or Hostname**:
  Automatically discovers connected devices via DHCP leases and static mappings, displaying their monthly WAN usage and online status.
- **1-Click Quick Block & Release**:
  Block directly from the device list or use the Quick Manual Block card. All blocks feature live countdown badges and an instant **Unblock** action.

---

## Interactive Daily Traffic Drill-Down

The **Daily trends** tab (`Reporting → WAN Quotas → Daily`) allows administrators and network owners to audit historical spikes and investigate unexpected bandwidth consumption:

1. **Click any date**: Clicking any row in the Daily trend table (e.g., `2026-10-14`) opens the deep drill-down view.
2. **Key Metric Cards**: View Total Daily Volume, Download vs. Upload, Attributed Domains, Active Client Devices, and DNS Attribution Coverage for that specific day.
3. **Gateway Split**: Inspect provider-by-provider consumption (ETISALAT vs. MOBINIL) on that date.
4. **Top Client Devices**: Ranked list of every internal device active on that date, showing exact bytes moved and percentage share.
5. **Top Attributed Domains**: High-traffic destination sites for that day with observed IPs.
6. **Device-to-Site Matrix**: See exactly which device talked to which external service or domain.
7. **History Navigation**: Back button and deep-linking support (`#daily/date/YYYY-MM-DD`) allow seamless navigation.

---

## Configuration

Open **Reporting → WAN Quota → Settings**. Intelligence collection is enabled by
default, while automatic guardrail enforcement is disabled and dry-run is enabled.
Keep those safe defaults until the recommendations match your intended routing.

Device groups and budgets accept JSON arrays such as
`[{"name":"Family","members":["192.168.1.0/25"],"budget_gb":200}]`.
Per-device policies accept
`[{"address":"192.168.1.20","budget_gb":50,"exclude":false}]`, though the
**Limits → Quota & access** tab is the usual way to set them. Existing
OPNsense aliases named `INFRASTRUCTURE_DEVICES`, `MY_DEVICES`,
`HOME_IOT_DEVICES`, and `UNCLASSIFIED_DEVICES` are discovered automatically.

Temporary policy overrides are available from the Intelligence tab. They expire
after 1–168 hours and remain advisory while enforcement is disabled or dry-run.
The emergency reserve and four configurable percentage thresholds determine when
the plugin recommends deprioritizing, failing over, or cutting off a provider.
The deprioritize and failover thresholds act only when the allowance would not last
to renewal at the measured daily rate (the higher of the finished days' average and
the last 24 hours, with at least three finished days on record): with a large top-up, 90% used can still leave
more than the remaining days could spend. The cutoff threshold and the reserve ignore
the rate, and the reserve also outranks a manual override.
All routing changes are reversible and the original gateway settings are retained.

The authenticated OPNsense API exposes intelligence JSON at
`/api/wanquota/report/intelligence_thirty` and Prometheus text inside the
`metrics` field at `/api/wanquota/report/metrics`. HTTPS webhooks support generic,
Discord, Slack, Telegram, and private Home Assistant destinations. SMTP reports
use STARTTLS and can include a CSV provider summary.

## Model Context Protocol

The plugin ships an MCP server so an AI agent can answer questions about the link
("is either provider going to blow its cap this cycle?", "which device drove
yesterday's spike?") and act on them — cap a service, cap a device, change a
setting — without being handed shell access to the firewall.

Twenty-one tools are exposed. The reporting ones are `wanquota_summary`,
`wanquota_daily`, `wanquota_monthly`, `wanquota_health`, `wanquota_consumers`,
`wanquota_intelligence`, `wanquota_metrics`, `wanquota_apps`, `wanquota_sessions`,
`wanquota_limits`, `wanquota_settings`, `wanquota_explain_domain`, plus
`wanquota_device`, `wanquota_site`, `wanquota_categories` and `wanquota_category`
for drilling into one device, domain or app category. Period-aware tools accept
`today`, `week`, `thirty`, or `month`.

The summary and health reports are also exposed as resources at
`wanquota://summary` and `wanquota://health`.

### What can change the firewall

Five tools write, and they are the only five:

| Tool | Effect |
| --- | --- |
| `wanquota_set_settings` | Change plugin settings by name |
| `wanquota_set_service_limit` | Cap a catalogued service |
| `wanquota_remove_service_limit` | Release a service cap |
| `wanquota_set_device_limit` | Cap one device |
| `wanquota_remove_device_limit` | Release a device cap |

Each tool carries its own annotations rather than the surface making one blanket
claim, so a client can prompt before a change and stay quiet for a report. The two
removals are flagged `destructiveHint`. The set of writers is asserted in the tests,
so "which of these can change my firewall?" has an answer in one place instead of
requiring a reading of the source.

Writes go through the same model the web interface uses. A value the interface would
reject is rejected here, with the model's own message, and nothing is written
half-way: `top_limit: "banana"` returns *validation failed; nothing was changed*. An
unknown setting name is an error rather than a value written nowhere, and the
writable set is an allowlist so adding a field to the model does not silently widen
what a remote caller can reach. A limit edit applies immediately, because a limit
that is saved and not applied shapes nothing and an agent has no way to notice.

Two things stay off the surface deliberately:

- **The override verb.** No tool performs a guardrail override, so an agent cannot
  move a household onto a different WAN in one call. Use the Intelligence tab or
  `POST /api/wanquota/override` for that.

  Stated precisely, because the flattering version is wrong: this is *not* the same
  as "MCP cannot change routing". `wanquota_set_settings` can set
  `enforcement_enabled` and `enforcement_dry_run`, and the guardrail engine then acts
  on its own schedule — as can `device_enforcement_enabled`, which lets the
  per-device budget enforcer block a device. Full control was asked for and that is
  what it means. The fields that reach those engines are listed in the tests, so
  field-level reach has the same one-place answer that tool-level reach does.
- **Credentials.** `smtp_password` can be set but is never returned — the settings
  reader reports it as `(withheld)`, and a test asserts the value never appears in a
  response.

### Giving an agent a credential

A key is only as narrow as the privilege it is issued under.

**Services: WAN Quotas (read only)** covers the reporting endpoints and nothing
else. It no longer covers MCP: it did while every MCP tool only read, and leaving it
there once the server could write would have let a read-only account reconfigure the
plugin. `run.sh` checks both halves of that.

An agent that should only answer questions gets the read-only privilege and the
reporting API. An agent that should also act needs the full **Services: WAN Quotas**
privilege — which also lets it POST an override, so issue it deliberately.

Create a group with only the privilege you intend, add a user to it, and issue the
API key under that user.

### Exposure

`/api/wanquota/mcp` refuses any request whose client address is not inside the
LAN network defined in `config.xml`, or loopback. The check fails closed: if the
LAN cannot be determined the endpoint serves nothing. An off-LAN caller is
refused before its request body is parsed, so it learns nothing about the
endpoint beyond the refusal.

That guard is defence in depth, **not** the primary control. This endpoint is
served by the OPNsense web GUI, so what can reach it at all is decided by the
interfaces the GUI listens on (**System → Settings → Administration**) and the
firewall rules in front of it. If the GUI itself is reachable from WAN, that is
the exposure to fix; the plugin only guarantees it will not answer MCP there.

Two consequences worth knowing:

- Administering from a different internal VLAN is refused too. "LAN" means the
  `lan` interface in `config.xml`, not RFC1918 generally.
- The stdio transport is not address-filtered, because reaching it already
  requires shell access to the firewall.

Over stdio, from a workstation with SSH access to the firewall:

```json
{
  "mcpServers": {
    "wanquota": {
      "command": "ssh",
      "args": ["root@firewall.example", "/usr/local/opnsense/scripts/OPNsense/WanQuota/mcp.py", "--stdio"]
    }
  }
}
```

Over the authenticated API, POST a JSON-RPC request to `/api/wanquota/mcp` using
an OPNsense API key and secret as HTTP Basic credentials:

```
curl -sk -u "$KEY:$SECRET" https://firewall.example/api/wanquota/mcp \
  -H 'Content-Type: application/json' \
  -d '{"jsonrpc":"2.0","id":1,"method":"tools/list","params":{}}'
```

Both transports run the same dispatcher in
`src/opnsense/scripts/OPNsense/WanQuota/mcp.py`. It implements JSON-RPC 2.0
against the Python standard library only, so the feature adds no packages to
`PLUGIN_DEPENDS`.

Tool calls degrade the way the rest of the plugin does: if a collector is
unavailable the call returns `isError` with the reason rather than dropping the
session, and `wanquota_health` is the tool to reach for first when a figure looks
wrong.

## Building and installing

Build a real package rather than copying files into place. Copying preserves the
source tree's file modes, and a script that loses its executable bit stops being
runnable by configd without any visible error.

On the firewall, fetch the plugins tree once:

```
opnsense-code plugins
```

Then place this repository at `/usr/plugins/net/wanquota` and build:

```
cd /usr/plugins/net/wanquota
make clean && make package
pkg install -y -f work/pkg/os-wanquota-*.pkg
```

The post-install hook reloads configd, runs migrations, flushes the menu and ACL
caches, and registers the DNS collector, so no manual restart is needed.

`PLUGIN_REVISION` tracks fixes released against the same `PLUGIN_VERSION`, giving
package versions such as `0.8_2`.

## Device quotas and internet blocks

**Limits → Quota & access** lists every device the firewall can name, what it has
used this calendar month, and two controls per device: a monthly quota in GB, and a
block.

A quota is a calendar-month allowance rather than a billing-cycle one. A device's
traffic is split across both links by the load balancer, so there is no single
provider cycle its bytes belong to; the month is the honest unit and the interface
labels it as such. A quota on its own records an allowance and blocks nothing —
enforcement is the `device_enforcement_enabled` switch in Settings, off by default
and dry-run when first enabled, and the tab says which of those three states it is
in rather than leaving it to be inferred.

A block is different in kind and is treated differently. It takes effect
immediately, because someone who ticked it has already decided; a dry-run that
recorded the intent without blocking would be a feature that lies. Give it a
deadline and it releases itself on the five-minute pass after the deadline passes,
and the entry is removed from the configuration rather than left as stale JSON.
**Release every block** is one click, and quotas are not touched by it.

What a block means precisely: `block in on LAN from wanquota_blocked to !LAN`.
Internet access stops. LAN-to-LAN traffic is untouched, so a blocked device can
still reach a printer or a NAS. DNS and NTP served by the firewall keep working,
because the firewall's own address is inside the LAN network — without that a
blocked device would lose its clock and its resolver as well, which is worse than
what was asked for.

Three refusals cannot be overridden from the interface, and each is reported with
its reason on the row: the firewall itself is never blocked, a device marked
`exclude` is never blocked, and a member of a protected infrastructure group is
never blocked.

The two firewall rules — one for the quota table, one for the block table — are
created by the plugin at install, over empty tables, so they change no traffic until
a device is in one. This used to be documented as the administrator's job, which
meant a firewall with enforcement switched on filled a table that no rule consulted:
enforcement that reported success and blocked nothing. `pkg delete` removes both
rules and flushes both tables.

## Renewal-aware WAN balancing

The guardrails answer "this link is running out". The **Renewal-aware WAN balance**
panel on the Intelligence tab answers the opposite question, which on providers with
different billing days is the more common waste: "this link's allowance is about to
expire unspent".

For each provider it computes headroom per remaining day,
`max(0, remaining - reserve) / max(1, days_left)`, and scales those into the integer
weights a gateway group distributes traffic by. The provider whose allowance is most
at risk of expiring gets the top weight; the others get their share of it, with a
floor of 1 so no link is ever starved. Both figures come from the same cycle
arithmetic the quota cards use, so nothing new is measured.

Worked example, from the firewall this was built on. ETISALAT renews on day 1 with
225 GB, MOBINIL on day 15 with 400 GB. On the 29th, ETISALAT has 2 days and 60 GB
left — 30 GB/day — and MOBINIL has 16 days and 250 GB — 15.6 GB/day. ETISALAT's
allowance is twice as urgent, so it is weighted 10 against MOBINIL's 5, and the
gigabytes that would otherwise have expired are spent.

### Drain mode: when sharing is the thing wasting the allowance

Weights can only change a *ratio*, and sometimes no ratio is good enough. If a
provider's headroom per remaining day exceeds what the whole household consumes in a
day, then even giving it **all** of the traffic will not exhaust it before renewal —
and giving it merely a share guarantees the difference expires unused.

Drain mode handles exactly that case: the provider becomes the sole member of the
gateway group's first tier and the others drop to the second, staying live failover.
The trigger is derived, not configured — `urgency >= household daily rate` — so there
is no threshold to tune and nothing to schedule. It releases itself when that stops
being true, which happens automatically at cycle renewal, when the allowance resets
and the per-day figure collapses.

Worked from the same firewall: ETISALAT could spend 17.5 GB/day and the household
used 17.5 GB/day, so it took everything; at the simulated renewal its figure fell to
7.3 GB/day, drain released, MOBINIL returned to the first tier and the weights flipped
to favour it.

Off by default. The mode selector sits beside the switches, and the panel always
states whether it is concentrating and why, whichever mode is chosen.

**The floor guard.** The engage condition already implies the allowance cannot run
out — carrying all the traffic for the days remaining costs less than what is left.
But that argument rests entirely on the household rate, which is a *lagging average*
of measured days: a household that suddenly doubles its usage is invisible in it for
a day, and drain would keep concentrating onto a link heading for its cap. So there
is a second condition that does not involve the rate at all — **a provider past the
guardrail's failover threshold (90% by default) is never a drain target**, however
much allowance it appears to have left. It reuses `guardrail_thresholds` rather than
adding a setting, because the point at which the guardrails would move traffic *off*
a link is the same point at which drain should stop piling more *on*. Ruling one link
out does not rule out concentrating on a different one.

Three constraints keep it safe:

- **Tiers only in drain mode, and never `force_down`.** Weights mode does not touch
  tiers at all. Drain moves them deliberately but still never takes a link out of
  service — that stays the guardrails' decision, and a demoted gateway remains a live
  failover that takes over within seconds (measured). Writing a layout with an empty
  first tier is refused outright. `pkg delete` reverts any weight *and* any tier the
  balancer wrote.
- **Overuse takes precedence.** A provider the guardrail has failed over or cut off
  is excluded from the balance and held at weight 1. A link nearly out of allowance
  must not be sent more traffic because its cycle renews soon.
- **Only when the ratio moves.** Weights are integers and are compared before
  anything is written, so a run that computes the same answer saves no configuration
  and reloads no filter. Without that a five-minute schedule would rewrite the
  configuration 288 times a day.

**The plan is checked against real traffic.** A weight in the configuration does not
prove that connections use it: a LAN rule without a gateway, placed above the balanced
rules, matches first and the weights are never consulted. While the balance is live,
the plugin compares each link's share of the last six hours of traffic with its planned
share, and warns on the Intelligence tab and the WAN Balance widget when a link planned
for at least 20% carries less than a quarter of that. It only reports; it changes nothing.

Off and dry-run by default, like everything here that changes how traffic flows.
**Apply now** writes the plan once whatever dry-run says, and **Revert weights**
puts every original back.

Note for firewalls whose gateways are all DHCP-dynamic with no configured gateway
entry: the balancer creates that entry in order to carry a weight, which is the same
thing the GUI does when a dynamic gateway is given settings. The quota guardrails
iterate configured entries, so on such a firewall they were previously an error
rather than an action and start working at the same moment. That is the intended end
state, said out loud so it is not discovered as a surprise.

## Apps breakdown

The **Apps** tab shows share per application — GitHub, ChatGPT, YouTube — a grain
below the category view, as a pie chart with a ranked table. Clicking an app shows
the domains that carried it, which link on to the device drill-down.

Traffic with no known domain cannot be named as an application at all. Rather than
disappearing into one anonymous remainder it is grouped by how it was carried, so
you see **Secure Web Browsing**, **Quic UDP Connection** or **Web Browsing**. Those
entries read like application names but are not: they are unnamed traffic grouped by
transport, and the payload note says so.

A domain matching no known application is listed under its own registrable name
rather than folded away, so the tail stays inspectable.

## Identifying a domain

A breakdown shows that a domain moved traffic but not what the domain *is*. The
**What is this domain?** box on the Apps tab answers that, and there is a `why?`
link beside every domain in the reports.

It reports which limitable service owns the name (Netflix, YouTube, Windows Update
and so on), which application and category it is reported under, how much it moved,
which devices used it, and whether its addresses are exclusive enough to be capped
— **naming the rule behind every conclusion**, so the answer can be checked rather
than trusted.

This is deterministic suffix matching over the plugin's own catalogs, not a model
guessing, and the payload says so. Agents can ask the same question through the
`wanquota_explain_domain` tool.

## Dashboard widgets

Six, each answering a different question:

| Widget | Answers |
| --- | --- |
| **WAN Quotas** | How much of each provider's month is gone, and what the daily budget is |
| **WAN Balance** | Which link is carrying traffic *right now*, its share, headroom per day, and days to renewal |
| **WAN Throughput Now** | What each link is moving this second, from the interface counters |
| **Devices Off The Internet** | Which devices are blocked or over quota, and until when |
| **Top WAN Consumers** | Which devices used the most |
| **Top WAN Domains** | Which sites used the most, with attribution coverage |

The balance and access widgets read `report/balance` and `report/access`, which are
**read-only mirrors** of state the write endpoints also expose. That is deliberate: a
dashboard should be able to show which link is carrying traffic without being handed
the endpoint that can change it, and both read stored plans rather than recomputing,
so rendering a widget can never apply a firewall table or a routing change as a side
effect of being looked at.

"Devices Off The Internet" says *"Nothing is blocked"* rather than rendering an empty
frame, because that is the answer most of the time and an empty widget reads as a
broken one.

## Live sessions

The **Live sessions** tab answers a different question from every other report:
not what was counted, but what is open right now. It reads the firewall state
table, so it shows conversations **whether or not DNS ever named the
destination** — the one view where traffic invisible to the domain reports still
appears.

Each row links to the device and, when known, the domain drill-down. Filter by
device, destination or service.

Two things it is not. State byte counters reset when a state is created and vanish
when it expires, so **they are not quota accounting** and must not be added to
quota figures. And a NAT'd firewall lists each conversation twice, once per
translation direction; records are merged on the internal endpoint pair so nothing
is double counted.

## App categories breakdown

The Intelligence tab shows what the traffic was *for* — Media Streaming, A.I.
Tools, Conferencing and so on — as a pie chart with a ranked share list beneath
it. Fourteen categories ship built in, matched on domain suffix.

Shares are of **DNS-attributed traffic**, not of the whole quota. A domain that
matches no category is reported as `Uncategorised` rather than being guessed into
the nearest bucket, and traffic that could not be attributed to a domain at all
never reaches this breakdown. `known_percent` states how much matched.

Only the top ten categories are listed; the rest are folded into one `Others` row
that says how many categories it covers, so the chart stays readable without
hiding the tail. Add your own suffixes with `domain_categories_json` in Settings.

Click a slice or a share row to see what the category is made of: its sites ranked
by bytes, and the devices that used them. Both lists link onward, so a site opens
its device breakdown and a device opens its site list. `Others` is a rollup rather
than a category, so it is not clickable.

Device totals in that panel count only the category's sites, and can sum to less
than the category total: the device/site matrix is capped independently of the
domain list, so a site counted in the category may have no matrix row. The panel
reports both figures rather than implying they agree.

Agents can read the same data through `wanquota_categories` and drill in with
`wanquota_category`.

## Per-service bandwidth limits

Cap a named service so it stops reaching for the highest bitrate, without touching
the rest of the household.

**Set it in the Limits tab.** Each service gets a switch, a quality preset or an
exact rate, and a badge showing how many addresses were actually matched — a limit
on a service with no observed addresses looks configured and does nothing, so the
count is shown rather than assumed. Master switches enable the feature and toggle
dry-run, and Save applies in one step.

Fourteen services can be capped, including bulk downloads that are usually more
welcome to limit than streaming: **Windows Update**, **Apple software update**,
**Linux distribution updates** and **Steam downloads**, alongside Netflix, YouTube,
Twitch, TikTok, Disney+, Prime Video, Spotify, Apple TV+, Shahid and OSN+.

The same settings can be written directly as a JSON array if preferred:

```json
[{"service":"netflix","resolution":"1080p"},{"service":"youtube","mbit":3}]
```

`resolution` uses the rate the provider publishes for a sustained stream; `mbit`
sets an exact figure.

| Preset | Rate |
|---|---|
| `4k` | 15 Mbit/s |
| `1080p` | 5 Mbit/s |
| `720p` | 3 Mbit/s |
| `480p` | 1.5 Mbit/s |
| `audio_only` | 0.5 Mbit/s |

**A cap does not select a resolution.** It bounds what the player can sustain, and
the player picks a rung of its own ladder that fits. Setting 2 Mbit/s does not give
1080p — at that rate Netflix will settle around 480p–720p and may rebuffer. If the
goal is "1080p, not 4K", `1080p` (5 Mbit/s) is the preset that expresses it.

### The local address book

A limit is only as good as the addresses behind it, and waiting for a device to
resolve a service by chance left some services uncappable — Windows Update was
refused outright on a live network because nothing had asked for it recently.

The plugin keeps its own SQLite store at `/var/db/wanquota/services.sqlite`, filled
from two sources and refreshed on the existing collector schedule:

| Source | Meaning |
|---|---|
| `observed` | Addresses devices actually used, from the DNS attribution database. Ground truth: traffic really went there. |
| `resolved` | Addresses the firewall looked up itself for each service's hostnames. Fills the gaps. |

**They are recorded separately because they are not equally trustworthy.** Active
resolution works well for update mirrors, which publish stable hostnames
(`archive.ubuntu.com` returns eighteen addresses), and badly for video services,
whose delivery hostnames are per-session and geographic. Resolving `netflix.com`
returns the *website*, not the appliance a television streams from — a cap built on
it would limit the wrong thing while appearing to work. Every row records the
hostname and method that produced it, and the plan reports `observed_addresses` so
weak evidence is visible.

Stored addresses get the same sharing scrutiny as observed ones — an address serving
a foreign name is excluded whichever source found it, which matters because
`deb.debian.org` resolves onto Fastly.

Add hostnames per service without editing the plugin:

```
configctl wanquota addressadd netflix custom.cdn.example
configctl wanquota addressrefresh
configctl wanquota addressinventory
```

Expired rows are pruned on each refresh, so a retired CDN address does not linger.

### Coverage is partial by construction

A shaper matches addresses, not names. The addresses come from the same DNS answers
that drive domain attribution, so **a device using encrypted DNS (DoH/DoT), a VPN,
or ECH is never matched and streams uncapped.** The plan reports how many addresses
each service matched, so a limit is never mistaken for a guarantee.

Only services on dedicated hostnames are offered, and **individual addresses are
checked too**. An address is used only when every name observed on it belongs to
that service. Suffix matching alone was not enough: on a live network eight of
twenty Netflix addresses also served `amazonaws.com`, and twenty-five of ninety
YouTube addresses were shared, one of them with `google.com` itself. Capping those
would have throttled unrelated traffic that merely shares an address. The plan
reports how many addresses were excluded, because narrowing coverage silently would
be its own kind of dishonesty.

### Safety

Disabled by default, and dry-run when first enabled. Dry run records the pipes and
rules it would create to `/var/db/wanquota/shaper-plan.json` and touches nothing.
Everything created is tagged `origin=wanquota`, so a sync replaces only what the
plugin owns and never disturbs a hand-made pipe or rule. Disabling the feature, or
switching back to dry-run, releases the limits on the next apply.
`configctl wanquota shaperflush` removes them immediately, and uninstalling removes
them too.

Pipes are masked on the destination address, so the cap is per device rather than
shared: two televisions streaming get the configured rate each, not half of it.

### Verified end to end

The cap was measured against a controlled destination: **18.3 Mbit/s uncapped,
1.6–1.8 Mbit/s against a 2 Mbit cap**, while a second host ran at 19.9 Mbit/s at the
same moment to confirm the cap was selective rather than a general slowdown.

Per-device download caps were measured the same way: **30.4 Mbit/s uncapped,
1.25–2.47 Mbit/s against a 3 Mbit cap**.

### A service cap follows its addresses

The running rule matches the addresses known when it was applied, and a CDN moves.
Measured: a 720p YouTube stream ran untouched past a 0.5 Mbit cap because it used a
cache node learned after the last apply — the cap was correct and simply did not
contain the address. The five-minute collector now recomputes the plan and re-applies
when, and only when, something that affects shaping has changed, so an unchanged plan
never reloads the shaper.

### Why a YouTube cap needs gvt1.com

The shared-address guard excludes any address that also answers a name belonging to
something else, because capping it would throttle unrelated traffic. On a live
network that guard was excluding the very nodes that serve the video. The address
carrying a 720p stream resolved from two names:

    rr4.sn-vg5obxxb-j5pk.googlevideo.com
    rr4.sn-vg5obxxb-j5pk.gvt1.com

One Google cache node under two of Google's own names. That pattern held for 22 of
the 49 observed video nodes, so what remained cappable was mostly page and API front
ends: the pipe matched 7.8 KB of page traffic and none of the stream.

A service may now declare **co-delivery** domains — names that ride the same delivery
nodes and are therefore legitimate to cap with it. This narrows the guard rather than
weakening it. `google.com`, `gstatic.com`, `googleapis.com`, `doubleclick.net` and the
analytics hosts are still strangers and still exclude an address, because capping
those would throttle ordinary browsing; tests assert each one.

Because `gvt1.com` also delivers Chrome and Play Store downloads from those nodes, a
YouTube cap limits those too. The plan reports this as `also_limits` rather than
quietly widening the cap's reach.

With that correction the cap measured **0.477 Mbit/s against a 0.50 Mbit ceiling**,
having previously left the same stream untouched.

### Upload caps do not work on every firewall

A per-device upload cap needs `ipfw` to see traffic *entering* the LAN interface. A
packet-capture engine using netmap — Zenarmor is the common one — takes packets off
the kernel path before that hook runs, and then no upload rule can ever match.

This is not a guess. On a firewall running Zenarmor, during a 3 MB upload:

| Rule | Matched |
| --- | --- |
| `pipe 22000 ip from any to 192.168.1.32 out via em0` (download) | 29 MB |
| `pipe 22500 ip from 192.168.1.32 to any in via em0` (upload) | 71 KB |
| `count ip from 192.168.1.32 to any` — no direction, no interface | **3 packets / 231 bytes** |

The last row is the decisive one: `ipfw` never sees the device's egress traffic
anywhere, in any direction, on any interface, so no rule construction can shape it.
`fstat` confirms the cause — Zenarmor's `eastpect` process holds two `/dev/netmap`
descriptors, and the kernel log records `generic_netmap_register  Emulated adapter
for em0 activated`.

So the plugin detects the condition instead of pretending:

- **No capture engine holding netmap** — upload caps are offered and applied
  normally.
- **A capture engine holding netmap** — the Limits tab says so, the upload field is
  disabled with the reason, and the plan refuses the upload half while still
  applying the download cap. Nothing is created that could not work.

Detection fails open. If it cannot read the state it assumes upload shaping works,
because a wrong "unavailable" would withdraw a feature that works on a firewall with
no capture engine at all, while a wrong "available" costs an upload cap that does not
fire — which **Verify** then shows as zero bytes matched.

Whether removing Zenarmor from the LAN interface restores upload shaping has *not*
been tested here, so the plugin does not claim it does.

### Experimental upload shaping

Upload caps are impossible through the normal path when a netmap capture engine hides
LAN egress, but ipfw has a second hook at the ethernet layer, and that one sees the
traffic. Measured in a 45 second window with 8.4 MB uploaded from one device:

| Probe | Packets | Bytes |
| --- | --- | --- |
| `count ip from <device> to any layer2` | **3,005** | **4,072,022** |
| the same match at the IP layer | 3 | 231 |

Enabling **Experimental upload shaping (layer2)** in Settings → Enforcement therefore
makes upload caps work on such a firewall. Verified end to end: with a 5 Mbit cap on
one device, the layer2 rule matched 4,431,445 bytes of a 4,194,304-byte upload — the
payload plus ethernet and TCP/IP overhead, so all of it — and the transfer ran at
**4.40 Mbit/s against a ~22 Mbit/s baseline**.

It is off by default and labelled experimental for reasons that are not formalities:

- **The shaper model has no layer2 field.** Its rule offers interface, proto, source,
  destination, direction and a pipe target, nothing more. So these are raw `ipfw`
  rules outside the model that normally owns them.
- **An `ipfw reload` removes them**, and OPNsense reloads on any firewall or shaper
  change. The five-minute collector re-asserts them — after the shaper sync, never
  before it, since a re-apply performs the reload that would flush them — so a cap can
  lapse between the reload and the next collector run. **Verify** shows whether the
  rule is matching, so a lapse is visible rather than silent.
- **Layer2 filtering is a global switch.** Turning it on activates the system's stock
  layer2 rules for all traffic, including a deny for frame types that are not IPv4 or
  IPv6. A permit-everything rule is installed *after* the pipe rules and *before* the
  stock set, so what passes is exactly what passes with the switch off while a pipe
  rule still matches first. The switch is enabled only once that permit rule exists; if
  it cannot be installed the rules are withdrawn and the switch stays off. Plugin rules
  occupy 90–99, below the system's, which start at 110.

Turning the feature off removes the rules and the switch. That release path had a bug
worth recording: it was gated on the plugin's own rules still being present, and since
a reload flushes them, turning the feature off could leave the global switch on with no
permit rule — the one state the ordering exists to prevent. The switch is now read
directly rather than inferred.

### Live per-WAN throughput

The Summary tab shows what is moving through each WAN right now, sampled from the
interface counters. The quota cards answer "how much this cycle" and cannot answer
this, because vnStat and the flow database both aggregate after the fact.

Direction here is exact, taken from the interface itself — worth stating because the
per-WAN *attribution* report explicitly cannot split direction, and the two should not
be confused. Polling happens only while the tab is visible, since each sample costs a
second on the firewall, and a counter that goes backwards is reported as an unusable
sample rather than as a negative or wrapped rate.

### Which devices use a WAN most

A WAN name is a link — in the Summary cards, the Intelligence cards and the per-WAN
table — and opens a ranking of every device attributed to that WAN with its share.
Ranking uses attributed flow totals, so a device on encrypted DNS or a VPN is
under-represented.

## Service discovery

The catalogue used to be hand-written, so a service nobody had added was invisible to
limits however much traffic it moved. Worse, the app classifier that *does* name
WhatsApp and Telegram feeds reporting only — neither could ever be capped.

**Limits → By service → Discovered services** proposes services the network is using
that nothing in the catalogue accounts for. This is not a language model and nothing
leaves the firewall: it is inference over two things already collected — the domains
devices resolved through Unbound, and the bytes the flow database attributes to them.

Each candidate carries the evidence behind it: how it was named, how many hostnames
and addresses were seen, how much traffic it moved, and **whether it could actually be
capped**. A recognised domain gets its proper name and category from a seed table
(WhatsApp, Viber, Telegram, Snapchat, Signal, Zoom, Reddit, Roblox and others).
Anything unrecognised is named after its own domain and says so, because guessing a
friendly name from an unknown domain produces confident nonsense.

Address overlap answers a second question. If most of a candidate's addresses are
already served by a catalogued service, it is far more likely a new delivery domain for
that service than a service of its own, and it is reported that way. On the first live
run this correctly identified `nflxso.net` as *likely part of netflix* — a Netflix
domain nobody had listed. That comparison uses observed addresses rather than cappable
ones on purpose: the cappable set excludes any address shared with another name, and
the new domain being investigated is exactly such a name, so using it found no owner
ever.

**Accepting is what makes a service limitable.** An accepted candidate joins the
shaper catalogue, so it appears in the service list with the built-ins and can be
capped; verified end to end, the catalogue went from 23 services to 24. Nothing is
applied on its own, because shaping the wrong thing throttles traffic the household
needs. An ignored candidate stays ignored while its evidence keeps refreshing — a
discovery feature that nags is one that gets switched off.

### CDNs are not services

The first live run proposed `cloudflare.net` as a service moving 2.4 GB that could
safely be capped. `cloudflare.com` was in the shared-infrastructure list and
`cloudflare.net` — the domain that actually serves content — was not. Capping it would
have throttled a large share of the internet, and `mcr-msedge.net` was offered the same
way.

Both are now recognised, with a test asserting every CDN that run surfaced. Discovery
also flags infrastructure and lists it last: the top four candidates by traffic were
all CDNs, so volume must not decide the order or the list is useless for its purpose.

### Verify

**Limits → By device → Verify** reports the bytes each running shaper rule has
matched, and `configctl wanquota shaperverify` prints the same thing. A rule showing
zero bytes while its traffic has been flowing is limiting nothing. This exists
because a limit can be accepted, saved and reported as applied while shaping
nothing, and byte counters are the only direct evidence either way.

Applying goes through the OPNsense shaper model rather than calling `ipfw` directly.
That is a safety requirement, not a preference: `ipfw` is not loaded on a stock
system and loading it by hand installs a default deny rule that would cut all
traffic. OPNsense brings it up through the system's own rc scripts, which set the
accept default and synchronise the pf/ipfw load order.

Applying also re-renders two template namespaces before restarting the services.
`OPNsense/IPFW` writes `firewall_enable` and `OPNsense/Shaper` writes
`dnctl_enable`, and both are derived from the configuration. Writing pipes and
rules is not enough on its own: until the templates are rendered, rc still believes
the services are disabled, `ipfw` refuses to start and `dnctl` never loads
dummynet, which leaves a rule pointing at a pipe the kernel does not have — a limit
that appears configured and shapes nothing.

## Per-device budget enforcement

The gateway guardrails act on a whole provider. Per-device enforcement acts on
individual devices that exceed a monthly quota, by maintaining the pf table
`wanquota_over_budget`. Installing the plugin creates `wanquota_over_budget` as an
**external** alias — the type for a table whose contents something else maintains,
which is what makes it selectable in the rule editor — **and** the rule that blocks
it. Writing that rule used to be documented as your job, and the result was
predictable: a firewall with enforcement switched on and dry-run off filled a table
no rule consulted, so enforcement reported success and blocked nothing.

Quotas are set per device in **Limits → Quota & access**, which also shows what each
device has used this month against its quota.

It is **disabled by default, and dry-run when first enabled**. Dry run records
the membership it would apply to
`/var/db/wanquota/device-enforcement-plan.json` and changes nothing. Read that
file before turning dry-run off.

Three categories can never be blocked, regardless of budget: the firewall itself,
any device marked `exclude` in the per-device policies, and any member of a group
named `Protected Infrastructure` or discovered from the
`INFRASTRUCTURE_DEVICES` alias. A budget cannot lock the firewall out of its own
network or take down infrastructure the network depends on.

Membership is recomputed on the five-minute collector pass and applied as one atomic
replace, so raising a quota releases the device on the next run. It used to be
recomputed only when something asked for it, which meant a firewall left alone
enforced whatever membership it had last been asked to compute. `configctl wanquota deviceflush`
empties the table immediately, and uninstalling the plugin flushes it too — a
rule owned by a plugin that no longer exists must not keep blocking anything.

The routing guardrail is not reachable from the MCP server. Its tool surface can
change limits and settings but not routing,
and a test asserts no tool or resource can touch enforcement.

## Device identity

Names come from static mappings in `config.xml` first, then the DHCP hostname
from the dnsmasq or Kea lease file, then the bare address. Reading only static
mappings left devices showing as raw IPs that the firewall could already name.

Per-device budgets and exclusions match on address, MAC, **or** DHCP hostname,
and history baselines are keyed to the MAC when one is known. Addresses are not
identity: DHCP reassigns them, and a device using a randomised MAC per network
holds several leases at once, so a policy keyed only to an address silently stops
applying to the device it was set for.

## Requirements

- A current OPNsense installation with `os-vnstat` and `os-ntopng`.
- Insight/NetFlow enabled on the LAN interface for domain attribution.
- Unbound DNS for DNS attribution. Host quota reporting still works when domain
  attribution is disabled.

The domain report is an estimate, not traffic decryption. DoH/DoT, VPNs, ECH,
shared CDN addresses, expired cache entries, and DNS answers missed between
collector runs can remain unattributed. The coverage indicator is therefore a
required part of interpreting the result.

## Development status

This repository is the source-only community preview. It intentionally contains
no production configuration, databases, generated package, device inventory, or
credentials. Installation through the OPNsense plugin catalog will require
acceptance into the official `opnsense/plugins` repository.

Official-framework builds generate the standard OPNsense install hooks. On
install or upgrade these reload configd, run migrations, flush the menu and ACL
caches, initialize defaults without overwriting existing settings, and register
the DNS collector. Uninstall removes only the plugin-owned collector schedule;
configuration and accounting history are retained for a future reinstall.

Run the portable checks with:

```sh
./tests/run.sh
```

## License

BSD-2-Clause.
