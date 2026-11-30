import sys,re
sys.path.insert(0,r'E:\overwatch-client-rs\dev\data\offline_recover\analysis')
import e_lib
A={r.rva:r.text for r in e_lib.runs('ascii')}
U={r.rva:r.text for r in e_lib.runs('utf16')}
ALL={**A,**U}
s=open('E-strings.md',encoding='utf-8').read()
rv=[int(m,16) for m in re.findall(r'`0x([0-9A-Fa-f]{4,8})`', s)]
uniq=sorted(set(rv))
print("distinct RVAs cited:", len(uniq), " total mentions:", len(rv))
miss=[r for r in uniq if r not in ALL]
print("NOT a string start:", len(miss))
for r in miss: print("   0x%x"%r)
