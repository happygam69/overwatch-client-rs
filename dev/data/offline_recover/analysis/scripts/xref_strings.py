"""Find every 32-bit RIP-relative reference in .text to a chosen set of .rdata
targets, then attribute each hit to its .pdata function.

A rip-relative operand at instruction end E has target = E + disp32. The
displacement field sits at file offset p, and E = p + 4, so

    target_va = 0x140000000 + p + 4 + disp32(p)

One vectorised numpy pass over every 4-byte window finds all candidate p; each
candidate is then capstone-verified: an instruction must end exactly at p + 4.
"""
import numpy as np, struct, capstone, json, bisect

B = open('module_offline.bin', 'rb').read()
TEXT_VA, TEXT_END = 0x1000, 0x2F2B3D3

# ---- targets: printable NUL-terminated strings in .rdata/_RDATA/.rodata ----
targets = {}
for lo, hi in ((0x2F2D000, 0x3846000), (0x4759000, 0x4779400), (0x477A000, 0x477B400)):
    i = lo
    while i < hi:
        j = B.find(b'\x00', i)
        if j < 0:
            break
        n = j - i
        if 6 <= n <= 400:
            s = B[i:j]
            if all(32 <= c < 127 for c in s):
                targets[0x140000000 + i] = s.decode('ascii')
        i = j + 1

# ---- .pdata index ----------------------------------------------------------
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


tv = np.fromiter(targets.keys(), dtype=np.int64, count=len(targets))
tv.sort()

hits = []
CH = 1 << 23
disp = np.frombuffer(B, dtype=np.uint8, count=TEXT_END - TEXT_VA, offset=TEXT_VA)
for off in range(0, len(disp) - 4, CH):
    blk = disp[off: off + CH + 4]
    if len(blk) < 5:
        break
    d = (blk[0:-3].astype(np.int32)
         | (blk[1:-2].astype(np.int32) << 8)
         | (blk[2:-1].astype(np.int32) << 16)
         | (blk[3:].astype(np.int32) << 24))
    p = np.arange(off, off + len(d), dtype=np.int64) + TEXT_VA
    tgt = 0x140000000 + p + 4 + d
    m = np.isin(tgt, tv)
    if m.any():
        hits.extend(zip(p[m].tolist(), tgt[m].tolist()))
print('candidate windows:', len(hits))

md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
good = []
for p, tt in hits:
    ok = False
    for back in range(2, 16):
        s = p - back
        if s < TEXT_VA:
            break
        for ins in md.disasm(B[s:p + 4], 0x140000000 + s):
            if ins.address + ins.size == 0x140000000 + p + 4:
                ok = True
            break
        if ok:
            break
    if ok:
        good.append((p, tt))
print('capstone-verified references:', len(good))

res = {}
with open('analysis/X-hits.tsv', 'w', encoding='utf-8') as fh:
    fh.write('insn\ttext\ttarget\tfunc\n')
    for p, tt in good:
        fn = owner(p)
        txt = targets.get(tt, '?').replace('\t', ' ')[:120]
        fh.write('%08x %08x %08x %s %s\n' % (p, tt - 0x140000000,
                                             fn if fn else 0, '%08x' % fn if fn else 'none', txt))
        res.setdefault(fn, set()).add(targets.get(tt, hex(tt)))
json.dump({('%08x' % k) if k is not None else 'none': sorted(v) for k, v in res.items()},
          open('X-func-to-strings.json', 'w'), indent=0)
print('functions with at least one string reference:', len(res))
