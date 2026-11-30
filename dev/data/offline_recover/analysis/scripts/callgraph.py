"""Extract the direct call graph of module_offline.bin (E8 rel32 only).

Output: `graph_call_edges.csv` (caller_root, callee, count) plus `graph_nodes.csv`
(root, size, region). Callers are attributed to the *root* function of their
.pdata record (chained continuations folded into their primary), callees are the
root of the record containing the target, or the 64 KiB block id when the target
has no .pdata record (the leaf/thunk population).
"""
import bisect
import collections
import csv
import struct

import capstone

B = open('module_offline.bin', 'rb').read()
BASE = 0x140000000
TEXT_VA, TEXT_END = 0x1000, 0x2F2B3D3
PD, PDSZ = 0x450B000, 0x24D968

# ---- .pdata: record starts, extents, chained roots -------------------------
starts, ends, uw_of = [], [], []
for i in range(0, PDSZ, 12):
    bg, en, uw = struct.unpack_from('<III', B, PD + i)
    starts.append(bg)
    ends.append(en)
    uw_of.append(uw)

def flagged(uw):
    return (B[uw] >> 3) & 4

def parent_start(uw):
    codes = B[uw + 1]
    off = uw + (4 + 2 * codes + 3) // 4 * 4
    return struct.unpack_from('<I', B, off)[0]

root_cache = {}

def root(rva):
    if rva in root_cache:
        return root_cache[rva]
    k = bisect.bisect_right(starts, rva) - 1
    if k < 0 or not (starts[k] <= rva < ends[k]):
        return None
    cur, hops = k, 0
    while flagged(uw_of[cur]) and hops < 50:
        p = parent_start(uw_of[cur])
        j = bisect.bisect_left(starts, p)
        if j >= len(starts) or starts[j] != p:
            break
        cur, hops = j, hops + 1
    r = starts[cur]
    root_cache[rva] = r
    return r

# ---- linear sweep ----------------------------------------------------------
md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
md.skipdata = True

edges = collections.Counter()
sites = 0
targets = 0
for insn in md.disasm(B[TEXT_VA:TEXT_END], BASE + TEXT_VA):
    if insn.mnemonic != 'call':
        continue
    op = insn.op_str
    if not op.startswith('0x'):
        continue
    sites += 1
    tgt = int(op, 16)
    trva = tgt - BASE
    if not (TEXT_VA <= trva < TEXT_END):
        continue
    targets += 1
    caller = root(insn.address - BASE)
    callee = root(trva)
    if callee is None:
        callee = ('gap', trva >> 16)
    if caller is None:
        caller = ('gap', (insn.address - BASE) >> 16)
    edges[(caller, callee)] += 1

print('call sites with a literal target:', sites, ' inside .text:', targets)
print('distinct (caller, callee) pairs:', len(edges))

def key(n):
    return ('%08x' % n) if isinstance(n, int) else 'gap:%04x' % n[1]

with open('analysis/graph_call_edges.csv', 'w', newline='') as fh:
    w = csv.writer(fh)
    w.writerow(['caller', 'callee', 'count'])
    for (a, b), c in sorted(edges.items(), key=lambda kv: -kv[1]):
        w.writerow([key(a), key(b), c])

# node table: root -> size
with open('analysis/graph_nodes.csv', 'w', newline='') as fh:
    w = csv.writer(fh)
    w.writerow(['root', 'size', 'chained'])
    for k in range(len(starts)):
        w.writerow(['%08x' % starts[k], ends[k] - starts[k], flagged(uw_of[k])])
print('wrote graph_call_edges.csv, graph_nodes.csv')
