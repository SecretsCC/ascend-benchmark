import csv,json,statistics,math
from pathlib import Path

def read(name):
    with open(name+'.csv', newline='') as f:
        return list(csv.DictReader(f))

def times(row):
    t=[float(row['us'+str(i)]) for i in range(7)]
    if not all(math.isfinite(x) and x>0 for x in t):
        raise ValueError('bad timing')
    return t

def mad(t):
    m=statistics.median(t)
    return statistics.median(abs(x-m) for x in t)/m*100

def line(x,y):
    a=statistics.mean(x)
    b=statistics.mean(y)
    s=sum((i-a)*(j-b) for i,j in zip(x,y))/sum((i-a)**2 for i in x)
    r=1-sum((i*s-a*s+b-j)**2 for i,j in zip(x,y))/sum((j-b)**2 for j in y)
    return s*1000, b-s*a, r

def anchors():
    cases=json.loads(Path('pilot.json').read_text())['cases']
    for c in cases:
        if c['group']!='R0':continue
        p=c['params']
        op=p['operation']
        if op=='bf16_mm':
            rows=read('R0')
            assert len(rows)==1 and rows[0]['id']==c['id']
            vals=times(rows[0])
            value=2*8192**3/1e6/statistics.median(vals)
            extra=dict(us=statistics.median(vals))
        else:
            if op=='mxfp4_double':
                rows=[r for r in read('mxpipe') if int(r['k'])==p['K'] and r['depth']=='2' and r['dtype']=='mxfp4']
            else:
                rows=[r for r in read('bridge') if r['op']==op and r['cores']=='1']
            assert len(rows)==3
            steps=[int(r['reps']) for r in rows]
            slope,base,r2=line(steps,[statistics.median(times(r)) for r in rows])
            assert slope>0
            cycles=slope*1.65
            value=cycles if op=='mxfp4_double' else 65536/cycles
            extra=dict(ns_step=slope,cycles=cycles,intercept_us=base,r2=r2)
        yield dict(id=c['id'],name=op,metric=p['metric'],value=value,archived=p['archived'],
                   change_pct=100*(value/p['archived']-1),max_mad_pct=max(mad(times(r)) for r in rows),**extra)

if __name__=='__main__':
    r=list(anchors())
    assert len(r)==5
    Path('anchors.json').write_text(json.dumps(r,indent=2)+'\n')
    for a in r:
        print(a['id'],a['name'],round(a['value'],4),a['metric'],'delta%',round(a['change_pct'],3),'mad%',round(a['max_mad_pct'],3))
    if any(abs(x['change_pct'])>5 or x['max_mad_pct']>3 for x in r):
        raise SystemExit('Review anchors before expansion')
