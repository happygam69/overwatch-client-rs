"""Physical map of the .rdata RTTI block (COL/CHD/BCA/BCD structure adjacency)."""
import sys, os, struct, json, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img
d = img.image()
cols = sorted(json.load(open("out_cols.json")), key=lambda c: c["col_rva"])
segs = {}
def add(rva, size, kind):
    if rva and rva not in segs:
        segs[rva] = (size, kind)
seen_chd = set()
def walk_chd(chd):
    if chd in seen_chd or not img.in_rdata(chd):
        return
    seen_chd.add(chd)
    sig, attr, nbc, pbca = struct.unpack_from("<IIII", d, chd)
    add(chd, 16, "CHD")
    add(pbca, 4 * nbc, "BCA")
    for i in range(nbc):
        bcd = img.u32(d, pbca + 4 * i)
        tdn, ncb, mdisp, pdisp, vdisp, attrs, sub = struct.unpack_from("<IIIIiII", d, bcd)
        add(bcd, 28, "BCD")
        walk_chd(sub)
for c in cols:
    add(c["col_rva"], 24, "COL")
    walk_chd(c["chd_rva"])
seglist = sorted(segs.items())
print("distinct structures:", len(seglist))
print("kinds:", collections.Counter(k for _, (s, k) in seglist))
lo = seglist[0][0]; end = max(r + s for r, (s, k) in seglist)
print("block extent:", hex(lo), "..", hex(end), "size", hex(end - lo))
gaps = []
for i in range(len(seglist) - 1):
    e = seglist[i][0] + seglist[i][1][0]
    nxt = seglist[i + 1][0]
    if nxt > e:
        gaps.append((e, nxt))
print("gaps:", len(gaps), "sizes:", dict(collections.Counter(b - a for a, b in gaps)))
print("gap bytes nonzero:", sum(1 for a, b in gaps if any(d[a:b])))
print("total gap bytes:", sum(b - a for a, b in gaps))
print("total covered bytes:", sum(s for _, (s, k) in seglist))
# per-class group listing
out = []
for c in cols:
    chd = c["chd_rva"]
    sig, attr, nbc, pbca = struct.unpack_from("<IIII", d, chd)
    bcds = [img.u32(d, pbca + 4 * i) for i in range(nbc)]
    out.append((c["col_rva"], chd, pbca, nbc, bcds))
json.dump(out, open("out_rtti_layout.json", "w"), indent=0)
for col, chd, pbca, nbc, bcds in out[:6]:
    print(f"  COL {col:#x}  CHD {chd:#x} (n={nbc})  BCA {pbca:#x}  BCDs {[hex(b) for b in bcds]}")
