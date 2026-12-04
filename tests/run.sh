#!/bin/sh
set -eu

repository=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
python3 -m unittest discover -s "$repository/tests" -v
python3 -m compileall -q "$repository/src" "$repository/tests"

test -f "$repository/+POST_INSTALL.post"
test -f "$repository/+PRE_DEINSTALL.post"
test -x "$repository/+POST_INSTALL.post"
test -x "$repository/+PRE_DEINSTALL.post"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/report.py"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/consumers.py"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/monitor.py"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/health.py"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/intelligence.py"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/mcp.py"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/devices.py"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.py"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/sessions.py"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/explain.py"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/addresses.py"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/layer2.py"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/discovery.py"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/blocks.py"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/balance.py"
# Per-device budgets were computed only when something asked, so a firewall with
# enforcement on filled its table once and let membership drift while nobody looked.
# Blocks expire on the same pass, so a missing call is an unreleased block.
grep -q 'blocks.run()' "$repository/src/opnsense/scripts/OPNsense/WanQuota/monitor.py"
grep -q 'devices.run("month")' "$repository/src/opnsense/scripts/OPNsense/WanQuota/monitor.py"
grep -q 'balance.run()' "$repository/src/opnsense/scripts/OPNsense/WanQuota/monitor.py"
# Filling a pf table that no rule consults is enforcement that reports success and
# blocks nothing, which is what the documentation used to ask the administrator to
# fix by hand. The rules are the plugin's job now, and teardown must take them back.
grep -q 'wanquota_blocked' "$repository/src/opnsense/scripts/OPNsense/WanQuota/setup.php"
# The block rule must be FIRST. Measured: appended, it showed Evaluations: 0 while
# the blocked device browsed normally, because OPNsense emits administrator pass rules
# as pf `quick` rules and a broad LAN allow matches before it.
grep -q 'insertBefore' "$repository/src/opnsense/scripts/OPNsense/WanQuota/setup.php"
grep -q 'Block devices from the internet (os-wanquota)' "$repository/src/opnsense/scripts/OPNsense/WanQuota/teardown.php"
grep -q 'balance.php' "$repository/src/opnsense/scripts/OPNsense/WanQuota/teardown.php"
# A manual block must never share the budget table: devices.py replaces that table
# wholesale every run, so a block filed there would be erased within five minutes.
python3 - "$repository/src/opnsense/scripts/OPNsense/WanQuota/blocks.py" <<'PYCHECK'
import re
import sys
source = open(sys.argv[1], encoding="utf-8").read()
table = re.search(r'^TABLE = "([a-z_]+)"', source, re.M).group(1)
assert table == "wanquota_blocked", f"manual blocks must have their own table, not {table}"
PYCHECK
# The balancer changes weights only. A tier move is failover, which idles a link and
# is the waste the feature exists to end; force_down belongs to the guardrails.
python3 - "$repository/src/opnsense/scripts/OPNsense/WanQuota/balance.php" <<'PYCHECK'
import re
import sys
source = open(sys.argv[1], encoding="utf-8").read()
# Comments explain why the balancer stays away from these, so the check has to read
# the code rather than the prose.
code = re.sub(r"/\*.*?\*/", "", source, flags=re.S)
code = re.sub(r"^\s*//.*$", "", code, flags=re.M)
assert "force_down" not in code, \
    "the balancer must not touch force_down: that is the guardrails' lever"
# Drain writes tiers, so the tier guard is no longer "never" — it is "never to an
# empty first tier". A group whose top tier holds nothing has no primary, which is
# the one mistake here that takes the household off the internet rather than merely
# routing it badly.
assert "would leave the first tier empty" in code, \
    "writing tiers must refuse a layout with an empty first tier"
assert re.search(r"->\{\$tier\}\s*=", code), \
    "drain mode has to be able to write a tier"
assert re.search(r"->weight\s*=|'weight' => ", code), \
    "the balancer's whole job is to write a weight"
PYCHECK
# A discovered service is only worth finding if accepting it makes it cappable, so the
# shaper catalog must be the union of the built-ins and what was accepted.
grep -q "def full_catalog" "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.py"
grep -q "discovery.accepted_services" "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.py"
grep -q "^\[discoveryaccept\]" "$repository/src/opnsense/service/conf/actions.d/actions_wanquota.conf"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/throughput.py"
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/configure.php"
# Experimental upload shaping installs raw ipfw rules and flips a global sysctl, so
# the permit-everything rule must exist and must be numbered after the pipe rules:
# ahead of them it would end layer2 processing before a pipe could match, and absent
# altogether the system's stock layer2 deny becomes reachable for every frame.
python3 - "$repository/src/opnsense/scripts/OPNsense/WanQuota/layer2.py" <<'PYCHECK'
import re
import sys
source = open(sys.argv[1], encoding="utf-8").read()
first = int(re.search(r"^RULE_FIRST = (\d+)", source, re.M).group(1))
safety = int(re.search(r"^SAFETY_RULE = (\d+)", source, re.M).group(1))
assert first < safety, "the permit rule must come after the pipe rules"
assert safety < 110, "our layer2 rules must sit below the system's, which start at 110"
assert "allow" in source and "layer2" in source, "the permit rule is missing"
PYCHECK
grep -q "^\[layer2sync\]" "$repository/src/opnsense/service/conf/actions.d/actions_wanquota.conf"
grep -q "^\[throughput\]" "$repository/src/opnsense/service/conf/actions.d/actions_wanquota.conf"
grep -q "layer2.sync()" "$repository/src/opnsense/scripts/OPNsense/WanQuota/monitor.py"
grep -q '^\[mcp\]' "$repository/src/opnsense/service/conf/actions.d/actions_wanquota.conf"
grep -q '^\[deviceflush\]' "$repository/src/opnsense/service/conf/actions.d/actions_wanquota.conf"
grep -q 'devices.py' "$repository/src/opnsense/scripts/OPNsense/WanQuota/teardown.php"
grep -q 'shaper.php' "$repository/src/opnsense/scripts/OPNsense/WanQuota/teardown.php"
# mapDataToFormUI only populates <form> elements whose id, up to the first hyphen,
# equals the key it was given. Step forms named anything else load no data at all
# and every setting renders blank, which is exactly what happened once.
python3 - "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt" <<'PYCHECK'
import re
import sys

