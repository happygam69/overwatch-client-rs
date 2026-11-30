"""`.data` layout survey + `.rdata` code-pointer census."""
import sys, os, struct, json, collections, csv
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img
d = img.image(); BASE = img.BASE
CHUNK = 0x1000
cols = json.load(open("out_cols.json"))
vts = {v["vptr_pos"] for v in json.load(open("out_vtables.json"))}
tds = {h["td_rva"] for h in json.load(open("out_typedesc.json"))["data"]}
col_addrs = {BASE + c["col_rva"] for c in cols}
vt_addrs = {BASE + v for v in vts}
td_addrs = {BASE + t for t in tds}
IMG_HI = BASE + len(d)

def survey(lo, hi):
    out = []
    for base in range(lo, hi, CHUNK):
        end = min(base + CHUNK, hi)
        nz = ptr = 0
        p_text = p_rdata = p_data = p_col = p_vt = p_td = p_other = 0
        for r in range(base, end, 8):
            v = img.u64(d, r)
            if d[r:r+8] != b"\x00" * 8:
                nz += 1
            if BASE <= v < IMG_HI:
                ptr += 1
                s = img.sec_of(v - BASE)
                if s == ".text": p_text += 1
                elif s in (".rdata", "_RDATA", ".rodata"): p_rdata += 1
                elif s == ".data": p_data += 1
                else: p_other += 1
                if v in col_addrs: p_col += 1
                if v in vt_addrs: p_vt += 1
                if v in td_addrs: p_td += 1
        out.append(dict(base=base, qwords=(end - base) // 8, nonzero=nz, imgptrs=ptr,
                        text=p_text, rdata=p_rdata, data=p_data, other=p_other,
                        col=p_col, vt=p_vt, td=p_td))
    return out

dt = survey(img.DATA_LO, img.DATA_INIT_HI)
tot = {k: sum(x[k] for x in dt) for k in ("qwords", "nonzero", "imgptrs", "text", "rdata", "data", "other", "col", "vt", "td")}
print(".\u0064ata initialized 0x%x..0x%x" % (img.DATA_LO, img.DATA_INIT_HI))
print("  pages:", len(dt), " qwords:", tot["qwords"])
print("  nonzero qwords:", tot["nonzero"], "(%.1f%%)" % (100.0 * tot["nonzero"] / tot["qwords"]))
print("  qwords that are in-image pointers:", tot["imgptrs"], "(%.1f%%)" % (100.0 * tot["imgptrs"] / tot["qwords"]))
print("   -> .text:", tot["text"], " .rdata:", tot["rdata"], " .data:", tot["data"], " other:", tot["other"])
print("  qwords equal to a COL address:", tot["col"], " a vtable start:", tot["vt"], " a TypeDescriptor:", tot["td"])
buckets = collections.Counter()
for x in dt:
    q = x["qwords"]; p = x["imgptrs"]
    frac = 0 if p == 0 else (1 if p <= 2 else 2 if p <= 16 else 3 if p <= 128 else 4 if p <= 512 else 5)
    buckets[frac] += 1
names = {0: "0 pointers", 1: "1-2", 2: "3-16", 3: "17-128", 4: "129-512", 5: ">512"}
for k in sorted(buckets): print(f"  page bucket {names[k]:12s}: {buckets[k]:6d} pages")
with open("C-data-pages.csv", "w", newline="") as f:
    w = csv.writer(f); w.writerow(["page_rva", "qwords", "nonzero_qwords", "image_ptrs", "ptr_to_text", "ptr_to_rdata", "ptr_to_data", "ptr_other", "ptr_eq_col", "ptr_eq_vtable", "ptr_eq_typedesc"])
    for x in dt:
        w.writerow([hex(x["base"]), x["qwords"], x["nonzero"], x["imgptrs"], x["text"], x["rdata"], x["data"], x["other"], x["col"], x["vt"], x["td"]])
print("  densest data pages by in-image pointers:")
for x in sorted(dt, key=lambda y: -y["imgptrs"])[:10]:
    print(f"    {hex(x['base'])} ptrs={x['imgptrs']:5d} text={x['text']:5d} rdata={x['rdata']:4d} data={x['data']:4d} col={x['col']} vt={x['vt']}")
# .rdata census of code pointers
runs = []
r = img.RDATA_LO
prev_code = False
while r + 8 <= img.RDATA_HI:
    v = img.u64(d, r)
    code = img.in_text(v - BASE) if v >= BASE else False
    if code and not prev_code:
        start = r
    if not code and prev_code:
        runs.append((start, (r - start) // 8))
    prev_code = code
    r += 8
rdata_ptrs = sum(x[1] for x in runs)
print("\n.rdata code-pointer census:")
print("  total 8-aligned qwords in .rdata:", (img.RDATA_HI - img.RDATA_LO) // 8)
print("  qwords that are .text pointers:", rdata_ptrs)
print("  contiguous runs:", len(runs), " runs>=2:", sum(1 for s, n in runs if n >= 2))
print("  runs>=8:", sum(1 for s, n in runs if n >= 8), " runs>=32:", sum(1 for s, n in runs if n >= 32))
print("  top 12 runs:")
for s, n in sorted(runs, key=lambda x: -x[1])[:12]:
    print(f"    {hex(s)} slots={n:5d} bytes={n*8:6d} end={hex(s+n*8)}")
