"""Compute Event bandwidth and discrete first/sustained crossings from seven shuffled rounds."""
import argparse
import os
import shutil
import statistics
import tempfile
from pathlib import Path

import confirmation

from run_checks import mad, read, save, times, verify_run

MIB = 1 << 20
SIZES = [*range(2, 33, 2), *range(36, 65, 4),
         72, 80, 88, 96, 112, 128, 160, 192, 224, 256, 320, 384, 448, 512, 640, 768]
MODES = {"copy": (2, 2), "read": (1, 4), "write": (1, 1)}


def analyze(mode, rows, sizes=SIZES):
    factor, slots = MODES[mode]
    assert sorted(int(r["payload_B"]) for r in rows) == [s * MIB for s in sizes]
    for i in range(7):
        assert sorted(int(r[f"order{i}"]) for r in rows) == list(range(len(sizes)))
    points = []
    for r in sorted(rows, key=lambda x: int(x["payload_B"])):
        d = int(r["payload_B"])
        sets = max(2, (512 * MIB + d - 1) // d)
        assert r["mode"] == mode and int(r["sets"]) == sets
        assert int(r["iterations"]) == ((8 + sets - 1) // sets) * sets
        assert int(r["verified_B"]) == sets * d and int(r["active_B"]) == factor * sets * d
        assert (int(r["aiv"]), int(r["tile_B"]), int(r["slots"])) == (64, 32768, slots)
        t = times(r)
        med = statistics.median(t)
        points.append(dict(mode=mode, payload_MiB=d // MIB, counted_B=d * factor,
                           active_B=d * sets * factor, tiles_per_aiv=d // (64 * 32768),
                           median_us=med, GBps=d * factor / med / 1000,
                           slowest_GBps=d * factor / max(t) / 1000,
                           fastest_GBps=d * factor / min(t) / 1000, mad_pct=mad(t)))
    return points


def crossings(points, target):
    flags = [r["GBps"] >= target for r in points]
    # Require this and at least two larger measured payloads to be at or above target.
    first = next((i for i, flag in enumerate(flags) if flag), None)
    stable = next((i for i in range(len(flags) - 2) if all(flags[i:])), None)
    def size(i):
        return "" if i is None else points[i]["payload_MiB"]
    return (size(first), size(stable - 1 if stable else None), size(stable))


def ramp(points):
    top = [p["GBps"] for p in points[-4:]]
    ref = statistics.median(top)
    spread = 100 * (max(top) - min(top)) / ref
    accepted = spread <= 10
    peak = max(points, key=lambda p: p["GBps"])
    result = dict(mode=points[0]["mode"], candidate_GBps=ref, spread_pct=spread,
                  confirmed=int(accepted), peak_GBps=peak["GBps"], peak_MiB=peak["payload_MiB"],
                  max_mad_pct=max(p["mad_pct"] for p in points))
    for pct in (50, 90, 95):
        first, lower, steady = crossings(points, ref * pct / 100) if accepted else ("", "", "")
        result[f"first_D{pct}_MiB"] = first
        result[f"previous_D{pct}_MiB"] = lower
        result[f"sustained_D{pct}_MiB"] = steady
    for p in points:
        p["pct_of_plateau"] = 100 * p["GBps"] / ref if accepted else ""
    return result


def sweep(name, sizes):
    verify_run([f"{m}.csv" for m in MODES], ["stream.asc", "build.sh"], list(MODES))
    points, estimates = [], []
    for mode in MODES:
        series = analyze(mode, read(f"{mode}.csv"), sizes)
        estimates.append(dict(sweep=name, **ramp(series)))
        points.extend(dict(sweep=name, **p) for p in series)
    return points, estimates


def rerun(folder):
    base = Path.cwd()
    try:
        os.chdir(folder)
        return sweep("confirmation", confirmation.SIZES)
    finally:
        os.chdir(base)


def archived_confirmation():
    with tempfile.TemporaryDirectory() as tmp:
        folder = Path(tmp)
        confirmation.prepare(folder)
        for name in ["copy.csv", "read.csv", "write.csv", "device.txt", "build.txt", "checked_run.sh",
                     "occupancy.jsonl", "sources.sha256", "raw.sha256"]:
            shutil.copy2("confirm_" + name, folder / name)
        return rerun(folder)


def comparisons(points, repeat):
    original = {(p["mode"], p["payload_MiB"]): p["GBps"] for p in points}
    pairs, neighbors = [], []
    for mode in MODES:
        values = {p["payload_MiB"]: p["GBps"] for p in repeat if p["mode"] == mode}
        for size, value in sorted(values.items()):
            if (mode, size) in original:
                ref = original[mode, size]
                pairs.append(dict(mode=mode, payload_MiB=size, initial_GBps=ref,
                                  confirmation_GBps=value, change_pct=100 * (value / ref - 1)))
        for size in (56, 112, 224, 448, 896):
            left, center, right = [values[size + k] for k in (-2, 0, 2)]
            neighbors.append(dict(mode=mode, payload_MiB=size, left_GBps=left, center_GBps=center,
                                  right_GBps=right, vs_neighbors_pct=100 * (2 * center / (left + right) - 1)))
    return pairs, neighbors


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--confirmation", type=Path, help="fresh second run directory")
    args = parser.parse_args()
    points, estimates = sweep("initial", SIZES)
    if args.confirmation or Path("confirm_copy.csv").exists():
        repeat, extra = rerun(args.confirmation) if args.confirmation else archived_confirmation()
        pairs, neighbors = comparisons(points, repeat)
        save("repeat.csv", pairs)
        save("neighbors.csv", neighbors)
        points.extend(repeat)
        estimates.extend(extra)
    save("bandwidth.csv", points)
    save("plateau.csv", estimates)
    print(len(points), "measurements across", len(MODES), "paths")
