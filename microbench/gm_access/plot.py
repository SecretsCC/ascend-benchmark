"""Show how two equal-size comparisons respond to a change in per-core pitch."""
from pathlib import Path
from xml.sax.saxutils import escape

from grid import DIPS
from run_checks import read


def draw(rows):
    width, height = 1056, 534
    svg = [f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {width} {height}" width="{width}" height="{height}" role="img" aria-labelledby="title desc">',
           '<title id="title">保持搬运字节数不变，改变相邻 AIV 起点间距</title>',
           '<desc id="desc">左右各自比较相同载荷下的两种间距，实心和空心圆分别显示首轮与复测的带宽变化。</desc>',
           '<rect width="100%" height="100%" fill="#fff"/>',
           '<g font-family="Arial,PingFang SC,Microsoft YaHei,sans-serif">']
    def text(x,y,value,size=15,color="#203c4a",align="start",weight=400):
        svg.append(f'<text x="{x:.2f}" y="{y}" font-size="{size}" font-weight="{weight}" text-anchor="{align}" fill="{color}">{escape(str(value))}</text>')
    def line(x1,y1,x2,y2,color="#dbe4e9",stroke=1):
        svg.append(f'<line x1="{x1:.2f}" x2="{x2:.2f}" y1="{y1}" y2="{y2}" stroke="{color}" stroke-width="{stroke}"/>')
    def dot(x,y,c,solid):
        fill=c if solid else "#fff"
        svg.append(f'<circle cx="{x:.2f}" cy="{y}" r="4.1" fill="{fill}" stroke="{c}" stroke-width="1.6"/>')

    text(26,34,"保持搬运量不变，调整相邻 AIV 起点间距",23,weight=600)
    text(26,60,"64 AIV   ·   32 KiB 分块   ·   带宽变化按同轮原始布局归一化")
    dot(790,30,"#214851",True)
    text(802,35,"首轮 layout")
    dot(916,30,"#214851",False)
    text(928,35,"复测 repeat")
    indexed={(r["mode"],int(r["center_mib"]),r["change"]):r for r in rows}
    series=[("read","单读","#305ab0"),("copy","Copy","#006c66"),("write","单写","#a9581e")]
    limit=max(20,5*(1+int(max(abs(float(r[f])) for r in rows if r["change"] in ("pad32k","force")
                              for f in ("layout_pct","repeat_pct"))//5)))
    for j,(change,head,sub) in enumerate([("force","引入目标间距","D−2 MiB，加 32 KiB 间隙"),
                                          ("pad32k","避开目标间距","D MiB，加 32 KiB 间隙")]):
        left=185+j*437
        text(left,94,head,18,weight=600)
        text(left,116,sub,14)
        def xpos(v):
            return left+125+v*125/limit
        for v in (-limit, -limit/2,0,limit/2,limit):
            x=xpos(v)
            line(x,150,x,484,"#a0b1be" if v==0 else "#e2e9ee")
            text(x,141,f"{v:g}%",13,align="middle")
        text(left+345,141,"首轮 / 复测",13,align="middle")
        for k,d in enumerate(DIPS):
            top=168+k*85
            if j==0:
                text(26,top+20,f"{d} MiB",16,weight=600)
                text(26,top+41,f"{d*16} KiB",13,"#4b6170")
            for idx,(mode,name,color) in enumerate(series):
                y=top+idx*23
                if j==0:
                    text(111,y+5,name,14,color)
                row=indexed[mode,d,change]
                a,b=float(row["layout_pct"]),float(row["repeat_pct"])
                line(xpos(0),y,xpos(a),y,color,2.2)
                dot(xpos(a),y-3,color,True)
                dot(xpos(b),y+3,color,False)
                text(left+345,y+5,f"{a:+.1f} / {b:+.1f}%",14,color,"middle")
            line(22,top+61,1033,top+61)
    text(26,141,"D / 目标间距",13)
    text(26,519,"左侧固定 D−2 MiB，右侧固定 D。每一列只比较相同字节数。正值表示带宽上升。",14)
    svg.append("</g></svg>")
    return "\n".join(svg)+"\n"


if __name__ == "__main__":
    Path("pitch.svg").write_text(draw(read("replication.csv")),encoding="utf8")
