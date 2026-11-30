"""Linear disassembly of the recovered image for reading (dev helper, gitignored).

    python dev/data/dis.py <address-hex> [count] [--bytes]

Addresses are current-image addresses (0x140000000 + RVA); the flat image has
file offset == RVA. Read-only.
"""
import sys

import capstone

IMAGE = "dev/data/offline_recover/module_offline.bin"
BASE = 0x140000000

md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
md.detail = False


def main() -> None:
    addr = int(sys.argv[1], 16)
    count = int(sys.argv[2]) if len(sys.argv) > 2 and not sys.argv[2].startswith("--") else 20
    with_bytes = "--bytes" in sys.argv
    with open(IMAGE, "rb") as f:
        blob = f.read()
    off = addr - BASE
    code = blob[off:off + 16 * count]
    n = 0
    for insn in md.disasm(code, addr):
        if n >= count:
            break
        if with_bytes:
            print(f"{insn.address:012x}  {insn.bytes.hex():<20}  {insn.mnemonic} {insn.op_str}")
        else:
            print(f"{insn.address:012x}  {insn.mnemonic} {insn.op_str}")
        n += 1


if __name__ == "__main__":
    main()
