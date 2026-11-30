import sys,re,collections,json
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
A=[r for r in e_lib.runs('ascii') if r.nul]
U=[r for r in e_lib.runs('utf16') if r.nul]
ALL=A+U
WANT=['dds','png','tga','mesh','model','blk','casc','asset','wem','bnk','bik','mp4','lua','json','ini','xml','dll','exe','pdb',
      'cpp','cc','pb','h','hpp','inl','proto','hh','log','txt','cfg','dat','wav','ogg','ttf','otf','bmp','jpg','ico','fnt','pak','zip']
res={}
for e in WANT:
    p=re.compile(r'[A-Za-z0-9_\-]\.'+e+r'(?![A-Za-z0-9_])', re.I)
    h=[r for r in ALL if p.search(r.text)]
    res[e]=[[hex(r.rva),r.text[:160]] for r in h]
print("%-8s %s"%("ext","count"))
for e in WANT: print("%-8s %d"%(e,len(res[e])))
json.dump(res,open('e_ext_table.json','w'),indent=0)
print()
print("== longest 20 ASCII (nul-terminated)")
for r in sorted(A,key=lambda x:-len(x))[:20]:
    print("0x%-8x %-8s len=%-6d %r"%(r.rva,r.sect,len(r),r.text[:110]))
print()
print("== longest 20 UTF-16")
for r in sorted(U,key=lambda x:-len(x))[:20]:
    print("0x%-8x %-8s len=%-6d %r"%(r.rva,r.sect,len(r),r.text[:90]))
