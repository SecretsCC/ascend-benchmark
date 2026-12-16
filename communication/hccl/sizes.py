"""4-rank HCCL AllToAllV, synthetic Combine traffic matrix, independent GMM overlap."""
import os,torch,torch_npu as npu,torch.distributed as dist,csv,statistics
r=int(os.environ['LOCAL_RANK'])
torch.npu.set_device(r)
assert torch.npu.device_count()==4 and '950DT' in torch.npu.get_device_name(r)
dist.init_process_group('hccl')
assert dist.get_world_size()==4
f=open('sizes%d.csv'%r,'w',newline='')
w=csv.writer(f)
w.writerow(['rank','rows_per_peer','pattern','offrank_bytes','iters']+['us%d'%i for i in range(7)])
try:
    for rows in [1,2,4,8,16,32,64,128,256,512,1024,2048,4096,8192,16384]:
        for pattern in ('matching','full'):
            splits=[rows if (i!=r if pattern=='full' else i==(r^1)) else 0 for i in range(4)]
            a=torch.full((sum(splits),4096),float(r+1),device='npu',dtype=torch.bfloat16)
            b=torch.empty_like(a)
            def exchange():
                dist.all_to_all_single(b,a,output_split_sizes=splits,input_split_sizes=splits)
            for _ in range(10):exchange()
            torch.npu.synchronize()
            pos=0
            for i,size in enumerate(splits):
                if size:
                    assert (b[pos:pos+size]==i+1).all().item()
                    pos+=size
            iters=100 if rows<=256 else 20
            times=[]
            start,end=[torch.npu.Event(enable_timing=True) for i in range(2)]
            for j in range(7):
                dist.barrier()
                torch.npu.synchronize()
                start.record()
                for _ in range(iters):exchange()
                end.record()
                end.synchronize()
                times.append(1000*start.elapsed_time(end)/iters)
            if r==0:print(rows,pattern,round(statistics.median(times),3),flush=True)
            w.writerow([r,rows,pattern,sum(splits)*8192,iters]+times)
            f.flush()
    dist.barrier()
finally:
    f.close()
    dist.destroy_process_group()