source = open(sys.argv[1], encoding="utf-8").read()
ids = re.findall(r"'id'\s*:\s*'([^']+)'", source)
steps = [i for i in ids if i.startswith("frm_") and i != "frm_wanquota_settings"]
assert steps, "no step forms found in the settings view"
bad = [i for i in steps if i.split("-")[0] != "frm_wanquota_settings"]
assert not bad, f"step form ids will not be populated by mapDataToFormUI: {bad}"
PYCHECK
grep -q '^\[shaperflush\]' "$repository/src/opnsense/service/conf/actions.d/actions_wanquota.conf"
# Invariants established by measuring a real cap on hardware. Each of these was
# wrong once and produced a limit that appeared configured and shaped nothing.
grep -q "direction = 'out'" "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.php"
grep -q 'template reload OPNsense/IPFW' "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.php"
grep -q 'template reload OPNsense/Shaper' "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.php"
grep -q 'shaper/start.sh' "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.php"
grep -q 'function delete_pipes' "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.php"
# Turning limits off must also delete the pipes from the running kernel, not only
# from the configuration. Measured: after disabling, the rules were gone but
# `ipfw pipe list` still showed 22000 and 22500, so the release looked incomplete
# to anyone checking. There must be a delete_pipes call in the release path, which
# is the branch taken when the plan is disabled or a dry run.
python3 - "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.php" <<'PYCHECK'
import re
import sys
source = open(sys.argv[1], encoding="utf-8").read()
released = source.split("per-service limits released")
assert len(released) == 2, "the release branch is no longer identifiable"
following = released[1].split("exit(0);")[0]
assert "delete_pipes(" in following, \
    "disabling limits must delete the kernel pipes, not just the configuration"
PYCHECK
# Removing one limit while others stay enabled must also delete its kernel pipe.
# Measured after removing a Twitch cap: `ipfw pipe list` still showed 21001 at
# 3 Mbit/s with no rule pointing at it, which reads as a limit still in force.
python3 - "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.php" <<'PYCHECK'
import sys
source = open(sys.argv[1], encoding="utf-8").read()
body = source[source.index("WAN quota per-service bandwidth pipes"):]
body = body[:body.index("exit(0);")]
assert "delete_pipes(" in body, \
    "applying must delete kernel pipes the new plan no longer uses"
PYCHECK
# Upload shaping is impossible while a capture engine holds packets away from
# ipfw's inbound hook, so the plan must be able to refuse the upload half alone
# rather than reporting a cap that shapes nothing.
# The model's bandwidth is an IntegerField, so writing a fractional Mbit/s rate
# fails validation and applies nothing at all — a 480p cap (1.5 Mbit/s) created no
# pipe, no rule, and reported no error in the interface. The bandwidth written must
# come from the plan's integral field, never from the fractional rate.
if grep -qE '(bandwidth|bandwidthMetric) = .*\$entry\[.(upload_)?mbit' \
        "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.php"; then
    echo "pipe bandwidth must use the plan's integral bandwidth, not the Mbit rate" >&2
    exit 1
fi
grep -q 'function bandwidth_of' "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.php"
grep -q 'def bandwidth_fields' "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.py"
# The running rule matches a snapshot of addresses from apply time. A service cap
# whose CDN moves then holds none of the addresses in use, so the collector must
# re-apply when the shaped set changes; without this the feature works only until
# the CDN rotates.
grep -q 'shaper.sync()' "$repository/src/opnsense/scripts/OPNsense/WanQuota/monitor.py"
grep -q 'def plan_fingerprint' "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.py"
# The MCP server can change settings and limits, so it must not be reachable under
# a privilege named "read only": that would let a read-only account reconfigure the
# plugin. Reports stay readable there.
python3 - "$repository/src/opnsense/mvc/app/models/OPNsense/WanQuota/ACL/ACL.xml" <<'PYCHECK'
import sys
import xml.etree.ElementTree as ET
root = ET.parse(sys.argv[1]).getroot()
readonly = root.find("./page-services-wanquota-readonly/patterns")
patterns = [node.text for node in readonly]
assert "api/wanquota/mcp/*" not in patterns, \
    "the MCP endpoint can write; it must not sit under the read-only privilege"
