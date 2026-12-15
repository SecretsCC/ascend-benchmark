"""Extract per-instruction slopes. Frequency is nominal; no PMU counters are used."""
from check_model import model
import csv, statistics
def read(name):
    with open(name+'.csv') as f:
        return list(csv.DictReader(f))
def write(name,data):
    with open(name+'.csv','w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(data[0]))
        w.writeheader()
        w.writerows(data)
def triples(name, count, key):
    data=read(name)
    assert len(data)==count*3
    for i in range(0,len(data),3):
        a,b,c=data[i:i+3]
        assert int(a[key])<int(b[key])<int(c[key])
        slope=(float(c['us'])-float(a['us']))/(int(c[key])-int(a[key]))
        residual=float(b['us'])-float(a['us'])-slope*(int(b[key])-int(a[key]))
        assert slope>0
        yield a,slope*1650,residual

cube=[]
for source, count in [('rect',144),('holdout',80),('cube',32),('low',72)]:
    for r,cyc,mid in triples(source,count,'reps'):
        m,n,k,cores=[int(r[key]) for key in ('m','n','k','cores')]
        fmt=r.get('dtype','fp16')
        step={'fp16':16,'fp8':32,'mxfp8':32,'mxfp4':64}[fmt]
        expect=model(m,n,k*16//step)
        cube.append(dict(source=source,dtype=fmt,cores=cores,m=m,n=n,k=k,cycles=cyc,
                    tflops=cores*2*m*n*k*0.00165/cyc,predicted=expect,
                    err_pct=100*abs(expect-cyc)/cyc,mid_residual_us=mid))
    errors=[x['err_pct'] for x in cube if x['source']==source]
    print(source,len(errors),'median/max err %',statistics.median(errors),max(errors))
write('cube_summary',cube)
simd=[]
for r,cyc,mid in triples('simd_mix',72,'loops'):
    n,blocks=int(r['chains']),int(r['blocks'])
    ipc=8*n/cyc
    simd.append(dict(op=r['op'],blocks=blocks,chains=n,cycles_per_round=cyc/8,
                     vec_instructions_per_cycle=ipc,mid_residual_us=mid))
write('vector_summary',simd)
for x in simd:
    if x['blocks']==64 and x['chains'] in [1,16]:
        print(x['op'],x['chains'],round(x['cycles_per_round'],3),round(x['vec_instructions_per_cycle'],3))
assert len(read('quant'))==25 and all(float(x['max_abs'])==0 for x in read('quant'))
assert len(read('sweep'))==64 and len(read('cache'))==30 and len(read('mte'))==42
assert all(float(x['max_error'])<=.001 for x in read('simd_mix'))
