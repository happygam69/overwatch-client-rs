"""Slot dumps for the ten largest / most interesting vtables."""
import sys, os, struct, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img
d = img.image(); pi = img.PdataIndex()
rows = {r["class_name"]: r for r in json.load(open("out_classes.json"))}
vts = {v["vptr_pos"]: v for v in json.load(open("out_vtables.json"))}
PURECALL, RET0 = 0x26c7c4c, 0x53a420
LABEL = {PURECALL: "_purecall (pure-virtual reporter)",
         RET0: "ret 0 (empty stub)",
         0x53a070: "mov al,1; ret",
         0x548d00: "xor eax,eax; ret",
         0x548f80: "ret-ish stub"}

def describe(t):
    fe = pi.func_at(t)
    if fe:
        return f"`{t:#x}` | .pdata `{fe[0]:#x}`+{fe[1]-fe[0]}"
    return f"`{t:#x}` | leaf, no .pdata"

def dump(name, full=True):
    r = rows[name]
    v = vts[r["vtable_rva"]]
    lines = [f"### {name}  —  {r['nslots']} slots",
             "",
             f"vtable `{r['vtable_rva']:#x}` (COL ptr at `{r['vtable_rva']:#x}`, COL `{r['col_rva']:#x}`, "
             f"TypeDescriptor `{r['td_rva']:#x}`, CHD `{r['col_rva']:#x}`+0x28)",
             f"bases ({r['base_count']}): {r['allb'] or '(none)'}",
             "",
             "| slot | target | .pdata | note |", "|---:|---|---|---|"]
    prev = None
    seq = v["slots"] if full else v["slots"][:20]
    for s in seq:
        t = s["rva"]
        note = LABEL.get(t, "")
        if t == prev: note = (note + " same as previous") if note else "same as previous"
        lines.append(f"| {s['slot']} | {describe(t)} | | {note} |")
        prev = t
    if not full:
        lines.append(f"| … | ({r['nslots']-len(seq)} more) | | |")
    return "\n".join(lines)

picks_full = ["Enlighten::BaseUpdateManager", "Enlighten::CpuUpdateManager",
              "Enlighten::MultithreadCpuWorker"]
picks_short = ["Enlighten::MultithreadCpuWorkerCommon", "Enlighten::CpuWorker",
               "Enlighten::BaseWorker", "Enlighten::IUpdateManagerWorker",
               "Enlighten::MeshSimpOutput", "Enlighten::CpuSystem",
               "Geo::GeoMemoryStream", "AK::IAkPlugin", "DolbyWwiseFX"]
out = []
for n in picks_full:
    out.append(dump(n, True))
for n in picks_short:
    out.append(dump(n, False))
open("out_dumps.md", "w").write("\n\n".join(out))
print("\n\n".join(out[:2]))
print("\n... wrote out_dumps.md", len("\n\n".join(out)), "bytes;", len(picks_full)+len(picks_short), "dumps")
