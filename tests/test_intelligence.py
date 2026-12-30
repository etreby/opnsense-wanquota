import datetime as dt
import importlib.util
from pathlib import Path
import sys
import tempfile
import unittest
from unittest import mock

SOURCE_DIR = Path(__file__).parents[1] / "src/opnsense/scripts/OPNsense/WanQuota"
sys.path.insert(0, str(SOURCE_DIR))
SPEC = importlib.util.spec_from_file_location("wanquota_intelligence", SOURCE_DIR / "intelligence.py")
INTELLIGENCE = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(INTELLIGENCE)


class IntelligenceTests(unittest.TestCase):
    def test_longest_domain_suffix_category(self):
        categories = {"Video": ("youtube.com",), "Other service": ("example.net",)}
        # The builtin taxonomy was renamed to app-oriented labels: what the
        # traffic is for, rather than which service operates it.
        self.assertEqual(INTELLIGENCE.suffix_category("r1.googlevideo.com", INTELLIGENCE.BUILTIN_CATEGORIES), "Media Streaming")
        self.assertEqual(INTELLIGENCE.suffix_category("cdn.example.net", categories), "Other service")

    def test_device_group_accepts_host_and_cidr(self):
        groups = [{"name": "Infrastructure", "members": ["192.0.2.1", "198.51.100.0/24"]}]
        self.assertEqual(INTELLIGENCE.group_for("198.51.100.20", groups), "Infrastructure")
        self.assertEqual(INTELLIGENCE.group_for("203.0.113.5", groups), "Ungrouped")

    def test_policy_applies_nothing_by_default(self):
        item = {"percent": 95, "remaining": 5e9}
        cfg = {"reserve_gb": 1, "enforcement": False, "dry_run": True, "policy": "observe"}
        decision = INTELLIGENCE.policy_decision(item, cfg)
        self.assertEqual(decision["recommended"], "failover")
        self.assertEqual(decision["applied"], "none")
        self.assertFalse(decision["enforcing"])

    def test_each_reason_for_not_enforcing_is_named_separately(self):
        """One word for three situations is how "enforcement off" came to read as
        "dry run", which a user then read as their live setting having been reverted."""
        item = {"percent": 95, "remaining": 5e9}
        cases = {
            "off": {"enforcement": False, "dry_run": False, "policy": "failover"},
            "dry_run": {"enforcement": True, "dry_run": True, "policy": "failover"},
            "observe_only": {"enforcement": True, "dry_run": False, "policy": "observe"},
            "live": {"enforcement": True, "dry_run": False, "policy": "failover"},
        }
        for expected, extra in cases.items():
            cfg = {"reserve_gb": 1, **extra}
            decision = INTELLIGENCE.policy_decision(item, cfg)
            self.assertEqual(decision["state"], expected, extra)
            self.assertEqual(decision["enforcing"], expected == "live", extra)

    def test_dry_run_now_means_the_dry_run_setting_only(self):
        item = {"percent": 95, "remaining": 5e9}
        off = INTELLIGENCE.policy_decision(
            item, {"reserve_gb": 1, "enforcement": False, "dry_run": False, "policy": "cutoff"})
        self.assertFalse(off["dry_run"], "enforcement being off is not dry run")
        self.assertEqual(off["state"], "off")

    def test_override_expires_and_can_reduce_action(self):
        item = {"percent": 95, "remaining": 5e9}
        cfg = {"reserve_gb": 1, "enforcement": True, "dry_run": False, "policy": "cutoff"}
        decision = INTELLIGENCE.policy_decision(item, cfg, {"mode": "observe", "expires": 9999999999})
        self.assertEqual(decision["applied"], "observe")

    def test_the_reserve_outranks_an_override(self):
        """An override lasts up to a week; it must not switch off the spending limit."""
        item = {"percent": 100, "remaining": 0}
        cfg = {"reserve_gb": 1, "enforcement": True, "dry_run": False, "policy": "cutoff"}
        for mode in ("observe", "deprioritize", "failover"):
            decision = INTELLIGENCE.policy_decision(item, cfg, {"mode": mode, "expires": 9999999999})
            self.assertEqual(decision["applied"], "cutoff", mode)

    LIVE = {"reserve_gb": 10, "enforcement": True, "dry_run": False, "policy": "cutoff"}

    def pace_item(self, **changes):
        return {"percent": 90.1, "remaining": 99e9, "days_left": 2, "completed_days": 28,
                "completed_daily_average": 30e9, "projection_basis": "measured", **changes}

    def applied(self, item, cfg=None, override=None):
        return INTELLIGENCE.policy_decision(item, cfg or self.LIVE, override)["applied"]

    def test_a_link_on_pace_to_renewal_is_not_stood_down(self):
        """90% of a large allowance can be more than the last days could spend."""
        self.assertEqual(self.applied(self.pace_item()), "observe")

    def test_a_link_that_would_run_out_is_still_stood_down(self):
        self.assertEqual(self.applied(self.pace_item(days_left=12)), "failover")
        self.assertEqual(self.applied(self.pace_item(days_left=12, percent=76, remaining=200e9)), "deprioritize")

    def test_pace_never_relaxes_the_reserve_or_the_cutoff_threshold(self):
        low = self.pace_item(percent=99, remaining=9e9, completed_daily_average=1e6)
        self.assertEqual(self.applied(low), "cutoff")
        capped = self.pace_item(percent=96, remaining=40e9, completed_daily_average=1e6)
        self.assertEqual(self.applied(capped, {**self.LIVE, "thresholds": [50, 75, 90, 95]}), "cutoff")

    def test_little_or_partial_history_leaves_the_percentages_in_charge(self):
        for change in ({"completed_days": 2}, {"completed_daily_average": 0}, {"projection_basis": "partial"}):
            self.assertEqual(self.applied(self.pace_item(**change)), "failover", change)

    def test_a_standby_link_that_starts_carrying_is_judged_by_the_last_day(self):
        item = self.pace_item(percent=91, remaining=36e9, days_left=5, completed_daily_average=1e9)
        self.assertEqual(self.applied(item), "observe")
        self.assertEqual(self.applied({**item, "recent_daily": 20e9}), "failover")

    def test_coming_back_needs_a_margin(self):
        """Just enough keeps a link in service but does not bring one back."""
        item = self.pace_item(remaining=10e9 + 62e9)
        self.assertEqual(self.applied(item), "observe")
        self.assertEqual(self.applied({**item, "stood_down": True}), "failover")
        self.assertEqual(self.applied({**item, "stood_down": True, "remaining": 80e9}), "observe")

    def test_midnight_alone_does_not_bring_a_link_back(self):
        """The day count drops at midnight; the time left does not."""
        item = self.pace_item(remaining=105e9, completed_daily_average=20e9, stood_down=True)
        before = self.applied({**item, "days_left": 5, "days_to_renewal": 4.003})
        after = self.applied({**item, "days_left": 4, "days_to_renewal": 3.997})
        self.assertEqual((before, after), (before, before))

    def test_an_ignored_override_is_reported(self):
        override = {"mode": "observe", "expires": 9999999999}
        low = INTELLIGENCE.policy_decision(self.pace_item(remaining=5e9), self.LIVE, override)
        self.assertTrue(low["override_ignored"])
        self.assertFalse(INTELLIGENCE.policy_decision(self.pace_item(), self.LIVE, override)["override_ignored"])

    def test_add_pace_reads_the_last_day_and_the_state(self):
        now = dt.datetime(2026, 5, 20, 12, 0); ts = int(now.timestamp())
        with tempfile.TemporaryDirectory() as folder, \
                mock.patch.object(INTELLIGENCE, "STATE_DIR", folder), \
                mock.patch.object(INTELLIGENCE, "DB_PATH", str(Path(folder) / "t.sqlite")):
            with INTELLIGENCE.database() as db:
                for age, total in ((90000, 100e9), (86400, 110e9), (3600, 125e9)):
                    db.execute("INSERT INTO provider_samples(ts,provider,rx,tx) VALUES(?,?,?,?)", (ts - age, "A", total, 0))
                db.execute("INSERT INTO policy_state VALUES('A','failover',?,'')", (ts,)); db.commit()
            items = [{"name": n, "end": "2026-05-22", "rx": 130e9, "tx": 0} for n in "AB"]
            INTELLIGENCE.add_pace(items, now)
        self.assertEqual((items[0]["recent_daily"], items[0]["stood_down"]), (20e9, True))
        self.assertEqual((items[1]["recent_daily"], items[1]["stood_down"]), (0, False))
        self.assertAlmostEqual(items[0]["days_to_renewal"], 1.5)

    def test_custom_guardrail_thresholds_drive_recommendation(self):
        item = {"percent": 72, "remaining": 20e9}
        cfg = {"reserve_gb": 1, "enforcement": False, "dry_run": True, "policy": "cutoff", "thresholds": [40, 60, 80, 95]}
        decision = INTELLIGENCE.policy_decision(item, cfg)
        self.assertEqual(decision["recommended"], "deprioritize")
        self.assertEqual(decision["thresholds"], [40, 60, 80, 95])


if __name__ == "__main__":
    unittest.main()