assert "api/wanquota/report/*" in patterns, "reports must stay readable"
PYCHECK
test -x "$repository/src/opnsense/scripts/OPNsense/WanQuota/configure.php"
grep -q 'CONFIGURE_SCRIPT' "$repository/src/opnsense/scripts/OPNsense/WanQuota/mcp.py"
grep -q '^\[shapersync\]' "$repository/src/opnsense/service/conf/actions.d/actions_wanquota.conf"
grep -q 'co_delivery' "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.py"
grep -q 'def netmap_interception' "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.py"
grep -q 'upload_rejected' "$repository/src/opnsense/scripts/OPNsense/WanQuota/shaper.py"
# A disabled upload field must still render the configured rate. Saving reads
# disabled inputs, so blanking it would silently delete a rate the user set and
# lose it for good if the capture engine were later removed.
if grep -q 'uploadOk ? row.upload_mbit' \
        "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt"; then
    echo "the disabled upload field must keep showing the configured rate" >&2
    exit 1
fi
# The enable and dry-run switches govern service and device limits together, so there
# must be exactly one of each in the Limits tab. There were two of each, one per
# sub-tab, both writing the same model field: saving a device limit while the device
# sub-tab's switch was unticked turned shaping off, so the service limits looked
# untouched but disabled and no rules were installed.
python3 - "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt" <<'PYCHECK'
import re
import sys
source = open(sys.argv[1], encoding="utf-8").read()
for switch in ("limitEnabled", "limitDryRun"):
    found = re.findall(r'<input[^>]*id="%s"' % switch, source)
    assert len(found) == 1, f"expected exactly one {switch} control, found {len(found)}"
for gone in ("deviceLimitEnabled", "deviceLimitDryRun"):
    assert gone not in source, f"{gone} duplicates a shared switch and must not return"
PYCHECK
# The whole page's JavaScript lives in one script block, so a single syntax error in
# it takes down every tab of the plugin — and no other check here parses JS. Volt
# resolves its own tags before the browser sees the page, so they are resolved here
# first; without that the checker trips over the pre-existing
# '{{ lang._('Provider') }}' idiom, which is single quotes inside single quotes and
# only valid after Volt has run.
#
# Skipped rather than failed when node is absent: this is a syntax check, and a
# machine without node must still be able to run the suite.
if command -v node >/dev/null 2>&1; then
    python3 - "$repository" > "$repository/.view-check.js" <<'PYCHECK'
import re
import sys
from pathlib import Path
view = (Path(sys.argv[1]) / "src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt").read_text()
source = "\n".join(re.findall(r"<script[^>]*>(.*?)</script>", view, re.S))
source = re.sub(r"\{\{\s*lang\._\(\s*(['\"])(.*?)\1\s*\)\s*\}\}",
                lambda match: match.group(2), source, flags=re.S)
source = re.sub(r"\{\{.*?\}\}", "0", source, flags=re.S)
sys.stdout.write(source)
PYCHECK
    node --check "$repository/.view-check.js" || {
        echo "the view's JavaScript does not parse; every tab would be blank" >&2
        rm -f "$repository/.view-check.js"
        exit 1
    }
    rm -f "$repository/.view-check.js"
fi

# Moving a gateway into an empty gateway-group tier must not leave a leading comma.
# Exploding an empty tier yields [''], and a filter that only rejects the gateway
# name kept it, so the tier became ",MOBINIL_DHCP". Tier 1 tolerated it; the tier that
# carries the failover is the one that would have been malformed, so the defect could
# only surface at the moment the primary link went down.
python3 - "$repository/src/opnsense/scripts/OPNsense/WanQuota/enforce.php" <<'PYCHECK'
import re
import sys
source = open(sys.argv[1], encoding="utf-8").read()
rewrite = re.search(r"array_filter\(\s*array_map\('trim', explode\(',', \$original\)\),(.*?)\)\)",
                    source, re.S)
assert rewrite, "the tier rewrite must trim and explode $original through array_map"
assert "!== ''" in rewrite.group(1), \
    "the tier rewrite must drop empty members, or an empty tier gains a leading comma"
PYCHECK

# balance.php reads the plan from disk, so balance.py must write the plan BEFORE it
# asks the shim to apply. Writing afterwards made the shim act on the previous run's
# plan: it looked correct because consecutive runs usually agree, and failed exactly
# when the answer changed — the first run after a change applied nothing and reported
# "already match".
python3 - "$repository/src/opnsense/scripts/OPNsense/WanQuota/balance.py" <<'PYCHECK'
import re
import sys
source = open(sys.argv[1], encoding="utf-8").read()
body = source[source.index("def run("):]
body = body[:body.index("\ndef ")]
first_write = body.find("write_plan(document)")
first_apply = body.find("apply_now(")
assert first_write != -1 and first_apply != -1, "run() must both write the plan and apply"
assert first_write < first_apply, \
    "the plan must be written before apply_now: the shim reads it from disk, so " \
    "writing afterwards applies the previous run's plan"
PYCHECK

