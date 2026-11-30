"""Per-region decoder for 0x142cc7740 (the 4-simplex reduction).

The function is a chain of region blocks: a block runs three or four scalar
tests, and falls through to the next block only when a test fails.  Each block
starts with its own tests, so the register state that reaches block N+1 is the
state at the *end of block N's tests*, not at the end of its body.  This script
models exactly that: it traces the prologue once, then each block from the
state its predecessor's tests left, and prints the block's tests, its simplex
record writes (weights, copies) and the witness it publishes to `[rcx]`.

Scratch aid only (dev/data is gitignored):
    python dev/data/notes/trace_s4c.py > dev/data/notes/s4_blocks.txt
"""
import re

SRC = "dev/data/notes/s4_compact.asm"
BASE = 0x140000000
SWAP = (0x140cc7807, 0x140cc7897)
PROLOGUE_END = 0x140cc7897   # just after the orientation swap merge
RECS = {0x00: "a", 0x50: "b", 0xA0: "c", 0xF0: "d"}


# ---------------------------------------------------------------- expressions
def show(e):
    if e is None:
        return "?"
    k = e[0]
    if k == "slot":
        return f"S{e[1]:#04x}"
    if k == "vec":
        return e[1]
    if k == "dot":
        return f"dot({show(e[1])},{show(e[2])})"
    if k == "rot":
        return f"R{show(e[1])}"
    if k == "cross":
        return f"C({show(e[1])},{show(e[2])})"
    if k == "neg":
        return f"-{show(e[1])}"
    if k in ("add", "sub", "mul", "div"):
        sym = {"add": "+", "sub": "-", "mul": "*", "div": "/"}[k]
        return f"({show(e[1])}{sym}{show(e[2])})"
    if k in ("and", "andn", "or", "xor"):
        sym = {"and": "&", "andn": "&~", "or": "|", "xor": "^"}[k]
        return f"({show(e[1])}{sym}{show(e[2])})"
    if k == "const":
        return e[1]
    if k == "splat":
        return f"SP({show(e[1])})"
    if k == "sh99":
        return f"y9({show(e[1])})"
    if k == "sh55":
        return f"z5({show(e[1])})"
    return f"{e}"


def same(a, b):
    if a is None or b is None:
        return a is b
    if a[0] != b[0]:
        return False
    if a[0] in ("slot", "vec", "const"):
        return a == b
    if a[0] in ("rot", "splat", "sh99", "sh55", "neg"):
        return same(a[1], b[1])
    if a[0] in ("add", "sub", "mul", "div", "and", "andn", "or", "xor", "dot", "cross"):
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
        if inner is not None and inner[0] == "cross":
            return ("rotcross", inner[1], inner[2])
        if inner is not None and inner[0] == "neg":
            return simp(("neg", ("rot", inner[1])))
        return ("rot", inner)
    if k in ("add", "sub", "mul", "div", "and", "andn", "or", "xor"):
        a, b = simp(e[1]), simp(e[2])
        if k == "sub":
            m = cr0(a, b)
            if m is not None:
                return ("cross", m[0], m[1])
        return (k, a, b)
    if k == "splat":
        inner = simp(e[1])
        m = hsum(inner)
        if m is not None:
            return ("dot", simp(m[0]), simp(m[1]))
        if inner is not None and inner[0] == "splat":
            return inner
        return ("splat", inner)
    if k in ("sh99", "sh55"):
        v = simp(e[1])
        if v is not None and v[0] == "splat":
            return v
        return (k, v)
    if k == "neg":
        return ("neg", simp(e[1]))
    return e


def cr0(a, b):
    """`rot(u)*v - rot(v)*u` -> cross(u, v)."""
    if a is None or b is None or a[0] != "mul" or b[0] != "mul":
        return None
    a0, a1 = a[1], a[2]
    b0, b1 = b[1], b[2]
    if a0 and a0[0] == "rot" and b0 and b0[0] == "rot":
        if same(a0[1], b1) and same(b0[1], a1):
            return (a0[1], a1)
    return None


def hsum(e):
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


