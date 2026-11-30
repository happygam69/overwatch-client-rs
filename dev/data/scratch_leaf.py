"""Scratch: is an address a standalone leaf function (ret before int3)?"""
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
from capstone import Cs, CS_ARCH_X86, CS_MODE_64  # noqa: E402

import pe_layout  # noqa: E402

BASE = 0x140000000
img = pathlib.Path("dev/data/offline_recover/module_offline.bin").read_bytes()
secs = pe_layout.sections(img)
md = Cs(CS_ARCH_X86, CS_MODE_64)
md.detail = False


def read(va, n):
    rva = va - BASE
    return img[rva:rva + n]


for a in sys.argv[1:]:
    va = int(a, 16)
    data = read(va, 96)
    if data is None:
        print(f"{va:#x}: unmapped")
        continue
    lines = []
    ended = None
    for ins in md.disasm(data, va):
        lines.append(f"{ins.mnemonic} {ins.op_str}")
        if ins.mnemonic == "ret":
            ended = "ret"
            break
        if ins.mnemonic == "int3":
            ended = "int3"
            break
    print(f"{va:#x}: {ended}  {' | '.join(lines[:10])}")
