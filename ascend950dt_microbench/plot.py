"""Rebuild the measurements figure using matplotlib; no NPU required."""
from analyze import read
import matplotlib
matplotlib.use("Agg")
from matplotlib import pyplot as plt
from matplotlib.ticker import MaxNLocator
from PIL import Image
import io
fig,axes=plt.subplots(2,2,figsize=(13.7,8.5))
ink='#152d43'; blue='#1264ab';teal='#008475';red='#ba5329';muted='#537087'
fig.subplots_adjust(left=.078,right=.967,top=.822,bottom=.101,hspace=.50,wspace=.245)
fig.text(.078,.935,'Ascend 950DT  /  9582',size=23,weight='bold',color=ink)
fig.text(.078,.89,'Single NPU     /     32 Cube + 64 Vector     /     CANN 9.3.0     /     Medians over 7 timing blocks',size=12,color=muted)
for a in axes.flat:
    a.spines[['top','left','right']].set_visible(False)
    a.spines['bottom'].set_color('#b7c6ce')
    a.grid(axis='y',color='#e2e9ed',lw=.9)
    a.set_axisbelow(True)
    a.tick_params(length=0,pad=7,colors=muted)
def line(a,x,y,label,color,marker='o'):
    a.plot(x,y,marker=marker,ms=5,lw=2,color=color,label=label)
def style(a,title,xlabel,ylim,loc='upper left'):
    a.set_title(title,loc='left',color=ink,size=13,weight='bold',pad=12)
    a.set_xlabel(xlabel,color=muted,labelpad=7)
    a.set_ylim(0,ylim)
    a.legend(loc=loc,frameon=False,fontsize=9,labelcolor=ink)
a,b,c,d=axes.flat
for fmt,label,col,mark in [('mxfp4','MXFP4',red,'o'),('mxfp8','MXFP8',teal,'o'),('fp8_e4m3','FP8 E4M3',blue,'x'),('bf16','BF16',muted,'s')]:
    rr=[r for r in read('quant') if r['dtype']==fmt]
    line(a,[int(r['n'])//1024 for r in rr],[float(r['TFLOPS']) for r in rr],label,col,mark)
a.set_xticks([1,2,4,6,8])
style(a,'A   GEMM throughput  /  TFLOPS','Square dimension (x 1,024)',1830)
for op,label,col,mark in [('add','VADD',teal,'o'),('mul','VMUL',blue,'s'),('mula','VMULA',red,'^')]:
    rr=[r for r in read('vector_summary') if r['op']==op and r['blocks']=='64']
    line(b,[int(r['chains']) for r in rr],[float(r['vec_instructions_per_cycle']) for r in rr],label,col,mark)
b.set_xticks([1,2,3,4,5,6,8,12,16])
style(b,'B   FP32 vector instructions  /  cycle per AIV','Independent register chains',2.25,'lower right')
for op,col in [('copy',blue),('add',teal)]:
    rr=[r for r in read('sweep') if r['op']==op and float(r['working_MiB'])<=384]
    line(c,[float(r['working_MiB']) for r in rr],[float(r['GB_s'])/1000 for r in rr],op.upper(),col)
c.axvline(128,ls='--',color=red,lw=1.3)
c.text(134,7.15,'128 MiB L2',fontsize=9,color=red)
c.set_xticks([0,64,128,192,256,320,384])
style(c,'C   Reused working set  /  effective TB/s','Total input + output (MiB)',8.1,'upper right')
for payload,slots,label,col in [(48,2,'48 MiB, two slots',teal),(512,2,'512 MiB, two slots',blue),(512,1,'512 MiB, one slot',red)]:
    rr=[r for r in read('mte') if int(r['payload_MiB'])==payload and int(r['slots'])==slots and r['tile_KiB']=='32']
    line(d,[int(r['blocks']) for r in rr],[float(r['GB_s'])/1000 for r in rr],label,col)
d.set_xticks([1,8,16,24,32,40,48,56,64])
style(d,'D   GM to UB to GM  /  effective TB/s','AIV blocks, 32 KiB tiles',8.65)
fig.text(.078,.018,'Throughput counts two FLOPs per MAC. Copy bandwidth counts read + write. Cycle estimates use the nominal 1.65 GHz clock.',size=9,color=muted)
buf=io.BytesIO()
fig.savefig(buf,dpi=122,format='png')
Image.open(buf).convert("RGB").quantize(colors=128).save('overview.png',optimize=True)
