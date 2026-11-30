import sys; sys.path.insert(0,'dev/data/read')
import r2, struct
from capstone import *
md=Cs(CS_ARCH_X86,CS_MODE_64)
targets=[int(x,16) for x in sys.argv[1:]]
want={t:[] for t in targets}
lo,hi=0x140001000,0x142f2c400
seen=set()
for b,e,u in r2.PD:
    if (b,e) in seen: continue
    seen.add((b,e))
    if e-b>0x100000: continue
    try: code=r2.read(b,e-b)
    except Exception: continue
    for ins in md.disasm(code,b):
        if ins.mnemonic=='call' and ins.op_str.startswith('0x'):
            try: t=int(ins.op_str,16)
            except: continue
            if t in want: want[t].append(ins.address)
for t in targets:
    print(hex(t), [hex(x) for x in want[t]])
