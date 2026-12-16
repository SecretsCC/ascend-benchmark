"""Render the six measured copy points, keeping payload positions logarithmic."""
import csv
import math
from pathlib import Path

with open('bandwidth.csv', newline='') as f:
    rows = list(csv.DictReader(f))
assert [int(r['payload_B']) for r in rows] == [65536, 1048576, 16777216, 67108864, 134217728, 536870912]
svg = ['<svg xmlns="http://www.w3.org/2000/svg" width="1040" height="464" viewBox="0 0 1040 464" role="img" aria-labelledby="title desc">',
       '<title id="title">昇腾 950DT 单卡轮换 Copy 实测带宽</title>',
       '<desc id="desc">横轴为对数刻度。每个点为七轮中位数，竖线为全距，虚线为样本最高值的百分之九十五。</desc>',
       '<rect width="1040" height="464" rx="10" fill="#ffffff"/>',
       '<g font-family="Inter,Arial,PingFang SC,Microsoft YaHei,sans-serif" fill="#13283f">']
def label(x,y,t,size=15,anchor='middle',weight=400,color='#223e55'):
    svg.append(f'<text x="{x:.2f}" y="{y:.2f}" font-size="{size}" text-anchor="{anchor}" font-weight="{weight}" fill="{color}">{t}</text>')
def line(x1,y1,x2,y2,c='#d8e0e5',w=1,d=''):
    svg.append(f'<line x1="{x1:.2f}" y1="{y1:.2f}" x2="{x2:.2f}" y2="{y2:.2f}" stroke="{c}" stroke-width="{w}" {d}/>')
def x(r):
    return 100+(math.log2(int(r['payload_B']))-16)*66
def y(v):
    return 375 - float(v)*0.08
label(38,39,'昇腾 950DT   /   单卡轮换 Copy',24,'start',650)
label(38,67,'GM → UB → GM     ·     64 AIV     ·     一读一写合计 GB/s     ·     七轮中位数与全距',16,'start')
for t in (0,500,1000,1500,2000,2500,3000,3500):
    line(88,y(t),971,y(t))
    label(72,y(t)+5,t,14,'end')
ref = max(float(r['GBps']) for r in rows) * .95
line(88,y(ref),971,y(ref),'#ad6223',1.6,'stroke-dasharray="6 5"')
label(117,y(ref)-8,f'本轮最高值的 95%   ·   {ref:,.0f} GB/s',15,'start',550,'#99501b')
for a,b in zip(rows,rows[1:]):
    line(x(a),y(a['GBps']),x(b),y(b['GBps']),'#04766e',3)
for r,offset in zip(rows,(0,4,8,10,11,13)):
    cx, cy = x(r),y(r['GBps'])
    line(cx,375,cx,381,'#6a8191')
    label(cx,402,'64 KiB' if not offset else f'{2**(offset-4)} MiB',15)
    svg.append(f'<circle cx="{cx}" cy="{cy}" r="5.4" fill="#04766e"/>')
    line(cx,y(r['fastest_GBps']),cx,y(r['slowest_GBps']),'#193b50',2)
    label(cx,cy+23 if offset==8 else cy-13,f'{float(r["GBps"]):,.1f}',16,'middle',650,'#075e58')
label(530,439,'单次输入载荷（log₂ 刻度）    ·    折线仅连接实测点',15)
svg.append('</g></svg>')
Path('bandwidth.svg').write_text('\n'.join(svg)+'\n',encoding='utf-8')
