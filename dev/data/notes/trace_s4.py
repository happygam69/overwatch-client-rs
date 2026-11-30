"""Symbolic tracer for the 4-simplex closest-point function at 0x142cc7740.

Reads the capstone listing `dev/data/notes/s4_compact.asm`, names the four
simplex vertices d0..d3 (the `d = pA - pB` quad of each 0x50-byte record), and
rebuilds every stack slot as an expression.  The horizontal-sum idiom
(mulps; shufps 0x99; addss; shufps 0x55; addss; shufps 0) collapses to
`dot(u,v)` = (u0*v0 + u1*v1) + u2*v2, in that order.

Assumes the orientation test *passes* (no vertex swap), so `[rdx+0x50]` is
always d1 and `[rdx+0xa0]` is always d2.  The swap block at 0x140cc7807 is
skipped on purpose.

Scratch aid only (dev/data is gitignored).
"""
import re
import struct

SRC = "dev/data/notes/s4_compact.asm"
IMAGE = "dev/data/offline_recover/module_offline.bin"
BASE = 0x140000000

NAMED = {
    "[rdx]": "d0",
    "[rdx + 0x50]": "d1",
    "[rdx + 0xa0]": "d2",
    "[rdx + 0xf0]": "d3",
}
SWAP_LO, SWAP_HI = 0x140cc7807, 0x140cc7897
SKIP_SWAP = True


# --------------------------------------------------------------- expressions
def show(e):
    if e is None:
        return "?"
    t = e[0]
    if t == "slot":
        return f"s{e[1]:#x}"
    if t == "vec":
        return e[1]
    if t == "dot":
        return f"dot({show(e[1])},{show(e[2])})"
    if t == "neg":
        return f"-{show(e[1])}"
    if t == "splat":
        return f"sp{show(e[1])}"
    if t == "const":
        return e[1]
    if t == "sd":
        return f"rec[{e[1]:#x}]"
    if t in ("add", "sub", "mul", "div", "and", "andn", "or", "xor"):
        sym = {"add": "+", "sub": "-", "mul": "*", "div": "/", "and": "&",
               "andn": "&~", "or": "|", "xor": "^"}[t]
        return f"({show(e[1])} {sym} {show(e[2])})"
    if t == "shuf":
        return f"rot{show(e[1])}" if e[2] == 0xC9 else f"sh{e[2]:#04x}{show(e[1])}"
    return f"op{e}"


def same(a, b):
    if a is None or b is None:
        return a is b
    if a[0] != b[0]:
        return False
    if a[0] in ("slot", "vec", "const"):
        return a == b
    if a[0] == "shuf":
        return a[2] == b[2] and same(a[1], b[1])
    if a[0] in ("add", "sub", "mul", "div", "and", "andn", "or", "xor", "dot"):
        return same(a[1], b[1]) and same(a[2], b[2])
    if a[0] in ("neg", "splat"):
        return same(a[1], b[1])
    return False


def simp(e):
    if e is None:
        return None
    t = e[0]
    if t in ("add", "sub", "mul", "div", "and", "andn", "or", "xor"):
        return (t, simp(e[1]), simp(e[2]))
    if t == "dot":
        return ("dot", simp(e[1]), simp(e[2]))
    if t == "neg":
        return ("neg", simp(e[1]))
    if t == "shuf":
        inner = simp(e[1])
        if inner is not None and inner[0] == "splat":
            return inner
        if e[2] == 0:
            return simp(("splat", inner))
        return ("shuf", inner, e[2])
    if t == "splat":
        inner = simp(e[1])
        if inner is not None and inner[0] == "splat":
            return inner
        m = hsum_match(inner)
        if m is not None:
            u, v = m
            return ("dot", simp(u), simp(v))
        return ("splat", inner)
    return e


def hsum_match(e):
    """(u,v) when e = add(add(P, shuf(P,0x99)), shuf(shuf(P,0x99),0x55)), P=mul(u,v)."""
    if e is None or e[0] != "add":
        return None
    a, b = e[1], e[2]
    if not (b and b[0] == "shuf" and b[2] == 0x55):
        return None
    mid = b[1]
    if not (mid and mid[0] == "shuf" and mid[2] == 0x99):
        return None
    p = mid[1]
    if not (a and a[0] == "add"):
        return None
    a0, a1 = a[1], a[2]
    if not (a1 and a1[0] == "shuf" and a1[2] == 0x99 and same(a1[1], p)):
        return None
    if not (a0 and a0[0] == "mul"):
        return None
    return (a0[1], a0[2])


# -------------------------------------------------------------------- parser
def parse(path):
    out = []
    for line in open(path):
        m = re.match(r"^([0-9a-f]{6})\s+(.*)$", line.rstrip("\n"))
        if not m:
            continue
        addr = int(m.group(1), 16) + BASE
        rest = m.group(2).split(";")[0].strip()
        if not rest:
            continue
        parts = rest.split(None, 1)
        out.append((addr, parts[0], parts[1].strip() if len(parts) > 1 else ""))
    return out


