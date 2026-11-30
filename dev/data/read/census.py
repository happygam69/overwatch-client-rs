"""Shape-producer census: union of Ghidra's caller functions and a verified scan.

Usage:
    python dev/data/read/census.py 0x142cb3940 [more targets]
    python dev/data/read/census.py --json out.json 0x142cb3940 ...

Why this exists: Ghidra's caller metadata in this project is incomplete (the
client's unwind info is chained/fragmented, and undefined regions hide call
sites), while a bare `E8 rel32` byte scan produces false positives (the same
four bytes occur inside other instructions and inside data). Neither list is
the census. This tool unions them at the *function* level and verifies every
candidate site by decoding.

For each target it prints, per function:

  function   the enclosing .pdata function (outermost range, so chained
             fragments collapse into their parent) and Ghidra's name
  sources    E8 (byte scan), ghidra (the bridge's caller list), or both
  sites      every verified `CALL target` site in that function

A site is verified only when a linear decode from a plausible function start
lands on it exactly with a `call` to the target. Ghidra-only callers are then
checked for a tail `jmp` to the target or for an indirect call through a slot
that holds the target.
"""
from __future__ import annotations

import json
import struct
import subprocess
import sys

import capstone

sys.path.insert(0, r"E:\overwatch-client-rs\dev")
from frame_check import pdata_ranges  # noqa: E402

IMAGE = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
BASE = 0x140000000
BRIDGE = "http://127.0.0.1:8089"

MD = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
MD.detail = True


def image_bytes() -> bytes:
    with open(IMAGE, "rb") as handle:
        return handle.read()


def bridge(path: str, body: dict) -> dict:
    out = subprocess.run(
        ["curl", "-s", "--max-time", "180", "-X", "POST",
         "-H", "Content-Type: application/json",
         "--data-binary", json.dumps(body), BRIDGE + path],
        capture_output=True, text=True,
    )
    try:
        return json.loads(out.stdout)
    except json.JSONDecodeError:
        return {}


def rel_sites(image: bytes, target: int, opcode: int) -> list[int]:
    """Every `opcode rel32` whose destination is `target`."""
    out = []
    start = 0
    needle = bytes([opcode])
    while True:
        i = image.find(needle, start)
        if i < 0:
            break
        start = i + 1
        if i + 5 > len(image):
            break
        rel = struct.unpack_from("<i", image, i + 1)[0]
        if BASE + i + 5 + rel == target:
            out.append(BASE + i)
    return out


def ghidra_callers(target: int) -> list[tuple[int, str, int]]:
    data = bridge("/get_functions", {"function": hex(target), "fields": "callers",
                                     "program": "Overwatch.exe"})
    out = []
    for call in data.get("callers") or []:
        addr = call.get("address")
        if addr is None:
            continue
        out.append((int(str(addr), 16), call.get("name") or "", 0))
    return out


def ghidra_function(site: int) -> tuple[int, str]:
    data = bridge("/get_functions", {"function": hex(site), "fields": "signature",
                                     "program": "Overwatch.exe"})
    if "error" in data:
        return (0, "(none)")
    return (int(str(data.get("address")), 16), data.get("name") or "?")


def outermost(ranges: list[tuple[int, int]], rva: int):
    hits = [(b, e) for b, e in ranges if b <= rva < e]
    if not hits:
        return None
    hits.sort(key=lambda be: (be[0], -be[1]))
    return hits[0]


def verify_local(image: bytes, site: int, target: int, window: int = 16) -> str:
    """Decode backwards over a short window: does some start reach the site?

    The mover module has obfuscated stretches that desync a linear decode from
    the function's begin, so a body-start decode can miss a real call. A short
    window that ends exactly on the site, whose last instruction is a `CALL
    target`, is the fallback evidence; the call target must match, so a chance
    alignment would have to encode this exact call.
    """
    rva = site - BASE
    for start in range(rva - 1, rva - window - 1, -1):
        if start < 0:
            break
        code = image[start:rva + 8]
        ins_list = list(MD.disasm(code, BASE + start))
        if not ins_list:
            continue
        last = ins_list[-1]
        if last.address != site:
            continue
        if len(ins_list) < 2:
            continue
        if last.mnemonic != "call":
            continue
        for op in last.operands:
            if op.type == capstone.x86.X86_OP_IMM and op.imm == target:
                return "ok-local"
    return ""


