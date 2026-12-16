"""Recompute the 23 results from raw timings in this directory, without torch."""
import csv
import json
import math
import statistics
from pathlib import Path
from anchor import anchors, mad, read, times

plan=json.loads(Path('pilot.json').read_text())
cases={c['id']:c for c in plan['cases']}
results={}
def add(case_id, metric, value, scope, dispersion, **extra):
    assert case_id not in results and case_id in cases and value>0
    results[case_id] = dict(id=case_id,metric=metric,value=value,scope=scope,mad_pct=dispersion,**extra)

for r in anchors():
    attrs=dict(baseline=r['archived'],delta_pct=r['change_pct'])
    if 'us' in r:attrs['median_us']=r['us']
    else:attrs.update(ns_step=r['ns_step'],r2=r['r2'])
    add(r['id'],r['metric'],r['value'],r['name'],r['max_mad_pct'],**attrs)
for r in read('R0')+read('F1')+read('F2'):
    t=times(r)
    u=statistics.median(t)
    m,k,n,g=map(int,(r['m'],r['k'],r['n'],r['groups']))
    cid=r['id']
    p=cases[cid]['params']
    assert m==p.get('M',p.get('total_rows')) and k==p['K'] and n==p['N'] and g==p.get('experts_local',1)
    assert float(r['max_abs'])==0.0 and int(r['validated'])>0
    if cid.startswith('F2'):
        assert float(r['scale_max_abs'])==0.0
    if cid.startswith('R0'):continue
    add(cid,'TFLOPS',2*m*k*n/u/1e6,p['op'],mad(t),median_us=u,min_us=min(t),max_us=max(t),
        m=m,k=k,n=n,groups=g,rows_per_group=m//g,validated=r['validated'])
for r in read('rotate'):
    t=times(r)
    u=statistics.median(t)
    b=int(r['payload_B'])
    cid,= [name for name,c in cases.items() if c['params'].get('logical_payload_B')==b]
    p=cases[cid]['params']
    assert int(r['sets'])==p['address_sets'] and int(r['aiv'])==p['aiv'] and int(r['slots'])==p['slots']
    assert int(r['working_B'])==p['working_set_B'] and int(r['verified_B'])==b*p['address_sets']
    assert int(r['tile_B'])==p['tile_max_B'] and int(r['iterations'])%int(r['sets'])==0
    add(cid,'GB/s',p['counted_bytes']/u/1000,'GM->UB->GM',mad(t),median_us=u,
        min_us=min(t),max_us=max(t),payload_B=b,validated=r['verified_B'])
assert results.keys()==cases.keys() and len(results)==23
with open('summary.csv','w',newline='') as f:
    w=csv.DictWriter(f,fieldnames=['id','scope','metric','value','median_us','min_us','max_us','ns_step','mad_pct','baseline','delta_pct','r2','m','k','n','groups','rows_per_group','payload_B','validated'])
    w.writeheader()
    for cid in cases:
        r=results[cid]
        w.writerow(r)
        print(cid, r['scope'], f"{r['value']:.4f}",r['metric'], 'relative MAD %',round(r['mad_pct'],3))
