"""Offline analysis. Keep each run's quantitative comparisons independent."""
from collections import defaultdict
from statistics import median

from grid import CORES, TILES, DIPS, CONTROLS, LOADS, BLOCK_LOADS, MIB, KIB, grid
from collect import BATCHES
from run_checks import read, times, mad, save, verify_run


def calculate(phase, mode, records):
    design = grid(mode, phase)
    assert len(design) == len(records)
    for j in range(7):
        assert sorted(int(x[f"order{j}"]) for x in records) == list(range(len(records)))
    result = {}
    for p, row in zip(design,records):
        assert p.name == row["name"] and p.name not in result
        assert all(int(row[k]) == v for k,v in list(p._asdict().items())[1:])
        d = p.mib*MIB
        slots = {"read": min(4,128//p.tile_kib), "copy":2, "write":1}[mode]
        assert int(row["verified_B"]) == d and int(row["slots"]) == slots
        assert int(row["iters"]) == (8+p.sets-1)//p.sets*p.sets
        values = times(row)
        us = median(values)
        traffic = d * (2 if mode == "copy" else 1)
        per = d // p.cores
        tile = p.tile_kib*KIB
        summary = dict(phase=phase, mode=mode, **p._asdict(), slots=slots,
                       payload_B=d, counted_B=traffic, payload_per_aiv_B=per, tail_per_aiv_B=per%tile,
                       src_core_pitch_B=per+p.src_pad if p.stripe == 1 and mode != "write" else "",
                       dst_core_pitch_B=per+p.dst_pad if p.stripe == 1 and mode != "read" else "",
                       tile_step_B=p.stripe*tile, median_us=us, GBps=traffic/us/1000,
                       GBps_per_aiv=traffic/us/1000/p.cores, min_us=min(values), max_us=max(values),
                       mad_pct=mad(values))
        result[p.name] = (summary, values)
    return result


def effect(ref, candidate):
    a, b = ref[0], candidate[0]
    assert a["mib"] == b["mib"] and a["mode"] == b["mode"] and a["phase"] == b["phase"]
    assert a["sets"] == b["sets"] and a["slot_mib"] == b["slot_mib"]
    diffs = [100*(x/y-1) for x,y in zip(ref[1],candidate[1])]
    return dict(ref_GBps=a["GBps"], test_GBps=b["GBps"],
                delta_pct=100*(b["GBps"]/a["GBps"]-1), wins=sum(x>0 for x in diffs),
                min_round_pct=min(diffs), max_round_pct=max(diffs))


def contrasts(phase, mode, by_id):
    out = []
    for d in DIPS + CONTROLS:
        prefix = f"p{d}_"
        for key, sample in by_id.items():
            if not key.startswith(prefix):
                continue
            tag = key[len(prefix):]
            if tag in ("base","minus","plus"):
                continue
            ref = {"force":"minus", "escape":"force"}.get(tag,"base")
            out.append(dict(phase=phase, mode=mode, center_mib=d, actual_mib=sample[0]["mib"],
                            reference=ref, change=tag, **effect(by_id[prefix+ref],sample)))
    return out


def summarize_scale(mode, data):
    cores, tiles, dips = [], [], []
    def rate(d,c,b=32):
        return data[f"s{d}_c{c}_t{b}"][0]["GBps"]
    for d in LOADS:
        rates = {c:rate(d,c) for c in CORES}
        peak = max(rates.values())
        cores.append(dict(mode=mode, mib=d, **{f"aiv{c}_GBps":v for c,v in rates.items()},
                          best_aiv=max(rates,key=rates.get),
                          first_ge_95pct_of_best=min(c for c,v in rates.items() if v >= .95*peak),
                          speedup_64_vs_1=rates[64]/rates[1]))
    for d in BLOCK_LOADS:
        rates = {b:rate(d,64,b) for b in TILES}
        tiles.append(dict(mode=mode, mib=d, **{f"tile{b}_GBps":v for b,v in rates.items()},
                          best_tile_KiB=max(rates,key=rates.get),
                          best_vs_32_pct=100*(max(rates.values())/rates[32]-1),
                          tail_10KiB_B=(d*MIB//64)%(10*KIB)))
    for d in DIPS:
        for c in CORES:
            low, mid, high = [rate(d+k,c) for k in (-2,0,2)]
            dips.append(dict(mode=mode, center_mib=d, cores=c, pitch_B=d*MIB//c, left_GBps=low,
                             center_GBps=mid, right_GBps=high, vs_neighbors_pct=100*(2*mid/(low+high)-1)))
    return cores,tiles,dips


def main():
    batches = BATCHES
    tags = [f"{phase}_{mode}" for phase,mode in batches]
    verify_run([f"{tag}.csv" for tag in tags],["grid.py","access.asc","build.sh","collect.py"],
               [t for key in tags for t in (key, key+"_done")])
    measurements, comparisons, core_table, tile_table, dips = [], [], [], [], []
    for phase,mode in batches:
        data = calculate(phase, mode, read(f"{phase}_{mode}.csv"))
        measurements.extend(x[0] for x in data.values())
        if phase == "scale":
            a,b,c = summarize_scale(mode,data)
            core_table.extend(a)
            tile_table.extend(b)
            dips.extend(c)
        else:
            comparisons.extend(contrasts(phase,mode,data))
    repeats = defaultdict(dict)
    for row in comparisons:
        key = (row["mode"],row["center_mib"],row["actual_mib"],row["reference"],row["change"])
        repeats[key][row["phase"]] = row
    paired = []
    for (mode,d,n,ref,tag),runs in repeats.items():
        if "repeat" not in runs:
            continue
        a,b = runs["layout"],runs["repeat"]
        paired.append(dict(mode=mode,center_mib=d,actual_mib=n,reference=ref,change=tag,
                           layout_pct=a["delta_pct"],repeat_pct=b["delta_pct"],
                           same_sign=int(a["delta_pct"]*b["delta_pct"] > 0),
                           wins_in_14=a["wins"]+b["wins"]))
    for name,rows in (("summary",measurements),("contrasts",comparisons),("replication",paired),
                      ("cores",core_table),("tiles",tile_table),("dips",dips)):
        save(name+".csv",rows)
    print(len(measurements),"records;",len(paired),"repeated contrasts; max relative MAD (%)",
          max(r["mad_pct"] for r in measurements))


if __name__ == "__main__":
    main()
