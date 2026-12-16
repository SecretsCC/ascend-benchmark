"""Validate recorded per-shape medians without importing torch or touching an NPU."""
import csv
import math
from statistics import median

for name in ('gmm', 'components'):
    with open(name + '.csv', newline='') as f:
        rows = list(csv.DictReader(f))
    if not rows:
        raise ValueError(f'Empty table: {name}')
    for i, row in enumerate(rows, 2):
        times = [float(row[f'us{j}']) for j in range(7)]
        if not all(0 < t < math.inf for t in times) or median(times) != float(row['us']):
            raise ValueError(f'Invalid measurement at {name}.csv:{i}')
    print(name, len(rows), 'medians verified')
