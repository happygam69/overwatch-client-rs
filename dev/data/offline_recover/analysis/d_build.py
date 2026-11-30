#!/usr/bin/env python3
"""Build the derived tables for the code census (run after d_census.py)."""
import json, os, struct, collections, bisect, math, capstone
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
FU = json.load(open(os.path.join(OUT, 'D-funcs.json')))
real = [r for r in FNS if not r['chained']]
by_begin = {r['begin']: r for r in FNS}

def hexs(b, n=16):
    return b[:n].hex()

# ------------------------------------------------------------------ gaps
def gap_runs():
    cov = bytearray(TEXT_END - TEXT_RVA)
    for r in FNS:
        b = r['begin'] - TEXT_RVA; e = r['end'] - TEXT_RVA
        if e > b:
            cov[b:e] = b'\x01' * (e - b)
    runs = []
    n = len(cov)
    i = 0
    while i < n:
        if cov[i]:
            i += 1; continue
        j = i
        while j < n and not cov[j]:
            j += 1
        runs.append((TEXT_RVA + i, j - i))
        i = j
    return runs, n

def ptr_like(blob, w):
    if len(blob) < w or len(blob) % w:
        return 0.0
    ok = 0; tot = 0
    for i in range(0, len(blob), w):
        v = int.from_bytes(blob[i:i+w], 'little'); tot += 1
        if IMAGE_BASE <= v < IMAGE_BASE + 0x4838000: ok += 1
    return ok / tot if tot else 0.0

def rva_like(blob, w):
    if len(blob) < w or len(blob) % w:
        return 0.0
    ok = 0; tot = 0
    for i in range(0, len(blob), w):
        v = int.from_bytes(blob[i:i+w], 'little'); tot += 1
        if TEXT_RVA <= v < TEXT_END: ok += 1
    return ok / tot if tot else 0.0

md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
md.detail = True

def kind_of(rva, size):
    blob = d[rva:rva+size]
    n = len(blob)
    cc = blob.count(0xCC) / n
    nop = (blob.count(0x90) + 2*blob.count(b'\x66\x90')) / n
    zero = blob.count(0) / n
    # does a linear sweep consume exactly this gap?
    got = 0
    for ins in md.disasm(blob, IMAGE_BASE + rva):
        got = ins.address - IMAGE_BASE - rva + ins.size
    clean = got == n
    note = []
    if cc == 1.0: return 'int3-pad', 'all 0xCC', clean
    if nop == 1.0: return 'nop-pad', 'all 0x90', clean
    if cc > 0.9: return 'int3-pad', '%.1f%% 0xCC' % (100*cc), clean
    if nop > 0.9: return 'nop-pad', '%.1f%% NOP' % (100*nop), clean
    if zero > 0.9: return 'zero-fill', '%.1f%% 0x00' % (100*zero), clean
    q = ptr_like(blob, 8)
    if q > 0.9: return 'data/ptr64', '%.0f%% qwords in image' % (100*q), clean
    q4 = ptr_like(blob, 4)
    if q4 > 0.9: return 'data/ptr32hi', '%.0f%% dwords in image' % (100*q4), clean
    r4 = rva_like(blob, 4)
    if r4 > 0.9: return 'jump-table(rva32)', '%.0f%% dwords in .text' % (100*r4), clean
    if clean:
        return 'code-like', 'decodes cleanly, %d insns' % sum(1 for _ in md.disasm(blob, IMAGE_BASE+rva)), clean
    return 'unknown', 'zero %.0f%% cc %.0f%%' % (100*zero, 100*cc), clean

