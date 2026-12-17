"""Rebuild the d167d18 coverage snapshot from the repository root with Python 3.9+."""
import csv, json, hashlib
from collections import Counter,defaultdict
from pathlib import Path
from functools import lru_cache

out = Path(__file__).resolve().parent
sha = 'd167d186a6f50e42b86bd2021e01b2f90c9d5237'
base = '88e904f8de3a8d5597ff684e6cf69f098367fde3'
root = Path('datasets/950dt-9582')
cat = json.loads(Path('datasets/catalog.json').read_text())
url = 'https://github.com/SecretsCC/ascend-benchmark/blob/'+sha+'/'
old = {'core','pipeline','mte','hccl','moe_components','mega_moe'}
M=1<<20
K=1024
if not __debug__:
    raise RuntimeError('Run without -O to enable validation')
# The report may be merged after the measurements. Pin the inputs, not the branch head.
snapshot = {
    Path('datasets/SHA256SUMS'): 'cdf432e70de7fd0467e3c02a03af9712f97f10772be67d5ae591b6c0ac013297',
    Path('datasets/catalog.json'): '14f8e917ba35f2dcf1744a06977bb47c1bc64a62db2fb78963e096b1890a7942',
    Path('operators/moe_projection/pilot.json'): '977f0215053a3f37089b786ef43765d306da6469814cb7a6ee8db084646f9579',
    out/'plans/v1.json': 'd03615aec23a0b1d7a39ca8e1177e89de1f777003bdfdc19e772a042082bfc62',
    out/'plans/v2.json': '70e5b07371f4a12e848c8276e2b707c93ce61445838d378d90d1b0f42937233f',
}
for path, expected in snapshot.items():
    if hashlib.sha256(path.read_bytes()).hexdigest()!=expected:
        raise SystemExit(f'{path} differs from the coverage snapshot. No CSVs were rewritten.')
archived=set()
for line in Path('datasets/SHA256SUMS').read_text().splitlines():
    digest,name=line.split(maxsplit=1)
    assert hashlib.sha256(Path(name).read_bytes()).hexdigest()==digest, name
    archived.add(Path(name))

def read_path(f):
    with open(f,newline='',encoding='utf-8-sig') as fp:
        return list(csv.DictReader(fp))

@lru_cache(None)
def data(s,n,folder='raw'):
    return read_path(root/s/folder/(n+'.csv'))

def save(name,items):
    with (out/name).open('w',newline='',encoding='utf-8-sig') as f:
        w=csv.DictWriter(f,fieldnames=list(items[0]),lineterminator='\n')
        w.writeheader()
        w.writerows(items)

def tfields(row,cols):
    return tuple(int(row[k]) for k in cols.split())

pilot=json.loads(Path('operators/moe_projection/pilot.json').read_text())['cases']
pilotmap={c['id']:c for c in pilot}
assert set(pilotmap)=={r['id'] for r in data('moe_projection','summary','derived')}
sweep={r['shape'] for r in data('core','sweep') if r['op']=='bf16'}
bridge={(r['op'],int(r['cores'])) for r in data('pipeline','bridge_fit','derived')}
legacy_copy={tfields(r,'payload_MiB blocks tile_KiB slots') for r in data('core','mte')}
legacy_moe={(r['op'],int(r['rows']),r['profile']) for r in data('moe_components','gmm')}
sizes={(int(r['rows_per_peer']),r['pattern']) for r in data('hccl','sizes_summary','derived')}
gmm=defaultdict(set)
for row in data('moe_projection','F2'):
    h=tuple(pilotmap[row['id']]['params']['rows_by_expert'])
    gmm[(*tfields(row,'m k n groups'),h)].add('moe_projection/raw/F2.csv')
for row in data('moe_tail','summary','derived'):
    h=(int(row['rows_per_expert']),)*int(row['groups'])
    gmm[(*tfields(row,'m k n groups'),h)].add('moe_tail/derived/summary.csv')
for op in ['gate_up','down']:
    for row in data('moe_routing',op):
        h=tuple(map(int,row['histogram'].split('|')))
        gmm[(*tfields(row,'m k n groups'),h)].add('moe_routing/raw/'+op+'.csv')

mem=defaultdict(set)
def addmem(file,mode,c,d,t,sets,work,slots):
    assert d*sets*(1+(mode=='copy'))==work
    direction={'read':'gm_ub','write':'ub_gm','copy':'copy'}[mode]
    mem[direction,c,d,t,sets,work].add((slots,file))
