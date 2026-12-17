"""Accept a batch only if the same physical device is idle before and after it."""
import csv
import os
import subprocess
import tempfile
import time
from pathlib import Path

import guard
from grid import MODES, grid

BATCHES = [(phase, mode) for phase in ("scale", "layout", "repeat") for mode in MODES]


def run_batch(phase, mode, card, folder):
    key = f"{phase}_{mode}"
    inputs = grid(mode, phase)
    text = "".join(" ".join(map(str, p)) + "\n" for p in inputs)
    target = folder / (key + ".csv")
    parent = Path.cwd()
    try:
        os.chdir(folder)
        guard.check(key, card)
        with target.open("x") as f:
            subprocess.run([str(parent / "access"), mode, phase], input=text,
                           text=True, stdout=f, check=True, timeout=180)
        guard.check(key + "_done", card)
    finally:
        os.chdir(parent)
    with target.open(newline="") as f:
        rows = list(csv.DictReader(f))
    if [r["name"] for r in rows] != [p.name for p in inputs]:
        raise ValueError(f"Incomplete batch {key}")
    with Path("occupancy.jsonl").open("ab") as log:
        log.write((folder / "occupancy.jsonl").read_bytes())
    target.rename(parent / target.name)
    print(key, "validated", len(rows), "points", flush=True)


def collect():
    card = int(os.environ["CARD"])
    # An optional cumulative wait applies only to occupancy changes.
    budget = max(0, int(os.getenv("ACCESS_WAIT_S", "0")))
    for phase, mode in BATCHES:
        while True:
            folder = Path(tempfile.mkdtemp(prefix=f"check-{phase}-{mode}-",dir=".")).resolve()
            try:
                run_batch(phase, mode, card, folder)
                break
            except SystemExit as exc:
                # An unqualified batch stays isolated with the actual failed samples.
                print("excluded", phase, mode, str(exc), flush=True)
                if budget <= 0:
                    raise
                pause = min(25, budget)
                time.sleep(pause)
                budget -= pause


if __name__ == "__main__":
    collect()
