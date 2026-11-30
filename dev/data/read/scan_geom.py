import struct, re
from capstone import *
data=open('dev/data/offline_recover/module_offline.bin','rb').read()
base=0x140000000
def va(o): return base+o
md=Cs(CS_ARCH_X86, CS_MODE_64)
md.detail=False
start=0x142130000-base; end=0x142140000-base
code=data[start:end]
hits={}
for ins in md.disasm(code, va(start)):
    t=ins.mnemonic+' '+ins.op_str
    key=None
    for disp in ('+ 0x108]','+ 0x114]','+ 0x118]','+ 0x124]','+ 0x104]','+ 0x10c]','+ 0x11c]','+ 0x120]'):
        if disp in t: key=disp
    if key and len(ins.bytes)>=3:
        hits.setdefault(ins.address, []).append(t)
for a in sorted(hits):
    print(hex(a), ' | '.join(hits[a]))
