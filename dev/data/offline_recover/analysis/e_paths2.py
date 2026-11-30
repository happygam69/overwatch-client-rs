import sys,re,collections
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
BS=chr(92)
A=[r for r in e_lib.runs('ascii') if r.nul]+[r for r in e_lib.runs('utf16') if r.nul]
hits=[r for r in A if 'Madness' in r.text]
print("Madness strings:", len(hits))
c2=collections.Counter(); rv={}
for r in hits:
    p=r.text.split(BS)
    k=BS.join(p[4:6]); c2[k]+=1; rv.setdefault(k,r.rva)
for k,v in c2.most_common(60): print("%4d  %-60s 0x%x"%(v,k,rv[k]))
print()
print("== C:dvs p4 and full Madness sample (40)")
for r in hits[:0]: pass
for r in [x for x in A if 'C:'+BS+'dvs' in x.text]: print("  0x%x %r"%(r.rva,r.text[:200]))
print()
import random
for r in hits[::max(1,len(hits)//40)][:40]: print("  0x%x %r"%(r.rva,r.text[:170]))
