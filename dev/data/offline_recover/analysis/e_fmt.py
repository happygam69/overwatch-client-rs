import sys,re,collections,json
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
A=[r for r in e_lib.runs('ascii') if r.nul]
U=[r for r in e_lib.runs('utf16') if r.nul]
spec=re.compile(r'%(?:[-+ #0]*)(?:\d+|\*)?(?:\.(?:\d+|\*))?(?:hh|h|ll|l|j|z|t|L|I64|I32|I)?([diouxXeEfgGaAcspn%])')
cnt=collections.Counter(); byset=collections.Counter(); examples=collections.defaultdict(list)
fs=[]
for r in A:
    ms=spec.findall(r.text)
    if not ms: continue
    convs=[c for c in ms if c!='%']
    if not convs: continue
    fs.append(r)
    for c in convs: cnt[c]+=1
    key=''.join(sorted(set('%'+c for c in convs)))
    byset[key]+=1
    if len(examples[key])<3: examples[key].append((r.rva,r.text[:120]))
print("strings containing >=1 printf specifier:", len(fs))
print("\n== by conversion char")
for c,n in cnt.most_common(): print("   %%%s  %d"%(c,n))
print("\n== by specifier SET (top 25)")
for k,n in byset.most_common(25):
    print("  x%-4d %-22s %r"%(n,k,examples[k][0][1][:100]))
print("\n== total distinct sets:", len(byset))
json.dump({"n":len(fs),"by_conv":dict(cnt),"by_set":dict(byset),
           "ex":{k:[[hex(a),b] for a,b in v] for k,v in examples.items()}}, open('e_fmt.json','w'), indent=1)
# format strings in .text that are NOT nul-terminated (embedded)
print("\n== non-nul .text runs that look like real format strings")
ax=[r for r in e_lib.runs('ascii') if r.sect=='.text' and not r.nul]
for r in ax:
    if re.search(r'%[-+ #0]*\d*(?:\.\d+)?(?:l|ll|h|hh|z)?[sdifpxXuc]', r.text) and ('%' in r.text) and len(r.text)>=10:
        print("   0x%x len=%d %r"%(r.rva,len(r),r.text[:100]))
