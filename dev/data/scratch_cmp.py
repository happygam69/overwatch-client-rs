"""Scratch: compare the bytes at an RVA in the offline image and the install."""
import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import pe_layout  # noqa: E402

BASE = 0x140000000


def read_at(image, secs, va, n):
    rva = va - BASE
    for s in secs:
        if s["va"] <= rva < s["virt_end"]:
            off = s["raw"] + (rva - s["va"])
            return image[off:off + n], s
    return None, None


for path in (pathlib.Path("dev/data/offline_recover/module_offline.bin"),
             pathlib.Path(r"E:\Overwatch\_retail_\Overwatch.exe")):
    if not path.exists():
        print(f"{path}: missing")
        continue
    img = path.read_bytes()
    secs = pe_layout.sections(img)
    for va in (0x143B0CDA8, 0x143B0CF88):
        data, s = read_at(img, secs, va, 0x30)
        if data is None:
            print(f"{path.name}: {va:#x} unmapped")
            continue
        print(f"{path.name}: {va:#x} in {s['name']} raw_end {s['raw_end']:#x} -> {data.hex()}")
