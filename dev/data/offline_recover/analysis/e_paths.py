import sys,re,collections,csv
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
BS=chr(92)
SEP=re.escape(BS)+'|/'
A=[r for r in e_lib.runs('ascii') if r.nul]
U=[r for r in e_lib.runs('utf16') if r.nul]
ALL=A+U
srcpat=re.compile(r'(?:^|[^A-Za-z0-9_])[A-Za-z]:(?:'+SEP+')')
hits=[r for r in ALL if srcpat.search(r.text)]
print("strings with drive-letter path:", len(hits), "ascii:",sum(1 for r in hits if r.enc=='ascii'),"utf16:",sum(1 for r in hits if r.enc=='utf16'))
roots=collections.Counter(); rootrva={}
splitpat=re.compile('(?:'+SEP+')')
for r in hits:
    m=srcpat.search(r.text); s=r.text[m.start():]
    s=re.sub(r'^[^A-Za-z0-9]+','',s)
    parts=splitpat.split(s)
    key=BS.join(parts[:5]); roots[key]+=1; rootrva.setdefault(key,r.rva)
print("\n== build-root prefixes (all)")
for k,v in roots.most_common(200):
    print("%5d  %-105s 0x%x"%(v,k[:105],rootrva[k]))
print("\n== every .pdb string")
for r in ALL:
    if '.pdb' in r.text.lower(): print("  %s 0x%x %r"%(r.enc,r.rva,r.text[:220]))
