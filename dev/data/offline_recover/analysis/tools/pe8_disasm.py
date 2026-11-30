import struct, json
from capstone import *
P=r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
d=open(P,'rb').read(); base=0x140000000
md=Cs(CS_ARCH_X86,CS_MODE_64); md.detail=False
def dis(rva, maxi=200, stop_ret=True):
    out=[]; code=d[rva:rva+maxi*15]
    n=0
    for ins in md.disasm(code, base+rva):
        out.append(f"{ins.address:#x}  {ins.bytes.hex():<20} {ins.mnemonic} {ins.op_str}")
        n+=1
        if n>=maxi: break
        if stop_ret and ins.mnemonic in ('ret','retn') : break
    return out
for name,rva,mi in [('TLS callback / guard-check target',0x53a420,200),
                    ('EntryPoint',0x540fd0,40),
                    ('agsGetGPUInfo (export)',0x2c09520,40)]:
    print(f"\n===== {name} @ RVA {hex(rva)} (VA {hex(base+rva)})")
    lines=dis(rva,mi)
    print("\n".join(lines))
    print(f"  [{len(lines)} instructions]")
# context: bytes before/after the tls-callback stub
print("\nbytes 0x53a400..0x53a440:", d[0x53a400:0x53a440].hex(' '))
print("bytes 0x53b000..0x53b020:", d[0x53b000:0x53b020].hex(' '))
