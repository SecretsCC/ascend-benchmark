"""Follow the two adjacent low points around 448 MiB at two fixed payloads."""
import argparse
import os
import shutil
import tempfile
from pathlib import Path
from statistics import median

from grid import KIB, MIB, Point
from run_checks import mad, read, save, times, verify_run

MODES = ("read","copy")
INPUTS = ["device.txt","build.txt","sources.sha256","raw.sha256","occupancy.jsonl"]


def design(mode):
    for d in (432,440):
        for pitch in range(7040,7297,8):
            pad = pitch*KIB - d*MIB//64
            yield Point(f"d{d}_pitch{pitch}",d,64,32,1,pad,pad if mode=="copy" else 0,
                        0,0,464,2).validate()


def metrics():
    files = [f"fine_{mode}.csv" for mode in MODES]
    tags = [f"fine_{mode}{end}" for mode in MODES for end in ("","_done")]
    verify_run(files, ["fine.py","fine.sh","grid.py","build.sh","access.asc"], tags)
    table = []
    for mode, file in zip(MODES, files):
        cases = list(design(mode))
        data = read(file)
        assert len(cases) == len(data)
        for i in range(7):
            assert sorted(int(x[f"order{i}"]) for x in data) == list(range(len(cases)))
        for p,r in zip(cases,data):
            assert p.name == r["name"]
            assert all(int(r[k]) == v for k,v in list(p._asdict().items())[1:])
            assert int(r["verified_B"]) == p.mib*MIB and int(r["iters"]) == 8
            assert int(r["slots"]) == (4 if mode == "read" else 2)
            t = times(r)
            us = median(t)
            table.append(dict(mode=mode, mib=p.mib, pitch_KiB=(p.mib*MIB//p.cores+p.src_pad)//KIB,
                              gap_KiB=p.src_pad//KIB, median_us=us, mad_pct=mad(t),
                              GBps=p.mib*MIB*(2 if mode=="copy" else 1)/us/1000))
    return table


def archive_metrics():
    work = Path.cwd()
    with tempfile.TemporaryDirectory() as tmp:
        dst = Path(tmp)
        for file in work.iterdir():
            if file.suffix in {".asc",".py",".sh",".cpp"} or file.name in {"fine_read.csv","fine_copy.csv"}:
                shutil.copy2(file,dst/file.name)
        for name in INPUTS:
            shutil.copy2(work/("fine_"+name),dst/name)
        try:
            os.chdir(dst)
            return metrics()
        finally:
            os.chdir(work)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--grid",choices=MODES)
    args = parser.parse_args()
    if args.grid:
        for p in design(args.grid):
            print(*p)
    else:
        rows = archive_metrics() if Path("fine_sources.sha256").exists() else metrics()
        save("fine.csv",rows)
        print(len(rows),"fixed-payload points checked")
