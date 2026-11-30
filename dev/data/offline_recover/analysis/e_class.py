import sys,re,collections,json
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
BS=chr(92)
A=[r for r in e_lib.runs('ascii') if r.nul]
U=[r for r in e_lib.runs('utf16') if r.nul]
ALL=A+U
# ---------- (a) paths with extension
ext_re=re.compile(r'\.([A-Za-z0-9_]{1,6})(?![A-Za-z0-9_])')
pathish=[r for r in ALL if (BS in r.text or '/' in r.text)]
print("strings containing a slash:", len(pathish))
extc=collections.Counter(); ext_ex=collections.defaultdict(list)
ext_of={}
for r in pathish:
    exts=set(m.group(1).lower() for m in ext_re.finditer(r.text))
    if not exts: continue
    # attribute whole string to each extension found
    for e in exts:
        extc[e]+=1
        ext_of.setdefault(e,[]).append((r.rva,r.text))
print("\n== extension histogram over path-like strings (%d extensions)"%len(extc))
for e,n in extc.most_common(70):
    print("  %-8s %5d   %r"%(e,n,ext_of[e][0][1][:100]))
json.dump({e:[[hex(a),t] for a,t in ext_of[e][:12]] for e,_ in extc.most_common()}, open('e_ext.json','w'), indent=1)
# also all strings that end with a known asset ext even without slash
KNOW=['dds','png','tga','mesh','model','blk','casc','asset','wem','bnk','bik','mp4','lua','json','ini','xml','dll','exe','pdb','exe','ttf','otf','proto','wav','ogg','fnt','txt','log','crt','cfg','dat','idx','toc','shp','py','rtf','ico','bmp','jpg','gif','svg','hlsl','glsl','fx','bin','pak','zip','mpk']
print("\n== strings whose LAST token has a known asset extension (path or bare filename)")
cnt=collections.Counter(); ex2=collections.defaultdict(list)
for r in ALL:
    m=re.search(r'([A-Za-z0-9_\-\.]+)\.([A-Za-z0-9_]{1,6})$', r.text.strip())
    if not m: continue
    e=m.group(2).lower()
    if e in KNOW:
        cnt[e]+=1
        if len(ex2[e])<15: ex2[e].append((r.rva,r.text))
for e,n in cnt.most_common(40):
    print("  %-6s %5d"%(e,n))
json.dump({e:[[hex(a),t] for a,t in v] for e,v in ex2.items()}, open('e_ext_end.json','w'), indent=1)
