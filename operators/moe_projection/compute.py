"""R0 GEMM, F1 dense projections and F2 single-device EP8 shapes."""
import csv
import json
import math
import random
import statistics
import sys
from pathlib import Path
import torch
import torch_npu as npu

plan=json.loads(Path("pilot.json").read_text())
assert torch.__version__==plan['torch'] and npu.__version__==plan['torch_npu'],(torch.__version__, npu.__version__)
torch.npu.set_device(0)
assert torch.npu.device_count()==1 and '950DT' in torch.npu.get_device_name(0)
torch.set_num_threads(2)
torch.manual_seed(plan['seed'])
group=sys.argv[1]
selected=[c for c in plan['cases'] if c['group']==group and c['id']!='R0-002' and (group!='R0' or c['id']=='R0-001')]
assert len(selected)==(1 if group=='R0' else 6)
out=open(group+'.csv','w',newline='')
w=csv.writer(out)
w.writerow(['id','m','k','n','groups','warmup','iters','validated','max_abs','scale_max_abs']+['us%d'%i for i in range(7)])

def positions(n):
    ids={0,1,n//2,n-2,n-1,15,16,31,32,127,128,255,256}
    ids.update(random.Random(n).sample(range(n),min(n,9)))
    return sorted(i for i in ids if 0<=i<n)


def measure(cid, m,k,n,g,fn,check,iters,warmup=10,extra=''):
    for _ in range(warmup):
        y=fn()
    torch.npu.synchronize()
    assert y.dtype==torch.bfloat16 and list(y.shape)==[m,n]
    count,err=check(y)
    assert count>0 and err==0,(cid,count,err)
    a,b=[torch.npu.Event(enable_timing=True) for _ in range(2)]
    ts=[]
    for _ in range(7):
        a.record()
        for i in range(iters):
            result=fn()
        b.record()
        b.synchronize()
        t=a.elapsed_time(b)*1000/iters
        assert 0<t<math.inf
        ts.append(t)
    assert check(result)==(count,err)
    w.writerow([cid,m,k,n,g,warmup,iters,count,err,extra]+ts)
    out.flush()
    print(cid,round(statistics.median(ts),4),'us',count,'checked',flush=True)


def dense(case):
    p=case['params']
    m,k,n=[p[d] for d in ('M','K','N')]
    def signs(shape):
        return (1.-2.*torch.randint(0,2,shape,dtype=torch.uint8)).bfloat16()
    if group=='R0':
        torch.manual_seed(950+n)
    a=signs((m,k))
    if group=='R0':
        b=signs((n,k))
        x,wt=a.npu(),b.npu().t()
        ref=(a[:8].float()@b[:8].float().t()).bfloat16()
        def fn(): return torch.mm(x,wt)
        def check(y):
            return ref.numel(), (y[:8,:8].cpu().float()-ref.float()).abs().max().item()
        iters=5
    else:
        b=signs((k,n))
        x,wt=a.npu(),b.npu()
        outbuf=torch.empty((m,n),dtype=torch.bfloat16,device='npu')
        def fn(): return torch.mm(x,wt,out=outbuf)
        # Dot products are integer sums exactly representable in FP32.
        ref=(a.float()@b.float()).bfloat16()
        def check(y):
            return ref.numel(), (y.cpu().float()-ref.float()).abs().max().item()
        iters=200 if m<=128 else 40
    measure(case['id'],m,k,n,1,fn,check,iters)


def signs8(shape):
    # +/-1 encoded in E5M2. Allocate at most one byte per element for weights.
    return torch.randint(0,2,shape,dtype=torch.uint8).mul_(128).add_(60)


def grouped(cases):
    p=cases[0]['params']
    k,n,g=p['K'],p['N'],p['experts_local']
    assert g==48
    b=signs8((g,n,k))
    wt=b.view(torch.float8_e5m2).npu().transpose(1,2)
    bs=torch.full((g,n,k//64,2),127,dtype=torch.int8)
    sb=bs.npu().transpose(1,2)
    cols=positions(n)
    wb=b[:,cols,:].contiguous().view(torch.float8_e5m2).float()
    for case in cases:
        p=case['params']
        m=p['total_rows']
        assert (k,n,g)==(p['K'],p['N'],p['experts_local'])
        assert p['rows_by_expert']==[m//g]*g
        r=m//g
        ends=torch.tensor(p['rows_by_expert'],dtype=torch.int64).cumsum(0).npu()
        a=signs8((m,k))
        x=a.view(torch.float8_e5m2).npu()
        sa=torch.full((m,k//64,2),127,dtype=torch.int8).npu()
        def op(ax=sa,bx=sb):
            return npu.npu_grouped_matmul([x],[wt],scale=[bx],per_token_scale=[ax],group_list=ends,
               split_item=3,group_type=0,group_list_type=0,output_dtype=torch.bfloat16,
               scale_dtype=npu.float8_e8m0fnu,per_token_scale_dtype=npu.float8_e8m0fnu)[0]
        pos=positions(r)
        aa=a.reshape(g,r,k)[:,pos,:].contiguous().view(torch.float8_e5m2).float()
        def sub(y):
            return y.cpu().reshape(g,r,n)[:,pos,:][:,:,cols].float()
        ref=torch.bmm(aa,wb.transpose(1,2)).bfloat16().float()
        def check(y):
            return ref.numel(),(sub(y)-ref).abs().max().item()
        # Additional non-uniform E8M0 check, independent of the timed unit-scale path.
        scale_a=torch.randint(126,129,(m,k//64,2),dtype=torch.int16)
        scale_b=torch.randint(126,129,(g,n,k//64,2),dtype=torch.int16)
        xa=aa*torch.exp2(scale_a.reshape(g,r,-1)[:,pos,:].float()-127).repeat_interleave(32,-1)
        xb=wb*torch.exp2(scale_b[:,cols,:,:].reshape(g,len(cols),-1).float()-127).repeat_interleave(32,-1)
        scaled_ref=torch.bmm(xa,xb.transpose(1,2)).bfloat16().float()
        y=op(scale_a.to(torch.int8).npu(),scale_b.to(torch.int8).npu().transpose(1,2))
        extra=(sub(y)-scaled_ref).abs().max().item()
        assert extra==0,(case['id'],'non-unit scales',extra)
        del y,scale_a,scale_b,xa,xb
        measure(case['id'],m,k,n,g,op,check,20,extra=extra)
        del x,a,sa,ends,aa

with torch.inference_mode():
    print('stack',torch.__version__,npu.__version__,torch.npu.get_device_name(0),flush=True)
    if group=='F2':
        for op in ('gate_up_packed','down'):
            grouped([c for c in selected if c['params']['op']==op])
            torch.npu.empty_cache()
    else:
        for c in selected:
            dense(c)
out.close()
