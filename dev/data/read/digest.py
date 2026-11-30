"""Per-function digest for the shape-producer census list.

Usage: python dev/data/read/digest.py 0x14201b1cd [...]
Prints, per function: its Ghidra/pdata name, the prologue, every call with a
name from docs/function-names.csv, and a 6-instruction window before each call
to one of the four shape builders.
"""
from __future__ import annotations

import csv
import json
import subprocess
import sys

import capstone

sys.path.insert(0, r"E:\overwatch-client-rs\dev")
from frame_check import pdata_ranges  # noqa: E402

IMAGE = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
BASE = 0x140000000
NAMES = r"E:\overwatch-client-rs\docs\function-names.csv"
MD = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
MD.detail = True
BUILDERS = {
    0x142CB3940: "ShapeAddToBody",
    0x142CC3D90: "OwnerCreateBody",
    0x142CD4EF0: "ShapeAddToOwner",
    0x142CB7F10: "ShapeEntryFromDescriptor",
    0x142CAE540: "MeshShapeFill",
}
STU = {0x1421D26D0: "StuLoadSubAssets", 0x141C232F0: "memcpy", 0x142EFE2B0: "memmove"}


def names() -> dict[int, str]:
    table = {}
    with open(NAMES, newline="", encoding="utf-8") as handle:
        for row in csv.DictReader(handle):
            try:
                table[int(row["address"], 0)] = row["name"]
            except (ValueError, KeyError):
                continue
    return table


def ghidra(start: int) -> tuple[str, int]:
    body = json.dumps({"function": hex(start), "fields": "signature", "program": "Overwatch.exe"})
    out = subprocess.run(
        ["curl", "-s", "--max-time", "60", "-X", "POST",
         "-H", "Content-Type: application/json", "--data-binary", body,
         "http://127.0.0.1:8089/get_functions"],
        capture_output=True, text=True,
    )
    try:
        data = json.loads(out.stdout)
        if "error" in data:
            return ("", 0)
        if int(str(data.get("address")), 16) == start:
            return (data.get("name") or "", int(data.get("size") or 0))
    except (json.JSONDecodeError, ValueError, TypeError):
        pass
    return ("", 0)


def main(argv: list[str]) -> int:
    image = open(IMAGE, "rb").read()
    parsed = pdata_ranges(image)
    assert parsed is not None
    ranges = parsed[0]
    table = names()
    for arg in argv:
        start = int(arg, 0)
        name, size = ghidra(start)
        if not size:
            best = None
            for b, e in ranges:
                if b == start - BASE and (best is None or e > best):
                    best = e
            end = (best if best is not None else start - BASE + 0x400) + BASE
            name = name or f"pdata_{start:#x}"
        else:
            end = start + size
        code = image[start - BASE:end - BASE]
        print(f"\n### {start:#x} {name} ({end - start:#x} bytes)")
        ins_list = list(MD.disasm(code, start))
        print("  prologue: " + " | ".join(
            f"{i.mnemonic} {i.op_str}" for i in ins_list[:8]))
        calls = {}
        for i in ins_list:
            if i.mnemonic == "call" and i.operands and i.operands[0].type == capstone.x86.X86_OP_IMM:
                calls.setdefault(i.operands[0].imm, []).append(i.address)
        interesting = {a: s for a, s in calls.items() if a in BUILDERS or a in STU}
        print("  builder/loader/memcpy calls: " + json.dumps(
            {f"{NAMES_.get(a, hex(a))}": [hex(x) for x in s] for a, s in interesting.items()}))
        others = [f"{table.get(a, hex(a))}@{a:#x}x{len(s)}" for a, s in calls.items()
                  if a not in BUILDERS and a not in STU]
        print("  other calls: " + ", ".join(others[:18]))
        for a, sites in interesting.items():
            for site in sites:
                idx = next((k for k, i in enumerate(ins_list) if i.address == site), 0)
                window = ins_list[max(0, idx - 6):idx + 1]
                print(f"    before {BUILDERS.get(a, hex(a))} @{site:#x}:")
                for i in window:
                    print(f"      {i.address:#x} {i.mnemonic} {i.op_str}")
    return 0


NAMES_ = {}


if __name__ == "__main__":
    NAMES_ = names()
    raise SystemExit(main(sys.argv[1:]))
