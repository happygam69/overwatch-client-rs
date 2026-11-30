"""Scratch: for each `*_real.rs`, the client address each called function documents.

A *candidate* list: every entry still needs a human check that the test really
exercises the function over the install's data.
"""
import glob
import re
from pathlib import Path

ADDR = re.compile(r"0x14[0-9a-fA-F]{7}")
FNDOC = re.compile(r"^\s*(?:pub )?fn (\w+)")
CALL = re.compile(r"\b(\w+)::(\w+)\s*\(")


def module_map(path: Path) -> dict[str, list[int]]:
    lines = path.read_text(encoding="utf-8", errors="ignore").splitlines()
    out: dict[str, list[int]] = {}
    doc: list[str] = []
    for line in lines:
        s = line.strip()
        if s.startswith("///") or s.startswith("//!"):
            doc.append(s)
            continue
        m = FNDOC.match(line)
        if m:
            name = m.group(1)
            addrs = sorted({int(a.group(0), 16) for a in ADDR.finditer(" ".join(doc))})
            out.setdefault(name, addrs)
        doc = []
    return out


for test in sorted(glob.glob("crates/*/tests/*_real.rs")):
    p = Path(test)
    crate_dir = p.parts[1]
    crate = crate_dir.replace("-", "_")
    text = p.read_text(encoding="utf-8", errors="ignore")
    # only the code, not the doc comments
    code = "\n".join(l for l in text.splitlines() if not l.strip().startswith("//"))
    called = set()
    for mod, fn in CALL.findall(code):
        called.add((mod, fn))
    for mod, ty, fn in re.findall(r"\b(\w+)::(\w+)::(\w+)\s*\(", code):
        called.add((mod, f"{ty}::{fn}"))
    # `use crate::m::{T}` then `T::f(...)`
    imports: dict[str, str] = {}
    for mod, ty in re.findall(r"use\s+(?:crate|ow_\w+)::(\w+)::\{([^}]*)\}", code):
        for item in ty.split(","):
            item = item.strip().split(" as ")[0].strip()
            if item and item != "self":
                imports[item] = mod
                for fn in re.findall(rf"\b{item}::(\w+)\s*\(", code):
                    called.add((mod, f"{item}::{fn}"))
                for fn in re.findall(rf"\b{item}::(\w+)\b", code):
                    called.add((mod, f"{item}::{fn}"))
    for mod, ty in re.findall(r"use\s+(?:crate|ow_\w+)::(\w+)::(\w+)\s*;", code):
        imports[ty] = mod
    for name, mod in imports.items():
        for fn in re.findall(rf"(?<![\w:]){name}\s*\(", code):
            called.add((mod, fn))
        for fn in re.findall(rf"(?<![\w:]){name}::(\w+)\s*\(", code):
            called.add((mod, fn))
    rows = []
    for mod, fn in sorted(called):
        mp = Path("crates") / crate_dir / "src" / f"{mod}.rs"
        if not mp.exists():
            continue
        mm = module_map(mp)
        key = fn.split("::")[-1]
        addrs = mm.get(key) or []
        if addrs:
            rows.append((f"{mod}::{fn}", [hex(a) for a in addrs]))
    if not rows:
        continue
    hdr = [l.strip() for l in text.splitlines()[:40]
           if l.lstrip().startswith("//") and "proof-covers:" in l]
    covered = {int(a, 16) for l in hdr for a in ADDR.findall(l)}
    print(f"== {test}")
    print(f"   header: {[hex(a) for a in sorted(covered)]}")
    for name, addrs in rows:
        mark = "" if any(int(a, 16) not in covered for a in addrs) else "  (already)"
        print(f"   {name:40} {addrs}{mark}")
