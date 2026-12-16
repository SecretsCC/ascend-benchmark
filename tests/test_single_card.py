"""The single-device guards must fail closed, including when run by an EXIT trap."""
import json
import shlex
import shutil
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

import bench


class SingleCardTests(unittest.TestCase):
    def test_failed_final_check_exits_nonzero(self):
        # Run the real bash guard against a local mock. No driver calls or hardware needed.
        source = (bench.ROOT / "framework/single_card/checked_run.sh").read_text()
        snippet = source[source.index("check_idle()"):source.index("grep -E")]
        snippet = snippet.replace("python3 -B", shlex.quote(sys.executable) + " -B")
        for fail, code in [("", 0), ("initial", 12), ("after", 4)]:
            with self.subTest(fail=fail), tempfile.TemporaryDirectory() as tmp:
                script = Path(tmp) / "guard.py"
                script.write_text("import sys\nsys.exit(12 if sys.argv[1] == " + repr(fail) + " else 0)\n")
                result = subprocess.run(["bash", "-c", "set -eo pipefail\nCARD=0\n" + snippet],
                                        capture_output=True, text=True, cwd=tmp)
                self.assertEqual(result.returncode, code, result.stderr)
                self.assertEqual("after idle" in result.stdout, fail == "")

    def test_occupied_snapshot_stops_replay(self):
        with tempfile.TemporaryDirectory() as tmp:
            work = Path(tmp)
            bench.reproduce("moe_tail", work)
            path = work / "occupancy.jsonl"
            samples = [json.loads(x) for x in path.read_text().splitlines()]
            samples[-1]["idle"] = []
            path.write_text("".join(json.dumps(x) + "\n" for x in samples))
            # Simulate a new local run with no transfer manifest.
            (work / "raw.sha256").rename(work / "transfer.sha256")
            result = subprocess.run([sys.executable, "-B", "analyze.py"], cwd=work, capture_output=True)
            self.assertNotEqual(result.returncode, 0)
            self.assertIn(b"after", result.stderr)

    def test_sustained_requires_all_later_points_and_wide_tail_rejects_plateau(self):
        with tempfile.TemporaryDirectory() as tmp:
            work = Path(tmp)
            bench.stage("gm_bandwidth", work)
            subprocess.run([sys.executable, "-B", "-c", """
from analyze import crossings, ramp
p = [dict(mode="copy", payload_MiB=d, GBps=g, mad_pct=0.1)
     for d,g in zip([2,4,6,8,10,12],[91,80,94,95,99,100])]
assert crossings(p,90) == (2,4,6)
assert crossings(p,98) == (10,"","")
assert ramp(p)["confirmed"] == 1
p[2]["GBps"] = 70
r = ramp(p)
assert not r["confirmed"] and r["first_D95_MiB"] == r["sustained_D95_MiB"] == ""
"""], cwd=work, check=True)

    def test_confirmation_changes_grid_but_keeps_kernel_and_event_code(self):
        with tempfile.TemporaryDirectory() as tmp:
            work = Path(tmp)
            bench.stage("gm_bandwidth", work)
            cmd = [sys.executable, "-B", "confirmation.py"]
            path = Path(subprocess.check_output(cmd, cwd=work, text=True).strip())
            a, b = [(folder / "stream.asc").read_text() for folder in (work, path)]
            self.assertEqual(a[a.index("// Keep"):a.index("int main(")],
                             b[b.index("// Keep"):b.index("int main(")])
            self.assertEqual(a[a.index("OK(aclInit"):], b[b.index("OK(aclInit"):])
            self.assertIn("2048 * MiB", b)
            self.assertIn("894,896,898", b)

    def test_gmm_rejects_missing_or_mislabelled_expert_rows(self):
        with tempfile.TemporaryDirectory() as tmp:
            work = Path(tmp)
            bench.stage("moe_tail", work)
            shutil.copy2(bench.DATA / "moe_tail/raw/tail.csv", work)
            subprocess.run([sys.executable, "-B", "-c", """
from analyze import analyze, read
rows = read("tail.csv")
for bad in [rows[:-1], [dict(rows[0], m=0)] + rows[1:],
            [dict(rows[0], max_abs=1)] + rows[1:]]:
    try:
        analyze(bad)
    except AssertionError:
        continue
    raise ValueError("Accepted an invalid run")
"""], cwd=work, check=True)
