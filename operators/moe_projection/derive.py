"""Offline analysis for this pilot. Run analyze.py first, then this file in raw/."""
import csv
import hashlib
import json
import math
import statistics
from pathlib import Path
from anchor import read, times

def dump(name, rows):
    with open(name, "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0]))
        w.writeheader()
        w.writerows(rows)

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def verify(manifest, root):
    paths = []
    for line in Path(manifest).read_text().splitlines():
        sha, file = line.split()
        assert Path(file).name == file and digest(root / file) == sha, file
        paths.append(file)
    return paths

if Path("raw.sha256").is_file():
    assert set(verify("raw.sha256", Path("."))) == {
        "F1.csv", "F2.csv", "R0.csv", "bridge.csv", "mxpipe.csv", "rotate.csv", "occupancy.jsonl"}
if Path("sources.sha256").is_file():
    src = Path(__file__).resolve().parent
    assert len(verify("sources.sha256", src)) == 13
    assert digest(src / "pilot.json") == digest(Path("pilot.json"))

plan = json.loads(Path("pilot.json").read_text())
cases = {c["id"]: c["params"] for c in plan["cases"]}
summary = read("summary")
assert len(summary) == len(cases) == 23
assert {r["id"] for r in summary} == set(cases)
device = Path("device.txt").read_text().splitlines()
card = int(next(x.split("=")[1] for x in device if x.startswith("physical_id=")))
assert "model=" + plan["device_target"] in device
assert "innerversion=" + plan["build"] in Path("build.txt").read_text().splitlines()
assert any("Aicore Freq" in x and int(x.split(":")[-1]) == 1650 for x in device)
snapshots = [json.loads(x) for x in Path("occupancy.jsonl").read_text().splitlines()]
assert all(sum(s["tag"] == name for s in snapshots) == 2 for name in
           ("initial", "preflight", "R0", "bridge", "mxpipe", "F1", "F2", "B2", "after"))
for s in snapshots:
    c = s["cards"][str(card)]
    assert card in s["idle"] and c["health"] == "OK"
    assert c["util"] == c["processes"] == 0 and 0 <= c["used"] <= 8192
    assert c["total"] - c["used"] >= 32768
ctrl = [r for r in summary if r["id"].startswith("R0-")]
assert len(ctrl) == 5
assert all(abs(float(r["delta_pct"])) <= 5 and float(r["mad_pct"]) <= 3 for r in ctrl)
assert all(int(r["validated"]) == int(r["m"]) * int(r["n"]) for r in read("F1"))
assert all(int(r["cores"]) == 32 and r["m"] == r["n"] == "128" for r in read("mxpipe"))

# Throughput counts one multiply and one add per MAC. The two invocations are independent.
pairs = {}
for r in summary:
    if not r["id"].startswith("F2-"):
        continue
    p = cases[r["id"]]
    e = int(r["groups"])
    rows = int(r["rows_per_group"])
    assert p["rows_by_expert"] == [rows] * e and rows * e == p["total_rows"]
    assert e == 48 and p["total_rows"] == p["tokens_per_rank"] * 6
    pairs.setdefault(rows, {})[p["op"]] = r
gmm = []
for rows, pair in sorted(pairs.items()):
    a, b = pair["gate_up_packed"], pair["down"]
    u, v = float(a["median_us"]), float(b["median_us"])
    flops = sum(2 * int(r["m"]) * int(r["k"]) * int(r["n"]) for r in (a, b))
    # Hypothetical single read per weight plus scale, not a measured memory transaction rate.
    weights = [int(r["groups"]) * int(r["k"]) * int(r["n"]) * 33 // 32 for r in (a, b)]
    gmm.append(dict(rows_per_expert=rows, experts=int(a["groups"]), total_rows=int(a["m"]),
                    tokens_per_rank=cases[a["id"]]["tokens_per_rank"],
                    gate_up_id=a["id"], down_id=b["id"], gate_up_us=u, down_us=v,
                    sum_of_medians_us=u+v, combined_TFLOPS=flops/(u+v)/1e6,
                    sum_us_per_routed_row=(u+v)/int(a["m"]),
                    gate_up_weight_scale_B=weights[0], down_weight_scale_B=weights[1],
                    gate_up_modeled_weight_TBps=weights[0]/u/1e6,
                    down_modeled_weight_TBps=weights[1]/v/1e6))
assert len(gmm) == 3
dump("gmm_pairs.csv", gmm)

raw = {int(r["payload_B"]): r for r in read("rotate")}
copy = []
for r in summary:
    if not r["id"].startswith("B2-"):
        continue
    d = int(r["payload_B"])
    x = raw[d]
    p = cases[r["id"]]
    assert 2*d == p["counted_bytes"]
    assert 2*d*int(x["sets"]) == int(x["working_B"])
    us = times(x)
    gb = 2*d / statistics.median(us) / 1000
    assert math.isclose(gb, float(r["value"]), rel_tol=1e-10)
    copy.append(dict(id=r["id"], payload_B=d, counted_B=2*d, working_set_B=int(x["working_B"]),
                     aiv=int(x["aiv"]), slots=int(x["slots"]), tile_B=int(x["tile_B"]),
                     tiles_per_aiv=d//int(x["aiv"])//int(x["tile_B"]),
                     median_us=statistics.median(us), GBps=gb,
                     slowest_GBps=2*d/max(us)/1000, fastest_GBps=2*d/min(us)/1000))
assert len(copy) == 6
copy.sort(key=lambda x: x["payload_B"])
peak = max(r["GBps"] for r in copy)
for r in copy:
    r["pct_of_sample_max"] = 100*r["GBps"]/peak
dump("bandwidth.csv", copy)
top4 = [r["GBps"] for r in copy[-4:]]
mid = statistics.median(top4)
spread = (max(top4)-min(top4))/mid
status = dict(result="completed", base_commit=plan["base_commit"],
              plan_sha256=digest(Path("pilot.json")), physical_card=card,
              start=snapshots[0]["time"], end=snapshots[-1]["time"],
              device=plan["device_target"], build=plan["build"],
              torch=plan["torch"], torch_npu=plan["torch_npu"],
              case_count=len(summary), anchor_max_abs_delta_pct=max(abs(float(r["delta_pct"])) for r in ctrl),
              max_relative_mad_pct=max(float(r["mad_pct"]) for r in summary),
              copy_sample_max_GBps=peak, copy_candidate_plateau_GBps=mid,
              copy_spread_pct=spread*100, copy_plateau_confirmed=spread <= 0.10,
              first_measured_payload_at_95pct_of_sample_max_B=next(r["payload_B"] for r in copy if r["pct_of_sample_max"] >= 95),
              gmm_16_to_128_latency_ratio=gmm[1]["sum_of_medians_us"]/gmm[0]["sum_of_medians_us"],
              gmm_16_to_128_throughput_ratio=gmm[1]["combined_TFLOPS"]/gmm[0]["combined_TFLOPS"])
Path("run.json").write_text(json.dumps(status, indent=2)+"\n")
print(json.dumps(status, indent=2))
