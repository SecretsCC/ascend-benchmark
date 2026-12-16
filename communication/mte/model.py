"""Empirical Ascend 950DT MTE model. Time in us, b in bytes, BW in decimal GB/s."""
from argparse import ArgumentParser
import math

def predict(op, b, cores, packets, peers=1):
    """cores and packets denote AIV per destination and packets per AIV."""
    if op not in ('read','write') or b<32 or b>65536 or b%32 or cores<1 or packets<1 or peers not in (1,3) or peers*cores>64:
        raise ValueError('read/write, 32 B aligned [32,65536], positive cores/packets, 1 or 3 peers, total AIV <=64')
    read=op=='read'
    if b<=128:
        link=b*(.228 if read else .217)
    elif b<=256:
        link=44*b/256
    else:
        link=50.25*b/(256*math.ceil(b/256))
    slots=2**int(math.log2(131072/b))
    core_ns=max(52.,b/49.5)+800/slots if read else max(54.,b/49.5)
    if b<=64 and cores==1 and not read:
        core_ns=108 if b==32 else 74
    step_ns=max(core_ns,cores*b/link)
    payload=packets*cores*b
    work=packets*step_ns/1000
    device=0.84+work
    event=max(4.25,1.78+work)
    return dict(link_GBs=link,slots=slots if read else 1,core_ns=core_ns,step_ns=step_ns,
                payload_per_peer=payload,steady_GBs=peers*cores*b/step_ns,
                device_us=device,device_GBs=peers*payload/(1000*device),
                event_us=event,event_GBs=peers*payload/(1000*event))
if __name__=='__main__':
    p=ArgumentParser(description=__doc__)
    p.add_argument('op',choices=('read','write'))
    for k in ('bytes','cores','packets'):p.add_argument(k,type=int)
    p.add_argument('--peers',type=int,default=1)
    a=p.parse_args()
    for k,v in predict(a.op,a.bytes,a.cores,a.packets,a.peers).items():print(k,round(v,5))
    if a.bytes<512 or a.bytes%256:print('Small or irregular packet. Prefer nearby measured points.')
    if a.cores*a.packets*a.bytes>2**28:print('Extrapolating beyond 256 MiB per peer.')
    if a.peers==3:print('Only event_us tested on balanced 1-to-3 traffic. device_us is extrapolated.')
