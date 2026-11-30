import sys, os, struct, json, collections, csv, hashlib
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img
from demangle import demangle, DemangleError
d = img.image(); BASE = img.BASE
pi = img.PdataIndex()

tds = json.load(open("out_typedesc.json"))
td_by_rva = {h["td_rva"]: h for h in tds["data"] + tds["rdata"]}
cols = {c["col_rva"]: c for c in json.load(open("out_cols.json"))}
vts = json.load(open("out_vtables.json"))

# ---------- demangle all names ----------
name_of = {}
demangle_fail = []
for rva, h in td_by_rva.items():
    try:
        nm, kind = demangle(h["name"])
        name_of[rva] = (nm, kind, True)
    except DemangleError as e:
        name_of[rva] = (h["name"], "?", False)
        demangle_fail.append((rva, h["name"], str(e)))

# ---------- class hierarchy descriptors ----------
def read_chd(rva):
    sig, attr, nbc, pbca = struct.unpack_from("<IIII", d, rva)
    return dict(chd_rva=rva, signature=sig, attributes=attr, num_base_classes=nbc, pbca_rva=pbca)

def read_bcd(rva):
    tdn, ncb, mdisp, pdisp, vdisp, attrs, chd = struct.unpack_from("<IIIIiII", d, rva)
    return dict(bcd_rva=rva, td_rva=tdn, num_contained=ncb, mdisp=mdisp, pdisp=pdisp,
                vdisp=vdisp, attributes=attrs, chd_rva=chd)

CHD_CACHE = {}
def chd(rva):
    if rva not in CHD_CACHE:
        CHD_CACHE[rva] = read_chd(rva)
    return CHD_CACHE[rva]

hier_cache = {}
def hierarchy(chd_rva):
    """Return list of BCDs (index 0 = the class itself)."""
    if chd_rva in hier_cache:
        return hier_cache[chd_rva]
    h = chd(chd_rva)
    out = []
    for i in range(h["num_base_classes"]):
        bca_rva = h["pbca_rva"] + 4 * i
        bcd_rva = img.u32(d, bca_rva)
        out.append(read_bcd(bcd_rva))
    hier_cache[chd_rva] = out
    return out

def immediate_bases(chd_rva):
    """BCA entries that are not the base of any other BCA entry in the same hierarchy."""
    h = chd(chd_rva)
    bcds = hierarchy(chd_rva)
    if len(bcds) < 2:
        return []
    indirect = set()
    for b in bcds[1:]:
        try:
            sub = hierarchy(b["chd_rva"]) if b["chd_rva"] else []
        except Exception:
            sub = []
        for s in sub[1:]:
            indirect.add(s["td_rva"])
    bases = [b for b in bcds[1:] if b["td_rva"] not in indirect]
    return bases

# ---------- slot validation ----------
def slot_check(rva):
    """Classify a virtual-slot target."""
    if not img.in_text(rva):
        return "not-text"
    fe = pi.func_at(rva)
    if fe:
        return "pdata-fn" if fe[0] == rva else "pdata-mid"
    # not covered by .pdata: acceptable only if it starts in an inter-function pad
    prev = d[rva - 1] if rva > img.TEXT_LO else 0
    return "nopdata-pad" if prev == 0xCC else "nopdata-nopad"

rows = []
for v in vts:
    col = cols[v["col_rva"]]
    td = col["td_rva"]
    nm, kind, ok = name_of.get(td, (None, None, False))
    h = chd(col["chd_rva"]) if img.in_rdata(col["chd_rva"]) else None
    bcds = hierarchy(col["chd_rva"]) if h else []
    ib = immediate_bases(col["chd_rva"]) if h else []
    kinds = collections.Counter(slot_check(s["rva"]) for s in v["slots"])
    nslots = v["nslots"]
    rows.append(dict(
        class_name=nm, kind=kind, demangled=ok,
        mangled=td_by_rva[td]["name"] if td in td_by_rva else "",
        td_rva=td, col_rva=v["col_rva"], chd_rva=col["chd_rva"], vtable_rva=v["vptr_pos"],
        col_offset=col["offset"], col_cd_offset=col["cd_offset"],
        nslots=nslots,
        slots_pdata=sum(1 for x in kinds.items() if x[0].startswith("pdata") for _ in range(x[1])),
        slots_nopdata=kinds.get("nopdata-pad", 0) + kinds.get("nopdata-nopad", 0),
        slots_bad=kinds.get("not-text", 0) + kinds.get("pdata-mid", 0) + kinds.get("nopdata-nopad", 0),
        base_count=h["num_base_classes"] if h else -1,
        chd_attr=h["attributes"] if h else -1,
        depth=(bcds[0]["num_contained"] + 1) if bcds else 0,
        direct_bases="; ".join(name_of.get(b["td_rva"], (hex(b["td_rva"]),))[0] for b in ib),
        all_bases="; ".join(name_of.get(b["td_rva"], (hex(b["td_rva"]),))[0] for b in bcds[1:]),
        slot_targets=" ".join(hex(s["rva"]) for s in v["slots"]),
        slot_sha=hashlib.sha256(",".join(str(s["rva"]) for s in v["slots"]).encode()).hexdigest()[:12],
    ))

rows.sort(key=lambda r: (-r["nslots"], r["class_name"] or ""))
with open("C-classes.csv", "w", newline="") as f:
    w = csv.writer(f)
    w.writerow(["class_name", "kind", "td_rva", "col_rva", "chd_rva", "vtable_rva", "nslots",
                "slots_in_pdata", "slots_leaf_nopdata", "slots_bad", "base_count", "hierarchy_depth",
                "immediate_bases", "all_bases", "col_offset", "col_cd_offset", "chd_attributes",
                "demangled", "slot_sha", "mangled_name", "slot_targets"])
    for r in rows:
        w.writerow([r["class_name"], r["kind"], hex(r["td_rva"]), hex(r["col_rva"]), hex(r["chd_rva"]),
                    hex(r["vtable_rva"]), r["nslots"], r["slots_pdata"], r["slots_nopdata"], r["slots_bad"],
                    r["base_count"], r["depth"], r["direct_bases"], r["all_bases"], r["col_offset"],
                    r["col_cd_offset"], hex(r["chd_attr"]), r["demangled"], r["slot_sha"],
                    r["mangled"], r["slot_targets"]])
json.dump(rows, open("out_classes.json", "w"), indent=0)

print("classes:", len(rows), " vtables:", len(rows), " demangle failures:", len(demangle_fail))
print("total slots:", sum(r["nslots"] for r in rows))
print("slot kinds overall:", collections.Counter(k for v in vts for s in v["slots"] for k in [slot_check(s["rva"])]))
print("slot count histogram:", sorted(collections.Counter(r["nslots"] for r in rows).items()))
print("max hierarchy depth:", max(r["depth"] for r in rows))
print("\n--- tds without COL ---")
used = {r["td_rva"] for r in rows}
for rva, h in td_by_rva.items():
    if rva not in used:
        print("  ", hex(rva), name_of[rva][0], h["name"])
print("\n--- top 15 by slots ---")
for r in rows[:15]:
    print(f"  {r['nslots']:3d} {r['class_name']}  vt={hex(r['vtable_rva'])} bases={r['base_count']} depth={r['depth']}")
