"""Slot dumps for selected vtables (clean 3-column markdown)."""
import sys, os, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img
pi = img.PdataIndex()
rows = {r["class_name"]: r for r in json.load(open("out_classes.json"))}
vts = {v["vptr_pos"]: v for v in json.load(open("out_vtables.json"))}
PURECALL, RET0 = 0x26c7c4c, 0x53a420
LABEL = {PURECALL: "_purecall — pure-virtual reporter",
         RET0: "`ret 0` — empty stub",
         0x53a070: "`mov al,1; ret`",
         0x548d00: "`xor eax,eax; ret`",
         0x548f80: "`xor al,al; ret`"}

def line(t):
    fe = pi.func_at(t)
    if fe:
        return f"`{t:#x}` | .pdata `{fe[0]:#x}` .. `{fe[1]:#x}` ({fe[1]-fe[0]} B)"
    return f"`{t:#x}` | leaf, **no .pdata entry**"

def dump(name, limit=None):
    r = rows[name]
    v = vts[r["vtable_rva"]]
    uniq = len(set(s["rva"] for s in v["slots"]))
    npure = sum(1 for s in v["slots"] if s["rva"] == PURECALL)
    nret = sum(1 for s in v["slots"] if s["rva"] == RET0)
    out = [f"### {name}",
           "",
           f"- vtable RVA `{r['vtable_rva']:#x}`, COL `{r['col_rva']:#x}`, CHD `{r['chd_rva']:#x}`, "
           f"TypeDescriptor `{r['td_rva']:#x}`",
           f"- slots **{r['nslots']}**, distinct targets **{uniq}**, `_purecall` **{npure}**, `ret 0` **{nret}**",
           f"- inheritance depth **{r['depth']}**, bases in BCA order ({r['base_count']}): {r['allb'] or '—'}",
           "",
           "| slot | target | .pdata extent | note |", "|---:|---|---|---|"]
    seq = v["slots"] if limit is None else v["slots"][:limit]
    prev = None
    for s in seq:
        t = s["rva"]
        note = LABEL.get(t, "")
        if t == prev:
            note = ("same as previous; " + note) if note else "same as previous"
        out.append(f"| {s['slot']} | {line(t)} | {note} |")
        prev = t
    if limit is not None and len(seq) < r["nslots"]:
        out.append(f"| … | *{r['nslots']-len(seq)} further slots, see C-classes.csv* | |")
    return "\n".join(out)

full = ["Enlighten::BaseUpdateManager", "Enlighten::CpuUpdateManager",
        "Enlighten::MultithreadCpuWorker"]
part = [("Enlighten::MultithreadCpuWorkerCommon", 20), ("Enlighten::CpuWorker", 24),
        ("Enlighten::BaseWorker", 24), ("Enlighten::IUpdateManagerWorker", 24),
        ("Enlighten::MeshSimpOutput", 27), ("Enlighten::CpuSystem", 25),
        ("Geo::GeoMemoryStream", None), ("AK::IAkPlugin", None),
        ("DolbyWwiseFX", None)]
blocks = [dump(n) for n in full] + [dump(n, k) for n, k in part]
open("out_dumps.md", "w", encoding="utf-8").write("\n\n".join(blocks))
print("wrote out_dumps.md", sum(len(b) for b in blocks), "bytes,", len(blocks), "dumps")
