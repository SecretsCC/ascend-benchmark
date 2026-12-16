import csv
from html import escape
from pathlib import Path
d=Path(__file__).parent
W,H=2000,1870
with (d.parents[1] / 'datasets' / '950dt-9582' / 'pipeline' / 'derived' / 'onchip.csv').open(encoding='utf-8') as f:
    bw = {r['op']: r for r in csv.DictReader(f)}

def metric(op, key='single_B_per_cycle', digits=2):
    return f'{float(bw[op][key]):.{digits}f}'

o=[]
put=o.append
ink='#102D44';sub='#476079';muted='#557088';border='#CFDFE9';paper='#F5F8FB'
blue='#125D99';bf='#E4F1FD';bs='#81B5DE';teal='#006D62';tf='#DDF5EE';ts='#5BB7A4'
amber='#8D5102';af='#FFF0CF';ass='#E5B65D';wire='#3E607A';vio='#7945BD';white='#FFFFFF'
put(f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}" role="img" aria-labelledby="title desc">')
put('<title id="title">昇腾 950DT 微架构 · 9582</title><desc id="desc">双计算 Die，共 32 个 Cube 和 64 个 Vector。下图展开一组的 MTE 数据通路、矩阵与向量流水、片上直连和实测吞吐。</desc>')
put('<defs>')
for k,c in [('arr',wire),('cv',vio),('light','#8FB2CB'),('sea',teal)]:
    put(f'<marker id="{k}" orient="auto-start-reverse" markerWidth="11" markerHeight="11" refX="9.4" refY="5.5" viewBox="0 0 11 11" markerUnits="userSpaceOnUse"><path d="M0 0 L10.4 5.5 0 11 Z" fill="{c}"/></marker>')
put('</defs>')
font="PingFang SC, Hiragino Sans GB, Microsoft YaHei, Noto Sans CJK SC, WenQuanYi Zen Hei, sans-serif"
latin="Helvetica Neue, Arial, "+font
def txt(x,y,v,s=22,c=ink,w=500,a='start',ls=0,ff=None):
    put(f'<text x="{x}" y="{y}" fill="{c}" font-size="{s}" text-anchor="{a}" font-family="{ff or latin}" font-weight="{w}" letter-spacing="{ls}">{escape(str(v))}</text>')
