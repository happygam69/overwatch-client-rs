"""Scratch: dump the disassembly of a function straight from the image."""
import bisect
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from capstone import Cs, CS_ARCH_X86, CS_MODE_64  # noqa: E402

import cluster  # noqa: E402

BASE = cluster.BASE
idx = cluster.Index()
md = Cs(CS_ARCH_X86, CS_MODE_64)
md.detail = False


def extent(fn):
    size = idx.size.get(fn) or 0
    if not size:
        i = bisect.bisect_right(idx.begins, fn) - 1
        if i >= 0 and fn < idx.ends[i]:
            size = idx.ends[i] - fn
    if not size:
        size = 64  # a leaf with no .pdata extent
    return size


for a in sys.argv[1:]:
    fn = int(a, 16) - BASE
    size = extent(fn)
    print(f"===== {int(a,16):#x}  size {size}  tags {idx.system.get(fn)}  name {idx.name.get(fn)}")
    for ins in md.disasm(idx.img[fn:fn + size], BASE + fn):
        print(f"  {ins.address:#014x}  {ins.bytes.hex():<24} {ins.mnemonic:<10} {ins.op_str}")
