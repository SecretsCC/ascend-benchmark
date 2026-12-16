"""Run the same 48-expert MXFP8 implementation as the reference projection suite."""
import csv
import json
import os
import subprocess
import sys
import tempfile
from pathlib import Path

import guard

CENTERS = (16, 32, 64, 128)
OPS = {"gate_up_packed": (5120, 4608), "down": (2304, 5120)}
PASSES = ("ascending", "descending")
STACK = {"torch": "2.12.0+cpu", "torch_npu": "2.12.0.post2", "seed": 9501216}


def plan(center, sweep):
    sign = 1 if sweep == "ascending" else -1
    cases = []
    for op, (k, n) in OPS.items():
        for delta in (-sign, 0, sign):
            rows = center + delta
            params = dict(op=op, K=k, N=n, experts_local=48, total_rows=48 * rows,
                          rows_by_expert=[rows] * 48, weight_path="mxfp8_e5m2", out="bf16")
            cases.append(dict(group="F2", id=f"{op}_{rows}", params=params))
    return dict(**STACK, cases=cases)


def schedule():
    for sweep in PASSES:
        for center in (CENTERS if sweep == PASSES[0] else reversed(CENTERS)):
            yield sweep, center


def collect():
    kernel = Path("compute.py").absolute()
    with open("tail.csv", "x", newline="") as out:
        writer = None
        for sweep, center in schedule():
            guard.check(f"{sweep}_{center}", int(os.environ["CARD"]))
            spec = plan(center, sweep)
            # The unmodified F2 driver takes exactly six cases in each process.
            with tempfile.TemporaryDirectory(dir=".") as staging:
                path = Path(staging)
                (path / "pilot.json").write_text(json.dumps(spec))
                subprocess.run([sys.executable, "-B", str(kernel), "F2"], cwd=path,
                               check=True, timeout=150)
                with (path / "F2.csv").open(newline="") as f:
                    batch = list(csv.DictReader(f))
                assert [r["id"] for r in batch] == [c["id"] for c in spec["cases"]]
                if writer is None:
                    writer = csv.DictWriter(out, fieldnames=["sweep", "center", *batch[0]],
                                            lineterminator="\n")
                    writer.writeheader()
                for r in batch:
                    writer.writerow(dict(sweep=sweep, center=center, **r))
                out.flush()
                print(sweep, center, "checked", len(batch), flush=True)


if __name__ == "__main__":
    collect()
