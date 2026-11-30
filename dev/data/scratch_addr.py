"""Scratch: classify an address the way `dev/crate_coverage.py` does.

entry    - the image's `.pdata` register has a function at that address
interior - inside a registered function's extent
code     - a `.text` address with no `.pdata` extent and no owner
data     - outside `.text`
"""
import bisect
import pathlib
import sqlite3
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import pe_layout  # noqa: E402

BASE = 0x140000000
IMAGE = pathlib.Path("dev/data/offline_recover/module_offline.bin")
img = IMAGE.read_bytes()
secs = pe_layout.sections(img)
con = sqlite3.connect("file:dev/data/corpus/corpus.db?mode=ro", uri=True)
register = {r[0]: r[1] for r in con.execute("select begin,end from fn")}
begins = sorted(register)
triage = {r[0]: (r[1], r[2]) for r in con.execute(
    "select begin,systems,size from triage") if isinstance(r[1], str)}

SYSTEM_TIERS = {
    "A": ("mover", "camera", "collision", "weapon", "ability", "hero", "input",
          "physics", "statescript", "domino"),
    "B": ("asset", "casc", "stu", "bank", "map", "effect", "sound", "texture",
          "anim", "registry", "locale", "model", "material", "chunk"),
    "C": ("frame", "world", "entity", "render", "net", "engine"),
}


def tier(sys_):
    if not sys_:
        return "untagged"
    tags = {t.strip() for t in sys_.split(",") if t.strip()}
    for t in ("A", "B", "C"):
        if tags & set(SYSTEM_TIERS[t]):
            return t
    return "unclassified"


def section_of(rva):
    for s in secs:
        if s["va"] <= rva < s["virt_end"]:
            return s
    return None


def owner_of(rva):
    i = bisect.bisect_right(begins, rva) - 1
    if i >= 0 and rva < register[begins[i]]:
        return begins[i]
    return None


def classify(va):
    rva = va - BASE
    if rva in register:
        return "entry"
    if owner_of(rva) is not None:
        return "interior"
    sec = section_of(rva)
    if sec is None:
        return "unmapped"
    if sec["name"] == ".text":
        return "code"
    return "data"


for a in sys.argv[1:]:
    va = int(a, 16)
    rva = va - BASE
    t = triage.get(rva)
    print(f"{va:#x}  {classify(va):9} "
          f"tier={(tier(t[0]) if t else 'untagged'):>10} "
          f"size={(t[1] if t else 0):5}  {(t[0] if t else '')}")
