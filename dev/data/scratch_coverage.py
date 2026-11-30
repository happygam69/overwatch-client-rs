"""Scratch: client function entries the crates port, tier B, not yet cited."""
import collections
import glob
import re
import sqlite3
from pathlib import Path

ADDR = re.compile(r"0x14[0-9a-fA-F]{7}")
BASE = 0x140000000
SYSTEM_TIERS = {
    "A": ("mover", "camera", "collision", "weapon", "ability", "hero", "input",
          "physics", "statescript", "domino"),
    "B": ("asset", "casc", "stu", "bank", "map", "effect", "sound", "texture",
          "anim", "registry", "locale", "model", "material", "chunk"),
    "C": ("frame", "world", "entity", "render", "net", "engine"),
}


def tier(sys_):
    if not sys_:
        return "unclassified"
    tags = {t.strip() for t in sys_.split(",") if t.strip()}
    for t in ("A", "B", "C"):
        if tags & set(SYSTEM_TIERS[t]):
            return t
    return "unclassified"


con = sqlite3.connect("file:dev/data/corpus/corpus.db?mode=ro", uri=True)
triage = {r[0]: (r[1], r[2]) for r in con.execute("select begin,systems,size from triage")}
entries = {r[0] for r in con.execute("select begin from fn")}

covers = collections.defaultdict(set)
for p in glob.glob("crates/*/tests/*_real.rs"):
    key = p.replace("\\", "/")
    for line in Path(p).read_text(encoding="utf-8", errors="ignore").splitlines()[:40]:
        if line.lstrip().startswith("//") and "proof-covers:" in line:
            for m in ADDR.finditer(line):
                covers[key].add(int(m.group(0), 16))
cited = set().union(*covers.values()) if covers else set()

# verified units
V2B = 0x7FF7C4D20000
unit_addrs = set()
for p in glob.glob("dev/verify_harness/units/*.json"):
    import json
    d = json.loads(Path(p).read_text(encoding="utf-8"))
    v = (d.get("address") or {}).get("v2b")
    if v:
        unit_addrs.add(int(str(v), 16) - V2B + BASE)

src = collections.defaultdict(set)
for p in glob.glob("crates/*/src/**/*.rs", recursive=True):
    crate = p.replace("\\", "/").split("/")[1]
    for m in ADDR.finditer(Path(p).read_text(encoding="utf-8", errors="ignore")):
        src[crate].add(int(m.group(0), 16))

for crate in sorted(src):
    if crate not in ("ow-casc", "ow-tank", "ow-stu"):
        continue
    rows = []
    for a in sorted(src[crate]):
        if a in cited or a in unit_addrs:
            continue
        rva = a - BASE
        if rva not in entries:
            continue  # interior or data
        s = triage.get(rva)
        t = tier(s[0]) if s else "untagged"
        if t not in ("B", "untagged"):
            continue
        rows.append((a, t, s[0] if s else "", s[1] if s else 0))
    print(f"== {crate}: {len(rows)} tier-B function entries named in src, uncited")
    for a, t, sys_, sz in rows:
        print(f"   {a:#x}  {t:10} size {sz:5}  tags {sys_}")
