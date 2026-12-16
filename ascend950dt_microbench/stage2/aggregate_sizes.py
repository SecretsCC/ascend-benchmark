import csv,collections,statistics
g=collections.defaultdict(list)
for i in range(4):
    for x in csv.DictReader(open(f'sizes{i}.csv')):
        assert int(x['rank'])==i
        g[x['rows_per_peer'],x['pattern'],int(x['offrank_bytes'])].append(x)
assert len(g)==30
with open('sizes_summary.csv','w',newline='') as f:
    w=csv.writer(f)
    w.writerow(['rows_per_peer','pattern','bytes_per_rank','us','GBs_per_rank','min_us','max_us'])
    for (size,p,n),xs in g.items():
        assert len(xs)==4
        ts=[max(float(x[f'us{i}']) for x in xs) for i in range(7)]
        t=statistics.median(ts)
        w.writerow([size,p,n,t,n/t/1000,min(ts),max(ts)])
        print(size,p,round(t,2),round(n/t/1000,2))
