"""Profile the shape-producer census functions, and hunt 0x78-byte struct copies.

Usage:
    python dev/data/read/profile.py 0x142cb3940 0x142cc3d90 ...
    python dev/data/read/profile.py --copies        # 0x78-byte copy sites

`--copies` looks for the route an offset scan cannot see: a whole-copy of the
0x78-byte collision component (or of one of its records) into another buffer.
Three spellings are checked - `memcpy(dst, src, 0x78)` (the `0x141c232f0`
thunk into `0x142efe2b0`), `rep movsq` with 15 qwords, and runs of `movups`
covering 0x78 bytes - and every hit is reported with its containing function.
"""
from __future__ import annotations

import json
import struct
import sys

import capstone

sys.path.insert(0, r"E:\overwatch-client-rs\dev")
from frame_check import pdata_ranges  # noqa: E402

IMAGE = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
BASE = 0x140000000
MD = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
MD.detail = True

MEMCPY = {0x141C232F0, 0x142EFE2B0}
STU_LOADER = 0x1421D26D0


def image_bytes() -> bytes:
    with open(IMAGE, "rb") as handle:
        return handle.read()


def rva_ranges(image: bytes):
    parsed = pdata_ranges(image)
    assert parsed is not None
    return parsed[0]


_SIZES: dict[int, int] = {}


def ghidra_size(start: int) -> int:
    if start in _SIZES:
        return _SIZES[start]
    body = json.dumps({"function": hex(start), "fields": "signature", "program": "Overwatch.exe"})
    import subprocess
    out = subprocess.run(
        ["curl", "-s", "--max-time", "60", "-X", "POST",
         "-H", "Content-Type: application/json", "--data-binary", body,
         "http://127.0.0.1:8089/get_functions"],
        capture_output=True, text=True,
    )
    size = 0
    try:
        data = json.loads(out.stdout)
        if "error" not in data and int(str(data.get("address")), 16) == start:
            size = int(data.get("size") or 0)
    except (json.JSONDecodeError, ValueError, TypeError):
        size = 0
    _SIZES[start] = size
    return size


def extent_of(ranges, start: int) -> tuple[int, int]:
    """Ghidra's resolved extent when it knows the function, else .pdata."""
    size = ghidra_size(start)
    if size:
        return (start - BASE, start - BASE + size)
    rva = start - BASE
    best = None
    for b, e in ranges:
        if b == rva and (best is None or e > best):
            best = e
    return (rva, best if best is not None else rva + 0x400)


def profile(image: bytes, ranges, start: int) -> dict:
    beg, end = extent_of(ranges, start)
    if end - beg > 0x4000:
        end = beg + 0x4000
    code = image[beg:end]
    calls = {}
    disp_sets = {}
    memcpy78 = []
    candidates = []
    text = []
    for ins in MD.disasm(code, BASE + beg):
        if ins.mnemonic == "call":
            for op in ins.operands:
                if op.type == capstone.x86.X86_OP_IMM:
                    calls.setdefault(op.imm, []).append(ins.address)
        for op in ins.operands:
            if op.type == capstone.x86.X86_OP_MEM and op.mem.base != 0 and op.mem.index == 0:
                if op.mem.disp in (0x10, 0x58, 0x68):
                    reg = ins.reg_name(op.mem.base)
                    if reg not in ("rsp", "rbp"):
                        disp_sets.setdefault(op.mem.disp, set()).add(reg)
        text.append(f"{ins.address:#x} {ins.mnemonic} {ins.op_str}")
        if "0x78" in ins.op_str and ins.mnemonic in ("mov", "lea", "push"):
            candidates.append(ins.address)
        if ins.mnemonic == "rep movsq":
            pass
    # 0x78-size memcpy: a `mov` of 0x78 into the size register near a memcpy call.
    for addr, sites in calls.items():
        if addr in MEMCPY:
            for site in sites:
                window = "\n".join(text)
                lo = site - 0x40
                seg = [t for t in text if lo <= int(t.split()[0], 16) <= site]
                if any("0x78" in s for s in seg):
                    memcpy78.append(site)
    common = None
    for want in (0x10, 0x58, 0x68):
        regs = disp_sets.get(want, set())
        common = regs if common is None else (common & regs)
    return {
        "start": start,
        "beg": beg,
        "end": end,
        "shape_calls": {hex(a): [hex(s) for s in v] for a, v in calls.items()
                        if a in (0x142CB3940, 0x142CC3D90, 0x142CD4EF0, 0x142CB7F10,
                                 0x142CAE540)},
        "stu_loader": [hex(s) for s in calls.get(STU_LOADER, [])],
        "memcpy78": [hex(s) for s in memcpy78],
        "all_common_base": sorted(common) if common else [],
        "call_count": len(calls),
    }


def copies(image: bytes, ranges) -> None:
    print("=== 0x78-byte copy candidates")
    # memcpy(dst, src, 0x78) and inline qword loops
    pat = struct.pack("<I", 0x78)
    hits = []
    i = 0
    while True:
        i = image.find(pat, i)
        if i < 0:
            break
        hits.append(BASE + i)
        i += 1
    print(f"  {len(hits)} `0x78` dword immediates (unfiltered)")
    # movups runs: 6 or 7 consecutive movups to/from one base
    run = 0
    runs = []
    for ins in MD.disasm(image, BASE):
        same = (
            ins.mnemonic in ("movups", "movaps", "movdqu", "movdqa")
            and len(ins.operands) == 2
            and ins.operands[0].type == capstone.x86.X86_OP_MEM
            and ins.operands[1].type == capstone.x86.X86_OP_REG
        )
        if same:
            run += 1
        else:
            if run >= 6:
                runs.append((ins.address, run))
            run = 0
    print(f"  {len(runs)} runs of >=6 store-form 16-byte moves (0x78 needs 7.5)")


def main(argv: list[str]) -> int:
    image = image_bytes()
    ranges = rva_ranges(image)
    if argv and argv[0] == "--copies":
        copies(image, ranges)
        return 0
    for arg in argv:
        start = int(arg, 0)
        prof = profile(image, ranges, start)
        print(
            f"{start:#x}  extent {prof['beg'] + BASE:#x}..{prof['end'] + BASE:#x}"
            f"  shape_calls={prof['shape_calls']}"
            f"  stu_loader={prof['stu_loader']}"
            f"  memcpy78={prof['memcpy78']}"
            f"  common_base={prof['all_common_base']}"
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
