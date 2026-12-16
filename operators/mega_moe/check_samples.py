"""Verify timing fields only. Accuracy and route statistics need the original tensors."""
import csv
import json
import math
from statistics import median

with open('config.json') as f:
    config = json.load(f)
world = config['world']
samples = {}
with open('raw.csv', newline='') as f:
    for row in csv.DictReader(f):
        key = tuple(int(row[k]) for k in ('tokens', 'combine_comm_mode', 'round'))
        times = [float(row[f'rank{i}_us']) for i in range(world)]
        if key in samples or not all(0 < t < math.inf for t in times):
            raise ValueError(f'Duplicate or invalid sample {key}')
        if max(times) != float(row['slowest_us']):
            raise ValueError(f'Incorrect slowest rank {key}')
        samples[key] = max(times)

with open('summary.csv', newline='') as f:
    summary = list(csv.DictReader(f))
if sorted(int(r['tokens_per_rank']) for r in summary) != sorted(config['tokens']):
    raise ValueError('Summary and config cover different token counts')
for row in summary:
    tokens = int(row['tokens_per_rank'])
    off, on = [median(samples.pop((tokens, mode, i)) for i in range(1, config['rounds'] + 1))
               for mode in (0, 1)]
    total = world * tokens * 1e6
    fields = dict(off_us=off, on_us=on, speedup=off / on, latency_drop_pct=100 * (1 - on / off),
                  off_tokens_s=total / off, on_tokens_s=total / on)
    for key, value in fields.items():
        if not math.isclose(value, float(row[key]), rel_tol=1e-9, abs_tol=1e-9):
            raise ValueError(f'Mismatch for {tokens} tokens: {key}')
if samples:
    raise ValueError('Unexpected timing rows')
print(len(summary), 'MegaMoE timing summaries verified')
