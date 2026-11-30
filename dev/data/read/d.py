"""Disassemble an exe-address range from the offline image.

Usage: python dev/data/read/d.py 0x14213c900 0x14213cc00 [--callers N]

Addresses are image addresses (base 0x140000000). Reads
dev/data/offline_recover/module_offline.bin directly; the file starts at the
image base, so file offset = address - 0x140000000.
"""

import csv
import struct
import sys

import capstone

IMAGE = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
NAMES = r"E:\overwatch-client-rs\docs\function-names.csv"
BASE = 0x140000000
DELTA = 0x7FF684D20000  # exe address -> harness v2b address


def load() -> bytes:
    with open(IMAGE, "rb") as handle:
        return handle.read()


def names() -> dict:
    table = {}
    try:
        with open(NAMES, newline="", encoding="utf-8") as handle:
            for row in csv.DictReader(handle):
                key = row.get("address") or row.get("Address") or ""
                name = row.get("name") or row.get("Name") or ""
                if key and name:
                    try:
                        table[int(key, 0)] = name
                    except ValueError:
                        pass
    except FileNotFoundError:
        pass
    return table


def main(argv):
    lo = int(argv[0], 0)
    hi = int(argv[1], 0) if len(argv) > 1 else lo + 256
    image = load()
    table = names()
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
    md.detail = True
    off = lo - BASE
    code = image[off : off + (hi - lo)]
    for insn in md.disasm(code, lo):
        target = ""
        if insn.group(capstone.CS_GRP_JUMP) or insn.group(capstone.CS_GRP_CALL):
            for op in insn.operands:
                if op.type == capstone.x86.X86_OP_IMM:
                    imm = op.imm
                    if imm in table:
                        target = f"  ; {table[imm]}"
        print(f"{insn.address:#012x}  {insn.mnemonic:<8} {insn.op_str}{target}")


if __name__ == "__main__":
    main(sys.argv[1:])