def stage_gaps():
    runs, n = gap_runs()
    tot = sum(s for _, s in runs)
    rows = []
    for rva, size in runs:
        k, note, clean = kind_of(rva, size)
        rows.append(dict(rva=rva, size=size, kind=k, note=note, clean=clean,
                         head=hexs(d[rva:rva+16]), zeros=round(d[rva:rva+size].count(0)/size, 3)))
    rows.sort(key=lambda r: -r['size'])
    with open(os.path.join(OUT, 'D-gaps.csv'), 'w') as f:
        f.write('rank,rva,abs,size,kind,note,zeros,clean_decode,head16\n')
        for i, r in enumerate(rows):
            f.write('%d,0x%x,0x%x,%d,%s,"%s",%s,%d,%s\n' % (
                i+1, r['rva'], IMAGE_BASE+r['rva'], r['size'], r['kind'], r['note'],
                r['zeros'], int(r['clean']), r['head']))
    byk = collections.Counter()
    byk_bytes = collections.Counter()
    for r in rows:
        byk[r['kind']] += 1; byk_bytes[r['kind']] += r['size']
    # size spectrum of gaps
    szs = [r['size'] for r in rows]
    res = dict(gaps=len(rows), gap_bytes=tot, text_bytes=n, share=round(tot/n, 4),
               kinds=dict(byk), kind_bytes=dict(byk_bytes),
               by_kind_size={k: sum(r['size'] for r in rows if r['kind'] == k) for k in byk},
               largest=rows[:40],
               size_hist=dict(collections.Counter(min(40, int(math.log2(s)) if s > 1 else 0) for s in szs)),
               singletons=sum(1 for s in szs if s == 1))
    return res

# ------------------------------------------------------------------ hubs
def stage_hubs():
    indeg = {int(k): v for k, v in S['indeg'].items()}
    outdeg = {int(k): v for k, v in S['outdeg'].items()}
    begins = [r['begin'] for r in FNS]
    bset = set(begins)
    def desc(rva):
        r = by_begin.get(rva)
        if r is None: return ('-', 0, 'not-a-function')
        return ('0x%x' % (IMAGE_BASE+rva), r['size'], 'chained' if r['chained'] else 'real')
    top = sorted(indeg.items(), key=lambda kv: -kv[1])
    with open(os.path.join(OUT, 'D-hubs.csv'), 'w') as f:
        f.write('rank,kind,rva,abs,indegree_or_outdegree,size,pdata\n')
        for i, (rva, c) in enumerate(top[:100]):
            a, sz, k = desc(rva)
            f.write('top-in,%d,0x%x,%s,%d,%d,%s\n' % (0, rva, a, c, sz, k))
        outp = sorted(outdeg.items(), key=lambda kv: -kv[1])
        for i, (rva, c) in enumerate(outp[:100]):
            a, sz, k = desc(rva)
            f.write('top-out,%d,0x%x,%s,%d,%d,%s\n' % (0, rva, a, c, sz, k))
    top_in = [dict(rva=k, abs=IMAGE_BASE+k, n=v, size=desc(k)[1], pdata=desc(k)[2])
              for k, v in top[:100]]
    top_out = [dict(rva=k, abs=IMAGE_BASE+k, n=v, size=desc(k)[1], pdata=desc(k)[2])
               for k, v in outp[:100]]
    # unresolvable direct-call targets
    un = collections.Counter()
    res_sites = 0
    for k, v in indeg.items():
        if k not in bset:
            un[k] += v; res_sites += v
    # in-degree distribution
    dist = collections.Counter()
    for r in real:
        c = indeg.get(r['begin'], 0)
        dist['0' if c == 0 else '1' if c == 1 else '2' if c == 2 else '3-5' if c <= 5
             else '6-10' if c <= 10 else '11-50' if c <= 50 else '51-200' if c <= 200
             else '201-1000' if c <= 1000 else '>1000'] += 1
    return dict(top_in=top_in, top_out=top_out,
                unresolved_targets=len(un), unresolved_sites=res_sites,
                unresolved_top=[dict(rva=k, abs=IMAGE_BASE+k, n=v) for k, v in un.most_common(20)],
                indeg_dist=dict(dist), called_functions=len([r for r in real if indeg.get(r['begin'], 0) > 0]),
                real_functions=len(real), total_indeg=sum(indeg.values()))

