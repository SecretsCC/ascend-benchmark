"""Timed MXFP8 grouped matmul with sampled CPU gold at every nonempty boundary."""
import csv
import math
import sys

import torch
import torch_npu as npu

from routing import OPS, ROWS, SEED, histograms, sample_indices, schedule

WARMUP, ITERS = 10, 20


def signs(shape):
    return torch.randint(0, 2, shape, dtype=torch.uint8).mul_(128).add_(60).view(torch.float8_e5m2)


def run(op, out):
    k, n = OPS[op]
    w = signs((48, n, k))
    weight = w.npu().transpose(1, 2)
    cols = [0, 1, 15, 16, 31, 32, 127, 128, n//2, n-2, n-1]
    golden_w = w.view(torch.uint8)[:, cols, :].contiguous().view(torch.float8_e5m2).float()
    del w
    one = torch.full((48, n, k//64, 2), 127, dtype=torch.int8).npu().transpose(1, 2)
    ex = (torch.arange(48) % 3 - 1)
    scaled = (ex + 127).to(torch.int8)[:, None, None, None].expand(48, n, k//64, 2)
    varying = scaled.contiguous().npu().transpose(1, 2)
    writer = csv.writer(out, lineterminator="\n")
    writer.writerow(["op","r","profile","m","k","n","groups","active","max_rows","histogram",
                     "warmup","iters","validated","unit_error","scale_error","post_error"] +
                    [f"us{i}" for i in range(7)] + [f"order{i}" for i in range(7)])
    begin, end = [torch.npu.Event(enable_timing=True) for _ in range(2)]
    for r in ROWS:
        m = 48*r
        hists = histograms(r)
        ends = {name: torch.tensor(h, dtype=torch.int64).cumsum(0).npu() for name,h in hists.items()}
        a = signs((m, k))
        x = a.npu()
        sa = torch.full((m, k//64, 2), 127, dtype=torch.int8).npu()
        token_ex = torch.arange(m) % 3 - 1
        token_scale = (token_ex + 127).to(torch.int8)[:,None,None].expand(m,k//64,2).contiguous().npu()

        def invoke(name, nonunit=False):
            return npu.npu_grouped_matmul(
                [x], [weight], scale=[varying if nonunit else one],
                per_token_scale=[token_scale if nonunit else sa], group_list=ends[name],
                split_item=3, group_type=0, group_list_type=0, output_dtype=torch.bfloat16,
                scale_dtype=npu.float8_e8m0fnu, per_token_scale_dtype=npu.float8_e8m0fnu)[0]

        refs = {}
        for name, h in hists.items():
            ids, experts = sample_indices(h)
            # Convert first: CPU advanced indexing of float8 is not portable.
            samples = a.view(torch.uint8)[ids].contiguous().view(torch.float8_e5m2).float()
            ref = torch.empty((len(ids),len(cols)),dtype=torch.float32)
            at = 0
            for g in range(48):
                count = experts.count(g)
                if count:
                    ref[at:at+count] = samples[at:at+count] @ golden_w[g].t()
                    at += count
            assert at == len(ids)
            gain = torch.exp2((ex[experts] + token_ex[ids]).float())[:,None]
            refs[name] = (ids, ref.bfloat16().float(), (ref*gain).bfloat16().float())

        def check(name, result, nonunit=False):
            assert result.dtype == torch.bfloat16 and tuple(result.shape) == (m,n)
            ids, target, other = refs[name]
            actual = result.cpu()[ids][:,cols].float()
            err = (actual - (other if nonunit else target)).abs().max().item()
            if err != 0:
                raise ValueError((op, r, name, nonunit, err))
            return err

        checks = {}
        for name in hists:
            alt = check(name, invoke(name, True), True)
            for _ in range(WARMUP):
                y = invoke(name)
            checks[name] = (check(name, y), alt)
        torch.npu.synchronize()
        times, positions = {name: [] for name in hists}, {name: [] for name in hists}
        for order in schedule(r):
            for pos, name in enumerate(order):
                begin.record()
                for _ in range(ITERS):
                    y = invoke(name)
                end.record()
                end.synchronize()
                elapsed = begin.elapsed_time(end)*1000/ITERS
                assert math.isfinite(elapsed) and elapsed > 0
                times[name].append(elapsed)
                positions[name].append(pos)
        for name, h in hists.items():
            post = check(name, invoke(name))
            writer.writerow([op, r, name, m, k, n, 48, sum(bool(t) for t in h), max(h),
                             "|".join(map(str,h)), WARMUP, ITERS, refs[name][1].numel(),
                             *checks[name], post, *times[name], *positions[name]])
        out.flush()
        print(op, r, "validated", len(hists), "profiles", flush=True)


if __name__ == "__main__":
    assert torch.__version__ == "2.12.0+cpu" and npu.__version__ == "2.12.0.post2"
    torch.npu.set_device(0)
    assert torch.npu.device_count() == 1 and "950DT" in torch.npu.get_device_name(0)
    print("stack", torch.__version__, npu.__version__, torch.npu.get_device_name(0))
    torch.set_num_threads(2)
    torch.manual_seed(SEED)
    op = sys.argv[1]
    assert op in OPS
    with torch.inference_mode(), open(op + ".csv", "x", newline="") as out:
        run(op, out)
