"""Run beside the raw CSVs using only the Python standard library."""
import csv,collections,statistics,math
from model import predict
from statistics import median
def load(name):
    with open(name+'.csv') as f:return list(csv.DictReader(f))
def save(name,keys,rows):
    with open(name+'.csv','w',newline='') as f:
        w=csv.writer(f);w.writerow(keys.split());w.writerows(rows)
def linreg(pts):
    x,y=zip(*pts);xm=statistics.mean(x);ym=statistics.mean(y)
    slope=sum((a-xm)*(b-ym) for a,b in pts)/sum((a-xm)**2 for a in x)
    return slope,ym-slope*xm
def pct(v,q):
    v=sorted(v);i=(len(v)-1)*q
    return v[int(i)]+(i-int(i))*(v[math.ceil(i)]-v[int(i)])
def groups():return collections.defaultdict(list)
lat=groups()
for r in load('latency'):
    lat[r['dst'],r['op'],int(r['bytes'])].append((int(r['packets']),float(r['median_us'])))
save('serial_fit','dst op bytes us_per_packet intercept_us',[[*k,*linreg(v)] for k,v in lat.items()])
pp=groups()
for r in load('pong'):pp[r['mode'],int(r['bytes']),int(r['rounds'])].append(float(r['us']))
g=groups()
for (op,b,n),v in pp.items():g[op,b].append((n,median(v)))
save('pong_fit','mode bytes us_per_round intercept_us',[[*k,*linreg(v)] for k,v in g.items()])
values=[]; error=groups(); sat=groups()
def point(dataset,op,b,c,n,t,kind,peers):
    assert t>0
    m=predict(op,b,c,n,peers)
    p=m[kind+'_us']
    payload=c*n*b
    gb=payload*peers/(t*1000)
    err=100*(p/t-1)
    values.append([dataset,kind,op,b,c,n,peers,payload,t,gb,p,err])
    if dataset in ('sweep','ticks','fanout'):sat[dataset,op,b,peers].append((c,payload,n,gb))
    for part in ['all',op,'lt512' if b<512 else 'ge512']+(['ge4096'] if b>=4096 else []):
        error[dataset,part].append(abs(err))
for data in ['sweep','holdout','crosscheck','fanout']:
    for r in load(data):
        point(data,r['op'],int(r['bytes']),int(r.get('cores',r.get('cores_per_peer'))),int(r['packets']),float(r['median_us']),'event',int(r.get('peers',1)))
for data in ['ticks','unseen']:
    d=groups();obs=groups()
    for r in load(data):
        k=r['op'],int(r['bytes']),int(r['cores']),int(r['packets'])
        d[k].append(int(r['max_ticks']));obs[k].append(float(r['event_us']))
    calibration=groups()
    for k,v in d.items():
        assert len(v)==7
        a=median(v)
        calibration[k[:3]].append((a,median(obs[k])))
    rates=[1/linreg(v)[0] for v in calibration.values() if max(t[0] for t in v)>200000]
    print(data,'ticks/us',median(rates),'n',len(rates),'p10 p90',pct(rates,.1),pct(rates,.9))
    if data=='ticks':print('empty ticks',median(median(v) for k,v in d.items() if k[-1]==0))
    for (op,b,c,n),v in d.items():
        if n:point(data,op,b,c,n,median(v)/1000,'device',1)
save('predictions','dataset timing op bytes cores_per_peer packets_per_core peers bytes_per_peer measured_us measured_GBs predicted_us signed_pct',values)
save('errors','dataset scope points mean_abs_pct median_abs_pct p90_abs_pct p95_abs_pct worst_abs_pct',
     [[*k,len(v),statistics.mean(v),median(v),pct(v,.9),pct(v,.95),max(v)] for k,v in error.items()])
satout=[]
for (dataset,op,b,peers),rows in sat.items():
    for level in [.9,.95]:
        hits=[r for r in rows if r[3]>=level*50.25*peers]
        best=min(hits) if hits else (None,)*4
        small=min(hits,key=lambda x:(x[1],x[0])) if hits else (None,)*4
        satout.append([dataset,op,b,peers,level,max(x[-1] for x in rows),*best,*small])
save('saturation','dataset op bytes peers target peak_GBs fewest_cores_per_peer at_bytes_per_peer packets_per_core GBs alternative_cores_per_peer minimum_bytes_per_peer alt_packets_per_core alt_GBs',satout)

single=[]; fit=[];fixed=[]
for op in ('read','write'):
    a=[(b,t) for ds,_,o,b,c,n,_,_,t,*_ in values if ds=='ticks' and o==op and c==n==1 and b>=4096]
    slope,alpha=linreg(a)
    errs=[]
    for ds,_,o,b,c,n,_,sz,t,gb,*_ in values:
        if ds not in ('ticks','unseen') or o!=op:continue
        if c==n==1:
            est=alpha+b*slope
            if ds=='unseen' and b>=4096:errs.append(100*abs(est/t-1))
            single.append([ds,o,b,t,est if b>=4096 else ''])
        if ds=='ticks' and c==64 and sz==1048576:
            extra=(t-0.84-sz/50250)*1000/(n*c)
            fixed.append([o,b,t,gb,extra,extra*50.25])
    fit.append([op,alpha,1/slope/1000,len(errs),statistics.mean(errs),max(errs)])
save('packet_fit','op alpha_us asymptotic_GBs n_test mean_abs_pct worst_abs_pct',fit)
save('single','dataset op bytes measured_us fit_ge4096_us',single)
save('fixed','op bytes us GBs incremental_ns_per_packet equivalent_bytes',fixed)