# Anything that reloads the filter has to nudge the resolver afterwards.
#
# A filter reload drops long-lived TCP, and a DNS-over-TLS session is exactly that.
# Unbound then backs the upstream off for up to 120 seconds and does not retry until
# that expires — so a routing change can leave every external name SERVFAIL for
# minutes while a raw connect to the same upstream on 853 still succeeds. Observed on
# a live firewall. flush_infra clears only the reachability bookkeeping, never the
# answer cache, which would turn one routing change into a lookup storm.
python3 - "$repository" <<'PYCHECK'
import re
import sys
from pathlib import Path
root = Path(sys.argv[1]) / "src/opnsense/scripts/OPNsense/WanQuota"
for name in ("balance.php", "enforce.php"):
    source = (root / name).read_text()
    assert "flush_infra" in source, f"{name} reloads routing; it must nudge the resolver"
    assert "flush_zone" not in source and "dump_cache" not in source, \
        f"{name} must clear only reachability, never the answer cache"
    # Count code, not prose: a comment explaining filter_configure() is not a call,
    # and the definition of nudgeResolver() is not a call either. Without stripping
    # both, the two errors cancelled out and the check passed by coincidence.
    code = re.sub(r"/\*.*?\*/", "", source, flags=re.S)
    code = re.sub(r"^\s*//.*$", "", code, flags=re.M)
    reloads = len(re.findall(r"\bfilter_configure\(\)", code))
    nudges = len(re.findall(r"nudgeResolver\(\)", code))
    nudges -= len(re.findall(r"function nudgeResolver\(\)", code))
    # Now a genuine one-to-one requirement: calls, not definitions, against reloads.
    assert nudges >= reloads, \
        f"{name} calls filter_configure() {reloads} time(s) but nudgeResolver() only " \
        f"{nudges} time(s); every reload has to be followed by one"
PYCHECK

# Compile the Volt template, where that is possible. A Volt syntax error is not
# caught by anything else here -- the JS check parses the script block, the API check
# greps strings -- and its failure mode is the whole page rendering blank for a
# logged-in user. Only runs where OPNsense's Phalcon loader exists, so it is a no-op
# on a development workstation.
if [ -f /usr/local/opnsense/mvc/app/config/loader.php ] && command -v php >/dev/null 2>&1; then
    php -r '
        require_once("/usr/local/opnsense/mvc/app/config/loader.php");
        $view = "'"$repository"'/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt";
        try {
            $di = new \Phalcon\Di\FactoryDefault();
            $volt = new \Phalcon\Mvc\View\Engine\Volt(new \Phalcon\Mvc\View(), $di);
            @mkdir("/tmp/wq-volt-check", 0755, true);
            $volt->getCompiler()->compileFile($view, "/tmp/wq-volt-check/general.php");
        } catch (\Throwable $error) {
            fwrite(STDERR, "volt: " . $error->getMessage() . PHP_EOL);
            exit(1);
        }' || { echo "the Volt template does not compile; the page would render blank" >&2; exit 1; }
    php -l /tmp/wq-volt-check/general.php > /dev/null || {
        echo "the compiled Volt template is not valid PHP" >&2; exit 1; }
    rm -rf /tmp/wq-volt-check
fi

# Every table is sortable, and sorting is only useful if a cell's units are read.
# These tables hold "12.34 GB", "5.2 Mbit/s", "88.9%", "3h05m" and "2026-09-01", all
# of which sort wrongly as strings -- "9 GB" above "10 GB" being the obvious one. The
# parser is the whole feature, so it is exercised rather than assumed.
if command -v node >/dev/null 2>&1; then
    python3 - "$repository" > "$repository/.cellvalue.js" <<'PYCHECK'
import re
import sys
from pathlib import Path
view = (Path(sys.argv[1]) / "src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt").read_text()
source = "\n".join(re.findall(r"<script[^>]*>(.*?)</script>", view, re.S))
source = re.sub(r"\{\{\s*lang\._\(\s*(['\"])(.*?)\1\s*\)\s*\}\}",
                lambda m: m.group(2), source, flags=re.S)
source = re.sub(r"\{\{.*?\}\}", "0", source, flags=re.S)
assert "function wqCellValue" in source, "the generic table sort must exist"
assert "MutationObserver" in source, \
    "tables are replaced wholesale by their render functions, so enhancement has to " \
    "watch for new ones rather than run once"
start = source.index("const WQ_UNITS")
sys.stdout.write(source[start:source.index("function wqSortTable")])
PYCHECK
    cat >> "$repository/.cellvalue.js" <<'JSCHECK'
const cases = [
  ['12.34 GB', 12.34e9], ['9 GB', 9e9], ['500 MB', 500e6], ['1,234 bytes', 1234],
  ['5.2 Mbit/s', 5.2e6], ['370 kbit/s', 370e3], ['88.9%', 88.9],
  ['3h05m', 11100], ['12m30s', 750], ['42', 42],
  ['\u2014', null], ['', null], ['ETISALAT', 'etisalat'],
];
let bad = 0;
for (const [text, want] of cases) {
  const got = wqCellValue({textContent: text, dataset: {}});
  const ok = (want === null ? got === null : got === want);
  if (!ok) { console.error(`cell value: ${JSON.stringify(text)} -> ${got}, expected ${want}`); bad++; }
}
const order = ['9 GB', '10 GB', '500 MB', '1.2 TB'].sort((a, b) =>
  wqCellValue({textContent: a, dataset: {}}) - wqCellValue({textContent: b, dataset: {}}));
if (order.join() !== '500 MB,9 GB,10 GB,1.2 TB') {
  console.error('byte ordering wrong: ' + order.join(' < ')); bad++;
}
if (wqCellValue({textContent: 'x', dataset: {sort: '777'}}) !== 777) {
  console.error('data-sort must override the text'); bad++;
}
process.exit(bad === 0 ? 0 : 1);
JSCHECK
    node "$repository/.cellvalue.js" || {
        echo "the table sort parser does not read units correctly" >&2
        rm -f "$repository/.cellvalue.js"; exit 1
    }
    rm -f "$repository/.cellvalue.js"
fi

