import sys,re,collections,math
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
d=e_lib.data()
A=[r for r in e_lib.runs('ascii') if r.nul]
U=[r for r in e_lib.runs('utf16') if r.nul]
RAW_A=e_lib.runs('ascii'); RAW_U=e_lib.runs('utf16')
# 1. hash-id family
h=[r for r in A if re.fullmatch(r'0x[0-9A-F]{8}', r.text)]
print("strings matching ^0x[0-9A-F]{8}$ :", len(h), " distinct:", len(set(x.text for x in h)))
print("   e.g.", ", ".join("%s@0x%x"%(x.text,x.rva) for x in h[:8]))
h2=[r for r in A if re.fullmatch(r'0x[0-9A-Fa-f]{16}', r.text)]
print("strings matching 0x[0-9A-F]{16}:", len(h2))
# 2. non-nul-terminated clusters: histogram of no-nul runs per 0x10000 band
band=collections.Counter(); bandnul=collections.Counter()
for r in RAW_A:
    b=r.rva>>16
    if r.nul: bandnul[b]+=1
    else: band[b]+=1
print("\n== bands with most NON-nul runs (noise or embedded blob)")
for b,n in band.most_common(20):
    print("   0x%05x000  nonnul=%-6d nul=%-5d ratio_nonnul=%.2f"%(b,n,bandnul[b],n/max(1,n+bandnul[b])))
print("\n== bands with most nul runs (dense string tables)")
for b,n in bandnul.most_common(20):
    print("   0x%05x000  nul=%-6d nonnul=%-6d"%(b,n,band[b]))
# 3. long base64/hex runs
b64=re.compile(rb'[A-Za-z0-9+/]{80,}={0,2}')
hx=re.compile(rb'[0-9A-Fa-f]{80,}')
print("\n== base64-like runs >=80")
for m in b64.finditer(d):
    print("   0x%x len=%d %r"%(m.start(),len(m.group()),m.group()[:80]))
print("\n== hex-like runs >=80")
n=0
for m in hx.finditer(d):
    n+=1
    if n<=15: print("   0x%x len=%d %r"%(m.start(),len(m.group()),m.group()[:70]))
print("   total:",n)
# 4. ratio flip: utf16 vs ascii per band
print("\n== bands where UTF-16 runs outnumber ASCII (possible wide-char blob)")
ub=collections.Counter(r.rva>>16 for r in RAW_U)
nb=collections.Counter(r.rva>>16 for r in RAW_A)
for b in sorted(set(list(ub)+list(nb))):
    if ub[b] and nb[b] and ub[b] > nb[b]*0.4:
        print("   0x%05x000  ascii=%-5d utf16=%-5d"%(b,nb[b],ub[b]))
