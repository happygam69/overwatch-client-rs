import sys, os, struct, json, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img

d = img.image()
BASE = img.BASE

def scan_range(lo, hi, label):
    """Find TypeDescriptor candidates: name at N, N-0x10 holds an 8-byte ptr, N-8..N zero."""
    hits = []
    pos = lo
    needle = b".?A"
    while True:
        i = d.find(needle, max(pos, lo + 0x10), hi)
        if i < 0 or i >= hi:
            break
        pos = i + 1
        td = i - 0x10
        if td < lo:
            continue
        if d[td + 8: td + 0x10] != b"\x00" * 8:
            continue
        vft = img.u64(d, td)
        if not (0x140000000 <= vft < 0x140000000 + len(d)):
            continue
        vrva = vft - BASE
        # name must be NUL-terminated within a sane window
        end = d.find(b"\x00", i, min(i + 1024, hi))
        if end < 0:
            continue
        name = d[i:end]
        try:
            nm = name.decode("ascii")
        except UnicodeDecodeError:
            continue
        if len(nm) < 4:
            continue
        if any(not (32 <= ord(c) < 127) for c in nm):
            continue
        hits.append({"td_rva": td, "name": nm, "typeinfo_vft": vft, "typeinfo_vft_sec": img.sec_of(vrva)})
    return hits

rd = scan_range(img.RDATA_LO, img.RDATA_HI, ".rdata")
dt = scan_range(img.DATA_LO, img.DATA_INIT_HI, ".data")
print("rdata typedesc hits:", len(rd))
print("data  typedesc hits:", len(dt))
print("typeinfo vftable ptr distribution (rdata):")
for v, c in collections.Counter(h["typeinfo_vft"] for h in rd).most_common(10):
    print("  ", hex(v), hex(v - BASE), c, img.sec_of(v - BASE))
print("typeinfo vftable ptr distribution (data):")
for v, c in collections.Counter(h["typeinfo_vft"] for h in dt).most_common(10):
    print("  ", hex(v), hex(v - BASE), c, img.sec_of(v - BASE))
print("prefix histogram rdata:", collections.Counter(h["name"][:3] for h in rd).most_common())
json.dump({"rdata": rd, "data": dt}, open("out_typedesc.json", "w"), indent=0)
print("sample names:", [h["name"] for h in rd[:15]])
