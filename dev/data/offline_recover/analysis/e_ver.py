import sys,re,collections,json,datetime
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
A=[r for r in e_lib.runs('ascii') if r.nul]
U=[r for r in e_lib.runs('utf16') if r.nul]
ALL=A+U
print("TimeDateStamp 0x6ac6f464 =", datetime.datetime.utcfromtimestamp(0x6ac6f464))
print()
print("== context around build-date string 0x3460520")
d=e_lib.data()
print(repr(d[0x3460480:0x3460600]))
print()
pat=re.compile(r'\b\d+\.\d+\.\d+\.\d+\b')
print("== x.y.z.w version strings")
seen=collections.Counter()
for r in ALL:
    for m in pat.finditer(r.text):
        seen[(m.group(),r.rva)]+=1
for (v,rva),n in list(seen.items())[:80]:
    print("   0x%-8x %s   %r"%(rva,v,[x.text for x in ALL if x.rva==rva][0][:90]))
print()
print("== 'Version' / 'Build' strings")
for r in ALL:
    if re.search(r'(?i)\b(version|build number|buildno|changelist|revision)\b', r.text) and len(r.text)<160:
        print("   0x%-8x %r"%(r.rva,r.text[:150]))
