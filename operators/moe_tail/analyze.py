"""Recompute 24 independent projection shapes and 12 paired costs from 48 records."""
import statistics
from collections import defaultdict

from collect import CENTERS, OPS, PASSES, plan, schedule
from run_checks import mad, read, save, times, verify_run


def analyze(rows):
    expected = [(s, c, case) for s, c in schedule() for case in plan(c, s)["cases"]]
    assert len(rows) == len(expected) == 48
    groups = defaultdict(dict)
    for r, (sweep, center, case) in zip(rows, expected):
        p = case["params"]
        assert (r["sweep"], int(r["center"]), r["id"]) == (sweep, center, case["id"])
        assert (int(r["m"]), int(r["k"]), int(r["n"])) == (p["total_rows"], p["K"], p["N"])
        assert (int(r["groups"]), int(r["warmup"]), int(r["iters"])) == (48, 10, 20)
        assert int(r["validated"]) >= 48 and float(r["max_abs"]) == float(r["scale_max_abs"]) == 0
        key = (p["total_rows"] // 48, p["op"])
        assert sweep not in groups[key]
        groups[key][sweep] = times(r)
    summary, pairs, edges = [], [], []
    for nrows, op in sorted(groups):
        a, b = [groups[nrows, op][s] for s in PASSES]
        up, down = statistics.median(a), statistics.median(b)
        us = statistics.median(a + b)
        k, n = OPS[op]
        center = min(CENTERS, key=lambda c: abs(nrows - c))
        summary.append(dict(id=f"{op}_{nrows}", op=op, center=center, rows_per_expert=nrows,
                            groups=48, m=nrows * 48, k=k, n=n, median_us=us,
                            TFLOPS=2 * nrows * 48 * k * n / us / 1e6,
                            ascending_us=up, descending_us=down,
                            sweep_delta_pct=100 * (down / up - 1),
                            max_mad_pct=max(mad(a), mad(b)), min_us=min(a + b), max_us=max(a + b)))
    for nrows in sorted({r["rows_per_expert"] for r in summary}):
        pair = {r["op"]: r for r in summary if r["rows_per_expert"] == nrows}
        assert pair.keys() == OPS.keys()
        gate, down = pair["gate_up_packed"], pair["down"]
        total = gate["median_us"] + down["median_us"]
        pairs.append(dict(rows_per_expert=nrows, total_rows=48 * nrows, gate_up_us=gate["median_us"],
                          down_us=down["median_us"], sum_us=total, us_per_routed_row=total / (48 * nrows),
                          TFLOPS=sum(2 * 48 * nrows * k * n for k, n in OPS.values()) / total / 1e6,
                          ascending_sum_us=gate["ascending_us"] + down["ascending_us"],
                          descending_sum_us=gate["descending_us"] + down["descending_us"]))
    by_rows = {r["rows_per_expert"]: r for r in pairs}
    for center in CENTERS:
        a, b, c = [by_rows[center + delta] for delta in (-1, 0, 1)]
        edges.append(dict(center=center, work_increase_pct=100 / center,
                          minus_to_center_pct=100 * (b["sum_us"] / a["sum_us"] - 1),
                          center_to_plus_pct=100 * (c["sum_us"] / b["sum_us"] - 1),
                          per_row_change_pct=100 * (c["us_per_routed_row"] / b["us_per_routed_row"] - 1),
                          gate_up_change_pct=100 * (c["gate_up_us"] / b["gate_up_us"] - 1),
                          down_change_pct=100 * (c["down_us"] / b["down_us"] - 1),
                          ascending_change_pct=100 * (c["ascending_sum_us"] / b["ascending_sum_us"] - 1),
                          descending_change_pct=100 * (c["descending_sum_us"] / b["descending_sum_us"] - 1)))
    assert (len(summary), len(pairs), len(edges)) == (24, 12, 4)
    return summary, pairs, edges


if __name__ == "__main__":
    verify_run(["tail.csv"], ["compute.py", "collect.py"], [f"{s}_{c}" for s, c in schedule()])
    summary, pairs, edges = analyze(read("tail.csv"))
    save("summary.csv", summary)
    save("pairs.csv", pairs)
    save("boundaries.csv", edges)
    print("24 projections, two sweeps, maximum within-sweep relative MAD (%)",
          max(r["max_mad_pct"] for r in summary))