# Every API path the interface calls must resolve to a controller and an action.
#
# This exists because it caught a real one: OPNsense derives the URL segment from the
# controller class name in snake_case, so DevicePolicyController is reached at
# device_policy and not at devicepolicy. Three calls in the view were spelled the
# wrong way, and the failure is a 404 at the moment the user presses Save — invisible
# to every other check here.
python3 - "$repository" <<'PYCHECK'
import re
import sys
from pathlib import Path
root = Path(sys.argv[1])
view = (root / "src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt").read_text()
api = root / "src/opnsense/mvc/app/controllers/OPNsense/WanQuota/Api"


def segment(name):
    """PascalCase to the snake_case segment OPNsense routes on."""
    return re.sub(r"(?<!^)(?=[A-Z])", "_", name).lower()


# ApiMutableModelControllerBase supplies get and set without either appearing in the
# subclass, so a controller that extends it starts with those already served.
INHERITED = {"ApiMutableModelControllerBase": {"get", "set", "reconfigure"}}

controllers = {}
for path in api.glob("*Controller.php"):
    source = path.read_text()
    actions = {segment(match) for match in
               re.findall(r"function ([A-Za-z]+)Action\s*\(", source)}
    base = re.search(r"extends\s+(\w+)", source)
    actions |= INHERITED.get(base.group(1) if base else "", set())
    controllers[segment(path.stem[:-len("Controller")])] = actions

# A path finished by concatenation ('…/intelligence_' + period) cannot be resolved
# statically, so the controller is still checked and the action is left alone.
# Both spellings reach the same action — the router camel-cases the URL segment — so
# addHostname and add_hostname are equivalent and each is normalised before comparing.
for match in re.finditer(r"/api/wanquota/([A-Za-z_]+)/([A-Za-z_]+)(['\"]\s*\+)?", view):
    controller, action, dynamic = match.groups()
    controller, action = segment(controller), segment(action)
    assert controller in controllers, \
        f"the view calls /api/wanquota/{controller}/, which no controller serves " \
        f"(known: {sorted(controllers)})"
    if dynamic:
        continue
    assert action in controllers[controller], \
        f"the view calls {controller}/{action}, which that controller has no action for " \
        f"(known: {sorted(controllers[controller])})"
PYCHECK

# The endpoints must treat the switches as optional, so a caller that omits them
# cannot silently disable shaping.
grep -q 'private function applyState' \
    "$repository/src/opnsense/mvc/app/controllers/OPNsense/WanQuota/Api/LimitsController.php"
python3 - "$repository/src/opnsense/mvc/app/controllers/OPNsense/WanQuota/Api/LimitsController.php" <<'PYCHECK'
import sys
source = open(sys.argv[1], encoding="utf-8").read()
assert "shaper_enabled = $this->request->getPost('enabled')" not in source, \
    "absent must not read as off: use applyState"
PYCHECK
# Every setting that can be written must be visible somewhere in the interface, and
# every visible setting must be writable. A setting reachable by the API but absent
# from the wizard is one a user cannot see or correct.
python3 - "$repository" <<'PYCHECK'
import re
import sys
from pathlib import Path
root = Path(sys.argv[1])
forms = root / "src/opnsense/mvc/app/controllers/OPNsense/WanQuota/forms"
visible = set()
for path in forms.glob("wizard_*.xml"):
    visible |= set(re.findall(r"wanquota\.general\.([a-z0-9_]+)", path.read_text()))
source = (root / "src/opnsense/scripts/OPNsense/WanQuota/configure.php").read_text()
block = source[source.index("const WRITABLE = ["):source.index("];")]
writable = set(re.findall(r"'([a-z0-9_]+)'", block))
for index in range(1, 5):
    for suffix in ("enabled", "name", "interface", "quota_gb", "cycle_day",
                   "warning_percent", "cycle_cost", "baseline_gb", "baseline_cycle",
                   "topup_gb", "topup_cycle"):
        writable.add(f"provider{index}_{suffix}")
model = (root / "src/opnsense/mvc/app/models/OPNsense/WanQuota/WanQuota.xml").read_text()
general = model[model.index("<general>"):model.index("</general>")]
fields = set(re.findall(r"<([a-z0-9_]+) type=", general))
# Four settings are owned by the Limits tab, which has its own controls for them.
# They used to appear in the wizard as well, so the dry-run switch existed twice and
# the two copies could disagree; the correspondence check has to know that rather than
# forcing them back into the wizard.
# Four settings are owned by the Limits tab, two more by its Quota & access sub-tab,
# and four by the Intelligence tab's balance panel. Each has its own control there;
# repeating them in the wizard is how a dry-run switch came to exist twice with two
# copies that could disagree.
elsewhere = {"shaper_enabled", "shaper_dry_run", "service_limits_json", "device_limits_json",
             "device_blocks_json", "service_blocks_json", "device_policies_json",
             "balance_enabled", "balance_dry_run", "balance_group", "balance_max_weight",
             "balance_mode"}
view = (root / "src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt").read_text()
assert "id=\"limitEnabled\"" in view and "id=\"limitDryRun\"" in view, \
    "the Limits tab must still own the enable and dry-run controls"
assert "id=\"accessTable\"" in view and "id=\"saveAccess\"" in view, \
    "the Quota & access sub-tab must own the per-device quota and block controls"
assert "id=\"balanceEnabled\"" in view and "id=\"balanceDryRun\"" in view, \
    "the Intelligence tab must own the renewal-aware balance switches"
