"""Combine same-round four-rank maxima, then take medians."""
import csv,collections,statistics
data=collections.defaultdict(list)
for r in range(4):
    for row in csv.DictReader(open(f'comm{r}.csv')):
        assert int(row['rank'])==r
        data[row['tokens'],row['scenario'],row['action']].append(row)
assert len(data)==27
with open('communication.csv','w',newline='') as f:
    w=csv.writer(f)
    w.writerow(['tokens','scenario','action','mean_send_mib','max_send_mib','max_recv_mib','us','min_us','max_us']+[f'max_rank_us{i}' for i in range(7)])
    for k,v in data.items():
        assert len(v)==4
        tx=[float(x['offrank_bytes'])/2**20 for x in v]
        rx=[float(x['recv_offrank_bytes'])/2**20 for x in v]
        if k[-1]=='compute':tx=rx=[0]
        assert sum(tx)==sum(rx)
        ts=[max(float(x[f'us{i}']) for x in v) for i in range(7)]
        w.writerow([*k,statistics.mean(tx),max(tx),max(rx),statistics.median(ts),min(ts),max(ts),*ts])
        print(*k,round(statistics.mean(tx),2),round(statistics.median(ts),2),round(min(ts),2),round(max(ts),2))
