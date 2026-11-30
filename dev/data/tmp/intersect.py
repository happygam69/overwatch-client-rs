import re
raw=open(r'dev/data/scan9f_support.txt','rb').read()
print(raw[:4])
text=raw.decode('utf-16' if raw[:2]==b'\xff\xfe' else 'utf-8',errors='ignore')
ms=re.findall(r'^MATCH .*?guid (0x[0-9a-f]{16})',text,re.M)
print('match lines',len(ms),'unique',len(set(ms)))
rows={}
for l in open(r'dev/data/parsedir_support.txt',encoding='utf-16' if open(r'dev/data/parsedir_support.txt','rb').read(2)==b'\xff\xfe' else 'utf-8',errors='ignore'):
    m=re.match(r'(0x[0-9a-f]{16}) indexed (\w+) name "(.*?)"',l)
    if m: rows[m.group(1)]=(m.group(2),m.group(3))
print('parsed',len(rows))
for g in sorted(set(ms)):
    print(g, rows.get(g))
print('parsed not in current matches:')
for g in sorted(set(rows)-set(ms)):
    print(g, rows[g])