def split_ops(ops):
    res, cur, depth = [], "", 0
    for ch in ops:
        if ch == "[":
            depth += 1
        elif ch == "]":
            depth -= 1
        if ch == "," and depth == 0:
            res.append(cur.strip())
            cur = ""
        else:
            cur += ch
    return [p for p in (cur.strip(),) if p] and res + [cur.strip()] or res


def memref(op):
    m = re.match(r"\[rdx(?:\s*\+\s*(0x[0-9a-f]+))?\]", op)
    if m:
        return ("sd", int(m.group(1), 16) if m.group(1) else 0)
    m = re.match(r"\[rsp\s*\+\s*(0x[0-9a-f]+)\]", op)
    if m:
        return int(m.group(1), 16)
    if op == "[rsp]":
        return 0
    return None


def const_ref(op):
    m = re.match(r"\[rip \+ (0x[0-9a-f]+)\]", op)
    if m:
        return 0x140000000 + 0  # placeholder
    return None


IMG = None


def img_const(va):
    global IMG
    if IMG is None:
        IMG = open(IMAGE, "rb").read()
    raw = IMG[va - BASE:va - BASE + 16]
    fl = struct.unpack("<4f", raw)
    iw = struct.unpack("<4I", raw)
    if iw == (0x80000000,) * 4:
        return "SIGN"
    if fl == (0.0, 0.0, 0.0, 0.0):
        return "ZERO"
    if fl == (1.0, 1.0, 1.0, 1.0):
        return "ONE"
    return f"K[{','.join(f'{v:g}' for v in fl)}]"


def trace(instrs):
    reg, slot, log = {}, {}, []
    # resolve rip constants from the "movaps xmm, [rip + d]" instruction address
    for i, (addr, mn, ops) in enumerate(instrs):
        pass
    i = 0
    while i < len(instrs):
        addr, mn, ops = instrs[i]
        o = split_ops(ops) if ops else []
        if SKIP_SWAP and SWAP_LO <= addr < SWAP_HI:
            i += 1
            continue

        def get(op):
            if op.startswith("xmm"):
                return reg.get(op)
            off = memref(op)
            if off is not None:
                if isinstance(off, tuple):
                    return ("sd", off[1])
                return ("slot", off)
            if op in NAMED:
                return ("vec", NAMED[op])
            m = re.match(r"\[rip \+ (0x[0-9a-f]+)\]", op)
            if m:
                # the comment in the listing carries the resolved address
                return ("const", CV.get(addr, "?"))
            if re.match(r"^-?0x[0-9a-f]+$", op):
                return ("lit", op)
            return ("lit", op)

        if mn in ("movaps", "movups", "movdqa", "movd", "movss"):
            v = get(o[1])
            if o[0].startswith("xmm"):
                reg[o[0]] = v
            else:
                off = memref(o[0])
                if off is not None:
                    slot[off] = simp(v)
                    log.append((addr, off, slot[off]))
        elif mn == "mov":
            pass
        elif mn in ("mulps", "addps", "addss", "subps", "subss", "divps", "divss", "mulss"):
            nm = {"mulps": "mul", "addps": "add", "addss": "add", "subps": "sub",
                  "subss": "sub", "divps": "div", "divss": "div", "mulss": "mul"}[mn]
            reg[o[0]] = (nm, get(o[0]), get(o[1]))
        elif mn == "shufps":
            base = get(o[1])
            if get(o[0]) is not None and not same(get(o[0]), base):
                base = get(o[0])
            reg[o[0]] = ("shuf", base, int(o[2], 16))
        elif mn in ("xorps", "andps", "andnps", "orps"):
            nm = {"xorps": "xor", "andps": "and", "andnps": "andn", "orps": "or"}[mn]
            reg[o[0]] = (nm, get(o[0]), get(o[1]))
        elif mn == "cmpleps":
            log.append((addr, "CMP<=", (simp(get(o[0])), simp(get(o[1])))))
        elif mn == "cmpltps":
            log.append((addr, "CMP<", (simp(get(o[0])), simp(get(o[1])))))
        i += 1
    return slot, log


CV = {}


def main():
    instrs = parse(SRC)
    # map instruction address -> constant name for rip loads
    for addr, mn, ops in instrs:
        m = re.search(r"\[rip \+ (0x[0-9a-f]+)\]", ops)
        if m:
            # the annotation after ';' names the absolute address
            pass
    # second pass: read the annotations from the raw file
    for line in open(SRC):
        m = re.match(r"^([0-9a-f]{6})\s+(.*)$", line.rstrip("\n"))
        if not m:
            continue
        addr = int(m.group(1), 16) + BASE
        mm = re.search(r";\s*\[(0x[0-9a-f]+)\]", line)
        if mm:
            CV[addr] = img_const(int(mm.group(1), 16))
    slot, log = trace(instrs)
    print("=== slots ===")
    seen = {}
    for addr, off, e in log:
        if isinstance(off, str):
            continue
        print(f"{addr:#x} s{off:#06x} = {show(e)}")
    print("\n=== comparisons ===")
    for addr, off, e in log:
        if isinstance(off, str):
            if off.startswith("CMP"):
                print(f"{addr:#x} {off}  {show(e[0])} vs {show(e[1])}")


if __name__ == "__main__":
    main()
