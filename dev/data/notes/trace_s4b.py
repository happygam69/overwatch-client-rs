"""Register/stack tracer for 0x142cc7740 (the 4-simplex reduction).

Builds an expression tree per xmm register and per stack slot, recognises the
client's cross-product idioms, and prints, for every region block, the tests it
runs, the simplex writes it makes and the witness it publishes to `[rcx]`.

Scratch aid only (dev/data is gitignored). Run from the repo root:
    python dev/data/notes/trace_s4b.py > dev/data/notes/s4_regs.txt
"""
import re

SRC = "dev/data/notes/s4_compact.asm"
BASE = 0x140000000
SKIP = [(0x140cc7807, 0x140cc7897)]  # the orientation swap: analyse the no-swap path

RECS = {0x00: "a", 0x50: "b", 0xA0: "c", 0xF0: "d"}


# ---------------------------------------------------------------- expressions
def rot(e):
    if e is None:
        return None
    if e[0] == "rot":
        return ("rot2", e[1])
    return ("rot", e)


def show(e):
    if e is None:
        return "?"
    k = e[0]
    if k == "slot":
        return f"S{e[1]:#x}"
    if k == "vec":
        return e[1]
    if k == "dot":
        return f"dot({show(e[1])},{show(e[2])})"
    if k == "neg":
        return f"-{show(e[1])}"
    if k == "negb":  # sign-mask xor of a vector
        return f"-{show(e[1])}"
    if k == "rot":
        return f"R{show(e[1])}"
    if k == "rot2":
        return f"RR{show(e[1])}"
    if k == "cross":
        return f"cross({show(e[1])},{show(e[2])})"
    if k == "cr0":
        return f"cr0({show(e[1])},{show(e[2])})"
    if k in ("add", "sub", "mul", "div", "and", "andn", "or", "xor"):
        sym = {"add": "+", "sub": "-", "mul": "*", "div": "/", "and": "&",
               "andn": "&~", "or": "|", "xor": "^"}[k]
        return f"({show(e[1])} {sym} {show(e[2])})"
    if k == "const":
        return e[1]
    if k == "splat":
        return f"SP{show(e[1])}"
    return f"{e}"


def same(a, b):
    if a is None or b is None:
        return a is b
    if a[0] != b[0]:
        return False
    if a[0] in ("slot", "vec", "const"):
        return a == b
    if a[0] in ("rot", "rot2", "neg", "negb", "splat"):
        return same(a[1], b[1])
    if a[0] in ("add", "sub", "mul", "div", "and", "andn", "or", "xor", "dot",
                "cross", "cr0"):
        return same(a[1], b[1]) and same(a[2], b[2])
    return a == b


def simp(e):
    if e is None:
        return None
    k = e[0]
    if k == "rot":
        inner = simp(e[1])
        if inner is not None and inner[0] == "rot":
            return simp(("rot", inner[1]))
        # rot(-x) = -rot(x)
        if inner is not None and inner[0] == "negb":
            return simp(("negb", ("rot", inner[1])))
        if inner is not None and inner[0] == "cr0":
            return ("cross", inner[1], inner[2])
        if inner is not None and inner[0] == "cross":
            return ("rotcross", inner[1], inner[2])
        return ("rot", inner)
    if k in ("add", "sub", "mul", "div", "and", "andn", "or", "xor"):
        a, b = simp(e[1]), simp(e[2])
        if k == "sub" and a is not None and b is not None:
            m = cr0_match(a, b)
            if m is not None:
                return ("cr0", m[0], m[1])
        return (k, a, b)
    if k == "negb":
        return ("negb", simp(e[1]))
    if k == "dot":
        return ("dot", simp(e[1]), simp(e[2]))
    if k == "splat":
        inner = simp(e[1])
        m = hsum(inner)
        if m is not None:
            return ("dot", simp(m[0]), simp(m[1]))
        return ("splat", inner)
    if k in ("sh99", "sh55"):
        v = simp(e[1])
        if v is not None and v[0] == "splat":
            return v
        return (k, v)
    return e


def hsum(e):
    """add(add(mul(A,B), sh99(mul(A,B))), sh55(sh99(mul(A,B)))) -> (A, B)."""
    if e is None or e[0] != "add":
        return None
    a, b = e[1], e[2]
    if not (b and b[0] == "sh55"):
        return None
    mid = b[1]
    if not (mid and mid[0] == "sh99"):
        return None
    p = mid[1]
    if not (a and a[0] == "add"):
        return None
    a0, a1 = a[1], a[2]
    if not (a1 and a1[0] == "sh99" and same(a1[1], p)):
        return None
    if not (a0 and a0[0] == "mul"):
        return None
    return (a0[1], a0[2])


