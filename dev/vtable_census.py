"""The vtable census: every run of code pointers in `.rdata`/`.data`, as a table.

    python dev/vtable_census.py                    # summary + the hot slots
    python dev/vtable_census.py --at 0x1431dd118   # one table, named
    python dev/vtable_census.py --slot 0x30        # who lives in one slot
    python dev/vtable_census.py --min 8            # only tables this long

**Why a census and not a read.** A virtual call is `call [rax+disp]`: the
emulator cannot take it, because *which* function runs depends on the object's
runtime type. The dispatch side, however, is static - a class's vtable is a run
of function pointers in read-only data. Measured 2026-11-20: the image has
35,835 slot call sites, 92% of them `[rax+disp]`, and six displacements carry
54% of them. So the slot side is a small table read once, and what this tool
answers per site is the *candidate set*: which functions can be behind
`[rax+0x30]`.

A pointer run is admitted as a vtable on shape alone: at least `--min`
consecutive qwords (default 4), each a `0x140000000`-based address inside
`.text`. That is a **candidate**, not a class: the image carries no RTTI link
from the recovered run to a class name, so a table found here has an address and
a slot list, nothing more. `--at` says which of its targets are functions the
corpus already knows, and `--slot` says how concentrated one slot is - which is
the measurement that decides whether a cluster blocked on that slot is worth a
read.

Read-only against `dev/data/offline_recover/module_offline.bin`; the function
register is `dev/data/corpus/corpus.db`.
"""

from __future__ import annotations

import collections
import sqlite3
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
IMAGE = ROOT / "dev" / "data" / "offline_recover" / "module_offline.bin"
CORPUS = ROOT / "dev" / "data" / "corpus" / "corpus.db"
BASE = 0x140000000

# Where a vtable can live: read-only data, and the raw part of `.data` (the BSS
# tail is zeros in the file, so nothing to scan there).
SCAN_SECTIONS = (".rdata", ".data", "_RDATA")


def sections(img: bytes) -> list[dict]:
    import pe_layout

    return pe_layout.sections(img)


def is_code(va: int, text_lo: int, text_hi: int) -> bool:
    return text_lo <= va < text_hi


def scan(img: bytes, min_len: int) -> list[tuple[int, list[int]]]:
    secs = {s["name"]: s for s in sections(img)}
    text = secs[".text"]
    text_lo, text_hi = BASE + text["va"], BASE + text["va"] + text["vsz"]
    out: list[tuple[int, list[int]]] = []
    for name in SCAN_SECTIONS:
        s = secs.get(name)
        if s is None:
            continue
        # A section's file bytes cover `rsz`; the rest is zero-fill.
        lo, hi = s["va"], s["va"] + min(s["rsz"], s["vsz"])
        run: list[int] = []
        start = lo
        at = lo
        while at + 8 <= hi:
            va = int.from_bytes(img[at : at + 8], "little")
            if is_code(va, text_lo, text_hi):
                if not run:
                    start = at
                run.append(va)
            else:
                if len(run) >= min_len:
                    out.append((start, run))
                run = []
            at += 8
        if len(run) >= min_len:
            out.append((start, run))
    return out


def roots_of() -> tuple[list[int], dict[int, str], dict[int, str]]:
    """Function starts, names and triage states from the corpus register."""
    c = sqlite3.connect(f"file:{CORPUS}?mode=ro", uri=True)
    begins = [r[0] for r in c.execute("SELECT begin FROM fn ORDER BY begin")]
    names = {r[0]: r[1] for r in c.execute("SELECT begin,name FROM triage") if r[1]}
    states = {r[0]: r[1] for r in c.execute("SELECT begin,state FROM triage")}
    return begins, names, states


def root_of(begins: list[int], rva: int) -> int | None:
    import bisect

    i = bisect.bisect_right(begins, rva) - 1
    return begins[i] if i >= 0 else None


