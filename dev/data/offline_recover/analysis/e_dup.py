import sys,re,collections,json
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
A=[r for r in e_lib.runs('ascii') if r.nul]
U=[r for r in e_lib.runs('utf16') if r.nul]
for name,RS in (('ascii',A),('utf16',U)):
    g=collections.defaultdict(list)
    for r in RS: g[r.text].append(r.rva)
    fam=[(t,v) for t,v in g.items() if len(v)>1 and len(t)>=8]
    fam.sort(key=lambda x:-len(x[1]))
    print("### %s: families(len>=8,count>=2)=%d  dup_instances=%d  unique_strings=%d"%(name,len(fam),sum(len(v) for _,v in fam),len(g)))
    print("-- top 25 by count")
    for t,v in fam[:25]:
        print("   x%-4d len=%-4d 0x%-9x %r"%(len(v),len(t),v[0],t[:90]))
    fam2=sorted(fam,key=lambda x:-(len(x[1])*len(x[0])))
    print("-- top 15 by count*len (bytes pooled)")
    for t,v in fam2[:15]:
        print("   x%-4d len=%-4d pool=%-7d 0x%-9x %r"%(len(v),len(t),len(v)*len(t),v[0],t[:90]))
    json.dump([[t,v] for t,v in fam2[:400]], open('e_dup_%s.json'%name,'w'), indent=0)
