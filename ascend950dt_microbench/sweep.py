"""NPU-event wall time, steady-state same-address measurements, one visible card."""
import csv, statistics, os
import torch, torch_npu

torch.npu.set_device(0)
assert torch.npu.device_count()==1 and '950DT' in torch.npu.get_device_name(0)
print(torch.__version__, torch_npu.__version__, torch.npu.get_device_name(0))
torch.manual_seed(20261215)
out=open("sweep.csv","w",newline="")
w=csv.writer(out)
w.writerow(["op","shape","working_MiB","repeats","us","TFLOPS","GB_s"]+["us"+str(i) for i in range(7)])
def time_it(name, shape, fn, repeat, traffic, ops=0):
    for _ in range(8): fn()
    torch.npu.synchronize()
    t=[]
    start,end=[torch.npu.Event(enable_timing=True) for _ in range(2)]
    for _ in range(7):
        start.record()
        for _ in range(repeat): fn()
        end.record()
        end.synchronize()
        t.append(start.elapsed_time(end)*1000/repeat)
    us=statistics.median(t)
    row=[name,shape,traffic/2**20,repeat,us,ops/(us*1e6),traffic/(us*1e3)]
    w.writerow(row+t)
    out.flush()
    print(name,shape,*(round(x,3) for x in row[4:]),flush=True)
def gemm(m,k,n,dtype):
    a=torch.randn(m,k,device="npu",dtype=dtype)
    b=torch.randn(k,n,device="npu",dtype=dtype)
    y=torch.empty(m,n,device="npu",dtype=dtype)
    time_it("bf16" if dtype==torch.bfloat16 else "fp16",f"{m}x{k}x{n}",
            lambda: torch.mm(a,b,out=y), max(4,min(80,int(1.6e12/(m*n*k)))),
            (m*k+k*n+m*n)*2,2*m*n*k)
    ref=a[:4,:].cpu().float() @ b[:,:8].cpu().float()
    assert torch.allclose(y[:4,:8].cpu().float(),ref,atol=.4,rtol=.02)
def memory(mib,op):
    size=mib*1024*1024//4
    x=torch.randn(size,dtype=torch.float32,device="npu")
    y=torch.empty_like(x)
    if op=="copy":
        fn=lambda:y.copy_(x)
        traffic=8*size
    else:
        z=torch.randn_like(x)
        fn=lambda:torch.add(x,z,out=y)
        traffic=12*size
    time_it(op,str(mib),fn,max(10,min(120,4096//mib)),traffic)
    assert torch.equal(y[:64].cpu(),x[:64].cpu() if op=="copy" else x[:64].cpu()+z[:64].cpu())
with torch.inference_mode():
    for d in (torch.bfloat16,torch.float16):
        for n in (1024,2048,4096,6144,8192): gemm(n,n,n,d)
    for m in (16,32,64,96,128,160,192,256,384,512,768,1024,2048,4096):
        gemm(m,4096,4096,torch.bfloat16)
    for op in ("copy","add"):
        for mb in (1,4,8,16,24,32,40,44,48,56,60,64,68,72,80,96,128,256,512,1024):
            memory(mb,op)
out.close()
