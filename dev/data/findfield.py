import sys, capstone
IMAGE="dev/data/offline_recover/module_offline.bin"; BASE=0x140000000
md=capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64); md.detail=True
lo=int(sys.argv[1],16); hi=int(sys.argv[2],16); disp=int(sys.argv[3],16)
blob=open(IMAGE,'rb').read()
code=blob[lo-BASE:hi-BASE]
n=0
for insn in md.disasm(code, lo):
    if not insn.operands: continue
    dst=insn.operands[0]
    if insn.mnemonic in ('mov','movups','movaps','movss','movd','movq','and','or','xor','add','sub','movzx','movsx','minss','maxss','mulss','addss','divss') and dst.type==capstone.x86.X86_OP_MEM and dst.mem.disp==disp and dst.mem.base!=0:
        print(f"{insn.address:012x}  {insn.mnemonic} {insn.op_str}")
        n+=1
        if n>60: break
print("hits",n)
