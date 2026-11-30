import re
assoc=[l.split(':')[0] for l in open(r'dev/data/mapscan/type_9f_assoc.txt',encoding='utf-16') if '(unreadable' not in l]
ours=[m.group(0) for l in open(r'dev/data/maps_readable.txt',encoding='utf-8',errors='ignore') for m in [re.match(r'0x[0-9a-f]{16}',l)] if m]
print('assoc readable',len(assoc),'ours',len(ours))
a=set(int(x,16) for x in assoc); o=set(int(x,16) for x in ours)
print('in assoc not ours',[hex(x) for x in sorted(a-o)])
print('in ours not assoc',[hex(x) for x in sorted(o-a)])
