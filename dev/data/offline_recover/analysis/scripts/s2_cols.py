import sys, os, struct, json, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img
d = img.image(); BASE = img.BASE

td = json.load(open("out_typedesc.json"))
td_rvas = {h["td_rva"] for h in td["data"]} | {h["td_rva"] for h in td["rdata"]}
td_by_rva = {h["td_rva"]: h for h in td["data"] + td["rdata"]}

def scan_cols(lo, hi):
    out = []
    r = lo
    while r + 24 <= hi:
        if d[r] == 1 and d[r+1] == 0 and d[r+2] == 0 and d[r+3] == 0:
            sig, off, cd, ptd, pcd, pself = struct.unpack_from("<IIIIII", d, r)
            if pself == r:
                out.append(dict(col_rva=r, signature=sig, offset=off, cd_offset=cd,
                                td_rva=ptd, chd_rva=pcd,
                                td_known=(ptd in td_rvas),
                                td_sec=img.sec_of(ptd), chd_sec=img.sec_of(pcd)))
        r += 4
    return out

cols = []
for name, lo, sz in img._SEC:
    if name in (".rdata", ".data"):
        hi = img.DATA_INIT_HI if name == ".data" else lo + sz
        c = scan_cols(lo, min(hi, len(d)))
        print(f"{name}: {len(c)} COLs with sig==1 and pSelf==own RVA")
        cols += c
json.dump(cols, open("out_cols.json", "w"), indent=0)
print("total", len(cols))
for c in cols:
    print(hex(c["col_rva"]), "td=", hex(c["td_rva"]), c["td_known"], img.sec_of(c["td_rva"]),
          "chd=", hex(c["chd_rva"]), img.sec_of(c["chd_rva"]), "off=", hex(c["offset"]), "cd=", hex(c["cd_offset"]))
