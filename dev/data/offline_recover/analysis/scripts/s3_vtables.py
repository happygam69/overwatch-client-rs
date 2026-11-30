import sys, os, struct, json, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img
d = img.image(); BASE = img.BASE
cols = json.load(open("out_cols.json"))
col_rvas = {c["col_rva"] for c in cols}

# map absolute value -> col rva
want = {BASE + c["col_rva"]: c["col_rva"] for c in cols}

hits = []
for name, lo, sz in img._SEC:
    if name not in (".rdata", ".data"):
        continue
    hi = img.DATA_INIT_HI if name == ".data" else lo + sz
    hi = min(hi, len(d))
    for r in range(lo + (lo % 8), hi - 8, 8):
        v = img.u64(d, r)
        if v in want:
            hits.append((r, want[v], name))
print("vtable-pointer candidate positions:", len(hits))
for h in hits[:100]:
    print(hex(h[0]), "->COL", hex(h[1]), h[2])

# per-COL accounting
per = collections.Counter(h[1] for h in hits)
print("COLs with >=1 vtable pointer:", len(per), "of", len(cols))
print("COLs with >1 pointer:", [(hex(k), v) for k, v in per.items() if v > 1])
missing = [c["col_rva"] for c in cols if c["col_rva"] not in per]
print("COLs with no vtable pointer:", len(missing), [hex(x) for x in missing])
json.dump([{"vptr_pos": a, "col_rva": b, "sec": s} for a, b, s in hits], open("out_vptr_raw.json", "w"), indent=0)
