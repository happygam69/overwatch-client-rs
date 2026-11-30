import sys, capstone
IMAGE="dev/data/offline_recover/module_offline.bin"; BASE=0x140000000
md=capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64); md.detail=True
lo=int(sys.argv[1],16); hi=int(sys.argv[2],16); disp=int(sys.argv[3],16)
blob=open(IMAGE,'rb').read()
code=blob[lo-BASE:hi-BASE]
n=0
for insn in md.disasm(code, lo):
    if insn.mnemonic.startswith(('mov','and','or','xor','add','sub')) or True:
        for op in insn.operands:
            if op.type==capstone.x86.X86_OP_MEM and op.mem.disp==disp and op.mem.base!=0 and insn.mnemonic.startswith('mov'):
                # destination?
                if insn.operands and insn.operands[0].type==capstone.x86.X86_OP_MEM:
                    print(f"{insn.address:012x}  {insn.mnemonic} {insn.op_str}")
                    n+=1
print("hits",n)
