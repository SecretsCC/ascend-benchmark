"""Build on-chip bandwidth data and refresh the marked README and HTML sections."""
import argparse
import csv
import io
import json
import math
from pathlib import Path

HERE = Path(__file__).resolve().parent
# One 128² FP16 operand or one AIV's 8192 FP32 values occupy 32 KiB.
# Fixpipe splits a 128² FP32 tile across the two UBs, counting the tile once.
PATHS = [
    ('pipebench', 'load_a', 'L1 → L0A', 32),
    ('pipebench', 'load_b', 'L1 → L0B', 32),
    ('pipebench', 'load_ab', 'L1 → L0A + L0B', 64),
    ('cv', 'fix_ub', 'L0C → 双 UB', 64),
    ('cv', 'fix_ub_ack', 'L0C → 双 UB + 回执', 64),
    ('bridge', 'l1_ub_one', 'L1 → 单 AIV UB', 32),
    ('bridge', 'l1_ub_both', 'L1 → 双 AIV UB', 64),
    ('bridge', 'ub_l1_one', '单 AIV UB → L1', 32),
    ('bridge', 'ub_l1_both', '双 AIV UB → L1', 64),
]


def measurements():
    fits = {}
    for name in sorted({p[0] for p in PATHS}):
        ops = {p[1] for p in PATHS if p[0] == name}
        with (HERE / (name + '_fit.csv')).open(encoding='utf-8', newline='') as f:
            for row in csv.DictReader(f):
                if row.get('ring', '1') != '1':
                    continue
                key = (name, row['op'], int(row['cores']))
                if key[1] not in ops:
                    continue
                if key in fits:
                    raise ValueError(f'Duplicate fit {key}')
                ns, cycles = float(row['ns_per_step']), float(row['cycles_per_step'])
                if not (0 < ns < math.inf and math.isclose(ns * 1.65, cycles)):
                    raise ValueError(f'Invalid step time or frequency for {key}')
                fits[key] = ns, cycles

    for source, op, label, kib in PATHS:
        size = kib * 1024
        ns, cycles = fits[source, op, 1]
        full_ns, full_cycles = fits[source, op, 32]
        yield dict(source=source, op=op, path=label, bytes_per_group=size,
                   single_ns=ns, single_cycles=cycles, single_GBs=size / ns,
                   single_B_per_cycle=size / cycles, full_ns=full_ns,
                   full_cycles=full_cycles, full_TBs=32 * size / full_ns / 1000)


def markdown(rows):
    lines = [
        '| 通路 | 每组载荷 | 单组 ns | 单组周期 | 单组 GB/s | 单组 B/cycle | 全卡周期 | 全卡 TB/s |',
        '|---|---:|---:|---:|---:|---:|---:|---:|',
    ]
    for r in rows:
        lines.append('| {path} | {kib} KiB | {single_ns:.2f} | {single_cycles:.2f} | '
                     '{single_GBs:.2f} | {single_B_per_cycle:.2f} | {full_cycles:.2f} | '
                     '{full_TBs:.2f} |'.format(kib=r['bytes_per_group'] // 1024, **r))
    return '\n'.join(lines)


def replace_block(path, body, marker):
    text = path.read_text(encoding='utf-8')
    start, end = (marker.format(tag) for tag in ('begin', 'end'))
    if text.count(start) != 1 or text.count(end) != 1 or text.index(start) >= text.index(end):
        raise ValueError(f'Check onchip markers in {path}')
    return text.split(start)[0] + start + '\n' + body + '\n' + end + text.split(end)[1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--check', action='store_true', help='report stale files without writing')
    args = parser.parse_args()
    rows = list(measurements())
    data = io.StringIO()
    writer = csv.DictWriter(data, fieldnames=rows[0], lineterminator='\n')
    writer.writeheader()
    writer.writerows(rows)
    readme, chart = HERE / 'README.md', HERE / '950DT.html'
    outputs = {
        HERE / 'onchip.csv': data.getvalue(),
        readme: replace_block(readme, markdown(rows), '<!-- onchip {} -->'),
        chart: replace_block(chart, 'const onchip = ' + json.dumps(rows, ensure_ascii=False, indent=2)
                             + ';', '// onchip {}'),
    }
    stale = []
    for path, content in outputs.items():
        if path.exists() and path.read_text(encoding='utf-8') == content:
            continue
        if args.check:
            stale.append(path.name)
        else:
            path.write_text(content, encoding='utf-8')
    if stale:
        raise SystemExit('Run python3 onchip.py to update ' + ', '.join(stale))


if __name__ == '__main__':
    main()