for field in elsewhere:
    assert f"wanquota.general.{field}" not in view or field in ("shaper_enabled",), \
        f"{field} is owned by the Limits tab and must not be a wizard field too"
missing = (writable - visible) - elsewhere
assert not missing, f"writable but invisible: {sorted(missing)}"
unseen = (fields - visible) - elsewhere
assert not unseen, f"in the model but nowhere in the interface: {sorted(unseen)}"
PYCHECK
# A cap target the planner would refuse must not be offered as though it worked, and a
# candidate that cannot be limited must not lead the discovery list. Both were true on a
# live network: cloudflare.net was offered as a session cap target, and a domain whose
# every address is shared topped the discovery list with a bare "no".
grep -q 'def cap_hint' "$repository/src/opnsense/scripts/OPNsense/WanQuota/sessions.py"
grep -q 'blocked_reason' "$repository/src/opnsense/scripts/OPNsense/WanQuota/discovery.py"
python3 - "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt" <<'PYCHECK'
import sys
source = open(sys.argv[1], encoding="utf-8").read()
assert "row.cap_hint" in source, "the session row must use the backend's cap hint"
assert "hint.allowed" in source, "a refused target must render differently"
assert "row.cappable" in source and "blocked" in source, \
    "the discovery panel must separate what can be limited from what cannot"
assert "row.remote_registrable" not in source or "hint" in source, \
    "the raw registrable domain must not be offered without its hint"
PYCHECK
# On the Limits tab the services come before the discovery proposals. Someone opening
# it is almost always there to limit a service they already know, and putting proposals
# first pushed Netflix below the fold.
python3 - "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt" <<'PYCHECK'
import sys
source = open(sys.argv[1], encoding="utf-8").read()
cards = source.index('id="limitCards"')
found = source.index('id="discoveredServices"')
assert cards < found, "the service cards must come before the discovered services panel"
PYCHECK
# Drill-downs are one pattern, not four. Every pane that has one must hold an overview
# and a detail container, the old per-drill containers must be gone, and the mechanism
# must record the drill in the address bar and react to the browser's back button —
# otherwise back leaves the plugin entirely, which is worse than not recording it.
python3 - "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt" <<'PYCHECK'
import re
import sys
source = open(sys.argv[1], encoding="utf-8").read()
for pane in ("sessionOverview", "consumersOverview", "appsOverview", "intelligenceOverview"):
    assert f'id="{pane}"' in source, f"{pane} is missing: the pane cannot be swapped out"
for pane in ("sessionDetail", "consumersDetail", "appsDetail", "intelligenceDetail"):
    assert f'id="{pane}"' in source, f"{pane} is missing: the drill has nowhere to render"
for gone in ("providerDrill", "appDrill", "categoryDrill"):
    assert f'id="{gone}"' not in source, \
        f"{gone} is a per-drill container; the shared detail view replaces it"
    # A leftover reference to a removed container is a null dereference at runtime,
    # not a missing feature: two scrollIntoView calls survived the conversion.
    assert f"getElementById('{gone}')" not in source, \
        f"{gone} no longer exists; getElementById on it returns null"
for needed in ("function openDrill", "function closeDrill", "function drillFromHash",
               "popstate hashchange", "wq-drill-back"):
    assert needed in source, f"the shared drill mechanism is missing {needed}"
PYCHECK
# Both tables on the live sessions page must filter to a device when its name is
# clicked, not navigate to the historical report. Only the sessions table was changed
# the first time, and the device summary table above it — the one a reader clicks first
# — still left the page.
python3 - "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt" <<'PYCHECK'
import sys
source = open(sys.argv[1], encoding="utf-8").read()
for name in ("deviceTable", "sessionTable"):
    start = source.index(f"function {name}(")
    depth, index = 0, source.index("{", start)
    while True:
        if source[index] == "{":
            depth += 1
        elif source[index] == "}":
            depth -= 1
            if depth == 0:
                break
        index += 1
    body = source[start:index]
    assert "wq-session-device" in body, \
        f"{name} must filter to the device rather than leaving the sessions page"
PYCHECK
# An HTML entity must not be passed through esc(), which renders it as literal text.
# The port column showed "55972 &rarr; 443" until the arrow was moved outside esc().
python3 - "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt" <<'PYCHECK'
import re
import sys
source = open(sys.argv[1], encoding="utf-8").read()
entity = re.compile(r"&[a-zA-Z]+;|&#\d+;")
bad = []
start = 0
while True:
    at = source.find("esc(", start)
    if at < 0:
        break
    # Match parentheses so a nested call does not end the argument early, which is what
    # let the escaped arrow through the first version of this check.
    depth, index = 0, at + 3
    while index < len(source):
        if source[index] == "(":
            depth += 1
        elif source[index] == ")":
            depth -= 1
            if depth == 0:
                break
        index += 1
    argument = source[at + 4:index]
    if entity.search(argument):
        bad.append(argument.strip()[:70])
    start = at + 4
