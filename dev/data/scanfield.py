"""Scan every Ghidra function body for memory operands with a given displacement.

    python dev/data/scanfield.py <disp-hex> [--write]

Bodies come from dev/data/textfuncs.csv (DumpFunctionRanges). Each function is
disassembled independently so a data island cannot desync the sweep.
"""
import sys
import capstone

IMAGE = "dev/data/offline_recover/module_offline.bin"
BASE = 0x140000000
RANGES = "dev/data/textfuncs.csv"

disp = int(sys.argv[1], 16)
only_write = "--write" in sys.argv
md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
md.detail = True
blob = open(IMAGE, "rb").read()

hits = 0
with open(RANGES) as f:
    for line in f:
        parts = line.strip().split(",")
        if len(parts) != 3:
            continue
        lo = int(parts[0], 16)
        hi = int(parts[1], 16)
        code = blob[lo - BASE:hi + 1 - BASE]
        for insn in md.disasm(code, lo):
            if not insn.operands:
                continue
            is_write = insn.operands[0].type == capstone.x86.X86_OP_MEM
            found = None
            for op in insn.operands:
                if op.type == capstone.x86.X86_OP_MEM and op.mem.disp == disp and op.mem.base != 0:
                    found = op
                    break
            if found is None:
                continue
            if only_write and not is_write:
                continue
            print(f"{insn.address:012x} {parts[2]:<28} {insn.mnemonic} {insn.op_str}")
            hits += 1
print("hits", hits)
