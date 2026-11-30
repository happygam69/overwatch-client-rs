import re
raw=open(r'dev/data/scan9f_support.txt','rb').read(); text=raw.decode('utf-16' if raw[:2]==b'\xff\xfe' else 'utf-8',errors='ignore')
ms=set(re.findall(r'^MATCH .*?guid (0x[0-9a-f]{16})',text,re.M))
rows={}
for l in open(r'dev/data/parsedir_support.txt',encoding='utf-16'):
    m=re.match(r'(0x[0-9a-f]{16}) indexed (\w+) name "(.*?)"',l)
    if m: rows[m.group(1)]=(m.group(2),m.group(3))
idx=[g for g in ms if rows.get(g,('',''))[0]=='true']; un=[g for g in ms if rows.get(g,('',''))[0]=='false']
print('unique matches',len(ms),'indexed',len(idx),'unindexed',len(un))
print('unindexed names:')
for g in sorted(un): print(g,rows[g][1])
