import sys,re,collections,json
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
A=[r for r in e_lib.runs('ascii') if r.nul]
U=[r for r in e_lib.runs('utf16') if r.nul]
ALL=A+U
urls=[r for r in ALL if re.search(r'(?:https?|wss?|ftp)://', r.text)]
print("URL strings:", len(urls))
hosts=collections.Counter()
for r in urls:
    for m in re.finditer(r'(?:https?|wss?)://([^/\s:"]+)', r.text):
        hosts[m.group(1).lower()]+=1
print("\n== hosts (%d distinct)"%len(hosts))
for h,n in hosts.most_common(80): print("  %-55s %d"%(h,n))
print("\n== sample URLs (60)")
for r in urls[:60]: print("  0x%x %r"%(r.rva, r.text[:150]))
# dll list
dlls=[r for r in ALL if re.search(r'\.dll$', r.text.strip(), re.I)]
print("\n== .dll strings (%d)"%len(dlls))
for r in dlls: print("  0x%x [%s] %r"%(r.rva, r.sect, r.text[:90]))
