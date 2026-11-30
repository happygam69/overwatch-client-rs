import json, os, collections, math, capstone
OUT = r'E:/overwatch-client-rs/dev/data/offline_recover/analysis'
d = open(r'E:/overwatch-client-rs/dev/data/offline_recover/module_offline.bin','rb').read()
TEXT_RVA, TEXT_VSZ = 0x1000, 0x02f2b3d3
TEXT_END = TEXT_RVA + TEXT_VSZ
IMAGE_BASE = 0x140000000
FNS = json.load(open(os.path.join(OUT, 'D-pdata.json')))['functions']
G2 = json.load(open(os.path.join(OUT, 'D-gaps2.json')))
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
    while j < n and not cov[j]: j += 1
    runs.append((TEXT_RVA + i, j - i)); i = j
big = {r['rva']: r for r in G2['rows']}
rows = []
for b, sz in runs:
    blob = d[b:b+sz]
    if b in big:
        k = big[b]['kind']
        note = 'ins=%d ret=%d frame=%d call=%d fails=%d' % (big[b]['ins'], big[b]['ret'],
               big[b]['frame'], big[b]['call'], big[b]['fails'])
    elif blob.count(0xCC) == sz:
        k, note = 'int3-pad', 'all CC'
    elif blob.count(0x90) == sz:
        k, note = 'nop-pad', 'all NOP'
    elif blob.count(0xCC) + blob.count(0x90) >= sz * 0.98:
        k, note = 'pad-mixed', 'cc+nop'
    else:
        k = 'small-unclassified'
        note = 'len=%d cc=%d' % (sz, blob.count(0xCC))
    rows.append((b, sz, k, note, blob[:16].hex()))
rows.sort(key=lambda r: -r[1])
with open(os.path.join(OUT, 'D-gaps.csv'), 'w') as f:
    f.write('rank,rva,abs,size,kind,evidence,head16\n')
    for i, (b, sz, k, note, h) in enumerate(rows):
        f.write('%d,0x%x,0x%x,%d,%s,"%s",%s\n' % (i+1, b, IMAGE_BASE+b, sz, k, note, h))
kinds = collections.Counter(r[2] for r in rows); kb = collections.Counter()
for r in rows: kb[r[2]] += r[1]
print('gaps', len(rows), 'bytes', sum(r[1] for r in rows))
for k in kinds: print('  %-22s %6d gaps %9d bytes' % (k, kinds[k], kb[k]))
# frame histogram
P = json.load(open(os.path.join(OUT, 'D-pdata.json')))
real = [r for r in P['functions'] if not r['chained']]
h = collections.Counter()
for r in real:
    s = r['stack']
    h[0 if s == 0 else int(math.log2(s))] += 1
print('frame hist', {k: h[k] for k in sorted(h)})
print('size stats', P['stats']['size'])
