"""Scratch: screen queue candidates by what their body actually calls."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from capstone import Cs, CS_ARCH_X86, CS_MODE_64  # noqa: E402
from capstone.x86 import X86_OP_IMM, X86_OP_MEM  # noqa: E402

import cluster  # noqa: E402

BASE = cluster.BASE
idx = cluster.Index()
md = Cs(CS_ARCH_X86, CS_MODE_64)
md.detail = True

AMBIENT = cluster.AMBIENT


def body(fn):
    size = idx.size.get(fn) or 0
    if not size:
        end = idx.ends[idx.begins.index(fn)] if fn in idx.begins else 0
        size = max(0, end - fn)
    return idx.img[fn:fn + size]


def screen(fn):
    code = body(fn)
    out = []
    for ins in md.disasm(code, BASE + fn):
        mn = ins.mnemonic
        if mn == "int3":
            break
        if mn in AMBIENT:
            out.append(f"AMBIENT {mn} @{ins.address:#x}")
        if mn == "call":
            op = ins.operands[0]
            if op.type == X86_OP_IMM:
                t = op.imm - BASE
                r = idx.root(t)
                if r is None:
                    kind = "IMPORT-THUNK" if idx.import_thunk(t) else "no-pdata"
                    out.append(f"call {op.imm:#x} [{kind}]")
                else:
                    v, why = idx.classify(r, depth=1)
                    out.append(f"call {op.imm:#x} -> root {r:#x} [{v}]")
            elif op.type == X86_OP_MEM:
                base = ins.reg_name(op.mem.base)
                if base == "rip":
                    out.append(f"IMPORT-THUNK call [{base}+{op.mem.disp:#x}] @{ins.address:#x}")
                else:
                    out.append(f"virtual call [{base}+{op.mem.disp:#x}] @{ins.address:#x}")
            else:
                out.append(f"register call @{ins.address:#x}")
        if mn == "jmp" and ins.operands and ins.operands[0].type == X86_OP_IMM:
            t = ins.operands[0].imm - BASE
            r = idx.root(t)
            if r is None:
                kind = "IMPORT-THUNK" if idx.import_thunk(t) else "no-pdata"
                out.append(f"tail jmp {ins.operands[0].imm:#x} [{kind}]")
            else:
                out.append(f"tail jmp -> root {r:#x}")
    return out


if __name__ == "__main__":
    for a in sys.argv[1:]:
        fn = int(a, 16) - BASE
        calls = screen(fn)
        size = idx.size.get(fn) or 0
        print(f"{int(a,16):#x}  size {size:5}  tags {idx.system.get(fn)}")
        for c in calls:
            print(f"      {c}")