# ------------------------------------------------------------------ mnemonics
def stage_mn():
    m = S['mnemonics']
    tot = sum(m.values())
    rows = sorted(m.items(), key=lambda kv: -kv[1])
    def cls(mm):
        import d_census as C
        return C.cls_of(mm)
    with open(os.path.join(OUT, 'D-mnemonics.csv'), 'w') as f:
        f.write('rank,mnemonic,count,share_pct,class\n')
        for i, (k, v) in enumerate(rows):
            f.write('%d,%s,%d,%.3f,%s\n' % (i+1, k, v, 100.0*v/tot, cls(k)))
    return dict(top60=[dict(m=k, n=v, pct=round(100.0*v/tot, 3), cls=cls(k)) for k, v in rows[:60]],
                distinct=len(rows), total=tot)

# ------------------------------------------------------------------ extras
def dis(rva, n, base_off=0):
    out = []
    for ins in md.disasm(d[rva:rva+n], IMAGE_BASE + rva):
        out.append((ins.address - IMAGE_BASE - rva, ins.mnemonic, ins.op_str, ins.bytes.hex()))
    return out

# ------------------------------------------------------------------ funcs detail
def stage_funcs_detail():
    bad = FU['bad_sample']
    rows = []
    for b, got, sz, lastmn in bad:
        left = d[b+got:b+sz]
        n = len(left)
        rows.append(dict(rva=b, size=sz, decoded=got, left=n,
                         left_cc=left.count(0xCC), left_zero=left.count(0),
                         last=lastmn, head=left[:12].hex()))
    agg = collections.Counter()
    for r in rows:
        if r['left_cc'] == r['left']: agg['tail all int3'] += 1
        elif r['left_zero'] == r['left']: agg['tail all 00'] += 1
        elif r['left'] > r['size']: agg['overrun'] += 1
        else: agg['other'] += 1
    # thunks: classify the first instruction of every real function
    cls = collections.Counter(); thr = []
    for r in real:
        b = r['begin']
        ins = next(iter(md.disasm(d[b:b+16], IMAGE_BASE+b)), None)
        if ins is None:
            cls['undecodable'] += 1; continue
        if ins.mnemonic == 'jmp':
            t = ins.operands[0].type if ins.operands else None
            if t == X86_OP_IMM:
                cls['jmp rel32'] += 1; thr.append((b, ins.operands[0].imm - IMAGE_BASE))
            elif t == X86_OP_MEM:
                cls['jmp [rip+iat]' if ins.operands[0].mem.base == X86_REG_RIP else 'jmp [mem]'] += 1
            elif t == X86_OP_REG:
                cls['jmp reg'] += 1
            else: cls['jmp ?'] += 1
        elif ins.mnemonic == 'ret': cls['ret-first'] += 1
        elif ins.mnemonic == 'int3': cls['int3-first'] += 1
        else: cls['code'] += 1
    tmap = dict(thr)
    chains = collections.Counter(); ends = collections.Counter()
    for b, t in thr:
        n = 0; cur = t; seen = set()
        while cur in tmap and cur not in seen and n < 50:
            seen.add(cur); cur = tmap[cur]; n += 1
        chains[n] += 1
        ends['pdata-start' if cur in by_begin else 'outside'] += 1
    return dict(not_exact=len(rows), leftover_bytes=sum(r['left'] for r in rows),
                leftover_agg=dict(agg), bad_sample=rows[:300], thunk_first=dict(cls),
                thunk_chain_len=dict(chains), thunk_chain_end=dict(ends),
                thunk_examples=[dict(fn=hex(b), tgt=hex(t)) for b, t in thr[:10]])

