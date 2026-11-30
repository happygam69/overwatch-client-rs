"""Final inventory: C-classes.csv, C-scope-prefixes.csv, dump fragments, .data survey."""
import sys, os, struct, json, collections, csv, hashlib
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img
from demangle import demangle, DemangleError
d = img.image(); BASE = img.BASE
pi = img.PdataIndex()

tds = json.load(open("out_typedesc.json"))
td_by_rva = {h["td_rva"]: h for h in tds["data"] + tds["rdata"]}
cols = {c["col_rva"]: c for c in json.load(open("out_cols.json"))}
vts = {v["vptr_pos"]: v for v in json.load(open("out_vtables.json"))}

name_of = {}
for rva, h in td_by_rva.items():
    try:
        nm, kind = demangle(h["name"])
        name_of[rva] = (nm, kind, True)
    except DemangleError:
        name_of[rva] = (h["name"], "?", False)

CHD_C = {}
def read_chd(rva):
    if rva not in CHD_C:
        sig, attr, nbc, pbca = struct.unpack_from("<IIII", d, rva)
        CHD_C[rva] = dict(chd_rva=rva, signature=sig, attributes=attr, nbc=nbc, pbca=pbca)
    return CHD_C[rva]

BCD_C = {}
def read_bcd(rva):
    if rva not in BCD_C:
        tdn, ncb, mdisp, pdisp, vdisp, attrs, chd_rva = struct.unpack_from("<IIIIiII", d, rva)
        BCD_C[rva] = dict(bcd_rva=rva, td_rva=tdn, contained=ncb, mdisp=mdisp, pdisp=pdisp,
                          vdisp=vdisp, attrs=attrs, chd_rva=chd_rva)
    return BCD_C[rva]

H_C = {}
def hierarchy(chd_rva):
    if chd_rva not in H_C:
        h = read_chd(chd_rva)
        H_C[chd_rva] = [(read_bcd(img.u32(d, h["pbca"] + 4 * i)), h["pbca"] + 4 * i)
                        for i in range(h["nbc"])]
    return H_C[chd_rva]

def immediate_bases(chd_rva, depth_map):
    bcds = [b for b, _ in hierarchy(chd_rva)]
    if len(bcds) < 2:
        return []
    indirect = set()
    for b in bcds[1:]:
        try:
            for s, _ in hierarchy(b["chd_rva"])[1:]:
                indirect.add(s["td_rva"])
        except Exception:
            pass
    return [b for b in bcds[1:] if b["td_rva"] not in indirect]

# --- slot classes ---
PURECALL = 0x26c7c4c
RET0 = 0x53a420
def slot_kind(rva):
    if not img.in_text(rva):
        return "not-in-.text"
    fe = pi.func_at(rva)
    if fe:
        return "pdata-start" if fe[0] == rva else "pdata-mid"
    prev = d[rva - 1]
    return "leaf-pad" if prev == 0xCC else ("leaf-after-ret" if prev == 0xC3 else "leaf-nopad")

rows = []
for col_rva, col in cols.items():
    v = vts.get(None)  # placeholder
    # find the vtable for this COL
    vt = next((x for x in vts.values() if x["col_rva"] == col_rva), None)
    if vt is None:
        continue
    td = col["td_rva"]
    nm, kind, ok = name_of.get(td, (hex(td), "?", False))
    bcds = [b for b, _ in hierarchy(col["chd_rva"])] if img.in_rdata(col["chd_rva"]) else []
    h = read_chd(col["chd_rva"]) if bcds else None
    ib = immediate_bases(col["chd_rva"], None) if bcds else []
    kc = collections.Counter(slot_kind(s["rva"]) for s in vt["slots"])
    good = kc["pdata-start"] + kc["leaf-pad"] + kc["leaf-after-ret"]
    rows.append(dict(
        class_name=nm, kind=kind, demangled=ok, mangled=td_by_rva[td]["name"] if td in td_by_rva else "",
        td_rva=td, col_rva=col_rva, chd_rva=col["chd_rva"], vtable_rva=vt["vptr_pos"],
        nslots=vt["nslots"], good=good, leaf=kc["leaf-pad"] + kc["leaf-after-ret"],
        bad=vt["nslots"] - good, base_count=h["nbc"] if h else 0,
        depth=(bcds[0]["contained"] + 1) if bcds else 0,
        direct=";".join(name_of.get(b["td_rva"], (hex(b["td_rva"]),))[0] for b in ib),
        allb=";".join(name_of.get(b["td_rva"], (hex(b["td_rva"]),))[0] for b in bcds[1:]),
        col_off=col["offset"], col_cd=col["cd_offset"], chd_attr=h["attributes"] if h else 0,
        targets=[s["rva"] for s in vt["slots"]],
    ))
rows.sort(key=lambda r: (-r["nslots"], r["class_name"]))

hdr = ["class_name", "kind", "td_rva", "col_rva", "chd_rva", "vtable_rva", "nslots",
       "slots_validated_code", "slots_leaf_no_pdata", "slots_bad", "base_count",
       "hierarchy_depth", "immediate_bases", "all_bases", "col_offset", "col_cd_offset",
       "chd_attributes", "demangled_ok", "slot_sha", "mangled_name", "slot_targets"]
with open("C-classes.csv", "w", newline="") as f:
    w = csv.writer(f); w.writerow(hdr)
    for r in rows:
        w.writerow([r["class_name"], r["kind"], hex(r["td_rva"]), hex(r["col_rva"]), hex(r["chd_rva"]),
                    hex(r["vtable_rva"]), r["nslots"], r["good"], r["leaf"], r["bad"], r["base_count"],
                    r["depth"], r["direct"], r["allb"], hex(r["col_off"]), hex(r["col_cd"]),
                    hex(r["chd_attr"]), r["demangled"],
                    hashlib.sha256(",".join(map(str, r["targets"])).encode()).hexdigest()[:12],
                    r["mangled"], " ".join(hex(t) for t in r["targets"])])

# --- scope prefixes ---
def prefix_of(nm):
    return nm.split("::")[0] if "::" in nm else "(global)"
pref = collections.Counter(prefix_of(r["class_name"]) for r in rows)
pref_all = collections.Counter(prefix_of(name_of[t][0]) for t in td_by_rva)
with open("C-scope-prefixes.csv", "w", newline="") as f:
    w = csv.writer(f); w.writerow(["prefix", "classes_with_col", "vtables", "total_slots", "type_descriptors_total"])
    for p, c in pref.most_common():
        w.writerow([p, c, c, sum(r["nslots"] for r in rows if prefix_of(r["class_name"]) == p), pref_all[p]])

print("classes:", len(rows), "slots:", sum(r["nslots"] for r in rows))
print("slot kinds:", collections.Counter(slot_kind(t) for r in rows for t in r["targets"]))
print("bad slots total:", sum(r["bad"] for r in rows))
print("prefixes:", pref.most_common())
print("td total:", len(td_by_rva), "prefixes_all:", pref_all.most_common())
print("duplicate slot vectors (same vtable content):")
bysha = collections.defaultdict(list)
for r in rows:
    bysha[hashlib.sha256(",".join(map(str, r["targets"])).encode()).hexdigest()[:12]].append(r["class_name"])
for s, ns in bysha.items():
    if len(ns) > 1: print("   ", s, ns)
json.dump([{k: v for k, v in r.items() if k != "targets"} for r in rows], open("out_classes.json", "w"), indent=0)
