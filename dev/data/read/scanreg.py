import re, sys
from capstone import *
data=open('dev/data/offline_recover/module_offline.bin','rb').read()
base=0x140000000
lo=int(sys.argv[1],16); hi=int(sys.argv[2],16)
pat=re.compile(sys.argv[3])
md=Cs(CS_ARCH_X86, CS_MODE_64)
s=lo-base; e=hi-base
cnt=0
for ins in md.disasm(data[s:e], lo):
    t=ins.mnemonic+' '+ins.op_str
    if pat.search(t):
        print('%x  %s'%(ins.address,t)); cnt+=1
        if cnt>400: break
