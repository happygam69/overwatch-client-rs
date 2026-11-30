"""Scratch: which client addresses does a proof's crate module name?

For each `*_real.rs`, find the crate modules it uses, then collect the client
addresses those modules' own doc comments name. This is a *candidate* list:
every entry still needs a human check that the test really exercises it.
"""
import collections
import glob
import re
from pathlib import Path

ADDR = re.compile(r"0x14[0-9a-fA-F]{7}")
ROOT = Path(".")


def module_addresses(dirname: str, module: str) -> set[int]:
    path = ROOT / "crates" / dirname / "src" / f"{module}.rs"
    if not path.exists():
        return set()
    text = path.read_text(encoding="utf-8", errors="ignore")
    return {int(m.group(0), 16) for m in ADDR.finditer(text)}


for test in sorted(glob.glob("crates/*/tests/*_real.rs")):
    p = Path(test)
    crate = p.parts[1].replace("-", "_")
    text = p.read_text(encoding="utf-8", errors="ignore")
    mods = set(re.findall(rf"{crate}::(\w+)::", text))
    mods |= set(re.findall(rf"use {crate}::(\w+)", text))
    mods |= set(re.findall(rf"{crate}::(\w+)\b", text))
    addrs: set[int] = set()
    for m in sorted(mods):
        addrs |= module_addresses(p.parts[1], m)
    hdr = [line.strip() for line in text.splitlines()[:40]
           if line.lstrip().startswith("//") and "proof-covers:" in line]
    print(f"== {test}   modules: {sorted(mods)}")
    print(f"   header: {hdr}")
    print(f"   module addresses: {[hex(a) for a in sorted(addrs)]}")