def main(argv: list[str]) -> int:
    def pop(flag: str, default: int) -> int:
        if flag in argv:
            i = argv.index(flag)
            v = int(argv[i + 1], 16) if argv[i + 1].startswith("0x") else int(argv[i + 1])
            del argv[i : i + 2]
            return v
        return default

    min_len = pop("--min", 4)
    at = pop("--at", -1)
    slot = pop("--slot", -1)
    if at >= BASE:
        at -= BASE
    ctors_mode = "--ctors" in argv
    if ctors_mode:
        argv.remove("--ctors")

    img = IMAGE.read_bytes()
    tables = scan(img, min_len)
    begins, names, states = roots_of()
    ctors: dict[int, int] = {}

    if at >= 0:
        found = [(a, t) for a, t in tables if a == at or a <= at < a + 8 * len(t)]
        if not found:
            print(f"{BASE + at:#x}: no pointer run starts at or contains it")
            return 1
        start, targets = found[0]
        skip = (at - start) // 8
        print(f"table at {BASE + start:#x}, {len(targets)} slots (requested {BASE + at:#x})")
        ctor = ctors.get(start)
        if ctor:
            print(f"  installed by {ctor:#x} (function {BASE + root_of(begins, ctor - BASE):#x})" if root_of(begins, ctor - BASE) is not None else f"  installed by {ctor:#x}")
        for i, t in enumerate(targets):
            if i < skip:
                continue
            r = root_of(begins, t - BASE)
            nm = names.get(r, "") if r is not None else ""
            st = states.get(r, "") if r is not None else ""
            print(
                f"  +0x{(i - skip) * 8:03x}  {t:#x}  {(nm or '?')[:30]:30s} {st:8s}"
                f" {'' if r is not None and r == t - BASE else 'interior'}"
            )
        return 0

    if slot >= 0:
        tally = collections.Counter()
        for _start, targets in plausible(tables):
            if slot // 8 < len(targets):
                tally[targets[slot // 8]] += 1
        total = sum(tally.values())
        print(
            f"slot +0x{slot:x}: {len(tally)} distinct target(s) over {total} table(s)"
        )
        for va, n in tally.most_common(20):
            r = root_of(begins, va - BASE)
            nm = names.get(r, "") if r is not None else ""
            st = states.get(r, "") if r is not None else ""
            print(f"  {va:#x} x{n:5d}  {(nm or '?')[:32]:32s} {st}")
        return 0

    if ctors_mode:
        ctors = find_ctors(img, [BASE + a for a, _t in tables])
        print(f"vtable installs found: {len(ctors)} over {len(tables)} table(s)")
        by_fn = collections.Counter(
            root_of(begins, site - BASE) for site in ctors.values()
        )
        print(f"  distinct installing functions: {len(by_fn)}")
        for fn_rva, n in by_fn.most_common(10):
            if fn_rva is None:
                continue
            nm = names.get(fn_rva, "")
            st = states.get(fn_rva, "")
            print(f"    {BASE + fn_rva:#x} installs {n:3d} table(s)  {(nm or '?')[:28]:28s} {st}")
        return 0

    # Summary.
    total_slots = sum(len(t) for _a, t in tables)
    shape = plausible(tables)
    print(f"{len(tables)} pointer run(s) of >={min_len} code pointers, {total_slots} slots")
    print(
        f"  {len(shape)} are vtable-shaped (4..64 slots, {sum(len(t) for _a, t in shape)} slots);"
        " the rest are larger pointer arrays (jump/handler tables), kept out of the slot numbers"
    )
    if not tables:
        return 0
    sizes = sorted(len(t) for _a, t in tables)
    print(
        f"  sizes: min {sizes[0]}, median {sizes[len(sizes) // 2]}, "
        f"max {sizes[-1]}, mean {total_slots / len(sizes):.1f}"
    )
    # Slots are displaced by 8 from the table's own address: slot k = [vt + 8k].
    hot = collections.Counter()
    targets = collections.Counter()
    for _start, t in tables:
        for i, va in enumerate(t):
            hot[i * 8] += 1
            targets[va] += 1
    print(f"  distinct slot targets: {len(targets)}")
    print("\n  the most populated slots (a site `call [reg+disp]` picks one of these):")
    for disp, n in hot.most_common(10):
        distinct = len({t[disp // 8] for _a, t in shape if disp // 8 < len(t)})
        top = collections.Counter(
            t[disp // 8] for _a, t in shape if disp // 8 < len(t)
        ).most_common(1)
        share = f", top {top[0][0]:#x} in {100 * top[0][1] / n:.0f}%" if top else ""
        print(f"    +0x{disp:<4x} {n:6d} slots, {distinct:5d} distinct target(s){share}")
    in_scope = collections.Counter(
        states.get(root_of(begins, t - BASE)) for t in targets
    )
    print(f"\n  of {len(targets)} distinct slot targets, the triage scope holds {len(targets) - in_scope[None]}")
    print(f"  by triage state: {dict(in_scope.most_common(6))}")
    print(
        "\n  A slot is not a resolution: without the object's type a site is one of"
        " hundreds. What resolves it is the constructor that installs the table -"
        " `--ctors` walks lea+store sites for that."
    )
    return 0


def plausible(tables):
    """Runs shaped like a class vtable rather than a handler array."""
    return [(a, t) for a, t in tables if 4 <= len(t) <= 64]


def find_ctors(img: bytes, table_starts: list[int]) -> dict[int, int]:
    """table start -> the `lea` site that loads it (RVA), for stores nearby.

    A constructor installs its vtable with `lea rax, [rip + table]; mov [obj], rax`.
    The displacement scan is `dev/rip_refs.py`'s: every 4-byte field that could end
    an instruction is solved as `end + disp`, then capstone re-decodes the hit so
    a coincidental field is rejected.
    """
    import numpy as np
    import capstone

    secs = {s["name"]: s for s in sections(img)}
    text = secs[".text"]
    lo, hi = text["va"], text["va"] + text["rsz"]
    data = np.frombuffer(img, dtype=np.uint8)
    seg = data[lo:hi]
    n = len(seg) - 4
    b = np.lib.stride_tricks.as_strided(seg, shape=(n, 4), strides=(1, 1))
    disp = (
        b[:, 0].astype(np.uint32)
        | (b[:, 1].astype(np.uint32) << 8)
        | (b[:, 2].astype(np.uint32) << 16)
        | (b[:, 3].astype(np.uint32) << 24)
    ).view(np.int32)
    cand = BASE + lo + np.arange(n, dtype=np.int64) + 4 + disp.astype(np.int64)
    want = np.array(sorted(set(table_starts)), dtype=np.int64)
    mask = np.isin(cand, want)
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
    md.detail = True
    out: dict[int, int] = {}
    for j in np.nonzero(mask)[0]:
        target = int(cand[j])
        end = int(BASE + lo + j + 4)
        for back in range(1, 8):
            start = end - back
            code = img[start - BASE : end - BASE]
            ins = next(md.disasm(code, start, 1), None)
            if ins is None or ins.address + ins.size != end:
                continue
            ops = ins.operands
            rip = any(
                o.type == capstone.x86.X86_OP_MEM
                and o.mem.base == capstone.x86.X86_REG_RIP
                for o in ops
            )
            if not rip or ins.mnemonic not in ("lea", "mov"):
                continue
            # does the loaded register get stored into memory soon after?
            if ins.mnemonic != "lea" or not ops or ops[0].type != capstone.x86.X86_OP_REG:
                continue
            reg = ops[0].reg
            pc, stop = ins.address + ins.size, ins.address + ins.size + 160
            while pc < stop:
                nxt = next(md.disasm(img[pc - BASE : pc - BASE + 15], pc), None)
                if nxt is None:
                    break
                if (
                    nxt.mnemonic == "mov"
                    and len(nxt.operands) == 2
                    and nxt.operands[0].type == capstone.x86.X86_OP_MEM
                    and nxt.operands[1].type == capstone.x86.X86_OP_REG
                    and nxt.operands[1].reg == reg
                ):
                    out.setdefault(target - BASE, nxt.address)
                    break
                pc += nxt.size
            break
    return out


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