assert not bad, f"HTML entities inside esc() render as text: {bad}"
PYCHECK
# A session row must carry the flow key the backend produces. Rebuilding it in the
# interface from separate fields would drift from the key sessions.py uses to
# deduplicate NAT twins, and per-session rates would then be attributed to the wrong
# flow or silently lost.
grep -q '"key": "|".join' "$repository/src/opnsense/scripts/OPNsense/WanQuota/sessions.py"
grep -q 'before\[row.key\]' "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt"
# Capping offers the registrable domain, never the per-session hostname: one appliance
# for one session is useless as a cap target. The interface reads it from the backend's
# cap hint, which also carries whether it may be capped at all.
grep -q 'remote_registrable' "$repository/src/opnsense/scripts/OPNsense/WanQuota/sessions.py"
grep -q 'row.cap_hint' "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt"
python3 - "$repository/src/opnsense/scripts/OPNsense/WanQuota/sessions.py" <<'PYCHECK'
import sys
source = open(sys.argv[1], encoding="utf-8").read()
start = source.index("def cap_hint(")
body = source[start:source.index("\ndef ", start + 10)]
assert "shaper.registrable" in body, "the hint must resolve to the registrable domain"
PYCHECK
# No two top-level functions in the view may share a name. JavaScript keeps the last
# declaration silently, so a duplicate does not fail to load — it replaces the other
# one. A second rate() defined for the live sessions table overwrote the one formatting
# per-WAN throughput, and because it returns null when called with one argument, the
# live cards rendered with empty numbers while every layer beneath them was correct.
python3 - "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt" <<'PYCHECK'
import collections
import re
import sys
source = open(sys.argv[1], encoding="utf-8").read()
names = re.findall(r"^function ([A-Za-z_$][\w$]*)\s*\(", source, re.M)
duplicated = [name for name, n in collections.Counter(names).items() if n > 1]
assert not duplicated, f"these view functions are declared more than once: {duplicated}"
PYCHECK
# A provider's fields are shown only when that provider is on: two of the four slots
# are normally off, so most of the settings page was configuration for WANs that do not
# exist. Nothing is removed, so a disabled slot keeps its stored values.
grep -q "function applyFieldVisibility" \
    "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt"
# Every dependent must be a real model field, or a typo silently hides nothing; and no
# dependent may itself be a control, because the single visibility pass would then be
# able to leave a row wrongly shown.
python3 - "$repository" <<'PYCHECK'
import re
import sys
from pathlib import Path
root = Path(sys.argv[1])
view = (root / "src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt").read_text()
block = view[view.index("const FIELD_DEPENDENCIES = {"):view.index("const PROVIDER_FIELDS")]
anyof = view[view.index("const FIELD_ANY_OF = {"):view.index("function settingRow")]
controls = set(re.findall(r"^\s{4}([a-z0-9_]+):", block, re.M))
dependents = set(re.findall(r"'([a-z0-9_]+)'", block))
# An any-of entry names the dependent as its key and its controls as values.
dependents |= set(re.findall(r"^\s{4}([a-z0-9_]+):", anyof, re.M))
controls |= set(re.findall(r"'([a-z0-9_]+)'", anyof))
model = (root / "src/opnsense/mvc/app/models/OPNsense/WanQuota/WanQuota.xml").read_text()
general = model[model.index("<general>"):model.index("</general>")]
fields = set(re.findall(r"<([a-z0-9_]+) type=", general))
unknown = (controls | dependents) - fields
assert not unknown, f"not model fields: {sorted(unknown)}"
nested = controls & dependents
assert not nested, f"a dependent that is also a control needs a settling loop: {sorted(nested)}"
PYCHECK
# The guardrail must not report "dry run" for a state that is not dry run.
grep -q "function guardrailState" \
    "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt"
if grep -q "policy.dry_run?'(dry-run)'" \
        "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt"; then
    echo "enforcement being off is not dry run; report the state" >&2
    exit 1
fi
# Opening the Limits tab must always reload it. Refreshing only when nothing had
# loaded yet left the shared enable and dry-run switches showing whatever they showed
# on the first visit, so a change made in Settings left Limits contradicting the
# configuration — and "am I live or in dry run?" must not be ambiguous.
python3 - "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt" <<'PYCHECK'
import sys
source = open(sys.argv[1], encoding="utf-8").read()
assert 'if (!limitData) refreshLimits()' not in source, \
    "the Limits tab must reload every time it is opened, not only the first time"
assert "function renderLimitState" in source, \
    "the effective limit state must be stated from the configuration, not the checkboxes"
PYCHECK
# Limits and Settings write the same fields, so a change on one page must refresh
# the other. Enabling limits and clearing dry-run from the Limits page once left
# Settings still showing them off, which reads as the save having been lost.
grep -q 'function loadSettings' "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt"
grep -q 'shown.bs.tab., loadSettings' "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt"
python3 - "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt" <<'PYCHECK'
import sys
source = open(sys.argv[1], encoding="utf-8").read()
def handler_after(marker):
    """The callback body only: stop at the next top-level function definition."""
    start = source.index(marker)
    rest = source[start:]
    end = rest.find("\nfunction ")
    return rest[:end if end > 0 else 2000]

for endpoint in ("/api/wanquota/limits/set'", "/api/wanquota/limits/setDevices'"):
    assert "loadSettings()" in handler_after(endpoint), \
        f"saving via {endpoint} must refresh the settings form"
# Anchored on the wizard's save, not on the endpoint: the quota card posts to the
# same endpoint with three provider fields the limits views do not render, and
# matching that one first would test the wrong handler.
assert "refreshLimitViews()" in handler_after("saveFormToEndpoint('/api/wanquota/settings/set'"), \
    "saving the settings form must refresh the limits views"
