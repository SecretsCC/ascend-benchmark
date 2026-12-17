"""Reconstruct per-projection and paired costs at fixed total rows."""
import statistics
from routing import OPS, ROWS, histograms, sample_indices, schedule
from run_checks import mad, read, save, times, verify_run


def analyze(data):
    metrics, pairs = [], []
    for r in ROWS:
        hs = histograms(r)
        by_name = {}
        for name,h in hs.items():
            rows = []
            for op, (k,n) in OPS.items():
                item, = (z for z in data[op] if int(z["r"]) == r and z["profile"] == name)
                assert item["op"] == op and list(map(int,item["histogram"].split("|"))) == h
                assert [int(item[f"order{i}"]) for i in range(7)] == [order.index(name) for order in schedule(r)]
                assert [int(item[x]) for x in ("m","k","n","groups","active","max_rows","warmup","iters")] == [
                    48*r, k, n, 48, sum(bool(t) for t in h), max(h), 10, 20]
                assert int(item["validated"]) == 11 * len(sample_indices(h)[0])
                assert all(float(item[key]) == 0 for key in ("unit_error","scale_error","post_error"))
                t = times(item)
                median = statistics.median(t)
                rows.append(dict(op=op, r=r, profile=name, m=sum(h), k=k, n=n, active=int(item["active"]),
                                 peak_rows=max(h), median_us=median, min_us=min(t), max_us=max(t),
                                 mad_pct=mad(t), TFLOPS=2*sum(h)*k*n/median/1e6))
            metrics.extend(rows)
            a,b = rows
            total = a["median_us"] + b["median_us"]
            by_name[name] = dict(r=r, profile=name, m=sum(h), active=a["active"], max_rows=max(h),
                                 gate_up_us=a["median_us"], down_us=b["median_us"], sum_us=total,
                                 TFLOPS=sum(2*sum(h)*k*n for k,n in OPS.values())/total/1e6)
        for name,p in by_name.items():
            ref = "front24" if p["active"] == 24 else "uniform"
            pairs.append(dict(**p, vs_uniform_pct=100*(p["sum_us"]/by_name["uniform"]["sum_us"]-1),
                              reference=ref, vs_reference_pct=100*(p["sum_us"]/by_name[ref]["sum_us"]-1)))
    assert len(metrics) == sum(map(len,data.values())) == 48
    return metrics, pairs


if __name__ == "__main__":
    verify_run([f"{op}.csv" for op in OPS], ["routing.py","measure.py"], list(OPS))
    metrics, pairs = analyze({op:read(f"{op}.csv") for op in OPS})
    save("summary.csv",metrics)
    save("routing_cost.csv",pairs)
    print("48 measurements, maximum relative MAD",max(p["mad_pct"] for p in metrics))
