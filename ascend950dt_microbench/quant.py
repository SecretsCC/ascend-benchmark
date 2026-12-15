"""Measure native FP8 and per-32 MX GEMMs, checking against exact +/-1 dot products."""
import csv, statistics, sys
import torch, torch_npu
torch.npu.set_device(0)
assert torch.npu.device_count()==1 and "950DT" in torch.npu.get_device_name(0)
print(torch.__version__,torch_npu.__version__,torch.npu.get_device_name(0))
print(torch.ops.npu.npu_quant_matmul.default._schema)
f=open("quant.csv","w",newline="")
w=csv.writer(f)
w.writerow(["dtype","n","us","TFLOPS","peak_pct","max_abs","iters"]+[f"us{i}" for i in range(7)])
def measure(dtype,n):
    torch.manual_seed(950+n)
    def matrix():
        # Each unpacked entry randomly +1 or -1. E2M1: 0x2=1, 0xa=-1.
        mask=torch.randint(0,2,(n,n),dtype=torch.uint8)
        ref=1.-2.*mask[:8].float()
        if dtype=="mxfp4":
            packed=(mask[:,::2]*8 + mask[:,1::2]*128 + 0x22).view(torch.int8)
            return packed.npu(),ref
        if dtype=="bf16":
            return (1.-2.*mask.float()).bfloat16().npu(),ref
        fmt=torch.float8_e5m2 if dtype=="fp8_e5m2" else torch.float8_e4m3fn
        return (1.-2.*mask.float()).to(fmt).npu(),ref
    a,ra=matrix()
    b,rb=matrix()
    bt=b.t()
    if dtype=="bf16":
        def op():return torch.mm(a,bt)
        peak=432
    elif dtype.startswith("fp8"):
        sa=torch.ones(n,device="npu",dtype=torch.float32)
        sb=torch.ones(n,device="npu",dtype=torch.float32)
        def op():return torch_npu.npu_quant_matmul(a,bt,sb,pertoken_scale=sa,output_dtype=torch.bfloat16)
        peak=865
    else:
        sa=torch.full((n,n//64,2),127,dtype=torch.int8).npu()
        sb=sa.clone().transpose(0,1)
        args=dict(pertoken_scale=sa,pertoken_scale_dtype=torch_npu.float8_e8m0fnu,
                  scale_dtype=torch_npu.float8_e8m0fnu,group_sizes=[1,1,32],output_dtype=torch.bfloat16)
        if dtype=="mxfp4":
            args.update(x1_dtype=torch_npu.float4_e2m1fn_x2,x2_dtype=torch_npu.float4_e2m1fn_x2)
        def op():return torch_npu.npu_quant_matmul(a,bt,sb,**args)
        peak=1730 if dtype=="mxfp4" else 865
    for _ in range(10): y=op()
    torch.npu.synchronize()
    ref=(ra @ rb.t()).bfloat16()
    err=(y[:8,:8].cpu().float()-ref.float()).abs().max().item()
    assert y.shape==(n,n) and y.dtype==torch.bfloat16 and err==0,(dtype,n,err)
    start,end=[torch.npu.Event(enable_timing=True) for _ in range(2)]
    iters=max(5,min(100,int(3e12/n**3)))
    ts=[]
    for _ in range(7):
        start.record()
        for _ in range(iters):y=op()
        end.record();end.synchronize()
        ts.append(1000*start.elapsed_time(end)/iters)
    us=statistics.median(ts)
    perf=2*n**3/us/1e6
    print(dtype,n,round(us,2),round(perf,2),round(perf/peak*100,2),err)
    w.writerow([dtype,n,us,perf,perf/peak*100,err,iters]+ts)
    f.flush()
with torch.inference_mode():
    for dtype in (sys.argv[1:] or ["mxfp4","mxfp8","fp8_e4m3","fp8_e5m2","bf16"]):
        for n in (1024,2048,4096,6144,8192):
            measure(dtype,n)
f.close()
