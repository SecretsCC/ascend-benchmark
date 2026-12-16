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

devices=list(map(int,sys.argv[1].split(',')))
assert len(devices) in (2,4) and len(set(devices))==len(devices)
for key in ('ASCEND_RT_VISIBLE_DEVICES','ASCEND_VISIBLE_DEVICES'):
    visible=os.environ.get(key,'all')
    if visible!='all' and not set(devices)<=set(map(int,visible.split(','))):sys.exit('Device selection outside visibility')
import fcntl
locks=[]
for d in devices:
    lock=open(f'.device-{d}.lock','a')
    fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
    locks.append(lock)
for iteration in range(2):
    cards,busy=parse_smi(subprocess.check_output(['npu-smi','info'],text=True,timeout=30))
    for d in devices:
        name,health,util,used,total=cards[d]
        print(time.strftime('%F %T'),d,health,util,used,total,'busy',d in busy,flush=True,file=sys.stderr)
        if d in busy or health!='OK' or util or used>8192 or total-used<32768:sys.exit('Busy. No test started.')
    if not iteration:time.sleep(3)
os.environ["ASCEND_RT_VISIBLE_DEVICES"]=','.join(map(str,devices))
subprocess.run(['./ping' if sys.argv[2]=='pong' else './validate' if sys.argv[2] in ('holdout','crosscheck') else './fanout' if sys.argv[2]=='fanout' else './ticks' if sys.argv[2]=='ticks' else './unseen' if sys.argv[2]=='unseen' else './peer',sys.argv[2],str(len(devices))],check=True)
