"""Verify address bounds, exact payload controls and empty-expert sampling without an NPU."""
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

import bench


class AccessAndRoutingTests(unittest.TestCase):
    def run_snippet(self, suite, snippet):
        with tempfile.TemporaryDirectory() as root:
            bench.stage(suite, Path(root))
            subprocess.run([sys.executable, "-B", "-c", snippet], check=True, cwd=root)

    def test_every_nonempty_expert_and_real_endpoints(self):
        self.run_snippet("moe_routing", """
from routing import ROWS, histograms, sample_indices, schedule
from itertools import accumulate
for r in ROWS:
    hists = histograms(r)
    assert len(hists) == 8
    assert sorted(hists['front24']) == sorted(hists['spread24'])
    for h in hists.values():
        assert sum(h)==48*r and max(h)<=8*r and min(h)>=0
        rows, groups = sample_indices(h)
        ends = list(accumulate(h))
        assert all(ends[g]-h[g] <= row < ends[g] for row,g in zip(rows,groups))
        assert set(groups)=={g for g,n in enumerate(h) if n}
        assert all(end-1 in rows and end-n in rows for n,end in zip(h,ends) if n)
    assert all(sorted(s)==sorted(hists) for s in schedule(r))
""")

    def test_slices_and_striped_addresses(self):
        self.run_snippet("gm_access", """
from grid import PHASES, MODES, grid, KIB, MIB
for phase in PHASES:
    for mode in MODES:
        points=grid(mode,phase)
        for p in points:
            unit=p.mib*MIB//p.cores
            tile=p.tile_kib*KIB
            assert p.sets*p.slot_mib<=1536 and p.sets*p.mib>=512
            assert unit%32==0 and unit>=tile
            assert tile*min(4,128//p.tile_kib)<=128*KIB
            if p.stripe==1:
                for shift,pad in [(p.src_off,p.src_pad),(p.dst_off,p.dst_pad)]:
                    starts=[shift+i*(unit+pad) for i in range(p.cores)]
                    assert all(a+unit<=b for a,b in zip(starts,starts[1:]))
                    assert starts[-1]+unit<=p.slot_mib*MIB
            else:
                assert unit%tile==0 and p.src_pad==p.dst_pad==0
                width=p.stripe
                per=unit//tile
                occupied=[(i//width)*width*per+i%width+j*width
                          for i in range(p.cores) for j in range(per)]
                assert sorted(occupied)==list(range(per*p.cores))
""")

    def test_matched_pitch_controls(self):
        self.run_snippet("gm_access", """
from grid import *
for mode in MODES:
    for phase in ('layout','repeat'):
        p={x.name:x for x in grid(mode,phase)}
        for d in DIPS:
            rows=[p[f'p{d}_'+t] for t in ('base','minus','force','escape','pad32k','plus')]
            base,minus,force,escape,pad,plus=rows
            assert len({(x.sets,x.slot_mib,x.tile_kib,x.cores) for x in rows})==1
            assert force.mib==minus.mib==escape.mib==base.mib-2
            assert pad.mib==base.mib and plus.mib==base.mib+2
            def pitch(z):
                return z.mib*MIB//z.cores+(z.dst_pad if mode=='write' else z.src_pad)
            assert pitch(force)==pitch(base)
            assert pitch(escape)==pitch(pad)==pitch(plus)
            assert pitch(base)-pitch(minus)==32768
""")

    def test_interrupted_batch_never_reaches_formal_outputs(self):
        self.run_snippet("gm_access", """
from pathlib import Path
from unittest.mock import patch
import collect
def launch(cmd, **params):
    params["stdout"].write("name\\np112_base\\n")
for k, events in enumerate(([SystemExit(1)], [None, SystemExit(1)])):
    folder=Path("attempt-"+str(k)).resolve()
    folder.mkdir()
    with patch.object(collect.guard,"check",side_effect=events), \\
         patch.object(collect.subprocess,"run",side_effect=launch) as mock:
        try:
            collect.run_batch("layout","read",6,folder)
        except SystemExit:
            pass
        else:
            raise AssertionError("Accepted an occupied device")
        assert mock.call_count==k
    assert not Path("layout_read.csv").exists()
    assert not Path("occupancy.jsonl").exists()
    assert (folder/"layout_read.csv").is_file()==bool(k)
""")

    def test_10k_tiles_keep_real_tail_and_equal_payload(self):
        self.run_snippet("gm_access", """
from grid import grid, KIB, MIB, TILES, BLOCK_LOADS, MODES
for mode in MODES:
    pts=grid(mode,"scale")
    for d in BLOCK_LOADS:
        tiles=[p for p in pts if p.mib==d and p.cores==64]
        assert sorted(p.tile_kib for p in tiles)==list(TILES)
        assert len({(p.sets,p.slot_mib) for p in tiles})==1
        for p in tiles:
            full,tail=divmod(d*MIB//p.cores,p.tile_kib*KIB)
            assert 64*(full*p.tile_kib*KIB+tail)==d*MIB and tail%32==0
            if p.tile_kib==10 and d in (40,160,640):
                assert tail==0
""")

    def test_pitch_sweep_changes_only_slice_spacing(self):
        self.run_snippet("gm_access", """
from fine import design, MODES
from grid import KIB, MIB
for mode in MODES:
    for d in (432,440):
        ps=[p for p in design(mode) if p.mib==d]
        assert { (p.cores,p.tile_kib,p.stripe,p.sets,p.slot_mib) for p in ps } == {(64,32,1,2,464)}
        assert [(p.mib*MIB//64+p.src_pad)//KIB for p in ps]==list(range(7040,7297,8))
        assert all(p.dst_pad==(p.src_pad if mode=="copy" else 0) for p in ps)
        assert all(p.src_off==p.dst_off==0 for p in ps)
""")