for r in data('moe_projection','rotate'):
    addmem('moe_projection/raw/rotate.csv','copy',*tfields(r,'aiv payload_B tile_B sets working_B slots'))
for mode in ('read','copy','write'):
    for pre in ('','confirm_'):
        for r in data('gm_bandwidth',pre+mode):
            addmem('gm_bandwidth/raw/'+pre+mode+'.csv',mode,*tfields(r,'aiv payload_B tile_B sets active_B slots'))
for r in data('gm_access','summary','derived'):
    if r['phase']!='scale':continue
    assert all(int(r[k])==0 for k in ['src_pad','dst_pad','src_off','dst_off']) and int(r['stripe'])==1 and r['mib']==r['slot_mib']
    c,d,t,sets,total,slots=tfields(r,'cores payload_B tile_kib sets counted_B slots')
    addmem('gm_access/raw/scale_'+r['mode']+'.csv',r['mode'],c,d,t*K,sets,sets*total,slots)

peer=defaultdict(set)
for file,pair in [('ticks',(6,7)),('unseen',(0,1)),('sweep',(6,7)),('crosscheck',(0,1)),('holdout',(6,7))]:
    for r in data('mte',file):
        peer[pair,r['op'],*tfields(r,'bytes cores packets')].add('mte/raw/'+file+'.csv')
