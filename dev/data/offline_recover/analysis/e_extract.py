import re, csv, sys, os, collections, json

BIN = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
OUT = r"E:\overwatch-client-rs\dev\data\offline_recover\analysis"

data = open(BIN,'rb').read()
print("size", len(data), hex(len(data)))

SECTIONS = [
 ("Headers", 0x0, 0x1000),
 (".text",   0x1000, 0x2f2b3d3),
 (".rdata",  0x2f2d000, 0x918f58),
 (".data",   0x3846000, 0xcc43bc),
 (".pdata",  0x450b000, 0x24d968),
 ("_RDATA",  0x4759000, 0x202e0),
 (".rodata", 0x477a000, 0x1260),
 (".rsrc",   0x477c000, 0xd0b0),
 (".reloc",  0x478a000, 0xad18c),
]
def sect(rva):
    for n,a,l in SECTIONS:
        if a <= rva < a+l: return n
    # fall through: after .reloc end the file may have slop
    return "?"

ascii_re = re.compile(rb'[\x20-\x7e]{6,}')
u16_re   = re.compile(rb'(?:[\x20-\x7e]\x00){6,}')

rows_a=[]; rows_u=[]
for m in ascii_re.finditer(data):
    rows_a.append((m.start(), m.group().decode('latin-1')))
for m in u16_re.finditer(data):
    rows_u.append((m.start(), m.group().decode('utf-16-le')))

print("ascii runs", len(rows_a), "utf16 runs", len(rows_u))

def dump(path, rows):
    with open(path,'w',encoding='utf-8',newline='') as f:
        for rva,s in rows:
            f.write("%x\t%s\n" % (rva,s))
dump(os.path.join(OUT,"E-corpus","ascii.txt"), rows_a)
dump(os.path.join(OUT,"E-corpus","utf16.txt"), rows_u)

def write_csv(path, rows):
    with open(path,'w',encoding='utf-8',newline='') as f:
        w=csv.writer(f)
        w.writerow(["rva","section","text"])
        for rva,s in rows:
            w.writerow(["0x%x"%rva, sect(rva), s])
write_csv(os.path.join(OUT,"E-ascii.csv"), rows_a)
write_csv(os.path.join(OUT,"E-utf16.csv"), rows_u)

stats = {}
for name, rows in (("ascii",rows_a),("utf16",rows_u)):
    lens=[len(s) for _,s in rows]
    cov=sum(len(s) for _,s in rows) * (2 if name=="utf16" else 1)
    st=collections.Counter(sect(r) for r,_ in rows)
    c=collections.Counter(s for _,s in rows)
    dup=sum(v-1 for v in c.values() if v>1)
    stats[name]={"count":len(rows),"bytes":cov,"bytes_pct":100.0*cov/len(data),
                 "sections":dict(st),"unique":len(c),"dupes":dup,
                 "maxlen":max(lens) if lens else 0,
                 "meanlen":sum(lens)/len(lens) if lens else 0}
print(json.dumps(stats, indent=1))
json.dump(stats, open(os.path.join(OUT,"e_corpus_stats.json"),"w"), indent=1)
