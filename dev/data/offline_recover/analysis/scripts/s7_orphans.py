"""Find vtable-shaped pointer runs that RTTI does not describe (inferred)."""
import sys, os, struct, json, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img
d = img.image(); BASE = img.BASE
pi = img.PdataIndex()
known = {r["vtable_rva"] for r in json.load(open("out_classes.json"))}
tset = set(pi.starts)

def is_code8(r):
    v = img.u64(d, r)
    return img.in_text(v - BASE)

def scan(lo, hi, label, minlen=2):
    runs = []
    r = lo
    end = hi - 8
    while r <= end:
        if not is_code8(r):
            r += 8
            continue
        # start of a run?
        if r - 8 >= lo and is_code8(r - 8):
            r += 8
            continue
        n = 0
        while r + 8 * n <= end and is_code8(r + 8 * n):
            n += 1
        prev = img.u64(d, r - 8) if r - 8 >= lo else 0
        runs.append(dict(start=r, n=n, prev=prev, sec=label,
                         has_col=(prev == BASE + 0), known=(r in known)))
        r += 8 * n
    return runs

rd = [x for x in scan(img.RDATA_LO, img.RDATA_HI, ".rdata") if x["n"] >= 2]
dt = [x for x in scan(img.DATA_LO, img.DATA_INIT_HI, ".data") if x["n"] >= 2]
# mark whether prev is a COL pointer we know
colset = {BASE + c["col_rva"] for c in json.load(open("out_cols.json"))}
for x in rd + dt:
    x["col"] = x["prev"] in colset
print("rdata runs>=2:", len(rd), " data runs>=2:", len(dt))
for th in (2, 3, 4, 5, 8, 16, 32):
    print(f"  runs with >= {th:3d} slots: rdata {sum(1 for x in rd if x['n']>=th):5d}  data {sum(1 for x in dt if x['n']>=th):5d}")
withcol = [x for x in rd + dt if x["col"]]
print("runs preceded by a known COL pointer:", len(withcol))
print("runs NOT preceded by a COL (no RTTI):", len(rd) + len(dt) - len(withcol))
# how many of the 67 known vtable starts are recovered as runs
found = {x["start"] for x in rd + dt}
print("known vtables recovered by the shape scan:", len(known & found), "of", len(known))
hist = collections.Counter(min(x["n"], 40) for x in rd)
print("rdata run-length histogram (capped 40):", sorted(hist.items()))
json.dump({"rdata": rd[:20000], "data": dt[:5000]}, open("out_orphans.json", "w"))
# top by length
print("\nlargest RTTI-less runs (.rdata):")
for x in sorted([y for y in rd if not y["col"]], key=lambda y: -y["n"])[:12]:
    print(f"  {hex(x['start'])} slots={x['n']:4d} prev={x['prev']:#x}")
