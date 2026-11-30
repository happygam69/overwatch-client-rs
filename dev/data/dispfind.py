"""Find every instruction whose memory operand displacement is one of the given
offsets, with a write/read classification.

    python dev/data/dispfind.py 0x1150 0x1140

Cheap prefilter: the little-endian 4-byte displacement, then a real re-decode
from up to 10 bytes back so an accidental match inside an operand is dropped.
Read-only over dev/data/offline_recover/module_offline.bin (offset == RVA).
"""
import sys

import capstone

IMAGE = "dev/data/offline_recover/module_offline.bin"
BASE = 0x140000000

md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
md.detail = True


def main() -> None:
    wants = [int(a, 16) for a in sys.argv[1:]]
    with open(IMAGE, "rb") as f:
        blob = f.read()
    for want in wants:
        pat = want.to_bytes(4, "little")
        print(f"== disp {want:#x}")
        seen = set()
        start = 0
        while True:
            i = blob.find(pat, start)
            if i < 0:
                break
            start = i + 1
            for back in range(0, 11):
                pos = i - back
                if pos < 0:
                    continue
                code = blob[pos:pos + 16]
                for insn in md.disasm(code, BASE + pos):
                    if insn.address != BASE + pos or len(insn.bytes) <= back or insn.address in seen:
                        break
                    hit = None
                    for op in insn.operands:
                        if op.type == capstone.x86.X86_OP_MEM and op.mem.disp == want:
                            hit = op
                    if hit is not None:
                        written = ",".join(md.reg_name(r) for r in insn.regs_access()[1])
                        seen.add(insn.address)
                        kind = "W" if any(
                            (op.type == capstone.x86.X86_OP_MEM and op.mem.disp == want)
                            for op in insn.operands[:1]) else "r"
                        print(f"  {insn.address:012x} {kind} {insn.mnemonic} {insn.op_str}  writes={written}")
                    break


if __name__ == "__main__":
    main()