def cr0_match(a, b):
    """`rot(u)*v - rot(v)*u` -> cr0(u, v);  `v*rot(u) - u*rot(v)` -> -cr0(u, v)."""
    if a is None or b is None:
        return None
    if a[0] == "mul" and b[0] == "mul":
        a0, a1 = a[1], a[2]
        b0, b1 = b[1], b[2]
        if a0 and a0[0] == "rot" and b0 and b0[0] == "rot":
            if same(a0[1], b1) and same(b0[1], a1):
                return (a0[1], a1)
        if a1 and a1[0] == "rot" and b1 and b1[0] == "rot":
            if same(a1[1], b0) and same(b1[1], a0):
                return (a1[1], a0)  # v*rot(u) - u*rot(v) = -cr0(u,v); sign noted by caller
    return None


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
    if cur.strip():
        res.append(cur.strip())
    return res


def main():
    instrs = parse(SRC)
    reg = {}
    slot = {}
    out = []

    def get(op):
        if op.startswith("xmm"):
            return reg.get(op)
        m = re.match(r"\[rsp\s*(?:\+\s*(0x[0-9a-f]+))?\]", op)
        if m:
            off = int(m.group(1), 16) if m.group(1) else 0
            return slot.get(off) or ("slot", off)
        m = re.match(r"\[rdx(?:\s*\+\s*(0x[0-9a-f]+))?\]", op)
        if m:
            off = int(m.group(1), 16) if m.group(1) else 0
            return ("vec", RECS.get(off, f"rec[{off:#x}]"))
        m = re.match(r"\[rcx\]", op)
        if m:
            return ("vec", "OUT")
        return ("lit", op)

    for addr, mn, ops in instrs:
        if any(lo <= addr < hi for lo, hi in SKIP):
            continue
        o = split_ops(ops) if ops else []
        e0 = get(o[0]) if o else None
        if mn in ("movaps", "movups", "movdqa", "movd", "movss"):
            v = simp(get(o[1]))
            if o[0].startswith("xmm"):
                reg[o[0]] = v
            else:
                m = re.match(r"\[rsp\s*(?:\+\s*(0x[0-9a-f]+))?\]", o[0])
                if m:
                    off = int(m.group(1), 16) if m.group(1) else 0
                    slot[off] = v
                elif "[rcx]" in o[0]:
                    out.append((addr, "WITNESS", v))
                elif "[rdx" in o[0]:
                    out.append((addr, "RECWRITE", (o[0], v)))
                elif "[rax" in o[0]:
                    pass  # register spills of the epilogue
        elif mn in ("mulps", "addps", "addss", "subps", "subss", "divps", "divss", "mulss"):
            nm = {"mulps": "mul", "addps": "add", "addss": "add", "subps": "sub",
                  "subss": "sub", "divps": "div", "divss": "div", "mulss": "mul"}[mn]
            reg[o[0]] = simp((nm, e0, get(o[1])))
        elif mn == "shufps":
            imm = int(o[2], 16)
            base = e0 if not same(e0, get(o[1])) else get(o[1])
            if imm == 0xC9:
                # single-source rotation (dst == src in this function)
                reg[o[0]] = simp(("rot", base if not same(base, get(o[1])) else get(o[1])))
                if same(e0, get(o[1])):
                    reg[o[0]] = simp(("rot", e0))
            elif imm == 0:
                reg[o[0]] = simp(("splat", base))
            elif imm == 0x99:
                reg[o[0]] = simp(("sh99", base))
            elif imm == 0x55:
                reg[o[0]] = simp(("sh55", base))
            else:
                reg[o[0]] = simp(("sh", base, imm))
        elif mn in ("xorps", "andps", "andnps", "orps", "movdqa"):
            nm = {"xorps": "xor", "andps": "and", "andnps": "andn", "orps": "or",
                  "movdqa": "mov"}[mn]
            reg[o[0]] = simp((nm, e0, get(o[1])))
        elif mn in ("cmpleps", "cmpltps"):
            out.append((addr, "TEST" + ("<=" if mn == "cmpleps" else "<"),
                        (simp(get(o[0])), simp(get(o[1])))))

    for addr, kind, payload in out:
        if kind == "WITNESS":
            print(f"{addr:#x} OUT = {show(payload)}")
        elif kind == "RECWRITE":
            print(f"{addr:#x} {payload[0]} = {show(payload[1])}")
        else:
            a, b = payload
            print(f"{addr:#x} {kind} {show(a)} vs {show(b)}")


if __name__ == "__main__":
    main()
