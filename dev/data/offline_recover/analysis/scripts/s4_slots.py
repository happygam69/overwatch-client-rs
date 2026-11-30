import sys, os, struct, json, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img
d = img.image(); BASE = img.BASE
cols = {c["col_rva"]: c for c in json.load(open("out_cols.json"))}
raw = json.load(open("out_vptr_raw.json"))
pi = img.PdataIndex()

rows = []
for h in raw:
    p = h["vptr_pos"]; col = h["col_rva"]
    slots = []
    r = p + 8
    while r + 8 <= img.RDATA_HI:
        v = img.u64(d, r)
        rva = v - BASE
        if not img.in_text(rva):
            break
        fe = pi.func_at(rva)
        slots.append(dict(slot=len(slots), rva=rva, fn=fe, starts=pi.is_start(rva)))
        r += 8
    # how far does the non-.text tail look like data before the next plausible vtable?
    next_stop = r
    rows.append(dict(vptr_pos=p, col_rva=col, td_rva=cols[col]["td_rva"],
                     nslots=len(slots), end_rva=next_stop, slots=slots))
rows.sort(key=lambda x: -x["nslots"])
print("vtables:", len(rows))
print("slot histogram:", sorted(collections.Counter(r["nslots"] for r in rows).items()))
tot = sum(r["nslots"] for r in rows)
print("total virtual slots:", tot)
bad = [(r["vptr_pos"], s["slot"], s["rva"]) for r in rows for s in r["slots"] if s["fn"] is None]
print("slots not inside any .pdata function:", len(bad), bad[:10])
notstart = [(r["vptr_pos"], s["slot"], hex(s["rva"])) for r in rows for s in r["slots"] if not s["starts"]]
print("slots that are mid-function (thunks/COMDAT aliases):", len(notstart))
for x in notstart[:40]: print("   ", x)
json.dump(rows, open("out_vtables.json", "w"), indent=0)
print()
print("top 20 by slots:")
for r in rows[:20]:
    print(hex(r["vptr_pos"]), "col", hex(r["col_rva"]), "td", hex(r["td_rva"]), "slots", r["nslots"])
