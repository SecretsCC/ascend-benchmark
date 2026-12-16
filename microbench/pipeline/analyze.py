"""Derive per-iteration time from a least squares line with free intercept."""
import csv, pathlib, collections
from statistics import mean
def fit(name):
    groups=collections.defaultdict(list)
    with open(name+'.csv') as f:
        rows=csv.DictReader(f)
        keys=rows.fieldnames[:rows.fieldnames.index('us')-1]
        for row in rows:
            groups[tuple(row[k] for k in keys)].append((int(row.get('loops') or row.get('reps')),float(row['us'])))
    data={}
    with open(name+'_fit.csv','w',newline='') as out:
        w=csv.writer(out)
        w.writerow(keys+['ns_per_step','cycles_per_step','intercept_us','r2'])
        for key,pts in groups.items():
            assert len(pts)==3 and len(set(x for x,y in pts))==3
            x0=mean(x for x,y in pts)
            y0=mean(y for x,y in pts)
            slope=sum((x-x0)*(y-y0) for x,y in pts)/sum((x-x0)**2 for x,y in pts)
            r2=1-sum((y-y0-slope*(x-x0))**2 for x,y in pts)/sum((y-y0)**2 for x,y in pts)
            unroll={'ub_index':8,'vector_ops':8*int(key[-1])}.get(name,1)
            ns=slope*1000/unroll
            data[key]=ns*1.65
            w.writerow([*key,ns,ns*1.65,y0-slope*x0,r2])
    return data
if __name__=='__main__':
    for name in ('mxload','pipebench','mxpipe','vector_ops','fences','duplex','ub_index','cv','bridge'):
        if not pathlib.Path(name+'.csv').exists():continue
        d=fit(name)
        print(name,len(d))
        for k,v in d.items():
            if '1' in k[1:2] and name not in ('mxpipe','fences'):continue
            if name in ('mxload','mxpipe') and k[-2]!='128':continue
            print('/'.join(k),round(v,3))
