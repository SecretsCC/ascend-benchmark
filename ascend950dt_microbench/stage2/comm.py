"""4-rank HCCL AllToAllV, synthetic Combine traffic matrix, independent GMM overlap."""
import os,torch,torch_npu as npu,torch.distributed as dist,csv,statistics
r=int(os.environ['LOCAL_RANK'])
torch.npu.set_device(r)
assert torch.npu.device_count()==4 and '950DT' in torch.npu.get_device_name(r)
dist.init_process_group('hccl')
assert dist.get_world_size()==4
f=open('comm%d.csv'%r,'w',newline='')
w=csv.writer(f)
w.writerow(['rank','tokens','scenario','action','offrank_bytes','recv_offrank_bytes','send_rows','recv_rows']+['us%d'%i for i in range(7)])
def make_gmm(t):
    a=torch.full((8*t,4096),1.,dtype=torch.float16).to(torch.float8_e5m2).npu()
    wt=torch.full((16,2048,4096),1,dtype=torch.int8).to(torch.float8_e5m2).npu().transpose(1,2)
    sa=torch.full((8*t,64,2),127,dtype=torch.int8).npu()
    sb=torch.full((16,2048,64,2),127,dtype=torch.int8).npu().transpose(1,2)
    gl=(torch.arange(1,17,dtype=torch.int64)*(t//2)).npu()
    def gmm():
        return npu.npu_grouped_matmul([a],[wt],scale=[sb],per_token_scale=[sa],group_list=gl,
            split_item=3,group_type=0,group_list_type=0,output_dtype=torch.bfloat16,
            scale_dtype=npu.float8_e8m0fnu,per_token_scale_dtype=npu.float8_e8m0fnu)[0]
    assert gmm()[0,0].item()==4096.
    return gmm
def bench(t,name,cnt,fn=None):
    send=cnt[r].tolist()
    recv=cnt[:,r].tolist()
    a=torch.full((sum(send),4096),float(r+1),device='npu',dtype=torch.bfloat16)
    b=torch.empty((sum(recv),4096),device='npu',dtype=torch.bfloat16)
    def exchange():
        dist.all_to_all_single(b,a,output_split_sizes=recv,input_split_sizes=send)
    primary=torch.npu.current_stream()
    comp=torch.npu.Stream()
    for _ in range(6):exchange()
    torch.npu.synchronize()
    offset=0
    for peer,num in enumerate(recv):
        assert (b[offset:offset+num]==peer+1).all().item()
        offset+=num
    actions=['a2av'] if fn is None else ['a2av','compute','serial','parallel']
    times={key:[] for key in actions}
    iters=20
    for j in range(7):
        for action in (actions if j%2==0 else actions[::-1]):
            dist.barrier()
            torch.npu.synchronize()
            start,end=[torch.npu.Event(enable_timing=True) for _ in range(2)]
            start.record()
            if action=='parallel':
                comp.wait_stream(primary)
                with torch.npu.stream(comp):
                    for _ in range(iters):z=fn()
                for _ in range(iters):exchange()
                primary.wait_stream(comp)
            else:
                for _ in range(iters):
                    if action!='compute':exchange()
                    if action!='a2av':z=fn()
            end.record()
            end.synchronize()
            times[action].append(1000*start.elapsed_time(end)/iters)
            if action!='a2av':assert z[-1,-1].item()==4096.
    for key,ts in times.items():
        if r==0:print(t,name,key,round(statistics.median(ts),2),flush=True)
        w.writerow([r,t,name,key,(sum(send)-send[r])*8192,(sum(recv)-recv[r])*8192,sum(send),sum(recv)]+ts)
    f.flush()
try:
    for t in (2048,4096,8192):
        torch.manual_seed(950+t)
        # Each column is the originating rank. Rows are expert owners returning the results.
        scores=torch.rand((4,t,64))
        for profile in ('random','locality','hot'):
            sc=scores.clone()
            if profile=='locality':
                for i in range(4):sc[i,:,i*16:i*16+16]+=0.30
            if profile=='hot':sc[:,:,:16]+=0.20
            ids=sc.topk(8,dim=-1).indices//16
            per=torch.stack([(ids==j).sum(2) for j in range(4)])
            for merged in (False,True):
                cnt=((per>0) if merged else per).sum(2)
                fn=make_gmm(t) if profile=='random' and merged else None
                bench(t,profile+('_unique' if merged else '_all'),cnt,fn)
    dist.barrier()
finally:
    f.close()
    dist.destroy_process_group()
