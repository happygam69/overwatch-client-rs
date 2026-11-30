#!/usr/bin/env python3
"""Code census of module_offline.bin using its own .pdata.
Stages (cached to JSON):
  python d_census.py pdata   -> D-pdata.json, D-functions.csv
  python d_census.py sweep   -> D-sweep.json
  python d_census.py build   -> D-gaps.csv D-hubs.csv D-mnemonics.csv
Layout: file offset == RVA.
"""
import json, os, struct, sys, time, collections, math

BIN = r'E:/overwatch-client-rs/dev/data/offline_recover/module_offline.bin'
OUT = r'E:/overwatch-client-rs/dev/data/offline_recover/analysis'
TEXT_RVA, TEXT_VSZ = 0x1000, 0x02f2b3d3
PDATA_RVA, PDATA_SZ = 0x450b000, 0x24d968
IMAGE_BASE = 0x140000000
TEXT_END = TEXT_RVA + TEXT_VSZ

def load():
    with open(BIN, 'rb') as f:
        return f.read()

def rd32(d, o): return struct.unpack_from('<I', d, o)[0]
def rd16(d, o): return struct.unpack_from('<H', d, o)[0]

UNW_EH, UNW_UH, UNW_CHAIN = 0x1, 0x2, 0x4

def parse_unwind(d, u):
    """UNWIND_INFO at RVA u. Slots are (code_offset, UnwindOp|OpInfo<<4), stored
    in decreasing code-offset order; save ops carry 1-2 extra data slots."""
    b0 = d[u]; b1 = d[u+1]; b2 = d[u+2]; b3 = d[u+3]
    ver = b0 & 0x7; flags = b0 >> 3
    cnt = b2
    extra = {0: 0, 1: 1, 2: 0, 3: 0, 4: 1, 5: 2, 6: 1, 7: 0, 8: 1, 9: 2, 10: 0}
    slots = []; ops = []
    i = 0
    while i < cnt:
        p = u + 4 + i * 2
        nb = d[p+1]
        op = nb & 0xF; oi = nb >> 4; co = d[p]
        slots.append((op, oi, co))
        need = extra.get(op, 0)
        if op == 1:
            need = 1 if oi == 0 else (2 if oi == 1 else 0)
        data = None
        if need == 1:
            data = rd16(d, u + 4 + (i+1)*2)
        elif need == 2:
            data = rd32(d, u + 4 + (i+1)*2)
        ops.append((op, oi, co, data))
        i += 1 + need
    nxt = u + 4 + ((i + 1) & ~1) * 2
    stack = 0; large = False
    for op, oi, co, data in ops:
        if op == 0:   stack += 8
        elif op == 1:
            if data is None:
                pass
            else:
                large = True
                stack += (data * 8) if oi == 0 else data
        elif op == 2: stack += oi * 8 + 8
        elif op == 10: stack += 40 + (8 if oi else 0)
    info = dict(u=u, ver=ver, flags=flags, prolog=b1, cnt=cnt,
                framereg=b3 & 0xF, frameoffs=(b3 >> 4) * 16, ops=ops,
                stack=stack, large=large, fp=(b3 & 0xF) != 0,
                slotbytes=i, nops=len(ops), end=nxt)
    if flags & UNW_CHAIN:
        info['parent_rva'] = nxt
        info['end'] = nxt + 12
    elif flags & (UNW_EH | UNW_UH):
        info['handler_rva'] = rd32(d, nxt)
        info['end'] = nxt + 4
    return info

