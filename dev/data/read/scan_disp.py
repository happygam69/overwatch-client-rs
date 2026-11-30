import struct, sys
from capstone import *
data=open('dev/data/offline_recover/module_offline.bin','rb').read()
base=0x140000000
md=Cs(CS_ARCH_X86, CS_MODE_64)
lo=int(sys.argv[1],16); hi=int(sys.argv[2],16)
targets=[int(x,16) for x in sys.argv[3:]] or [0x104,0x108,0x10c,0x114,0x118,0x11c,0x124]
res=[]
for tgt in targets:
    pat=struct.pack('<I',tgt)
    i=lo-base
    while True:
        j=data.find(pat,i,hi-base)
        if j<0: break
        i=j+1
        va=base+j
        for back in range(3,13):
            s=va-back
            got=None
            for ins in md.disasm(data[s-base:s-base+back+4], s):
                if ins.address+ins.size==va+4:
                    got=ins.mnemonic+' '+ins.op_str
                break
            if got:
                if 'rsp' not in got and 'rbp' not in got:
                    res.append((va,tgt,got))
                break
for va,tgt,t in res:
    print('%x  disp %x  %s'%(va,tgt,t))
