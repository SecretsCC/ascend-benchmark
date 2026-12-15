"""Ascend 950, 4 ranks on one host. Use run.sh for preflight and torchrun."""
import argparse
import csv
import inspect
import json
import math
import os
import statistics
import sys
from datetime import timedelta
from pathlib import Path

# Some training environments inject an older operator package via a .pth file.
sys.path.insert(0, str(Path(os.environ["ASCEND_HOME_PATH"]) / "python/site-packages"))

import torch
import torch.distributed as dist
import torch_npu
from cann_ops_transformer.ops import get_symm_buffer_for_mega_moe, mega_moe

WORLD = 4
OUT = Path(os.environ["BENCH_DIR"])
FP8 = torch.float8_e5m2
BF16 = torch.bfloat16


def parse():
    p = argparse.ArgumentParser()
    p.add_argument("--tokens", nargs="+", type=int, default=[2048, 4096, 8192])
    p.add_argument("--hidden", type=int, default=4096)
    p.add_argument("--intermediate", type=int, default=1024)
    p.add_argument("--experts", type=int, default=64)
    p.add_argument("--topk", type=int, default=8)
    p.add_argument("--warmup", type=int, default=10)
    p.add_argument("--iters", type=int, default=30)
    p.add_argument("--rounds", type=int, default=6)
    p.add_argument("--seed", type=int, default=20261215)
    a = p.parse_args()
    if not (1024 <= a.hidden <= 8192 and a.hidden % 64 == 0
            and 256 <= a.intermediate <= 4096 and a.intermediate % 128 == 0
            and 4 <= a.experts <= 2048 and a.experts % WORLD == 0
            and 1 <= a.topk <= min(32, a.experts)
            and 1 <= min(a.tokens) <= max(a.tokens) <= 128 * min(512, 4608 // a.topk)
            and min(a.warmup, a.iters, a.rounds) >= 1):
        p.error("Shape or iteration count outside CANN 9.3 beta.1 benchmark limits")
    return a


def make_weights(a, gen):
    # Generate one expert at a time on CPU. The MX scale is a power of two.
    def layer(n, k):
        shape = (a.experts // WORLD, n, k)
        w = torch.empty(shape, dtype=FP8)
        for e in range(shape[0]):
            w[e].copy_(torch.randn(n, k, generator=gen).to(FP8))
        exp = 127 - round(math.log2(k) / 2)
        sf = torch.full((shape[0], n, k // 64, 2), exp, dtype=torch.uint8)
        return [w.npu()], [sf.view(torch.float8_e8m0fnu).npu()]
    w1, sf1 = layer(2 * a.intermediate, a.hidden)
    w2, sf2 = layer(a.hidden, a.intermediate)
    return dict(l1_weights=w1, l1_weights_sf=sf1, l2_weights=w2, l2_weights_sf=sf2)


def inputs(a, tokens, rank):
    gen = torch.Generator().manual_seed(a.seed + 10000 * rank + tokens)
    x = torch.randn(tokens, a.hidden, generator=gen, dtype=BF16)
    scores = torch.randn(tokens, a.experts, generator=gen)
    logits, ids = scores.topk(a.topk, dim=1)
    dst = (ids // (a.experts // WORLD)).sort(dim=1).values
    distinct = 1 + (dst[:, 1:] != dst[:, :-1]).sum(dim=1)
    return dict(x=x.npu(), topk_ids=ids.int().npu(),
                topk_weights=logits.softmax(dim=1).to(BF16).npu()), distinct.sum().item()


def sync():
    torch.npu.synchronize()
    dist.barrier()
    torch.npu.synchronize()


def gather(values):
    t = torch.tensor(values, dtype=torch.float32, device="npu")
    rows = [torch.empty_like(t) for _ in range(WORLD)]
    dist.all_gather(rows, t)
    return torch.stack(rows).cpu().tolist()


def measure(buf, data, count):
    begin = torch.npu.Event(enable_timing=True)
    end = torch.npu.Event(enable_timing=True)
    sync()
    begin.record()
    for _ in range(count):
        result = mega_moe(**data, sym_buffer=buf)
    end.record()
    end.synchronize()
    us = begin.elapsed_time(end) * 1000 / count
    if not 0 < us < float("inf"):
        raise RuntimeError(f"Invalid NPU timer: {us}")
    return result, us


def check(out0, out1, distinct, tokens, a):
    y0, c0 = out0
    y1, c1 = out1
    x, y = y0.cpu().float(), y1.cpu().float()
    delta = x - y
    rel = (delta.norm() / x.norm().clamp_min(1e-20)).item()
    valid = (x.shape == y.shape == (tokens, a.hidden) and x.norm() > 0
             and torch.equal(c0.cpu(), c1.cpu()) and math.isfinite(rel) and rel < 0.02)
    rows = gather([int(valid), rel, delta.abs().max().item(), distinct])
    if not all(r[0] for r in rows):
        raise RuntimeError(f"Output/count mismatch: {rows}")
    return dict(worst_rel_l2=max(r[1] for r in rows), max_abs=max(r[2] for r in rows),
                mean_ranks_per_token=sum(r[3] for r in rows) / (WORLD * tokens))

def run_shape(a, tokens, rank, weights):
    data, distinct = inputs(a, tokens, rank)
    data.update(weights)
    groups, bufs = [], []
    for mode in (0, 1):
        group = dist.new_group(ranks=list(range(WORLD)), backend="hccl")
        groups.append(group)
        group._get_backend(torch.device("npu")).get_hccl_comm_name(rank)
        buf = get_symm_buffer_for_mega_moe(
            group, num_experts=a.experts, num_max_tokens_per_rank=tokens,
            num_topk=a.topk, hidden=a.hidden, intermediate_hidden=a.intermediate,
            dispatch_quant_mode=4, dispatch_quant_out_dtype=FP8,
            combine_quant_mode=0, combine_comm_mode=mode, topk_weights_type=0)
        if buf.topo_type != 0 or buf.combine_comm_mode != mode:
            raise RuntimeError("Expected single-server MTE with requested combine mode")
        bufs.append(buf)
    if rank == 0:
        print("Tokens/rank:", tokens, "CCL bytes:", [b.ccl_buffer_size for b in bufs], flush=True)
    ref = []
    for buf in bufs:
        sync()
        for _ in range(a.warmup):
            y, counts = mega_moe(**data, sym_buffer=buf)
        ref.append((y.cpu(), counts.cpu()))
    accuracy = check(*ref, distinct, tokens, a)
    if rank == 0:
        print("Output check:", accuracy, flush=True)
    samples = [[], []]
    for rnd in range(a.rounds):
        for mode in [(0, 1), (1, 0)][rnd % 2]:
            # Prime the selected buffer before each timed block.
            mega_moe(**data, sym_buffer=bufs[mode])
            _, us = measure(bufs[mode], data, a.iters)
            times = [r[0] for r in gather([us])]
            samples[mode].append(max(times))
            if rank == 0:
                append_csv("raw.csv", dict(tokens=tokens, round=rnd + 1,
                    combine_comm_mode=mode, **{f"rank{i}_us": t for i, t in enumerate(times)},
                    slowest_us=max(times)))
    sync()
    for b, group in zip(bufs, groups):
        b.destroy()
        dist.destroy_process_group(group)
    if rank == 0:
        off, on = map(statistics.median, samples)
        row = dict(tokens_per_rank=tokens, off_us=off, on_us=on, speedup=off / on,
                   latency_drop_pct=(1 - on/off) * 100,
                   off_tokens_s=WORLD * tokens * 1e6 / off, on_tokens_s=WORLD * tokens * 1e6 / on,
                   **accuracy)
        append_csv("summary.csv", row)
        print(json.dumps(row), flush=True)


def append_csv(name, row):
    with (OUT / name).open("a", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=row)
        if f.tell() == 0:
            writer.writeheader()
        writer.writerow(row)


def main():
    a = parse()
    rank = int(os.environ["LOCAL_RANK"])
    assert int(os.environ["WORLD_SIZE"]) == WORLD
    torch.npu.set_device(rank)
    dist.init_process_group("hccl", timeout=timedelta(minutes=5))
    try:
        source = Path(inspect.getfile(mega_moe)).resolve()
        if Path(os.environ["ASCEND_HOME_PATH"]).resolve() not in source.parents:
            raise RuntimeError(f"Unexpected operator source: {source}")
        if rank == 0:
            meta = dict(vars(a), torch=torch.__version__, torch_npu=torch_npu.__version__,
                        device=torch.npu.get_device_name(),
                        cann="9.3.0-beta.1",
                        operator="cann_ops_transformer.ops.mega_moe", precision="A8W8-FP E5M2", world=WORLD)
            (OUT / "config.json").write_text(json.dumps(meta, indent=2))
            print(meta, flush=True)
        with torch.no_grad():
            weights = make_weights(a, torch.Generator().manual_seed(a.seed + rank))
            for tokens in a.tokens:
                run_shape(a, tokens, rank, weights)
                torch.npu.empty_cache()
        sync()
    finally:
        dist.destroy_process_group()


if __name__ == "__main__":
    main()
