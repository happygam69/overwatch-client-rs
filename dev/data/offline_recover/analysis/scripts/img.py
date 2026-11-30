"""Shared PE helpers for module_offline.bin (RVA-flat: file offset == RVA)."""
import struct, bisect, json, os

BASE = 0x140000000
_SEC = [
    ("Headers",  0x0000000, 0x00001000),
    (".text",    0x0001000, 0x02f2b3d3),
    (".rdata",   0x2f2d000, 0x00918f58),
    (".data",    0x3846000, 0x00cc43bc),
    (".pdata",   0x450b000, 0x0024d968),
    ("_RDATA",   0x4759000, 0x000202e0),
    (".rodata",  0x477a000, 0x00001260),
    (".rsrc",    0x477c000, 0x0000d0b0),
    (".reloc",   0x478a000, 0x000ad18c),
]
SEC = {n: (r, r + s) for n, r, s in _SEC}
TEXT_LO, TEXT_HI = SEC[".text"]
RDATA_LO, RDATA_HI = SEC[".rdata"]
DATA_LO, DATA_HI = SEC[".data"]
DATA_INIT_HI = 0x3b79600          # rest is BSS (zero in file)
PDATA_LO, PDATA_HI = SEC[".pdata"]

_image = None
def image(path=None):
    global _image
    if _image is None:
        p = path or os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
                                 "..", "module_offline.bin")
        with open(p, "rb") as f:
            _image = f.read()
    return _image

def u8(d, r):  return d[r]
def u32(d, r): return struct.unpack_from("<I", d, r)[0]
def i32(d, r): return struct.unpack_from("<i", d, r)[0]
def u64(d, r): return struct.unpack_from("<Q", d, r)[0]

def sec_of(rva):
    for n, r, s in _SEC:
        if r <= rva < r + s:
            return n
    return None

# ---------------- .pdata ----------------
_pdata = None
def pdata(path=None):
    """List of (begin, end, unwind_rva) sorted by begin, from the .pdata exception directory."""
    global _pdata
    if _pdata is not None:
        return _pdata
    d = image(path)
    out = []
    r = PDATA_LO
    while r + 12 <= PDATA_HI:
        b, e, u = struct.unpack_from("<III", d, r)
        if b == 0 and e == 0:
            break
        if e <= b or b < TEXT_LO or e > TEXT_HI + 0x1000:
            # keep scanning; malformed entry
            r += 12
            continue
        out.append((b, e, u))
        r += 12
    out.sort()
    _pdata = out
    return out

class PdataIndex:
    def __init__(self, path=None):
        self.ents = pdata(path)
        self.starts = [e[0] for e in self.ents]
    def func_at(self, rva):
        """Return (start, end) of the .pdata function containing rva, or None."""
        i = bisect.bisect_right(self.starts, rva) - 1
        if i < 0:
            return None
        b, e, _ = self.ents[i]
        if b <= rva < e:
            return (b, e)
        return None
    def is_start(self, rva):
        i = bisect.bisect_left(self.starts, rva)
        return i < len(self.starts) and self.starts[i] == rva

def in_text(v):
    return TEXT_LO <= v < TEXT_HI
def in_rdata(v):
    return RDATA_LO <= v < RDATA_HI
def in_data_init(v):
    return DATA_LO <= v < DATA_INIT_HI
