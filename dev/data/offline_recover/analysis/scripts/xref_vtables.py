"""Which .rdata code-pointer arrays does code actually reference?

Every qword in .rdata whose value is a .text address is a candidate vtable /
dispatch-table slot. This finds, for every *array start* (the address of such a
slot that begins a run), the code sites that materialise that address
(rip-relative lea/mov), i.e. the constructors and type comparisons.

  target_va = instruction_end + disp32,  instruction_end = p + 4

All candidates are capstone-verified (an instruction must end exactly at p+4).
"""
import numpy as np
import struct
import capstone
import bisect

B = open('module_offline.bin', 'rb').read()
TEXT_VA, TEXT_END = 0x1000, 0x2F2B3D3
RDATA_LO, RDATA_HI = 0x2F2D000, 0x3846000
BASE = 0x140000000

# --- .pdata index -----------------------------------------------------------
starts, ends = [], []
for i in range(0, 0x24D968, 12):
    bg, en, uw = struct.unpack_from('<III', B, 0x450B000 + i)
    starts.append(bg)
    ends.append(en)


def owner(rva):
    k = bisect.bisect_right(starts, rva) - 1
    if k >= 0 and starts[k] <= rva < ends[k]:
        return starts[k]
    return None


# --- candidate arrays: starts of runs of >= 2 .text pointers in .rdata ------
q = np.frombuffer(B, dtype=np.uint64, count=(RDATA_HI - RDATA_LO) // 8, offset=RDATA_LO)
is_text = (q >= BASE + 0x1000) & (q < BASE + 0x2F2B3D3)
starts_va = []
run = 0
for i, v in enumerate(is_text.tolist()):
    if v:
        run += 1
    else:
        if run >= 2:
            starts_va.append(BASE + RDATA_LO + 8 * (i - run))
        run = 0
print('code-pointer runs (>=2 slots) in .rdata:', len(starts_va))

tv = np.array(sorted(starts_va), dtype=np.int64)

# --- vectorised reference scan ---------------------------------------------
disp = np.frombuffer(B, dtype=np.uint8, count=TEXT_END - TEXT_VA, offset=TEXT_VA)
hits = []
CH = 1 << 23
for off in range(0, len(disp) - 4, CH):
    blk = disp[off: off + CH + 4]
    if len(blk) < 5:
        break
    d = (blk[0:-3].astype(np.int32)
         | (blk[1:-2].astype(np.int32) << 8)
         | (blk[2:-1].astype(np.int32) << 16)
         | (blk[3:].astype(np.int32) << 24))
    p = np.arange(off, off + len(d), dtype=np.int64) + TEXT_VA
    tgt = BASE + p + 4 + d
    m = np.isin(tgt, tv)
    if m.any():
        hits.extend(zip(p[m].tolist(), tgt[m].tolist()))
print('candidate windows:', len(hits))

md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
good = []
for p, tt in hits:
    for back in range(2, 16):
        s = p - back
        if s < TEXT_VA:
            break
        ok = False
        for ins in md.disasm(B[s:p + 4], BASE + s):
            ok = ins.address + ins.size == BASE + p + 4
            break
        if ok:
            good.append((p, tt))
            break
print('verified references to array starts:', len(good))

by_arr = {}
for p, tt in good:
    by_arr.setdefault(tt, []).append(p)
owners = {}
for tt, ps in by_arr.items():
    owners[tt] = sorted({owner(p) for p in ps if owner(p)})
    if None in {owner(p) for p in ps}:
        owners[tt] = owners[tt] + ['gap']

with open('X-vtable-refs.tsv', 'w') as fh:
    fh.write('array\trefs\tfunctions\n')
    for tt in sorted(by_arr):
        fh.write('%08x\t%d\t%s\n' % (tt - BASE, len(by_arr[tt]),
                                     ' '.join('%08x' % f if isinstance(f, int) else f for f in owners[tt])))

print('distinct referenced arrays:', len(by_arr))
print('arrays in the 39,016-slot redirect table region (0x2f2e588..):',
      sum(1 for t in by_arr if t - BASE >= 0x2F2E588))
top = sorted(by_arr.items(), key=lambda kv: -len(kv[1]))[:15]
print('\nmost-referenced arrays:')
for tt, ps in top:
    fn = owners[tt]
    print('  0x%08x  %4d refs from %3d functions  e.g. %s' % (
        tt - BASE, len(ps), len(fn), ', '.join('0x%08x' % f if isinstance(f, int) else 'gap' for f in fn[:3])))