PYCHECK
grep -q '^\[shaperverify\]' "$repository/src/opnsense/service/conf/actions.d/actions_wanquota.conf"
grep -q '^\[shapercapability\]' "$repository/src/opnsense/service/conf/actions.d/actions_wanquota.conf"
grep -q 'WanQuota/setup.php' "$repository/+POST_INSTALL.post"
grep -q 'WanQuota/teardown.php' "$repository/+PRE_DEINSTALL.post"
grep -q 'general/index#consumers' "$repository/src/opnsense/www/js/widgets/WanConsumers.js"
grep -q 'general/index' "$repository/src/opnsense/www/js/widgets/WanQuota.js"
grep -q 'general/index#consumers' "$repository/src/opnsense/www/js/widgets/WanDomains.js"
grep -q '<wandomains>' "$repository/src/opnsense/www/js/widgets/Metadata/WanQuota.xml"

# The PHP side was only ever linted. Run the framework-free transport tests when
# a php binary is available: CI has one and so does the firewall, so this is
# covered in both places, and skipped cleanly where php is absent.
if command -v php >/dev/null 2>&1; then
    php "$repository/tests/php/McpGatewayTest.php"
fi

# The report view carries most of the UI logic but is not covered by the unit
# tests, and a syntax error there breaks the page silently. Parse the inline
# script blocks when a JS engine is available; skip cleanly when it is not, so
# this stays runnable on the firewall.
if command -v node >/dev/null 2>&1; then
    for widget in "$repository"/src/opnsense/www/js/widgets/*.js; do
        node --check "$widget"
    done
    scratch=$(mktemp -d)
    extracted="$scratch/view.js"
    python3 - "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt" "$extracted" <<'PY'
import re
import sys
from pathlib import Path

source = Path(sys.argv[1]).read_text(encoding="utf-8")
blocks = re.findall(r"<script[^>]*>(.*?)</script>", source, re.S)
script = "\n".join(blocks)
# Substitute what Volt actually renders, not a placeholder. Many of these tags sit
# inside single-quoted JavaScript strings that also carry double-quoted HTML
# attributes, so a rendered apostrophe would terminate the string early. Expanding
# lang._('...') to its literal text means the check fails on exactly that mistake
# instead of hiding it behind a safe stand-in token.
script = re.sub(r"\{\{\s*lang\._\((['\"])(.*?)\1\)\s*\}\}", lambda m: m.group(2), script, flags=re.S)
# Any remaining tag (cache_safe and friends) is not text; a bare token is fine.
script = re.sub(r"\{\{.*?\}\}", "x", script, flags=re.S)
Path(sys.argv[2]).write_text(script, encoding="utf-8")
PY
    node --check "$extracted"
    rm -rf "$scratch"
fi

# The baseline stands for days vnStat never recorded, so it must not reach the
# rate. Dividing it by the measured days charged five days with a fortnight of
# traffic and projected a 35%-used provider past its quota, which is the exact
# comparison the projection alert fires on.
grep -q 'rate = (rx + tx) / measured_days' "$repository/src/opnsense/scripts/OPNsense/WanQuota/report.py"
if grep -q 'rate = used / measured_days' "$repository/src/opnsense/scripts/OPNsense/WanQuota/report.py"; then
    echo "the projection rate is back to dividing baseline-inclusive used by measured days" >&2
    exit 1
fi
# Only enabled slots are listed, so a provider's position is not its slot number.
# Anything writing a provider's settings back needs the slot to address the right one.
grep -q '"slot": index' "$repository/src/opnsense/scripts/OPNsense/WanQuota/report.py"

python3 - "$repository/src/opnsense/mvc/app/views/OPNsense/WanQuota/general.volt" <<'PYCHECK'
import sys

view = open(sys.argv[1], encoding="utf-8").read()

def body_of(name):
    """One function's body: from its definition to the next top-level one."""
    rest = view[view.index("function " + name):]
    end = rest.find("\nfunction ")
    return rest[:end if end > 0 else len(rest)]

# The card asks for the two figures an ISP portal shows and derives the baseline
# itself. Asking for a baseline directly is the thing this replaced: nobody reads
# one off a portal, and getting it wrong misstates the whole cycle.
assert 'class="wq-kebab"' in view, "the quota card offers no way to adjust the allowance"
assert "allowance + topupGb(p) - left - measuredThisCycle(p)" in view, "the baseline is no longer derived from allowance, top-up and remaining"
assert "_topup_cycle'] = totalGb > 0 ? p.start" in view, "a saved top-up is not stamped with the cycle it belongs to"
# A baseline only applies to the cycle it was taken from; report.py compares it
# against the cycle start, so an unstamped baseline is silently ignored.
assert "_baseline_cycle'] = p.start" in view, "the saved baseline is not stamped with the cycle it belongs to"
# Saving must re-read rather than patch the card: the rate, the projection and
# the health wording are all recomputed from the new baseline.
assert "refreshReports();" in body_of("saveQuota"), "saving the quota does not refresh the report"

# One WAN needs no total; it would restate the only card. Several do, and the
# cycles need not align, so the total leads with what is left rather than a
# percentage of a period none of them share.
assert "if (providers.length < 2) return '';" in view, "the total card is not conditional on having several providers"
assert "grid-column:1/-1" in view, "the total card does not span the card grid"
total = body_of("quotaTotalCard")
assert "total('remaining')" in total, "the total card does not total what is left"
assert "new Set(providers.map(p => p.start)).size === 1" in total, "the total card does not check whether the cycles align"
PYCHECK