def mid(x,y,v,s=22,c=ink,w=500):txt(x,y,v,s,c,w,'middle')
def end(x,y,v,s=22,c=ink,w=500):txt(x,y,v,s,c,w,'end')
def box(x,y,w,h,f=white,b='none',r=12,bw=1.7):
    put(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{r}" fill="{f}" stroke="{b}" stroke-width="{bw}"/>')
def circle(x,y,r,f):put(f'<circle cx="{x}" cy="{y}" r="{r}" fill="{f}"/>')
def path(v,c=wire,width=3,ar='end',k='arr',dash=''):
    opts=(' marker-start="url(#'+k+')"') if ar in ('start','both') else ''
    if ar in ('end','both'):opts+=' marker-end="url(#'+k+')"'
    if dash:opts+=f' stroke-dasharray="{dash}"'
    put(f'<path d="{v}" fill="none" stroke="{c}" stroke-width="{width}" stroke-linejoin="round" stroke-linecap="round"{opts}/>')
def ln(x1,y1,x2,y2,c=border,width=1.6):
    path(f'M{x1} {y1} L{x2} {y2}',c,width,'')
def flow(x,y,z,both=False):
    path(f'M{x} {y} H{z}',ar='both' if both else 'end')
def chip(x,y,t,w=108):
    box(x-w/2,y-21,w,42,af,ass,10,1.8)
    mid(x,y+7,t,21,amber,700)
def mem(x,y,w,h,name,sz):
    box(x,y,w,h,bf,bs,12)
    mid(x+w/2,y+h/2-3,name,25,blue,700)
    mid(x+w/2,y+h/2+24,sz,20,blue,500)
def sec(n,x,y,t):
    txt(x,y,n,23,blue,700)
    ln(x+45,y-20,x+45,y+4,'#A6BBCB',2)
    txt(x+64,y,t,27,ink,700)
def tile(x,y,p=8):
    for j in range(4):
        for i in range(4):
            box(x+i*p,y+j*p,p-1.8,p-1.8,('#77D8C2' if i+j<4 else '#28AB93'),r=1)
def cvlabel(x,y,w,t):
    box(x-w/2,y-17,w,34,'#F2ECFF','#CEB8EB',8,1.2)
    mid(x,y+7,t,20,vio,650)
box(0,0,W,H,'#FAFCFE',r=0)
box(0,0,W,9,ink,r=0)
box(60,42,9,51,teal,r=3)
txt(89,85,'昇腾 950DT 微架构',48,ink,750)
ln(534,48,534,91,'#AEC2D3',2)
txt(564,82,'9582',34,muted,600)
end(1938,62,'第三代 DaVinci   /   NPU Arch 3510',24,ink,650)
end(1938,96,'标称频率 1.65 GHz     ·     32 AIC  +  64 AIV',21,sub,500)
ln(60,122,1940,122)
sec('01',60,168,'整卡逻辑架构')
end(1940,168,'双计算 Die 共享统一地址空间，跨 Die 的 L2 一致性由硬件维护',21,sub,500)
# Chip overview
for x,w in [(60,340),(470,415),(955,586),(1611,329)]:
    box(x,194,w,154,white,border,15,2)
for x,z in [(401,469),(886,954),(1542,1610)]:flow(x,271,z,True)
for i in range(4):
    box(85,231+i*18,58,14,('#246EAE' if i==0 else '#99C4E5'),r=3)
txt(165,237,'HBM',28,ink,700)
txt(165,277,'96 GiB',28,blue,700)
txt(165,313,'标称 4 TB/s',21,sub)
txt(497,237,'分布式 L2 Cache',26,ink,700)
txt(497,277,'128 MiB',28,blue,700)
txt(497,313,'512 B 缓存行  /  128 B 扇区',20,sub)
for i in range(4):
    box(790+i*15,226,11,53,'#C8E2F6' if i else '#579ACB',r=3)
for i in range(2):
    x=979+i*90
    box(x,222,78,73,'#EDF6F7','#95C6C4',8,1.5)
    for j in range(4):
        for l in range(4):
            box(x+10+l*15,231+j*14,13,12,'#76C9B5' if (j+l)%2 else '#258B81',r=2)
    mid(x+39,321,'Die '+str(i),18,sub,600)
txt(1176,237,'32 组 AI Core',27,ink,700)
txt(1176,277,'1 Cube  +  2 Vector',26,teal,700)
txt(1176,313,'每组独立的矩阵与向量流水',20,sub)
txt(1636,237,'I/O 与互联',26,ink,700)
txt(1636,277,'CCU  /  SDMA',25,ink,650)
txt(1636,313,'Unified Bus  ·  PCIe 5.0',20,sub)
# Legend
sec('02',60,406,'单组 AI Core 数据通路')
for x,c,t in [(1070,blue,'存储'),(1195,teal,'计算'),(1320,'#DB9424','搬运')]:
    box(x,387,19,19,c,r=4)
    txt(x+30,404,t,21,sub,600)
flow(1443,397,1492)
txt(1505,404,'数据流',21,sub,600)
path('M1640 397 H1690',vio,3.5,'end','cv')
txt(1704,404,'Cube–Vector 直连',21,vio,600)
# Panels
box(60,440,200,709,ink,r=17)
box(286,440,1654,324,'#F1F6FA',border,16,1.8)
box(304,854,1636,302,'#D8E8E7','#ACCCCD',16,1.8)
box(286,836,1636,302,'#F1F8F7','#BEDAD8',16,1.8)
box(310,460,86,38,ink,r=8)
mid(353,486,'AIC',22,white,750)
txt(413,487,'矩阵核  × 1',26,ink,700)
end(1908,486,'Scalar  指令调度     /     MTE2     ·     MTE1     ·     MMAD     ·     Fixpipe',20,sub,550)
# Access trunk
mid(160,522,'全局存储',26,white,650)
mid(160,559,'GM / L2',26,'#ADDBF6',650)
for yy in [607,740,955,1060]:
    circle(248,yy,4,'#98BFD8')
for j in range(4):
    for i in range(4):
        box(102+i*30,766+j*17,24,12,'#51819E' if i+j>2 else '#90C1DB',r=2)
mid(160,875,'跨核共享',21,'#CAE1F1',500)
mid(160,905,'统一寻址',21,'#CAE1F1',500)
# Cube path
flow(260,607,455)
chip(355,607,'MTE2',112)
box(455,522,204,170,bf,bs,12)
mid(557,570,'L1 Buffer',27,blue,700)
mid(557,606,'512 KiB',24,blue,600)
ln(477,624,637,624,'#B0D3EB')
mid(557,662,'输入分块',21,sub,550)
for yy,n in [(561,'L0A'),(653,'L0B')]:
    path(f'M749 607 V{yy} H839')
    mem(839,yy-38,180,76,n,'64 KiB')
    flow(1019,yy,1081)
ln(659,607,748,607,wire,3)
chip(749,607,'MTE1',108)
mid(749,695,metric('load_ab', digits=0)+' B/cycle',18,amber,700)
box(1081,522,330,170,teal,r=12)
tile(1106,548,11)
txt(1166,565,'Cube  /  MMAD',26,white,700)
txt(1166,597,'矩阵乘累加',20,'#C9F2E9',500)
ln(1106,615,1386,615,'#3E958B')
mid(1246,648,'16 × 16 × K₀',26,white,700)
mid(1246,676,'等效每核每周期',18,'#D4F1ED',500)
flow(1411,607,1473)
box(1473,538,190,138,bf,bs,12)
mid(1568,580,'L0C',27,blue,700)
mid(1568,615,'256 KiB',23,blue,600)
mid(1568,650,'FP32 累加',19,sub,550)
flow(1663,607,1747)
chip(1819,607,'Fixpipe',144)
mid(1819,566,'格式转换',20,sub,550)
# Main write path and direct paths
path('M1819 628 V740 H260',wire,3,'end')
box(1027,722,242,35,'#F1F6FA',r=4)
mid(1148,747,'矩阵结果回写 GM',20,sub,600)
path('M532 692 V927','#FAFCFE',11,'')
path('M532 692 V927',vio,3.8,'both','cv')
path('M1819 704 H1878 V800 H705 V927',vio,3.8,'end','cv')
circle(1819,704,5,vio)
cvlabel(487,800,402,'双 AIV   L1→UB '+metric('l1_ub_both', digits=0)+'  /  UB→L1 '+metric('ub_l1_both', digits=0)+' B/cycle')
cvlabel(1325,800,510,'L0C → Fixpipe → UB    '+metric('fix_ub', digits=0)+' B/cycle')
# Two identical vector cores in projection
box(310,857,86,38,teal,r=8)
mid(353,883,'AIV',22,white,700)
txt(415,884,'× 2',26,ink,700)
txt(772,883,'向量核  ·  每核独立 UB 与寄存器',25,ink,650)
end(1889,882,'Scalar  指令调度     /     MTE2     ·     MTE3     ·     SIMD     ·     SIMT',20,sub,550)
flow(260,955,455)
chip(355,955,'MTE2',112)
flow(455,1060,260)
chip(355,1060,'MTE3',112)
box(455,927,304,174,bf,bs,12)
mid(607,965,'Unified Buffer',25,blue,700)
mid(607,999,'物理 256 KiB',23,blue,650)
ln(479,1018,735,1018,'#B0D3EB')
mid(607,1053,'16 Bank  ·  8 组',20,sub,600)
mid(607,1082,'配置 248 KiB  /  ACL 216 KiB',17,sub)
for yy,mode,msg in [(965,'SIMD','向量寄存器  ·  256 B'),(1063,'SIMT','寄存器组  ·  32 线程 / Warp')]:
    flow(759,yy,848,True)
    box(848,yy-39,434,78,white,'#A3C6D9',11,1.8)
    box(865,yy-21,96,42,blue,r=7)
    mid(913,yy+7,mode,21,white,700)
    txt(980,yy+8,msg,21,ink,600)
    flow(1282,yy,1362,True)
box(1362,926,256,176,teal,r=12)
mid(1490,972,'Vector',28,white,700)
mid(1490,1008,'向量执行单元',21,'#D1F3ED',500)
ln(1387,1028,1593,1028,'#4C9D93')
mid(1490,1060,'64 × FP32',21,white,650)
mid(1490,1087,'128 × FP16',21,white,650)
ln(1648,927,1648,1102,'#C8DFDD',2)
txt(1672,952,'每 AIV 实测',21,teal,700)
txt(1672,980,'FP32 峰值指令 / 周期',18,sub,500)
for y,ins,val in [(1020,'VADD','2.00'),(1057,'VMUL','2.00'),(1094,'VMULA','1.00')]:
    txt(1672,y,ins,20,ink,650)
    end(1886,y,val,22,teal,700)
# Measurements
sec('03',60,1217,'单卡实测')
txt(295,1217,'8192³ GEMM  ·  BF16 输出  ·  7 批计时取中位数',21,sub,500)
end(1940,1217,'K₀ 为 L0 常驻 MMAD 实测推断的等效 K 步长',20,sub,500)
box(60,1240,1880,135,ink,r=15)
for i,(t,n,k) in enumerate([('BF16','430.61',16),('FP8  E4M3','845.67',32),('MXFP8  E4M3','856.02',32),('MXFP4  E2M1','1,684.70',64)]):
    x=60+i*470
    if i:ln(x,1264,x,1351,'#3C586C',1.6)
    txt(x+32,1283,t,23,'#CDDFEF',650)
    end(x+435,1283,'K₀ = '+str(k),21,'#ABD9D1',600)
    txt(x+32,1343,n,44,white if i!=3 else '#8BE6CF',700)
    end(x+435,1342,'TFLOPS',22,'#A9C4D9',600)
# Keep the single-group measurements separate from 32-group throughput.
sec('04',60,1432,'片上搬运带宽')
end(1940,1432,'单组按 1 个 AIC 或其配对组计，双 AIV 为两路合计     ·     全卡为 32 组并行实测',21,sub)
for x,ops,color in [
    (60, ['load_a','load_b','load_ab','fix_ub','fix_ub_ack'], blue),
    (1010, ['l1_ub_one','l1_ub_both','ub_l1_one','ub_l1_both'], teal),
]:
    box(x,1460,930,314,white,border,15)
    txt(x+26,1500,'通路',21,sub,650)
    for pos,label in [(533,'单组 GB/s'),(730,'单组 B/cycle'),(902,'全卡 TB/s')]:
        end(x+pos,1500,label,21,sub,650)
    ln(x+24,1518,x+906,1518)
    for j,op in enumerate(ops):
        y=1553+48*j
        txt(x+26,y,bw[op]['path'],23,ink,600)
        end(x+533,y,metric(op,'single_GBs'),24,ink,600)
        end(x+730,y,metric(op),25,color,700)
        end(x+902,y,metric(op,'full_TBs'),24,ink,600)
    if x==1010:
        ln(x+24,1718,x+906,1718)
        txt(x+26,1749,'B/cycle 为单组每等效周期的有效字节数，按标称 1.65 GHz 折算。',20,sub)
txt(60,1825,'依据  /  华为《昇腾 950 NPU 架构白皮书》图 4-1、表 3-1、表 4-2  ·  CANN 9.3.0 设备查询与单卡微基准',18,sub,500)
end(1940,1825,'逻辑数据通路示意  ·  省略部分控制与辅助单元',18,sub,500)
put('</svg>')
(d/'Ascend950DT.svg').write_text('\n'.join(o),encoding='utf-8')
