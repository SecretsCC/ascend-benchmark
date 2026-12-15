"""Check physical 950 devices twice before importing any NPU libraries."""
import os
import re
import subprocess
import sys
import time
from pathlib import Path

def parse_smi(raw):
    lines = raw.splitlines()
    if not any("Process id" in line and "Process name" in line for line in lines):
        raise RuntimeError("Cannot verify NPU process table")
    cards, owners = {}, set()
    for i, line in enumerate(lines):
        if re.search(r"\|\s*Ascend950DT\s*\|", line):
            dev, model, health = [x.strip() for x in line.split("|")[1:4]]
            stats = lines[i + 1].split("|")[4].split()
            if len(stats) != 7 or stats[2] != "/" or stats[5] != "/":
                raise RuntimeError("Unknown NPU utilization format: " + lines[i+1])
            cards[int(dev)] = (model, health, int(stats[0]), int(stats[4]), int(stats[6]))
        if re.match(r"^\|\s*\d+\s*\|\s*\d+\s*\|", line):
            owners.add(int(line.split("|")[1]))
    if not cards:
        raise RuntimeError("No Ascend950 devices found")
    return cards, owners

def sample(label):
    raw = subprocess.check_output(["npu-smi", "info"], text=True, timeout=25)
    (Path(os.environ["BENCH_DIR"]) / (label + ".txt")).write_text(raw)
    cards, owners = parse_smi(raw)
    idle = set()
    for dev, (model, health, util, used, total) in sorted(cards.items()):
        ok = (health == "OK" and dev not in owners and util == 0
              and 0 <= used <= 8192 and total - used >= 32768)
        print(f"{dev} {model} {health} util={util}% HBM={used}/{total} MB "
              f"process={dev in owners} {'IDLE' if ok else 'SKIP'}")
        if ok:
            idle.add(dev)
    return idle

def main():
    first = sample("before1")
    time.sleep(3)
    candidates = first & sample("before2")
    for key in ("ASCEND_RT_VISIBLE_DEVICES", "ASCEND_VISIBLE_DEVICES"):
        ids = os.environ.get(key)
        if ids is not None and ids != "all":
            if not re.fullmatch(r"[0-9]+(,[0-9]+)*", ids):
                raise SystemExit(f"Expected a comma-separated device list in {key}")
            candidates.intersection_update(map(int, ids.split(",")))
    free = sorted(candidates)
    if len(free) < 4:
        print("SKIPPED: fewer than four idle NPUs. No workers launched.")
        return 3
    devices = free[:4]
    print("Selected physical NPUs:", devices)
    if "--check-only" in sys.argv:
        return 0
    env = dict(os.environ, ASCEND_RT_VISIBLE_DEVICES=",".join(map(str, devices)))
    cmd = [sys.executable, "-m", "torch.distributed.run", "--standalone",
           "--nnodes=1", "--nproc-per-node=4", "--max-restarts=0",
           "bench.py", *sys.argv[1:]]
    return subprocess.call(cmd, env=env)

if __name__ == "__main__":
    sys.exit(main())
