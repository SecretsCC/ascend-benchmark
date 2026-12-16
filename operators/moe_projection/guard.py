"""Capture a minimal occupancy snapshot. Never log account names, process names or PIDs."""
import argparse
import datetime
import json
import os
import re
import subprocess
import time


def sample():
    lines = subprocess.check_output(["npu-smi", "info"], text=True, timeout=25).splitlines()
    if not any('Process id' in s and 'Process name' in s for s in lines):
        raise RuntimeError('Process table missing')
    cards = {}
    for i, line in enumerate(lines):
        if re.search(r"\|\s*Ascend950DT\s*\|", line):
            dev, _, health = (s.strip() for s in line.split('|')[1:4])
            vals = lines[i+1].split('|')[4].split()
            if len(vals) != 7 or vals[2] != '/' or vals[5] != '/':
                raise ValueError("Unexpected status fields")
            cards[int(dev)] = dict(health=health, util=int(vals[0]), used=int(vals[4]),
                                   total=int(vals[6]), processes=0)
    if not cards:
        raise RuntimeError('No 950DT cards')
    for line in lines:
        m = re.match(r'^\|\s*(\d+)\s*\|\s*\d+\s*\|',line)
        if m and int(m[1]) in cards:
            cards[int(m[1])]['processes'] += 1
    return cards


def free(v):
    return (v['health']=='OK' and v['processes']==0 and v['util']==0 and
            0<=v['used']<=8192 and v['total']-v['used']>=32768)


def check(tag,card,save=True):
    good = None
    for i in range(2):
        cards = sample()
        idle = {n for n,v in cards.items() if free(v)}
        for key in ('ASCEND_RT_VISIBLE_DEVICES','ASCEND_VISIBLE_DEVICES'):
            visible = os.getenv(key,'all')
            if visible != 'all':
                idle.intersection_update(int(v) for v in visible.split(','))
        good = idle if good is None else good & idle
        ts = datetime.datetime.now().astimezone().isoformat(timespec='seconds')
        if save:
            with open('occupancy.jsonl','a') as f:
                f.write(json.dumps(dict(time=ts,tag=tag,cards=cards,idle=sorted(idle)))+'\n')
        if i==0:
            time.sleep(3)
    if card is not None and card not in good:
        raise SystemExit(f'{tag}: card {card} not idle, stopping')
    if not good:
        raise SystemExit(f'{tag}: no idle cards')
    return card if card is not None else (6 if 6 in good else min(good))


if __name__ == '__main__':
    p=argparse.ArgumentParser()
    p.add_argument('tag')
    p.add_argument('card',type=int,nargs='?')
    args=p.parse_args()
    print(check(args.tag,args.card))
