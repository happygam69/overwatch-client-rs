"""Scratch: rank queue candidates by how cheap a tier-A unit would be.

Prints, for each candidate: the calls it makes, the ambient instructions it
uses, and the image globals it reads (raw or zero-fill). A good candidate has
no calls, no ambient state, and only raw globals.
"""
import bisect
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from capstone import Cs, CS_ARCH_X86, CS_MODE_64  # noqa: E402
from capstone.x86 import X86_OP_IMM, X86_OP_MEM  # noqa: E402

import cluster  # noqa: E402
import pe_layout  # noqa: E402

BASE = cluster.BASE
idx = cluster.Index()
md = Cs(CS_ARCH_X86, CS_MODE_64)
md.detail = True
AMBIENT = cluster.AMBIENT


def extent(fn):
    size = idx.size.get(fn) or 0
    if not size:
        i = bisect.bisect_right(idx.begins, fn) - 1
        if i >= 0 and fn < idx.ends[i]:
            size = idx.ends[i] - fn
    return size


def globals_of(fn):
    """rip-relative reads: (target va, is_raw)."""
    out = {}
    code = idx.img[fn:fn + extent(fn)]
    for ins in md.disasm(code, BASE + fn):
        for op in ins.operands:
            if op.type == X86_OP_MEM and ins.reg_name(op.mem.base) == "rip":
                va = ins.address + ins.size + op.mem.disp
                kind, _ = pe_layout.classify(idx.secs, va)
                out[va] = kind
    return out


def report(fn):
    code = idx.img[fn:fn + extent(fn)]
    calls = []
    ambient = []
    insn = 0
    for ins in md.disasm(code, BASE + fn):
        if ins.mnemonic == "int3":
            break
        insn += 1
        if ins.mnemonic in AMBIENT:
            ambient.append(ins.mnemonic)
        if ins.mnemonic == "call":
            op = ins.operands[0]
            if op.type == X86_OP_IMM:
                r = idx.root(op.imm - BASE)
                if r is None:
                    calls.append(f"call {op.imm:#x} [thunk/unindexed]")
                else:
                    calls.append(f"call {r:#x}")
            elif op.type == X86_OP_MEM:
                base = ins.reg_name(op.mem.base)
                if base == "rip":
                    calls.append(f"IMPORT call @{ins.address:#x}")
                else:
                    calls.append(f"virtual call [{base}+{op.mem.disp:#x}]")
            else:
                calls.append(f"register call @{ins.address:#x}")
    gl = globals_of(fn)
    zero = [v for v, k in gl.items() if k == "zero-fill"]
    return insn, calls, ambient, gl, zero


if __name__ == "__main__":
    if sys.argv[1] == "--queue":
        # Replicate dev/queue.py's candidate order, then rank each.
        import collections
        import json
        import glob
        import sqlite3

        sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
        import queue as q  # noqa: E402

        funcs, _roots, _callers = q.load_index()
        units, proofs = q.load_units(), q.load_proofs()
        done = {u["fn"] for u in units.values()}
        for pr in proofs.values():
            done |= pr["covers"]
        cands = [(rva, f) for rva, f in funcs.items()
                 if rva not in done and f["size"] and f["state"] in ("unit", "entry")]
        cands.sort(key=lambda c: (q.TIER_ORDER[q.tier_of(c[1]["systems"])], c[1]["size"]))
        want = int(sys.argv[2]) if len(sys.argv) > 2 else 40
        seen = 0
        for rva, f in cands:
            if seen >= want:
                break
            insn, calls, ambient, gl, zero = report(rva)
            seen += 1
            flags = []
            if calls:
                flags.append(f"CALLS({len(calls)})")
            if ambient:
                flags.append(f"AMBIENT({','.join(sorted(set(ambient)))})")
            if zero:
                flags.append(f"ZEROFILL({len(zero)})")
            tag = "LEAF" if not calls and not ambient and not zero else "     "
            if "--noglobals" in sys.argv and gl:
                tag = "-----"
            if "--noglobals" in sys.argv and gl:
                continue
            print(f"{BASE + rva:#x} {tag} insn {insn:4} size {f['size']:5} "
                  f"{f['systems'][:30]:30} {' '.join(flags)}")
            for c in calls:
                print(f"      {c}")
            for v, k in sorted(gl.items()):
                print(f"      global {v:#x} [{k}]")
        sys.exit(0)

    for a in sys.argv[1:]:
        fn = int(a, 16) - BASE
        insn, calls, ambient, gl, zero = report(fn)
        flags = []
        if calls:
            flags.append(f"CALLS({len(calls)})")
        if ambient:
            flags.append(f"AMBIENT({','.join(sorted(set(ambient)))})")
        if zero:
            flags.append(f"ZEROFILL({len(zero)})")
        print(f"{int(a,16):#x}  insn {insn:4}  tags {idx.system.get(fn)}  {' '.join(flags)}")
        for c in calls:
            print(f"      {c}")
        for v, k in sorted(gl.items()):
            print(f"      global {v:#x} [{k}]")
