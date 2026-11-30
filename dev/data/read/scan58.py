"""Find functions that read [reg+0x10], [reg+0x58] and [reg+0x68] from one base.

The collision-chunk component's declared fields live at +0x08 (40 B), +0x30
(40 B), +0x58 (array) and +0x68 (m_cellBytes); the 40-byte field at +0x08 holds
a pointer at +0x10. A consumer therefore reads +0x10, +0x58 and +0x68 off one
base register. This scan lists the functions that do.

Usage: python dev/data/read/scan58.py [--len N]
"""
import json

import capstone

IMAGE = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
BASE = 0x140000000
FUNCS = r"E:\overwatch-client-rs\dev\data\read\out\funcs.json"

data = open(IMAGE, "rb").read()
fns = json.load(open(FUNCS))["functions"]
addrs = sorted(int(f["address"], 16) for f in fns)
names = {int(f["address"], 16): f["name"] for f in fns}

md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
md.detail = True

wanted = {0x10, 0x58, 0x68}
STACK = {"rsp", "rbp"}

hits = []
for i, a in enumerate(addrs):
    end = addrs[i + 1] if i + 1 < len(addrs) else a + 0x200
    if end - a > 0x4000:
        end = a + 0x4000
    off = a - BASE
    code = data[off:off + (end - a)]
    if not code:
        continue
    found = {}
    for ins in md.disasm(code, a):
        for op in ins.operands:
            if op.type != capstone.x86.X86_OP_MEM:
                continue
            if op.mem.base == 0 or op.mem.index != 0:
                continue
            d = op.mem.disp
            if d in wanted:
                found.setdefault(d, set()).add(ins.reg_name(op.mem.base))
    if set(found) == wanted:
        common = found[0x10] & found[0x58] & found[0x68]
        common -= STACK
        if common:
            hits.append((a, names.get(a, "?"), sorted(common)))

print(len(hits), "candidates")
for a, n, common in hits:
    print(f"{a:#x} {n} base={common}")
