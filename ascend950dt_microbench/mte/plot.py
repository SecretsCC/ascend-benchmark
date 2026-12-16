"""Build the self-contained browser calculator from the measured points."""
import csv, json
from pathlib import Path
data={}
for r in csv.DictReader(open("predictions.csv")):
    if r['dataset'] not in ('ticks','sweep','fanout'): continue
    k='/'.join(r[x] for x in ('dataset','op','bytes','packets_per_core'))
    data.setdefault(k,[]).append([int(r['cores_per_peer']),round(float(r['measured_GBs']),3),round(float(r['predicted_us']),5),round(float(r['measured_us']),5)])
page="""<!DOCTYPE html><html lang="zh-CN"><meta charset="utf-8">
<meta name="viewport" content="width=device-width,initial-scale=1">
<title>950DT · MTE 通信带宽</title>
<style>
*{box-sizing:border-box}body{font:15px/1.6 -apple-system,BlinkMacSystemFont,"PingFang SC",sans-serif;background:#f0f4f7;color:#122e40;margin:0 auto;padding:26px 4%;max-width:1100px;font-variant-numeric:tabular-nums}
header{border-top:5px solid #007971;padding:18px 0}h1{font-size:clamp(22px,4vw,34px);margin:4px 0}small,p{color:#536f80}small{letter-spacing:1px}
section{padding:20px;background:white;border-radius:14px;margin-bottom:15px}select{font:inherit;color:#164259;background:#f6fbfb;padding:6px 8px;border:1px solid #bacdd3;border-radius:6px;margin:4px 7px 4px 0}label{display:inline-block}h2{font-size:18px;margin:0 0 10px}
.grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(154px,1fr));gap:15px;margin:18px 0}
strong{display:block;font-size:26px;color:#00736a}svg{width:100%;height:auto;display:block}th,td{text-align:right;padding:6px 10px;border-bottom:1px solid #e3eef0;white-space:nowrap}th{color:#456477;font-weight:500}table{width:100%;border-collapse:collapse}tr.sel{background:#def4f1}aside{color:#764615;background:#fff6e5;padding:10px 14px;border-radius:6px}p{margin:8px 0}em{font-style:normal;color:#00736a}b{color:#8352bd}
</style>
<header><small>ASCEND 950DT 9582　 /　 CANN 9.3.0 B066　 /　 2026.12.15</small>
<h1>跨卡 MTE 带宽与核数</h1>每包对应一条对齐搬运指令。切换实测配置，比较带宽和模型估计。</header>
<section>
<label>路径 <select id="ds"><option value="ticks">单对端 · 核内</option><option value="sweep">单对端 · ACL Event</option><option value="fanout">三对端并发 · ACL Event</option></select></label>
<label>方向 <select id="op"><option value="read">读入 UB</option><option value="write">写远端 GM</option></select></label>
<label>包长 <select id="b"></select></label>
<label>每核包数 <select id="n"></select></label>
<label>每对端 AIV <select id="c"></select></label>
<div class="grid" id="stats"></div><aside id="msg"></aside></section>
<section><h2>固定每核包数，改变每对端 AIV 数</h2>
<em>● 实测 GB/s</em>　　 <b>◆ 模型 GB/s</b>　　 灰色虚线为大包平台的 95%
<svg viewBox="0 0 880 320" id="chart" role="img" aria-label="实测与模型带宽随每对端核数的变化"></svg>
<p>横轴为每对端核数，增加核数时总载荷也会增加。三对端模式显示三条链路的合计有效带宽，所有时延单位为 µs。</p>
<div style="overflow:auto"><table><thead><tr><th>AIV / 对端</th><th>总 AIV</th><th>总 KiB</th><th>实测 µs</th><th>模型 µs</th><th>实测 GB/s</th><th>时延偏差</th></tr></thead><tbody id="rows"></tbody></table></div></section>
<section><h2>如何使用</h2>核内时间取单次并行搬运中最慢 AIV 的耗时，不含框架启动和本地预装。ACL Event 时间包含整个微核及提交影响，两种口径独立比较。数据限定为同机、连续地址、等量分配。三对端只测一张卡同时访问三卡。物理报文头长度未测量。<p>核内模型在另一对设备上的 1,480 个 ≥512 B 测试点，平均绝对百分比误差为 2.98%。更小或非规则的包请优先按实测选点。公式与完整验证见 README.md。</p></section>
<script>
const D=DATA_PLACEHOLDER, $=s=>document.getElementById(s), v=s=>$(s).value;
function items(id,list,def,suffix=''){
 let e=$(id),old=+e.value;e.innerHTML=list.map(x=>'<option value="'+x+'">'+x+suffix+'</option>').join('');
 e.value=String(list.includes(old)?old:list.includes(def)?def:list[0])
}
function draw(){
 let ds=v('ds'),peer=ds=='fanout'?3:1,top=50.25*peer,pre=ds+'/'+v('op')+'/';
 let options=i=>[...new Set(Object.keys(D).filter(k=>k.startsWith(pre)).map(k=>+k.split('/')[i]))].sort((a,b)=>a-b);
 items('b',options(2),8192,' B');pre+=v('b')+'/';items('n',options(3),16);
 let a=D[pre+v('n')].sort((x,y)=>x[0]-y[0]), b=+v('b'),n=+v('n');items('c',a.map(x=>x[0]),8);
 let c=+v('c'),q=a.find(x=>x[0]==c),size=k=>k*n*b*peer;
 $('stats').innerHTML=[['总载荷 KiB',size(c)/1024],['实测 GB/s',q[1].toFixed(2)],['实测 µs',q[3].toFixed(3)],['模型 µs',q[2].toFixed(3)],['平台占比',(100*q[1]/top).toFixed(1)+'%']].map(t=>'<div>'+t[0]+'<strong>'+t[1]+'</strong></div>').join('');
 let hit=a.find(x=>x[1]>=top*.95);
 $('msg').textContent=(hit?'本组首个达到 95% 的实测点为每对端 '+hit[0]+' 个 AIV，每对端 '+size(hit[0])/1024/peer+' KiB。':'该组扫描未达到大包平台的 95%。')+(b<512?'小包估计误差较大。':'');
 let xmax=Math.max(2,a[a.length-1][0]),x=k=>58+785*k/xmax,y=w=>270-242*w/(55*peer);
 let g='';
 for(let i=0;i<=5;i++){let val=i*10*peer;g+='<path d="M58 '+y(val)+'H843" stroke="#dae5ed"/><text x="45" y="'+(y(val)+5)+'" text-anchor="end">'+val+'</text>'}
 g+='<path stroke="#8498a3" stroke-dasharray="6 5" d="M58 '+y(top*.95)+'H843"/><path stroke="#7bc2bd" d="M'+x(c)+' 24V270"/>';
 for(let m of [0,1]){
 let color=m?'#8352bd':'#007971',pts=a.map(t=>[x(t[0]),y(m?size(t[0])/1000/t[2]:t[1])]);
 g+='<polyline points="'+pts.join(' ')+'" fill="none" stroke="'+color+'" stroke-width="2.5" '+(m?'stroke-dasharray="5 4"':'')+'/>';
 for(let [xx,yy] of pts)g+=m?'<rect x="'+(xx-3)+'" y="'+(yy-3)+'" width="6" height="6" fill="'+color+'" transform="rotate(45 '+xx+' '+yy+')"/>':'<circle cx="'+xx+'" cy="'+yy+'" r="4.8" fill="'+color+'"/>';
 }
 let last=0;for(let t of a){if(x(t[0])-last<32)continue;last=x(t[0]);g+='<text text-anchor="middle" x="'+last+'" y="294">'+t[0]+'</text>'}
 $('chart').innerHTML='<g fill="#506779" font-size="14">'+g+'</g>';
 $('rows').innerHTML=a.map(([k,r,p,t])=>'<tr class="'+(k==c?'sel':'')+'">'+[k,k*peer,size(k)/1024,t.toFixed(3),p.toFixed(3),r.toFixed(2),(100*(p/t-1)).toFixed(1)+'%'].map(x=>'<td>'+x+'</td>').join('')+'</tr>').join('');
}
document.onchange=draw;draw()
</script></html>"""
Path('950DT_MTE.html').write_text(page.replace('DATA_PLACEHOLDER',json.dumps(data,separators=(',',':'))),encoding='utf-8')
