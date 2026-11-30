"""Scratch: dump the runtime table at 0x143b0cda8 from the offline image."""
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import pe_layout  # noqa: E402

BASE = 0x140000000
IMG = pathlib.Path("dev/data/offline_recover/module_offline.bin")
img = IMG.read_bytes()
secs = pe_layout.sections(img)


def read_va(va, n):
    rva = va - BASE
    for s in secs:
        if s["va"] <= rva < s["virt_end"]:
            off = s["raw"] + (rva - s["va"])
            if rva >= s["raw_end"]:
                return b"\0" * n
            return img[off:off + n]
    raise KeyError(hex(va))


def cstr(va):
    b = read_va(va, 64)
    i = b.find(b"\0")
    return b[:i if i >= 0 else 64]


TABLE, END = 0x143B0CDA8, 0x143B0CF88
raw = read_va(TABLE, END - TABLE)
for i in range(len(raw) // 0x30):
    e = raw[i * 0x30:(i + 1) * 0x30]
    ptr = int.from_bytes(e[0:8], "little")
    length = int.from_bytes(e[8:16], "little")
    print(f"[{i:2}] {TABLE + i*0x30:#x}  ptr {ptr:#018x}  len {length:3}  raw {e.hex()}")
    if BASE <= ptr < BASE + 0x4000000:
        try:
            print(f"       str {cstr(ptr)!r}")
        except KeyError:
            print("       str unmapped")
