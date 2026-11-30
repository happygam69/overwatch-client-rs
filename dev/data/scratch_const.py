"""Scratch: read constants out of the offline image by virtual address."""
import pathlib
import struct
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import pe_layout  # noqa: E402

BASE = 0x140000000
img = pathlib.Path("dev/data/offline_recover/module_offline.bin").read_bytes()
secs = pe_layout.sections(img)


def read_va(va, n):
    rva = va - BASE
    for s in secs:
        if s["va"] <= rva < s["virt_end"]:
            off = s["raw"] + (rva - s["va"])
            if rva >= s["raw_end"]:
                return b"\0" * n, s["name"] + "(bss)"
            return img[off:off + n], s["name"]
    raise KeyError(hex(va))


for a in sys.argv[1:]:
    va = int(a, 16)
    n = 16
    data, sec = read_va(va, n)
    f = struct.unpack("<4f", data)
    d = struct.unpack("<2Q", data)
    print(f"{va:#x} [{sec}] bytes {data.hex()}")
    print(f"        f32 {f}")
    print(f"        u64 {d[0]:#x} {d[1]:#x}")
