"""Hold transfer length fixed; rotate source and destination together."""
import torch, torch_npu, statistics, csv
torch.npu.set_device(0)
assert torch.npu.device_count()==1 and "950DT" in torch.npu.get_device_name(0)
f=open("cache.csv","w",newline="")
w=csv.writer(f)
w.writerow(["op","tensor_MiB","sets","working_MiB","us","GB_s"]+[f"us{i}" for i in range(7)])
def run(op,mb):
    k=2 if op=="copy" else 3
    ns=12
    n=mb*1024*1024//4
    src=torch.randn(ns,n,device="npu")
    dst=torch.empty_like(src)
    other=torch.randn_like(src) if k==3 else None
    t=[(src[i],dst[i],other[i] if k==3 else None) for i in range(ns)]
    def call(i):
        x,y,z=t[i]
        if k==2:y.copy_(x)
        else:torch.add(x,z,out=y)
    for i in range(ns): call(i)
    torch.npu.synchronize()
    start,end=[torch.npu.Event(enable_timing=True) for _ in range(2)]
    for depth in (1,2,3,4,5,6,7,8,10,12):
        for i in range(5*depth):call(i%depth)
        torch.npu.synchronize()
        times=[]
        steps=(100//depth+1)*depth
        for _ in range(7):
            start.record()
            for i in range(steps):call(i%depth)
            end.record()
            end.synchronize()
            times.append(start.elapsed_time(end)*1000/steps)
        us=statistics.median(times)
        bw=k*mb*2**20/(us*1000)
        w.writerow([op,mb,depth,depth*mb*k,us,bw]+times)
        f.flush()
        print(op,mb,depth,depth*mb*k,round(bw,1))
        for x,y,z in t[:depth]:
            assert torch.equal(y[:32].cpu(),x[:32].cpu() if k==2 else x[:32].cpu()+z[:32].cpu())
with torch.inference_mode():
    run('copy',16)
    run('add',16)
    run('copy',32)
f.close()
