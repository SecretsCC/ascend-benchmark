"""Use only the selected physical device; fail closed on unknown npu-smi formats."""
import os, pathlib, re, subprocess, sys, time
device = int(sys.argv[1])
tag = sys.argv[2]
for rep in range(2):
    raw = subprocess.check_output(["npu-smi", "info"], text=True, timeout=30)
    lines = raw.splitlines()
    if not any("Process id" in x and "Process name" in x for x in lines):
        sys.exit("Cannot verify process table")
    row = next(i for i,x in enumerate(lines) if re.match(rf"^\|\s*{device}\s*\|\s*Ascend950DT\s*\|", x))
    health = lines[row].split("|")[3].strip()
    stats = lines[row+1].split("|")[4].split()
    proc = [x for x in lines if re.match(rf"^\|\s*{device}\s*\|\s*\d+\s*\|",x)]
    util, used, total = int(stats[0]), int(stats[-3]), int(stats[-1])
    print(time.strftime("%F %T"), device, health, util, used, total, "processes", len(proc), flush=True)
    if proc or health != "OK" or util != 0 or used > 8192 or total-used < 32768:
        sys.exit("Device not idle. No test started.")
    if not rep:
        time.sleep(2)
