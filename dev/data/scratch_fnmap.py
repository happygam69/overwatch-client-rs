"""Scratch: map a module's public functions to the client address each documents."""
import glob
import re
import sys
from pathlib import Path

ADDR = re.compile(r"0x14[0-9a-fA-F]{7}")
FNDOC = re.compile(r"^\s*(?:pub )?fn (\w+)")


def module_map(path: Path) -> dict[str, list[int]]:
    """public fn name -> the client addresses in its doc comment."""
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


for path in sorted(glob.glob("crates/*/src/*.rs")):
    p = Path(path)
    if p.name in ("lib.rs", "main.rs"):
        continue
    mm = module_map(p)
    interesting = {k: v for k, v in mm.items() if v}
    if not interesting:
        continue
    print(f"== {path}")
    for k, v in interesting.items():
        print(f"   {k:38} {[hex(a) for a in v]}")
