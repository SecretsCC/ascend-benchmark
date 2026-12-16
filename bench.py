"""Inspect baselines or stage self-contained experiments. No NPU required."""
import argparse
import csv
import hashlib
import json
import math
import shutil
import subprocess
import sys
import tempfile
from itertools import zip_longest
from pathlib import Path

ROOT = Path(__file__).resolve().parent
CATALOG = json.loads((ROOT / 'datasets/catalog.json').read_text(encoding='utf-8'))
DATA = ROOT / CATALOG['baseline_root']
SUITES = CATALOG['suites']
CHECKSUMS = ROOT / 'datasets/SHA256SUMS'


def inventory():
    for path in sorted(DATA.rglob('*')):
        if path.is_file() and not any(part.startswith('.') for part in path.relative_to(DATA).parts):
            digest = hashlib.sha256(path.read_bytes()).hexdigest()
            yield f'{digest}  {path.relative_to(ROOT).as_posix()}\n'


def verify():
    if set(SUITES) != {p.name for p in DATA.iterdir() if p.is_dir()}:
        raise ValueError('Suite IDs in catalog and baseline directories differ')
    for key, spec in SUITES.items():
        src = ROOT / spec['source']
        if not any((DATA / key / 'raw').glob('*.csv')):
            raise ValueError(f'{key}: missing raw CSV')
        for name in spec.get('evidence_inputs', []):
            if not (DATA / key / 'evidence' / name).is_file():
                raise ValueError(f'{key}: missing evidence {name}')
        for file in ['README.md', *spec['offline'], *spec.get('inputs', [])]:
            if not (src / file).is_file():
                raise ValueError(f'{key}: missing {file}')
        for item in src.iterdir():
            if item.is_symlink() and not item.is_file():
                raise ValueError(f'Broken link: {item}')
    expected = set(CHECKSUMS.read_text().splitlines(keepends=True))
    changed = expected.symmetric_difference(inventory())
    if changed:
        raise ValueError('Missing, changed or unlisted data: ' +
                         ', '.join(sorted({line[66:].strip() for line in changed})))
    print(f'OK  {len(SUITES)} suites, {len(expected)} baseline files')


def stage(key, work):
    # Copy only suite inputs. Dereference shared scripts so runs are portable.
    spec = SUITES[key]
    src = ROOT / spec['source']
    for name in spec.get('inputs', []):
        shutil.copy2(src / name, work / name)
    for path in src.iterdir():
        if path.is_file() and path.suffix in {'.asc', '.cpp', '.py', '.sh', '.html', '.md'}:
            shutil.copy2(path, work / path.name)


def equal_field(a, b):
    if a == b:
        return True
    try:
        return math.isclose(float(a), float(b), rel_tol=1e-9, abs_tol=1e-9)
    except ValueError:
        return False


def compare_table(baseline, result):
    with baseline.open(newline='', encoding='utf-8') as a, result.open(newline='', encoding='utf-8') as b:
        for i, (left, right) in enumerate(zip_longest(csv.reader(a), csv.reader(b)), 1):
            if left is None or right is None or len(left) != len(right) or not all(
                    equal_field(x, y) for x, y in zip(left, right)):
                raise ValueError(f'{baseline.name}:{i}: expected {left}, got {right}')


def reproduce(key, work):
    stage(key, work)
    baseline = DATA / key
    # Recorded launch scripts are hash inputs only. prepare always stages the current version.
    for name in SUITES[key].get('evidence_inputs', []):
        shutil.copy2(baseline / 'evidence' / name, work / name)
    for src in (baseline / 'raw').glob('*.csv'):
        shutil.copy2(src, work / src.name)
    if key == 'mega_moe':
        # Only the timing fields can be reconstructed from per-rank observations.
        shutil.copy2(baseline / 'evidence/config.json', work)
        shutil.copy2(baseline / 'derived/summary.csv', work)
    for script in SUITES[key]['offline']:
        p = subprocess.run([sys.executable, '-B', script], cwd=work, stdout=subprocess.PIPE,
                           stderr=subprocess.STDOUT, text=True)
        if p.returncode:
            raise ValueError(f'{key}/{script} failed\n{p.stdout}')
    if key == 'pipeline':
        for name in ('README.md', '950DT.html'):
            if (work / name).read_bytes() != (ROOT / SUITES[key]['source'] / name).read_bytes():
                raise ValueError(f'Stale on-chip data in {name}')
    if key != 'mega_moe':
        for table in (baseline / 'derived').glob('*.csv'):
            compare_table(table, work / table.name)
    print(f'OK  {key}')


def run_dir(key):
    runs = ROOT / 'runs'
    runs.mkdir(exist_ok=True)
    return Path(tempfile.mkdtemp(dir=str(runs), prefix=key + '-'))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest='command', required=True)
    commands.add_parser('list', help='show suites and CANN builds')
    commands.add_parser('verify', help='verify the catalog and baseline SHA-256 digests')
    commands.add_parser('checksums', help='print current data digests for review')
    prepare = commands.add_parser('prepare', help='copy a suite into runs/ without baseline CSVs')
    prepare.add_argument('suite', choices=SUITES)
    replay = commands.add_parser('reproduce', help='recompute published results offline')
    replay.add_argument('suite', choices=['all', *SUITES], nargs='?', default='all')
    replay.add_argument('--keep', action='store_true', help='retain outputs in runs/')
    args = parser.parse_args()
    if args.command == 'list':
        for key, spec in SUITES.items():
            print(f"{key:16} {spec['cann']:14} {spec['source']:26} {spec['title']}")
    elif args.command == 'checksums':
        sys.stdout.writelines(inventory())
    elif args.command == 'prepare':
        work = run_dir(args.suite)
        stage(args.suite, work)
        print(work)
    else:
        verify()
        if args.command == 'reproduce':
            for key in SUITES if args.suite == 'all' else [args.suite]:
                if args.keep:
                    work = run_dir(key)
                    print(work)
                    reproduce(key, work)
                else:
                    with tempfile.TemporaryDirectory() as tmp:
                        reproduce(key, Path(tmp))


if __name__ == '__main__':
    try:
        main()
    except (OSError, ValueError, KeyError) as exc:
        sys.exit(str(exc))
