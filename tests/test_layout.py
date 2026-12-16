"""Offline checks for repository layout, reproducibility and isolation."""
import csv
import re
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

import bench


class LayoutTests(unittest.TestCase):
    def test_links(self):
        for path in bench.ROOT.rglob('*.md'):
            if {'runs', 'results', '.git', 'node_modules'} & set(path.relative_to(bench.ROOT).parts):
                continue
            for url in re.findall(r'\]\(([^)]+)\)', path.read_text(encoding='utf-8')):
                if '://' in url:
                    continue
                target = path.parent / url.split('#')[0]
                self.assertTrue(target.exists(), f'{path}: {url}')

    def test_migration_targets(self):
        with (bench.ROOT / 'datasets/legacy_paths.csv').open(encoding='utf-8') as f:
            for row in csv.DictReader(f):
                self.assertTrue((bench.ROOT / row['path']).is_file(), row)

    def test_staging_has_no_recorded_samples(self):
        for name in bench.SUITES:
            with self.subTest(name=name), tempfile.TemporaryDirectory() as tmp:
                work = Path(tmp)
                bench.stage(name, work)
                self.assertFalse(list(work.glob('*.csv')))
                self.assertFalse(any(p.is_symlink() for p in work.iterdir()))
                self.assertTrue((work / 'README.md').is_file())
                for script in bench.SUITES[name]['offline']:
                    self.assertTrue((work / script).is_file())
                for file in bench.SUITES[name].get('inputs', []):
                    self.assertTrue((work / file).is_file())
                for file in bench.SUITES[name].get('evidence_inputs', []):
                    # An earlier device runner may also be archived for byte verification.
                    if (work / file).exists():
                        self.assertEqual((work / file).read_bytes(),
                                         (bench.ROOT / bench.SUITES[name]['source'] / file).read_bytes())
                if name in ('core', 'pipeline', 'moe_components'):
                    self.assertTrue((work / 'idle.py').is_file())
                    self.assertTrue((work / 'env.sh').is_file())
                if name in ('core', 'pipeline'):
                    self.assertTrue((work / 'device.cpp').is_file())
                    self.assertTrue((work / 'probe.sh').is_file())

    def test_detects_missing_or_different_rows(self):
        with tempfile.TemporaryDirectory() as tmp:
            ref, candidate = Path(tmp) / 'ref.csv', Path(tmp) / 'candidate.csv'
            ref.write_text('op,us\ncopy,1\n')
            for corrupt in ['op,us\n', 'op,us\ncopy,9\n', 'op,us\nother,1\n', 'op,us\ncopy,1,2\n']:
                candidate.write_text(corrupt)
                with self.assertRaises(ValueError):
                    bench.compare_table(ref, candidate)

    def test_offline_from_another_directory(self):
        with tempfile.TemporaryDirectory() as tmp:
            subprocess.run([sys.executable, str(bench.ROOT / 'bench.py'), 'reproduce'],
                           cwd=tmp, check=True)


if __name__ == '__main__':
    unittest.main()