def verify(image: bytes, site: int, target: int, ranges: list[tuple[int, int]]) -> str:
    rva = site - BASE
    starts: list[int] = []
    outer = outermost(ranges, rva)
    if outer:
        starts.append(outer[0])
    starts.extend(sorted({b for b, _e in ranges if b <= rva}, reverse=True)[:8])
    for begin in starts:
        length = min(rva + 0x10 - begin, 0x8000)
        if length <= 0:
            continue
        code = image[begin:begin + length]
        for ins in MD.disasm(code, BASE + begin):
            a = ins.address - BASE
            if a > rva:
                break
            if a != rva:
                continue
            if ins.mnemonic != "call":
                return f"boundary is {ins.mnemonic}"
            for op in ins.operands:
                if op.type == capstone.x86.X86_OP_IMM:
                    return "ok" if op.imm == target else f"call to {op.imm:#x}"
            return "call without immediate"
    return "not on a decoded boundary"


def indirect_or_tail(image: bytes, begin: int, end: int, target: int) -> str:
    """Why a Ghidra-only caller might reach the target without an `E8`."""
    code = image[begin:end]
    for ins in MD.disasm(code, BASE + begin):
        for op in ins.operands:
            if op.type == capstone.x86.X86_OP_IMM and op.imm == target:
                if ins.mnemonic in ("jmp", "call", "push"):
                    return f"{ins.mnemonic} at {ins.address:#x}"
    # A pointer slot holding the target, reloaded in this function.
    raw = struct.pack("<Q", target)
    at = image.find(raw, begin, end)
    if at >= 0:
        return f"pointer literal at {BASE + at:#x}"
    return "no direct reach found"


def main(argv: list[str]) -> int:
    out_path = None
    if argv[:1] == ["--json"]:
        out_path = argv[1]
        argv = argv[2:]
    image = image_bytes()
    parsed = pdata_ranges(image)
    if parsed is None:
        print("no .pdata")
        return 1
    ranges, _lo, _hi = parsed
    report = {}
    for arg in argv:
        target = int(arg, 0)
        scanned = {s: "ok" for s in rel_sites(image, target, 0xE8)}
        tails = rel_sites(image, target, 0xE9)
        gh = ghidra_callers(target)
        gh_funcs = {a: n for a, n, _s in gh}
        print(f"\n=== target {target:#x}: E8 {len(scanned)} sites, "
              f"{len(tails)} tail-jmp sites, ghidra {len(gh_funcs)} caller function(s)")

        funcs: dict[int, dict] = {}

        def record(func_start: int, name: str) -> dict:
            if func_start not in funcs:
                outer = outermost(ranges, func_start - BASE)
                funcs[func_start] = {
                    "start": func_start,
                    "name": name,
                    "pdata_end": (BASE + outer[1]) if outer else 0,
                    "e8": [],
                    "e9": [],
                    "ghidra": False,
                }
            return funcs[func_start]

        for site in sorted(scanned):
            verdict = verify(image, site, target, ranges)
            if verdict != "ok":
                verdict = verify_local(image, site, target)
            if not verdict.startswith("ok"):
                print(f"  rejected {site:#x}: {verdict}")
                continue
            g_start, g_name = ghidra_function(site)
            if g_start:
                start, name = g_start, g_name
            else:
                outer = outermost(ranges, site - BASE)
                start = BASE + outer[0] if outer else 0
                name = f"pdata_{start:#x}"
            record(start, name)["e8"].append(site)
        for site in tails:
            g_start, g_name = ghidra_function(site)
            if g_start:
                start, name = g_start, g_name
            else:
                outer = outermost(ranges, site - BASE)
                start = BASE + outer[0] if outer else 0
                if not start:
                    continue
                name = f"pdata_{start:#x}"
            record(start, name)["e9"].append(site)
        for addr, name in gh_funcs.items():
            rec = funcs.get(addr)
            if rec is None:
                outer = outermost(ranges, addr - BASE)
                rec = record(addr, name)
                if outer:
                    rec["pdata_end"] = BASE + outer[1]
            rec["ghidra"] = True

        for start, rec in sorted(funcs.items()):
            sources = []
            if rec["e8"]:
                sources.append("E8")
            if rec["ghidra"]:
                sources.append("ghidra")
            if rec["e9"]:
                sources.append("E9")
            note = ""
            if rec["ghidra"] and not rec["e8"]:
                note = indirect_or_tail(image, start - BASE, (rec["pdata_end"] or start + 0x400) - BASE, target)
            print(f"  {start:#x} {rec['name'][:34]:34} sources={'+'.join(sources) or '?':12} "
                  f"sites={[hex(s) for s in rec['e8']] or [hex(s) for s in rec['e9']]}"
                  + (f"  [{note}]" if note else ""))
        report[target] = funcs
    if out_path:
        with open(out_path, "w", encoding="utf-8") as handle:
            json.dump({hex(k): {hex(f): v for f, v in funcs.items()}
                       for k, funcs in report.items()}, handle, indent=1)
        print(f"\nwrote {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
