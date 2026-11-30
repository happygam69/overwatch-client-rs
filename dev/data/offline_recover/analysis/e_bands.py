import sys,re,collections,json
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
A=[r for r in e_lib.runs('ascii') if r.nul]
bands=collections.Counter(); ex=collections.defaultdict(list)
for r in A:
    b=r.rva>>16
    bands[b]+=1
    if len(ex[b])<4 and len(r.text)>=12: ex[b].append((r.rva,r.text))
tot=0
print("band(RVA>>16) count  examples")
for b in sorted(bands):
    if bands[b]>=25:
        print("\n== 0x%05x000  n=%d"%(b,bands[b]))
        for a,t in ex[b]: print("     0x%-8x %r"%(a,t[:120]))