# ------------------------------------------------------------------ findings
def stage_findings():
    res = {}
    ep = 0x540fd0
    res['entry'] = dict(rva=hex(ep), in_pdata=ep in by_begin,
                        size=by_begin.get(ep, {}).get('size'),
                        flags=by_begin.get(ep, {}).get('flags'),
                        rec_count=sum(1 for r in FNS if r['begin'] <= ep < r['end']),
                        code=[dict(off='+%x' % o, mn=m, ops=s, bytes=h) for o, m, s, h in dis(ep, 80)])
    # neighbours of the 16 unknown bytes
    seg = []
    for r in FNS:
        if 0x540f00 <= r['begin'] <= 0x541100:
            seg.append(dict(rva=hex(r['begin']), end=hex(r['end']), size=r['size'],
                            chained=r['chained'], flags=r['flags'], unwind=hex(r['unwind'])))
    res['unknown16'] = dict(rva='0x540ff0', hex=d[0x540ff0:0x541000].hex(),
                            int3_run_before=0, records=seg,
                            bytes_before=d[0x540fd0:0x540ff0].hex(),
                            bytes_after=d[0x541000:0x541010].hex())
    # count the CC run around 0x540ff0
    p = 0x540ff0
    while p > 0x540000 and d[p-1] == 0xCC: p -= 1
    q = 0x541000
    while q < 0x542000 and d[q] == 0xCC: q += 1
    res['unknown16']['cc_run'] = dict(start=hex(p), end=hex(q), len=q-p)
    # exports
    er = 0x3840330
    nfun = struct.unpack_from('<I', d, er + 0x14)[0]
    nname = struct.unpack_from('<I', d, er + 0x18)[0]
    aof = struct.unpack_from('<I', d, er + 0x1c)[0]
    aon = struct.unpack_from('<I', d, er + 0x20)[0]
    aoo = struct.unpack_from('<I', d, er + 0x24)[0]
    exp = [struct.unpack_from('<I', d, aof + 4*i)[0] for i in range(nfun)]
    names = []
    for i in range(nname):
        nrva = struct.unpack_from('<I', d, aon + 4*i)[0]
        oi = struct.unpack_from('<H', d, aoo + 2*i)[0]
        nm = d[nrva: d.index(bytes([0]), nrva)].decode('latin1')
        names.append((nm, exp[oi]))
    res['exports'] = dict(count=nfun, named=nname,
                          in_text=sum(1 for r in exp if TEXT_RVA <= r < TEXT_END),
                          at_pdata_start=sum(1 for r in exp if r in by_begin),
                          not_at_start=[hex(r) for r in exp if r not in by_begin][:40],
                          sample=[(nm, hex(r)) for nm, r in names[:12]])
    # unwind handler RVAs
    import d_census as C
    hs = []; hbad = []; seen = set()
    for r in FNS:
        uw = r['unwind']
        if uw in seen: continue
        seen.add(uw)
        ui = C.parse_unwind(d, uw)
        if 'handler_rva' in ui:
            h = ui['handler_rva']; hs.append(h)
            if h not in by_begin: hbad.append(h)
    res['handler_check'] = dict(total=len(hs), at_pdata_start=len(hs)-len(hbad),
                                not_at_start=len(hbad), sample=[hex(x) for x in hbad[:10]])
    # direct call targets: land on a pdata start?
    indeg = {int(k): v for k, v in S['indeg'].items()}
    bset = set(by_begin)
    hit = sum(v for k, v in indeg.items() if k in bset)
    miss = sum(v for k, v in indeg.items() if k not in bset)
    res['call_targets'] = dict(distinct=len(indeg), at_pdata_start=sum(1 for k in indeg if k in bset),
                               outside=sum(1 for k in indeg if k not in bset),
                               sites_at_start=hit, sites_outside=miss,
                               outside_sample=sorted([k for k in indeg if k not in bset])[:20])
    return res

if __name__ == '__main__':
    out = {}
    out['gaps'] = stage_gaps()
    out['hubs'] = stage_hubs()
    out['mn'] = stage_mn()
    out['funcs'] = stage_funcs_detail()
    out['findings'] = stage_findings()
    json.dump(out, open(os.path.join(OUT, 'D-extra.json'), 'w'), indent=1)
    print(json.dumps({k: (v if k in ('gaps',) else 'see D-extra.json') for k, v in out.items()},
                     indent=1)[:4000])
