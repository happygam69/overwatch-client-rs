import sys, os, struct, json, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img
d = img.image()
MAGIC = b"\x20\x05\x93\x01"
res = {}
for name, lo, sz in img._SEC:
    hi = min(lo + sz, len(d))
    if name == ".data":
        hi = img.DATA_INIT_HI
    hits = []
    i = d.find(MAGIC, lo, hi)
    while i >= 0:
        hits.append(i)
        i = d.find(MAGIC, i + 4, hi)
    res[name] = hits
    print(f"{name:9s} magic hits: {len(hits)}  first={[hex(x) for x in hits[:5]]}")
# decode a sample funcinfo
def decode(p):
    magic, enc, pUnwind, nTry, pTry, nIpf, pIpf, pEh = struct.unpack_from("<IIIIIIII", d, p)
    return dict(rva=p, magic=hex(magic), maxState=enc, pUnwind=pUnwind, nTry=nTry,
                pTry=pTry, nIpf=nIpf, pIpf=pIpf, pEh=pEh)
js = [decode(x) for x in res.get(".rdata", []) + res.get(".text", []) + res.get("_RDATA", [])]
for x in js[:12]:
    print(x)
json.dump(res, open("out_funcinfo.json", "w"))
json.dump(js, open("out_funcinfo_dec.json", "w"), indent=0)
