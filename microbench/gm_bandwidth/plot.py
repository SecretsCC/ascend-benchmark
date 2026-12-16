"""Draw static SVG charts of measured points. No interpolation of threshold crossings."""
import csv
import math
from pathlib import Path


def draw(rows, file):
    elements = ['<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1040 490" width="1040" height="490" role="img" aria-labelledby="title desc">',
                '<title id="title">64 AIV 单卡搬运有效带宽</title>',
                '<desc id="desc">横轴为单次输入或输出载荷的对数，纵轴为十进制 GB/s。Copy 计一读一写，单向只计一次。</desc>',
                '<rect width="1040" height="490" fill="#fff"/>',
                '<g font-family="Arial,PingFang SC,Microsoft YaHei,sans-serif" font-size="15">']
    def text(x,y,label,anchor="middle",color="#1e354a",size=15):
        elements.append(f'<text x="{x:.2f}" y="{y:.2f}" fill="{color}" text-anchor="{anchor}" font-size="{size}">{label}</text>')
    def line(x1,y1,x2,y2,color="#dfe7ed",width=1):
        elements.append(f'<line x1="{x1:.2f}" y1="{y1:.2f}" x2="{x2:.2f}" y2="{y2:.2f}" stroke="{color}" stroke-width="{width}"/>')
    def marker(x,y,c,kind):
        if kind=="copy":
            elements.append(f'<circle cx="{x:.2f}" cy="{y:.2f}" r="3.7" fill="{c}"/>')
        if kind=="write":
            elements.append(f'<rect x="{x-3.3:.2f}" y="{y-3.3:.2f}" width="6.6" height="6.6" fill="{c}"/>')
        if kind=="read":
            elements.append(f'<path d="M{x:.2f} {y-4.8:.2f}l4.6 8h-9.2Z" fill="{c}"/>')
    def x(d): return 88+100*math.log2(d/2)
    def y(g): return 405-0.08*g

    text(34,37,"单卡搬运有效带宽  ·  64 AIV × 32 KiB 分块", "start",size=23)
    text(34,66,"GB/s", "start")
    for g in range(0,4001,500):
        line(84,y(g),992,y(g))
        text(70,y(g)+5,str(g),"end")
    for k in range(1,11):
        d=2**k
        line(x(d),405,x(d),411,"#516779")
        text(x(d),431,str(d))
    text(540,468,"单次载荷 MiB（log₂ 刻度）  ·  每点为七轮中位数，折线只连接实测点")
    for i,(mode,color,label) in enumerate([("copy","#00635d","Copy 读+写"),("read","#345bbc","MTE2 读"),("write","#ba5414","MTE3 写")]):
        a=587+i*145
        line(a,33,a+28,33,color,2.2)
        marker(a+14,33,color,mode)
        text(a+36,38,label,"start",color)
        points=[(x(int(r["payload_MiB"])),y(float(r["GBps"]))) for r in rows if r["mode"]==mode]
        for (xx,yy),(u,v) in zip(points,points[1:]):
            line(xx,yy,u,v,color,2)
        for xx,yy in points:
            marker(xx,yy,color,mode)
    elements.append("</g></svg>")
    Path(file).write_text("\n".join(elements)+"\n",encoding="utf8")


if __name__ == "__main__":
    with open("bandwidth.csv", newline="") as f:
        rows=list(csv.DictReader(f))
    for name in sorted({r["sweep"] for r in rows}):
        draw([r for r in rows if r["sweep"]==name], name+".svg")
