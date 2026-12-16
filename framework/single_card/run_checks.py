"""Standard-library checks for the single-card projection and bandwidth sweeps."""
import csv
import hashlib
import json
import math
import statistics
from pathlib import Path

from guard import free


def read(name):
    with open(name, newline="", encoding="utf-8") as f:
        return list(csv.DictReader(f))


def save(name, rows):
    with open(name, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]), lineterminator="\n")
        w.writeheader()
        w.writerows(rows)


def times(r):
    us = [float(r[f"us{i}"]) for i in range(7)]
    if not all(math.isfinite(x) and x > 0 for x in us):
        raise ValueError("Invalid Event samples")
    return us


def mad(us):
    med = statistics.median(us)
    return 100 * statistics.median(abs(t - med) for t in us) / med


def manifest(file, required):
    files = set()
    for line in Path(file).read_text().splitlines():
        digest, name = line.split()
        if Path(name).name != name or name in files:
            raise ValueError(f"Invalid manifest entry {name}")
        if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
            raise ValueError(f"Checksum mismatch {name}")
        files.add(name)
    if not set(required).issubset(files):
        raise ValueError(f"Missing input {set(required) - files}")


def verify_run(raw, sources, tags):
    if not __debug__:
        raise RuntimeError("Run without -O to keep validation enabled")
    manifest("sources.sha256", ["guard.py", "device.cpp", "setup.sh", "checked_run.sh",
                               "run.sh", "env.sh", *sources])
    if Path("raw.sha256").exists():
        manifest("raw.sha256", ["occupancy.jsonl", *raw])
    device = Path("device.txt").read_text().splitlines()
    assert {"model=Ascend950DT_9582", "CUBE_CORE_NUM=32", "VECTOR_CORE_NUM=64"} <= set(device)
    assert any("Aicore Freq" in l and int(l.split(":")[-1]) == 1650 for l in device)
    assert "innerversion=V100R001C13B066" in Path("build.txt").read_text().splitlines()
    card, = (int(s.split("=")[1]) for s in device if s.startswith("physical_id="))
    samples = [json.loads(x) for x in Path("occupancy.jsonl").read_text().splitlines()]
    assert [s["tag"] for s in samples] == [t for t in ["initial", "probe", *tags, "after"] for _ in range(2)]
    for s in samples:
        assert card in s["idle"] and free(s["cards"][str(card)]), (s["time"], s["tag"])
    print("Device", card, samples[0]["time"], samples[-1]["time"], len(samples), "idle checks")
