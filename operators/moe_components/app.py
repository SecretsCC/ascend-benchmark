"""Isolated single-device MoE stages. No HCCL or remote communication."""
import csv,statistics,sys,torch,torch_npu as npu
torch.npu.set_device(0)
assert torch.npu.device_count()==1 and "950DT" in torch.npu.get_device_name(0)
print(torch.__version__,npu.__version__,torch.npu.get_device_name(0))
torch.manual_seed(950)
mode=sys.argv[1]
f=open(mode+'.csv','w',newline='')
w=csv.writer(f)
w.writerow(['op','tokens','rows','profile','us','tflops','check']+['us%d'%i for i in range(7)])
def measure(name,call,check,profile='uniform',flops=0):
    for _ in range(6): y=call()
    torch.npu.synchronize()
    error=check(y)
    begin,end=[torch.npu.Event(enable_timing=True) for _ in range(2)]
    ts=[]
    for _ in range(7):
        begin.record()
        for _ in range(20):y=call()
        end.record()
        end.synchronize()
        ts.append(1000*begin.elapsed_time(end)/20)
    us=statistics.median(ts)
    print(name,tokens,profile,round(us,2),round(flops/us/1e6,2),error)
    w.writerow([name,tokens,rows,profile,us,flops/us/1e6,error]+ts)
    f.flush()
def exact(y,ref):
    err=(y.cpu().float()-ref.float()).abs().max().item()
    assert err==0,err
    return err
def gmm(name,k,n):
    def signs(shape):
        return (torch.randint(0,2,shape,dtype=torch.int8)*2-1).to(torch.float8_e5m2)
    a=signs((rows,k))
    b=signs((16,n,k))
    x=a.npu()
    wt=b.npu().transpose(1,2)
    sa=torch.full((rows,k//64,2),127,dtype=torch.int8).npu()
    sb=torch.full((16,n,k//64,2),127,dtype=torch.int8).npu().transpose(1,2)
    for profile in ('uniform','jitter','skew'):
        e=rows//16
        counts={'uniform':[e]*16,'jitter':[e-1,e+1]*8,'skew':[4*e]+[4*e//5]*14+[12*e-14*(4*e//5)]}[profile]
        assert sum(counts)==rows
        ends=torch.tensor(counts,dtype=torch.int64).cumsum(0)
        groups=ends.npu()
        def op():
            return npu.npu_grouped_matmul([x],[wt],scale=[sb],per_token_scale=[sa],group_list=groups,
                  split_item=3,group_type=0,group_list_type=0,output_dtype=torch.bfloat16,
                  scale_dtype=npu.float8_e8m0fnu,per_token_scale_dtype=npu.float8_e8m0fnu)[0]
        def check(y):
            assert y.shape==(rows,n)
            start=0
            for j,stop in enumerate(ends.tolist()):
                for off in (start,stop-2):
                    ref=(a[off:off+2].float()@b[j,:8].float().t()).bfloat16()
                    exact(y[off:off+2,:8],ref)
                start=stop
            return 0
        measure(name,op,check,profile,2*rows*k*n)
def components():
    xt=torch.randn(tokens,4096,dtype=torch.bfloat16)
    x=xt.npu()
    # Compare aligned token permutes with an 8-way dispatch expansion.
    perm=torch.randperm(tokens)
    idx=perm.npu()
    expanded=torch.randperm(rows)%tokens
    ei=expanded.npu()
    dst=torch.empty_like(x)
    def sample_equal(y,idxcpu):
        assert y.shape==(len(idxcpu),4096)
        return max(exact(y[i:i+4],xt[idxcpu[i:i+4]]) for i in (0,len(idxcpu)//2,len(idxcpu)-4))
    measure('row_gather',lambda:x.index_select(0,idx),lambda y:sample_equal(y,perm))
    measure('row_scatter',lambda:dst.index_copy_(0,idx,x),lambda y:sample_equal(y,perm.argsort()))
    measure('expand8',lambda:x.index_select(0,ei),lambda y:sample_equal(y,expanded))
    z=torch.randn(rows,2048,dtype=torch.bfloat16)
    gate=z.npu()
    def swicheck(y):
        a,b=z[:32].float().chunk(2,dim=-1)
        ref=torch.nn.functional.silu(a)*b
        rel=(y[:32].cpu().float()-ref).norm().item()/ref.norm().item()
        assert y.shape==(rows,1024) and rel<0.01,rel
        return rel
    measure('swiglu',lambda:npu.npu_swiglu(gate,dim=-1),swicheck)
    def quant(t):
        return npu.npu_dynamic_mx_quant(t,axis=-1,dst_type=torch.float8_e5m2,block_size=32)
    def qcheck(t):
        def check(y):
            q,s=y
            vals=q[:16].cpu().view(torch.float8_e5m2).float()
            exponent=s[:16].cpu().view(torch.uint8).float().reshape(16,-1,1)-127
            ref=t[:16].cpu().float()
            rec=(vals.reshape(16,-1,32)*2.**exponent).reshape_as(ref)
            rel=((rec-ref).norm()/ref.norm()).item()
            assert rel<0.08 and q.shape==t.shape,rel
            return rel
        return check
    u=npu.npu_swiglu(gate,dim=-1)
    measure('quant4096',lambda:quant(x),qcheck(x))
    measure('quant1024',lambda:quant(u),qcheck(u))
    measure('swiglu_then_quant',lambda:quant(npu.npu_swiglu(gate,dim=-1)),qcheck(u))
with torch.inference_mode():
    for tokens in (2048,4096,8192):
        rows=tokens*8
        if mode=='components':components()
        if mode=='gmm':
            gmm('ffn1',4096,2048)
            gmm('ffn2',1024,4096)
f.close()
