#!/usr/bin/env python3
"""Gap classification (all gaps >=64 bytes) + failure locality."""
import json, os, collections, capstone
OUT = r'E:/overwatch-client-rs/dev/data/offline_recover/analysis'
BIN = r'E:/overwatch-client-rs/dev/data/offline_recover/module_offline.bin'
TEXT_RVA, TEXT_VSZ = 0x1000, 0x02f2b3d3
TEXT_END = TEXT_RVA + TEXT_VSZ
IMAGE_BASE = 0x140000000
d = open(BIN, 'rb').read()
FNS = json.load(open(os.path.join(OUT, 'D-pdata.json')))['functions']
S = json.load(open(os.path.join(OUT, 'D-sweep.json')))
md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64); md.detail = True
n = TEXT_END - TEXT_RVA
cov = bytearray(n)
for r in FNS:
    cov[r['begin']-TEXT_RVA:r['end']-TEXT_RVA] = b'\x01' * (r['end'] - r['begin'])
runs = []
i = 0
while i < n:
    if cov[i]:
        i += 1; continue
    j = i
    while j < n and not cov[j]:
        j += 1
    runs.append((TEXT_RVA + i, j - i)); i = j
print('gaps', len(runs), 'bytes', sum(s for _, s in runs))

FRAME = {'push', 'pop', 'enter', 'leave'}
def analyze(b, sz):
    blob = d[b:b+sz]
    cc = blob.count(0xCC); nop = blob.count(0x90)
    if cc == sz: return 'int3-pad', dict(cc=sz)
    if nop == sz: return 'nop-pad', dict(nop=sz)
    if cc + nop >= sz * 0.98: return 'pad-mixed', dict(cc=cc, nop=nop)
    ins = 0; fails = 0; off = 0; ret = 0; frame = 0; call = 0; jmps = 0
    sp = 0; movs = 0
    while off < sz:
        last = None
        for x in md.disasm(blob[off:], IMAGE_BASE + b + off):
            ins += 1; last = x
            m = x.mnemonic
            if m.startswith('ret'): ret += 1
            elif m in FRAME: frame += 1
            elif m == 'call': call += 1
            elif m in ('jmp',): jmps += 1
            if 'rsp' in x.op_str: sp += 1
        if last is None:
            fails += 1; off += 1
        else:
            off = last.address + last.size - IMAGE_BASE - b
    failfrac = fails / sz
    info = dict(ins=ins, fails=fails, ret=ret, frame=frame, call=call, sp=sp, cc=cc)
    if failfrac > 0.02:
        if blob.count(0) > sz * 0.5: return 'data-zero', info
        return 'unknown', info
    if ret == 0 and call == 0:
        return 'data-like', info
    if frame == 0 and sp == 0 and call == 0:
        return 'frameless-leaf-code', info
    if ret >= 1 and (frame > 0 or sp > 0):
        return 'framed-code-no-pdata', info
    return 'mixed-code', info

rows = []
for b, sz in runs:
    if sz >= 64:
        k, info = analyze(b, sz)
        rows.append(dict(rva=b, size=sz, kind=k, **info))
agg = collections.Counter(); aggb = collections.Counter()
for r in rows:
    agg[r['kind']] += 1; aggb[r['kind']] += r['size']
small = [(b, sz) for b, sz in runs if sz < 64]
smallb = sum(sz for _, sz in small)
# per-band failure density
band_fail = collections.Counter(); band_bytes = collections.Counter()
for a in S['fail_rvas']:
    band_fail[(a - TEXT_RVA) >> 20] += 1
for k in range((n >> 20) + 1):
    band_bytes[k] = min(1 << 20, n - (k << 20))
res = dict(gap_rets=sum(r['ret'] for r in rows),
           gap_calls=sum(r['call'] for r in rows),
           gap_insns=sum(r['ins'] for r in rows),
           gap_count=len(runs), gap_bytes=sum(s for _, s in runs),
           big_gaps=len(rows), big_bytes=sum(r['size'] for r in rows),
           kinds=dict(agg), kind_bytes=dict(aggb),
           small_gaps=len(small), small_bytes=smallb,
           top50=sorted(rows, key=lambda r: -r['size'])[:50],
           rows=sorted(rows, key=lambda r: -r['size']),
           band_fail={str(k): band_fail[k] for k in sorted(band_fail)},
           fail_total=len(S['fail_rvas']))
json.dump(res, open(os.path.join(OUT, 'D-gaps2.json'), 'w'), indent=1)
print(json.dumps({k: v for k, v in res.items() if k not in ('top50', 'band_fail')}, indent=1))
print('bands with failures:', sorted(((int(k), v) for k, v in res['band_fail'].items()), key=lambda x: -x[1])[:12])
print()
for r in res['top50'][:20]:
    print('%-12s %-7d %-22s ins=%-6d ret=%-5d frame=%-5d call=%-5d cc=%-6d fails=%d' % (
        hex(IMAGE_BASE+r['rva']), r['size'], r['kind'], r['ins'], r['ret'], r['frame'],
        r['call'], r['cc'], r['fails']))