tags=['先导ID','新增同参','锚点重合','槽位不同','历史参考','无对应']
def classify(case):
    g,p,cid=case['group'],case['params'],case['id']
    if cid in pilotmap:
        assert p==pilotmap[cid]['params']
        return tags[0], 'moe_projection/derived/summary.csv', '实测表保留原 ID'
    if g=='S1':
        if p['weights']=='same' and f"{p['M']}x{p['K']}x{p['N']}" in sweep:
            return tags[4],'core/raw/sweep.csv','旧 BF16 同形状，未按新预热和权重方案重测'
    if g=='S3':
        num=p['active_aiv_per_group']
        op=p['direction'].replace('_to_','_')+('_one' if num==1 else '_both')
        if p['bytes_per_active_aiv']==32768 and (op,p['aic_groups']) in bridge:
            if num==2 and p['aic_groups']==1:
                return tags[2],'moe_projection/raw/bridge.csv','对应 R0-00'+('3' if op.startswith('l1') else '2')+'，缺同总量单路对照'
            return tags[4],'pipeline/derived/bridge_fit.csv','旧固定 32 KiB/路，未形成同总量成对比较'
    if g=='S4' and p['mode']=='transfer_only' and p['bytes_per_aiv']==32768:
        return tags[4],'pipeline/raw/duplex.csv','纯搬运工作集有历史参考，未配套 VADD 五模式'
    if g=='S5':
        profile={'uniform':'uniform','tail':'jitter'}.get(p['profile'])
        if (p['layer'],p['total_rows'],profile) in legacy_moe:
            return tags[4],'moe_components/raw/gmm.csv','旧 16 组同规模基线，未按新协议采集'
    if g in ('F2','F3') and p['weight_path']=='mxfp8_e5m2' and p['out']=='bf16':
        key=p['total_rows'],p['K'],p['N'],p['experts_local'],tuple(p['rows_by_expert'])
        if key in gmm:
            return tags[1],'; '.join(sorted(gmm[key])),'总行数、K/N、专家数和有序行数直方图一致'
    if g=='B1' and p['path'] in ('l1_l0a','l1_l0b') and p['element_shape']==[128,128]:
        return tags[4],'pipeline/raw/pipebench.csv','固定 128×128 块，旧协议'
    if g in ('B2','B3'):
        size=p['logical_payload_B']
        tile=p.get('tile_max_B',p.get('packet_B'))
        if p['addresses']=='rotate':
            key=p['direction'],p['aiv'],size,tile,p['address_sets'],p['working_set_B']
            if key in mem:
                found=mem[key]
                same=sorted(f for s,f in found if s==p['slots'])
                assert p['timing']=='acl_event' and p.get('tail_B',0)==(size//p['aiv'])%tile
                if same:
                    return tags[1],'; '.join(same),'方向、核数、载荷、分块、轮换组数、工作集、槽位和 Event 一致'
                return tags[3],'; '.join(sorted({f for s,f in found})),'计划 2 槽，实测 '+','.join(map(str,sorted({s for s,f in found})))+' 槽；作为对照，不能等同原设计'
        elif p['direction']=='copy' and (size/M,p['aiv'],tile/K,p['slots']) in legacy_copy:
            return tags[4],'core/raw/mte.csv','旧同址 Copy 摘要，缺原始七轮'
    if g in ('M1','M4','B4'):
        if g=='B4':
            key=tuple(p['pair']),p['op'],p['packet_B'],p['aiv'],p['packets_per_aiv']
        else:
            key=(p['initiator'],p['peer']),p['direction'],p['packet_bytes'],p['aiv'],p['packets_per_aiv']
        if key in peer:
            return tags[4],'; '.join(sorted(peer[key])),'旧卡对、方向、包长、核数和每核包数有交集，未按新双计时与校验方案复测'
    if g=='M2' and p['physical_order']==[0,1,6,7] and (p['rows_per_peer'],p['pattern']) in sizes:
        return tags[4],'hccl/derived/sizes_summary.csv','原四卡组同规模，未复测第二组和八卡'
    return tags[5],'','本次未匹配到指定条件，可能存在同通路或不同形状的历史实测'

groups={g:label for g,label in [
    ('R0','回归锚点'),('S1','旧 BF16 小 M 与权重复用'),('S2','固定块与任务尾波'),('S3','同总量 L1 ↔ UB 单双路'),
    ('S4','MTE2/3 与 VADD 重叠'),('S5','16 专家 GMM'),('F1','BF16 文本投影'),('F2','路由专家 GMM 与 FP4 探测'),
    ('F3','均匀专家行数边界'),('B1','片上分块与方向'),('B2','GM 搬运与地址复用'),('B3','固定总量与分块'),
    ('B4','单卡对 8/10 KiB 双计时'),('B5','AIC 侧搬运'),('M1','有序卡对 8 KiB'),('M2','HCCL 8 KiB 行'),
    ('M3','逐调用长尾'),('M4','有序卡对 10 KiB'),('M5','HCCL 10 KiB 行')]}
rollups=[]
for ver in ['v1','v2']:
    p=json.loads((out/'plans'/(ver+'.json')).read_text())
    assert p['base_commit']==base
    rows=[]
    for c in p["cases"]:
        g=c['group']
        status,paths,reason=classify(c)
        first=paths.split(';')[0]
        link=url+str(root)+'/'+first if paths else ''
        q=c['params']
        rows.append(dict(plan=ver,case_id=c['id'],group=g,topic=groups[g],role=c['role'],pilot=int(c['id'] in p['pilot_ids']),
                         status=status,reason=reason,evidence=paths,link=link,
                         op=q.get('op',q.get('direction',q.get('path',q.get('operation',q.get('link',''))))),
                         m=q.get('M',q.get('total_rows','')),k=q.get('K',''),n=q.get('N',''),ep=q.get('EP_shape_only',''),
                         profile=q.get('profile',''),aiv=q.get('aiv',''),payload_B=q.get('logical_payload_B',q.get('per_peer_B',q.get('one_way_bytes',''))),
                         addresses=q.get('addresses',''),params=json.dumps(q,ensure_ascii=False,separators=(',',':'))))
    assert len(rows)==len({r["case_id"] for r in rows})==p['summary']['total']
    save(ver+'_cases.csv',rows)
    for g in groups:
        section=[r for r in rows if r["group"]==g]
        if not section:continue
        counts=Counter(r['status'] for r in section)
        rollups.append(dict(plan=ver,group=g,topic=groups[g],planned=len(section),**{tag:counts[tag] for tag in tags}))
    print(ver,Counter(r['status'] for r in rows),'holdouts visible',[(r['case_id'],r['status']) for r in rows if r['role']=='holdout' and r['status'] not in (tags[4],tags[5])])
    if ver=='v2':
        assert sum(x['status']==tags[0] for x in rows)==23
        print('lookup',Counter((r['group'],r['status']) for r in rows if r['status']!=tags[5]))
save('group_summary.csv',rollups)
index=[]
for s,spec in cat['suites'].items():
    for file in sorted((root/s).rglob('*')):
        if file not in archived:continue
        sub=file.relative_to(root/s).parts[0]
        num=len(read_path(file)) if file.suffix=='.csv' else ''
        index.append(dict(suite=s,topic=spec['title'],release='主线已有' if s in old else '测试分支新增',
                          cann=spec['cann'],devices='/'.join(map(str,spec['devices'])),kind=sub,
                          path=str(file),csv_rows=num,link=url+str(file),guide=url+spec['source']+'/README.md'))
save('data_index.csv',index)
print('files',len(index),'raw rows',sum(int(x['csv_rows']) for x in index if x['kind']=='raw'))
