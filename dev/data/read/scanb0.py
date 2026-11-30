import sys; sys.path.insert(0,'dev/data/read')
import r2, json
from capstone import *
md=Cs(CS_ARCH_X86,CS_MODE_64)
hits=[]
seen=set()
for b,e,u in r2.PD:
    if (b,e) in seen: continue
    seen.add((b,e))
    if e-b>0x20000: continue
    try:
        code=r2.read(b,e-b)
    except Exception:
        continue
    for ins in md.disasm(code,b):
        if ins.mnemonic=='imul' and '0xb0' in ins.op_str:
            hits.append(ins.address)
print(len(hits))
json.dump(hits, open('dev/data/read/b0sites.json','w'))