def stage_pdata():
    d = load()
    n = PDATA_SZ // 12
    recs = []
    for i in range(n):
        o = PDATA_RVA + i * 12
        recs.append((rd32(d, o), rd32(d, o+4), rd32(d, o+8)))
    unw_cache = {}
    rows = []
    for b, e, u in recs:
        if u not in unw_cache:
            unw_cache[u] = parse_unwind(d, u)
        ui = unw_cache[u]
        rows.append(dict(begin=b, end=e, unwind=u, flags=ui['flags'],
                         eh=bool(ui['flags'] & UNW_EH), uh=bool(ui['flags'] & UNW_UH),
                         ver=ui['ver'], chained=bool(ui['flags'] & UNW_CHAIN),
                         stack=ui['stack'], nops=ui['nops'], large=ui['large'],
                         fp=ui['fp'], cnt=ui['cnt'], prolog=ui['prolog'],
                         parent=ui.get('parent_rva')))
    for r in rows:
        if not r['chained']:
            r['chain'] = 0; continue
        hops = 0; uu = r['parent']; seen = set()
        while uu is not None and hops < 64:
            ui = unw_cache.get(uu)
            if ui is None:
                ui = unw_cache[uu] = parse_unwind(d, uu)
            hops += 1
            if not (ui['flags'] & UNW_CHAIN): break
            if uu in seen: break
            seen.add(uu)
            uu = ui.get('parent_rva')
        r['chain'] = hops
    stats = dict(records=n, real=sum(1 for r in rows if not r['chained']),
                 chained=sum(1 for r in rows if r['chained']),
                 eh=sum(1 for r in rows if r['eh']), uh=sum(1 for r in rows if r['uh']),
                 both=sum(1 for r in rows if r['eh'] and r['uh']),
                 large=sum(1 for r in rows if r['large']),
                 fp=sum(1 for r in rows if r['fp']),
                 noprolog=sum(1 for r in rows if r['prolog'] == 0),
                 zeroframe=sum(1 for r in rows if r['stack'] == 0),
                 versions=dict(collections.Counter(r['ver'] for r in rows)),
                 flags=dict(collections.Counter(r['flags'] for r in rows)),
                 chainlen=dict(collections.Counter(r['chain'] for r in rows)),
                 distinct_unwind=len(unw_cache))
    real = [r for r in rows if not r['chained']]
    starts = [r['begin'] for r in rows]
    stats['sorted'] = all(starts[i] <= starts[i+1] for i in range(len(starts)-1))
    stats['distinct_starts'] = len(set(starts))
    stats['begin_eq_end'] = sum(1 for r in rows if r['begin'] == r['end'])
    stats['begin_gt_end'] = sum(1 for r in rows if r['begin'] > r['end'])
    stats['out_of_text'] = sum(1 for r in rows if r['begin'] < TEXT_RVA or r['end'] > TEXT_END)
    ov = 0; first_ov = None
    for i in range(1, len(rows)):
        if rows[i]['begin'] < rows[i-1]['end']:
            ov += 1
            if first_ov is None: first_ov = (rows[i-1]['begin'], rows[i-1]['end'], rows[i]['begin'], rows[i]['end'])
    rs = sorted(real, key=lambda r: r['begin'])
    ov_real = sum(1 for i in range(1, len(rs)) if rs[i]['begin'] < rs[i-1]['end'])
    stats['overlaps_all'] = ov; stats['overlaps_real'] = ov_real
    stats['first_overlap'] = first_ov
    sizes = sorted(r['end'] - r['begin'] for r in real)
    def q(p): return sizes[min(len(sizes)-1, int(p*len(sizes)))]
    stats['size'] = dict(min=sizes[0], median=q(.5), mean=round(sum(sizes)/len(sizes), 2),
                         p90=q(.9), p99=q(.99), max=sizes[-1], total=sum(sizes))
    hist = collections.Counter()
    for s in sizes:
        hist[max(0, int(math.floor(math.log2(s)))) if s > 0 else 0] += 1
    stats['size_hist'] = {str(k): hist[k] for k in sorted(hist)}
    fsz = sorted(r['stack'] for r in real)
    stats['frame'] = dict(min=fsz[0], median=fsz[len(fsz)//2], p90=fsz[int(.9*len(fsz))],
                          max=fsz[-1], zero=sum(1 for x in fsz if x == 0),
                          distinct=len(set(fsz)))
    big = sorted(real, key=lambda r: -(r['end']-r['begin']))[:30]
    small = sorted([r for r in real if r['end'] > r['begin']],
                   key=lambda r: r['end']-r['begin'])[:30]
    A = lambda r: dict(rva=hex(r['begin']), abs=hex(IMAGE_BASE+r['begin']),
                       size=r['end']-r['begin'], stack=r['stack'], eh=r['eh'],
                       chain=r['chain'])
    stats['largest'] = [A(r) for r in big]
    stats['smallest'] = [A(r) for r in small]
    json.dump(dict(stats=stats, functions=[dict(
        begin=r['begin'], end=r['end'], size=r['end']-r['begin'], unwind=r['unwind'],
        flags=r['flags'], chained=r['chained'], chain=r['chain'], eh=r['eh'], uh=r['uh'],
        stack=r['stack'], prolog=r['prolog'], fp=r['fp'], cnt=r['cnt'],
        ver=r['ver'], large=r['large'], parent=r.get('parent')) for r in rows]),
        open(os.path.join(OUT, 'D-pdata.json'), 'w'))
    with open(os.path.join(OUT, 'D-functions.csv'), 'w') as f:
        f.write('rva,abs,size,flags,handler,chain,stack,prolog,codes,fp,chained,ver,unwind\n')
        for r in rows:
            h = ('EH' if r['eh'] else '') + ('UH' if r['uh'] else '')
            f.write("0x%x,0x%x,%d,0x%x,%s,%d,%d,%d,%d,%d,%d,%d,0x%x\n" % (
                r['begin'], IMAGE_BASE+r['begin'], r['end']-r['begin'], r['flags'],
                h or '-', r['chain'], r['stack'], r['prolog'], r['cnt'],
                int(r['fp']), int(r['chained']), r['ver'], r['unwind']))
    return stats

# ---------------------------------------------------------------- stage sweep
import bisect
from capstone import Cs, CS_ARCH_X86, CS_MODE_64
from capstone.x86 import (X86_OP_MEM, X86_OP_IMM, X86_OP_REG, X86_REG_RIP,
                          X86_REG_XMM0, X86_REG_YMM0, X86_REG_ZMM0)

JCC = set('''ja jae jb jbe jc jcxz je jecxz jg jge jl jle jna jnae jnb jnbe jnc jne
jng jnge jnl jnle jno jnp jns jnz jo jp jpe jpo jrcxz js jz'''.split())
MOVS = {'mov', 'movabs', 'movzx', 'movsx', 'movsxd'}
ARITH = set('''add sub adc sbb and or xor not neg inc dec imul mul idiv div
shl shr sar sal rol ror rcl rcr bsf bsr bswap bt bts btr btc popcnt lzcnt tzcnt
cmpxchg xadd'''.split())
FLOAT = set('''addss addsd subss subsd mulss mulsd divss divsd sqrtss sqrtsd minss
minsd maxss maxsd comiss comisd ucomiss ucomisd cvtsi2ss cvtsi2sd cvttss2si
cvttsd2si cvtss2sd cvtsd2ss'''.split())

def cls_of(m):
    if m in MOVS: return 'MOV'
    if m == 'lea': return 'LEA'
    if m in ARITH: return 'ARITH'
    if m in FLOAT: return 'SCALAR_FP'
    if m.startswith('cmov'): return 'CMOV'
    if m.startswith('set') and m != 'sete': return 'SETcc'
    if m == 'sete': return 'SETcc'
    if m == 'call': return 'CALL'
    if m == 'jmp': return 'JMP'
    if m in JCC: return 'Jcc'
    if m.startswith('ret'): return 'RET'
    if m == 'int3': return 'INT3'
    if m == 'nop': return 'NOP'
    if m == 'cpuid': return 'CPUID'
    if m == 'rdtsc': return 'RDTSC'
    if m == 'syscall': return 'SYSCALL'
    if m == 'ud2': return 'UD2'
    if m == 'int': return 'INT'
    return 'other'

def new_md():
    md = Cs(CS_ARCH_X86, CS_MODE_64)
    md.detail = True
    return md

def stage_sweep(limit_mb=0):
    t0 = time.time()
    d = load()
    J = json.load(open(os.path.join(OUT, 'D-pdata.json')))
    recs = [(r['begin'], r['end'], r['chained']) for r in J['functions']]
    begins = [r[0] for r in recs]
    real = [(r['begin'], r['end']) for r in J['functions'] if not r['chained']]
    end = TEXT_END if not limit_mb else min(TEXT_END, TEXT_RVA + limit_mb * (1 << 20))
    n = end - TEXT_RVA
    code = d[TEXT_RVA:end]
    md = new_md()
    bound = bytearray(n)              # instruction-start boundary map
    mn = collections.Counter(); cls = collections.Counter()
    pref = collections.Counter()
    rip_insn = 0; call_imm = 0; call_mem_rip_q = 0; call_mem_other = 0
    iatslot = collections.Counter()
    xmm = 0; ymm = 0; zmm = 0; anyvec = 0
    fails = []                        # (rva, bytes_skipped)
    edges = collections.Counter(); indeg = collections.Counter()
    outdeg = collections.Counter(); jmptgt = collections.Counter()
    cross_page = collections.Counter()   # page -> instrs starting earlier
    cross_fn = 0                         # instrs spanning a .pdata start
    cross_fn_list = []
    total = 0; total_bytes = 0
    page_insns = collections.Counter()
    pi = 0; nb = len(begins)
    off = 0
    t_last = time.time()
    WIN = 1 << 20
    while off < n:
        wend = min(n, ((off // WIN) + 1) * WIN)
        buf = code[off:min(n, wend + 32)]
        addr = IMAGE_BASE + TEXT_RVA + off
        last = None
        for ins in md.disasm(buf, addr):
            p = ins.address - IMAGE_BASE - TEXT_RVA
            if p >= n:
                break
            m = ins.mnemonic
            total += 1; total_bytes += ins.size
            page_insns[p >> 12] += 1
            mn[m] += 1
            cls[cls_of(m)] += 1
            bound[p] = 1
            b0 = ins.bytes[0] if ins.bytes else 0
            if b0 == 0xC5: pref['VEX2'] += 1
            elif b0 == 0xC4: pref['VEX3'] += 1
            elif b0 == 0x62: pref['EVEX'] += 1
            elif 0x40 <= b0 <= 0x4F: pref['REX'] += 1
            elif b0 in (0x66, 0x67, 0xF0, 0xF2, 0xF3, 0x2E, 0x3E, 0x26, 0x36, 0x64, 0x65):
                pref['legacy'] += 1
            q0 = p >> 12; q1 = (p + ins.size - 1) >> 12
            if q1 > q0: cross_page[q1] += 1
            while pi < nb and begins[pi] <= p + TEXT_RVA:
                pi += 1
            if pi < nb and begins[pi] < ins.address + ins.size - IMAGE_BASE:
                cross_fn += 1
                if len(cross_fn_list) < 200:
                    cross_fn_list.append((ins.address - IMAGE_BASE, ins.size, begins[pi]))
            has_rip = False; vecreg = 0
            ops = ins.operands
            for op in ops:
                t = op.type
                if t == X86_OP_MEM:
                    if op.mem.base == X86_REG_RIP: has_rip = True
                elif t == X86_OP_REG:
                    r = op.reg
                    if X86_REG_XMM0 <= r <= X86_REG_XMM0 + 31: xmm += 1; vecreg = 1
                    elif X86_REG_YMM0 <= r <= X86_REG_YMM0 + 31: ymm += 1; vecreg = 1
                    elif X86_REG_ZMM0 <= r <= X86_REG_ZMM0 + 31: zmm += 1; vecreg = 1
            if has_rip: rip_insn += 1
            if vecreg: anyvec += 1
            if m == 'call':
                if ops and ops[0].type == X86_OP_IMM:
                    call_imm += 1
                    callee = ops[0].imm - IMAGE_BASE
                    caller = ins.address - IMAGE_BASE
                    edges[(caller << 32) | callee] += 1
                    indeg[callee] += 1
                    outdeg[begins[pi-1] if pi else 0] += 1
                elif ops and ops[0].type == X86_OP_MEM and ops[0].mem.base == X86_REG_RIP:
                    if ops[0].size == 8: call_mem_rip_q += 1
                    else: call_mem_other += 1
                    tgt = ins.address + ins.size + ops[0].mem.disp
                    iatslot[(tgt - IMAGE_BASE) if 0x2f2d000 <= tgt - IMAGE_BASE < 0x2f2d000 + 0x1548 else -1] += 1
                else:
                    call_mem_other += 1
            elif m == 'jmp' and ops and ops[0].type == X86_OP_IMM:
                jmptgt[ops[0].imm - IMAGE_BASE] += 1
            last = ins
        if last is None:
            fails.append((TEXT_RVA + off, code[off])); off += 1
        else:
            off = last.address + last.size - IMAGE_BASE - TEXT_RVA
            if off < wend - 16 and off > TEXT_RVA:
                pass
        if time.time() - t_last > 20:
            print('  sweep progress', round(100.0*off/n, 1), '%', total, 'insns', round(time.time()-t0, 1), 's', flush=True)
            t_last = time.time()
    res = dict(limit_mb=limit_mb, text_bytes=n, insns=total, insn_bytes=total_bytes,
               fail_count=len(fails), fail_bytes=dict(collections.Counter(b for _, b in fails)),
               fail_rvas=[a for a, _ in fails], fail_rva_n=len(fails),
               mnemonics=dict(mn), classes=dict(cls), prefixes=dict(pref),
               iat_in=sum(v for k, v in iatslot.items() if k >= 0),
               iat_slots=len([k for k in iatslot if k >= 0]),
               iat_out=sum(v for k, v in iatslot.items() if k < 0),
               iat_top=dict(sorted(((k, v) for k, v in iatslot.items() if k >= 0),
                                   key=lambda kv: -kv[1])[:20]),
               rip_insn=rip_insn, call_imm=call_imm, call_mem_rip_q=call_mem_rip_q,
               call_mem_other=call_mem_other, xmm=xmm, ymm=ymm, zmm=zmm, anyvec=anyvec,
               edges=len(edges), indeg=dict(indeg), outdeg=dict(outdeg),
               jmptgt=dict(jmptgt), cross_page=dict(cross_page),
               cross_fn=cross_fn, cross_fn_sample=cross_fn_list,
               boundary_pages=dict(), elapsed=round(time.time()-t0, 1))
    # per-page consistency from the boundary map
    pages = n // 0x1000
    consistent = 0; aligned = 0; midstart = 0
    for i in range(pages):
        s = i * 0x1000; e = s + 0x1000
        ok_s = bound[s] == 1 or i == 0
        ok_e = (e == n) or bound[e] == 1
        if ok_s and ok_e: aligned += 1
        if ok_e: consistent += 1
        if not ok_s: midstart += 1
    pages_tot = (n + 0xFFF) // 0x1000
    pfail = collections.Counter()
    for a, _ in fails:
        pfail[(a - TEXT_RVA) >> 12] += 1
    res['boundary_pages'] = dict(pages=pages, pages_with_partial=pages_tot,
                                 aligned=aligned, reach_end=consistent,
                                 entered_mid_insn=midstart,
                                 page_insns={str(k): v for k, v in page_insns.items()},
                                 page_fail={str(k): v for k, v in pfail.items()},
                                 pages_no_fail=sum(1 for i in range(pages_tot) if pfail[i] == 0),
                                 pages_with_fail=sum(1 for i in range(pages_tot) if pfail[i] > 0))
    json.dump(res, open(os.path.join(OUT, 'D-sweep.json'), 'w'))
    return res

def stage_funcs(limit_mb=0):
    t0 = time.time()
    d = load()
    J = json.load(open(os.path.join(OUT, 'D-pdata.json')))
    real = [(r['begin'], r['end']) for r in J['functions'] if not r['chained']]
    if limit_mb:
        cut = TEXT_RVA + limit_mb * (1 << 20)
        real = [r for r in real if r[1] <= cut]
    md = new_md()
    bad = []; allcc = []; onejmp = []; noinsn = []
    retc = 0; exact = 0; total = 0
    first = collections.Counter(); endmn = collections.Counter()
    int3_tail = 0; overrun = 0; ninsns = 0
    for b, e in real:
        total += 1
        sz = e - b
        body = d[b:e]
        if body and body.count(0xCC) == sz:
            allcc.append(b)
        got = 0; last = None; firstm = None; tgt = None; nia = 0; hasret = False
        for ins in md.disasm(body, IMAGE_BASE + b):
            if firstm is None:
                firstm = ins.mnemonic
                if ins.operands and ins.operands[0].type == X86_OP_IMM:
                    tgt = ins.operands[0].imm - IMAGE_BASE
            if ins.mnemonic.startswith('ret'): hasret = True
            got = ins.address - IMAGE_BASE - b + ins.size
            last = ins; nia += 1
        ninsns += nia
        if last is None:
            noinsn.append(b); continue
        first[firstm] += 1
        if firstm == 'jmp' and nia == 1:
            onejmp.append((b, tgt))
        if hasret: retc += 1
        if got == sz:
            exact += 1
            if last.mnemonic == 'int3': int3_tail += 1
        else:
            bad.append((b, got, sz, last.mnemonic))
            if got > sz: overrun += 1
        endmn[last.mnemonic] += 1
    res = dict(limit_mb=limit_mb, funcs=total, exact_end=exact, not_exact=len(bad),
               bad_sample=bad[:3000], no_decodable=len(noinsn), noinsn_sample=noinsn[:200],
               all_cc=len(allcc), all_cc_sample=allcc[:50], insns=ninsns,
               single_jmp=len(onejmp), single_jmp_all=onejmp,
               has_ret=retc, first_mnemonic=dict(first),
               last_mnemonic=dict(endmn), ends_int3=int3_tail,
               elapsed=round(time.time()-t0, 1))
    json.dump(res, open(os.path.join(OUT, 'D-funcs.json'), 'w'))
    return res

if __name__ == '__main__':
    cmd = sys.argv[1] if len(sys.argv) > 1 else 'pdata'
    if cmd == 'pdata':
        t = time.time(); s = stage_pdata()
        print(json.dumps(s, indent=1)); print('elapsed', round(time.time()-t, 2))
    elif cmd == 'sweep':
        lim = int(sys.argv[2]) if len(sys.argv) > 2 else 0
        r = stage_sweep(lim)
        print(json.dumps({k: v for k, v in r.items() if k not in
              ('mnemonics', 'indeg', 'outdeg', 'jmptgt', 'cross_page', 'fail_rvas',
               'boundary_pages')}, indent=1))
        print('boundary_pages', json.dumps({k: v for k, v in r['boundary_pages'].items()
              if k not in ('page_insns', 'page_fail')}))
    elif cmd == 'funcs':
        lim = int(sys.argv[2]) if len(sys.argv) > 2 else 0
        r = stage_funcs(lim)
        print(json.dumps({k: v for k, v in r.items() if 'sample' not in k}, indent=1))

