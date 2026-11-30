import sys; sys.path.insert(0,'dev/data/read')
import r2
from capstone import *
md=Cs(CS_ARCH_X86,CS_MODE_64)
lo=int(sys.argv[1],16); hi=int(sys.argv[2],16); out=sys.argv[3]
f=open(out,'w')
for b,e,u in r2.PD:
    if b<lo or b>=hi: continue
    try: code=r2.read(b,e-b)
    except Exception: continue
    f.write(f"### FUNC {b:#x} {e:#x} len={e-b}\n")
    for ins in md.disasm(code,b):
        f.write(f"{ins.address:x}  {ins.mnemonic:<8} {ins.op_str}\n")
f.close()