class Machine:
    def __init__(self):
        self.reg = {}
        self.slot = {}
        self.log = []

    def copy(self):
        m = Machine()
        m.reg = dict(self.reg)
        m.slot = dict(self.slot)
        return m

    def get(self, op):
        if op.startswith("xmm"):
            return self.reg.get(op)
        m = re.match(r"\[rsp\s*(?:\+\s*(0x[0-9a-f]+))?\]", op)
        if m:
            off = int(m.group(1), 16) if m.group(1) else 0
            return self.slot.get(off) or ("slot", off)
        m = re.match(r"\[rdx(?:\s*\+\s*(0x[0-9a-f]+))?\]", op)
        if m:
            off = int(m.group(1), 16) if m.group(1) else 0
            return ("vec", RECS.get(off, f"rec[{off:#x}]"))
        return ("lit", op)

    def step(self, addr, mn, ops, record=True):
        o = split_ops(ops) if ops else []
        if not o:
            return
        e0 = self.get(o[0])
        if mn in ("movaps", "movups", "movdqa", "movd", "movss"):
            v = simp(self.get(o[1]))
            if o[0].startswith("xmm"):
                self.reg[o[0]] = v
            else:
                m = re.match(r"\[rsp\s*(?:\+\s*(0x[0-9a-f]+))?\]", o[0])
                if m:
                    off = int(m.group(1), 16) if m.group(1) else 0
                    self.slot[off] = v
                    if record and off:
                        self.log.append(("SLOT", addr, (off, v)))
                elif record:
                    if "[rcx]" in o[0]:
                        self.log.append(("WITNESS", addr, v))
                    elif "[rdx" in o[0]:
                        self.log.append(("REC", addr, (o[0], v)))
        elif mn in ("mulps", "addps", "addss", "subps", "subss", "divps", "divss", "mulss"):
            nm = {"mulps": "mul", "addps": "add", "addss": "add", "subps": "sub",
                  "subss": "sub", "divps": "div", "divss": "div", "mulss": "mul"}[mn]
            self.reg[o[0]] = simp((nm, e0, self.get(o[1])))
        elif mn == "shufps":
            imm = int(o[2], 16)
            src = self.get(o[1])
            if imm == 0xC9:
                self.reg[o[0]] = simp(("rot", e0 if not same(e0, src) else src))
            elif imm == 0:
                self.reg[o[0]] = simp(("splat", e0 if e0 is not None else src))
            elif imm == 0x99:
                self.reg[o[0]] = simp(("sh99", e0 if e0 is not None else src))
            elif imm == 0x55:
                self.reg[o[0]] = simp(("sh55", e0 if e0 is not None else src))
            else:
                self.reg[o[0]] = simp(("sh", e0, imm))
        elif mn in ("xorps", "andps", "andnps", "orps"):
            nm = {"xorps": "xor", "andps": "and", "andnps": "andn", "orps": "or"}[mn]
            self.reg[o[0]] = simp((nm, e0, self.get(o[1])))
        elif mn in ("cmpleps", "cmpltps"):
            if record:
                self.log.append(("TEST" + ("<=" if mn == "cmpleps" else "<"), addr,
                                 (simp(self.get(o[0])), simp(self.get(o[1])))))


def main():
    instrs = parse(SRC)
    by_addr = {a: (mn, o) for a, mn, o in instrs}
    # block starts: the jne targets plus the prologue's first test
    starts = {PROLOGUE_END}
    for addr, mn, ops in instrs:
        if mn.startswith("j") and "0x" in ops:
            m = re.search(r"0x([0-9a-f]+)", ops)
            if m:
                t = int(m.group(1), 16)
                if t >= 0x142000000:
                    t -= 0x2000000
                if BASE + 0xcc7740 <= t < BASE + 0xcc8d72 and t > addr:
                    starts.add(t)
    starts = sorted(starts)
    machine = Machine()
    # trace the prologue
    for addr, mn, ops in instrs:
        if addr >= PROLOGUE_END:
            break
        if SWAP[0] <= addr < SWAP[1]:
            continue
        machine.step(addr, mn, ops, record=False)

    for index, start in enumerate(starts):
        end = starts[index + 1] if index + 1 < len(starts) else BASE + 0xcc8d72
        block = [(a, mn, o) for a, mn, o in instrs if start <= a < end]
        # tests end at the last forward jne; that state feeds the next block
        last_jne = None
        for pos, (a, mn, o) in enumerate(block):
            if mn == "jne":
                last_jne = pos
        body = machine.copy()
        entry_next = None
        print(f"\n=== block {start:#x} .. {end - 1:#x} ===")
        for pos, (a, mn, o) in enumerate(block):
            body.step(a, mn, o)
            if pos == last_jne:
                entry_next = body.copy()
        for kind, addr, payload in body.log:
            if kind.startswith("TEST"):
                a_, b_ = payload
                print(f"  {addr:#x} {kind:6s} {show(a_)}  vs  {show(b_)}")
            elif kind == "SLOT":
                off, v = payload
                print(f"  {addr:#x} slot {off:#06x} = {show(v)}")
            elif kind == "REC":
                print(f"  {addr:#x} WRITE {payload[0]} = {show(payload[1])}")
            elif kind == "WITNESS":
                print(f"  {addr:#x} OUT   = {show(payload)}")
        if entry_next is None:
            entry_next = body
        machine = entry_next


if __name__ == "__main__":
    main()
