#!/usr/bin/env python3
"""Second-pass measurements: call-target resolution, gap anatomy, thunks, bands."""
import json, os, struct, collections, capstone
from capstone.x86 import X86_OP_IMM, X86_OP_MEM, X86_OP_REG, X86_REG_RIP
OUT = r'E:/overwatch-client-rs/dev/data/offline_recover/analysis'
BIN = r'E:/overwatch-client-rs/dev/data/offline_recover/module_offline.bin'
TEXT_RVA, TEXT_VSZ = 0x1000, 0x02f2b3d3
TEXT_END = TEXT_RVA + TEXT_VSZ
IMAGE_BASE = 0x140000000
d = open(BIN, 'rb').read()
P = json.load(open(os.path.join(OUT, 'D-pdata.json')))
FNS = P['functions']
S = json.load(open(os.path.join(OUT, 'D-sweep.json')))
X = json.load(open(os.path.join(OUT, 'D-extra.json')))
md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64); md.detail = True
begins = sorted(r['begin'] for r in FNS)
by_begin = {r['begin']: r for r in FNS}
# extent index for "inside an extent" tests
ext = [(r['begin'], r['end']) for r in FNS]
import bisect
ext_b = [e[0] for e in ext]

def inside_extent(a):
    i = bisect.bisect_right(ext_b, a) - 1
    return i >= 0 and ext[i][0] <= a < ext[i][1]

res = {}
indeg = {int(k) if int(k) >= 0 else int(k): v for k, v in S['indeg'].items()}
intgt = {k: v for k, v in indeg.items() if 0 <= k < (1 << 40)}
outside_text = sum(v for k, v in indeg.items() if k < 0 or k >= IMAGE_BASE + 0x10000000)
neg = sum(v for k, v in indeg.items() if k < 0)
at_start = [k for k in intgt if k in by_begin]
mid = [k for k in intgt if k not in by_begin and inside_extent(k)]
gap = [k for k in intgt if k not in by_begin and not inside_extent(k)]
res['call_targets'] = dict(
    distinct=len(indeg), sites=sum(indeg.values()),
    at_start=len(at_start), at_start_sites=sum(indeg[k] for k in at_start),
    mid_function=len(mid), mid_sites=sum(indeg[k] for k in mid),
    in_gap=len(gap), gap_sites=sum(indeg[k] for k in gap),
    junk=len([k for k in indeg if k < 0 or k > IMAGE_BASE]), junk_sites=neg,
    gap_top=[dict(rva=k, abs=hex(IMAGE_BASE+k), n=indeg[k]) for k in
             sorted(gap, key=lambda k: -indeg[k])[:25]],
    mid_top=[dict(rva=k, abs=hex(IMAGE_BASE+k), n=indeg[k]) for k in
             sorted(mid, key=lambda k: -indeg[k])[:15]])

# gap anatomy per 1 MB band
n = TEXT_END - TEXT_RVA
cov = bytearray(n)
for r in FNS:
    cov[r['begin']-TEXT_RVA:r['end']-TEXT_RVA] = b'\x01' * (r['end'] - r['begin'])
band = collections.Counter(); band_cov = collections.Counter()
for i in range(0, n, 1 << 20):
    seg = cov[i:i + (1 << 20)]
    band[i >> 20] = seg.count(0)
    band_cov[i >> 20] = len(seg)
res['gap_bands_1mb'] = [dict(rva=hex(TEXT_RVA + k*(1 << 20)), gap=band[k],
                             pct=round(100.0*band[k]/band_cov[k], 1)) for k in sorted(band)]

# anatomy of the largest gaps
big = X['gaps']['largest'][:40]
anat = []
for g in big:
    b, sz = g['rva'], g['size']
    blob = d[b:b+sz]
    nret = blob.count(0xC3); ncc = blob.count(0xCC); ncall = blob.count(0xE8); njmp = blob.count(0xE9)
    insns = 0; fails = 0; off = 0
    calls_to_pdata = 0; call_total = 0
    while off < sz:
        last = None
        for ins in md.disasm(blob[off:], IMAGE_BASE + b + off):
            insns += 1; last = ins
            if ins.mnemonic == 'call' and ins.operands and ins.operands[0].type == X86_OP_IMM:
                call_total += 1
                if (ins.operands[0].imm - IMAGE_BASE) in by_begin: calls_to_pdata += 1
        if last is None:
            fails += 1; off += 1
        else:
            off = last.address + last.size - IMAGE_BASE - b
    entry_called = b in indeg
    anat.append(dict(rva=b, abs=hex(IMAGE_BASE+b), size=sz, kind=g['kind'],
                     ret=nret, cc=ncc, e8=ncall, e9=njmp, insns=insns, fails=fails,
                     calls=call_total, calls_to_pdata=calls_to_pdata,
                     entry_called=indeg.get(b, 0), head=g['head']))
res['gap_anatomy'] = anat
res['gap_entry_called'] = sum(1 for a in anat if a['entry_called'])

# thunks in gaps: gaps that start with a direct jmp
th = []
for g in X['gaps']['largest'][:40]:
    b = g['rva']
    ins = next(iter(md.disasm(d[b:b+16], IMAGE_BASE + b)), None)
    if ins is not None and ins.mnemonic == 'jmp':
        th.append(dict(rva=hex(b), kind=(ins.operands[0].type if ins.operands else None),
                       mn=ins.mnemonic, ops=ins.op_str))
res['gap_thunk_head'] = th
json.dump(res, open(os.path.join(OUT, 'D-extra2.json'), 'w'), indent=1)
print(json.dumps(res['call_targets'], indent=1))
print('bands', [(b['rva'], b['pct']) for b in res['gap_bands_1mb'][:8]], '...')
for a in anat[:12]:
    print('%-12s %7d %-13s ret=%-5d cc=%-6d insns=%-6d fails=%-4d calls=%-5d->pdata=%-5d entry=%d' % (
        a['abs'], a['size'], a['kind'], a['ret'], a['cc'], a['insns'], a['fails'],
        a['calls'], a['calls_to_pdata'], a['entry_called']))
