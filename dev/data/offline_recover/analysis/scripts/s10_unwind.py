"""Survey UNWIND_INFO in .pdata: handler flags + handler RVAs (identifies __CxxFrameHandler*)."""
import sys, os, struct, collections, json
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img
d = img.image(); pi = img.PdataIndex()
flags_c = collections.Counter(); handlers = collections.Counter()
vers = collections.Counter()
n = 0
for b, e, u in pi.ents:
    if not (img.RDATA_LO <= u < img.RDATA_HI):
        continue
    n += 1
    v = d[u]
    version = v & 7
    flags = v >> 3
    vers[version] += 1
    flags_c[flags] += 1
    if flags & 3:
        cnt = d[u + 2]
        hp = u + 4 + 2 * cnt
        if hp % 4:
            hp += 2
        h = img.u32(d, hp)
        handlers[h] += 1
print("unwind infos in .rdata:", n, "of", len(pi.ents), "pdata entries")
print("version:", dict(vers))
print("flags (0=none, 1=EHANDLER, 2=UNHANDLER, 3=both):", dict(flags_c))
print("distinct handler RVAs:", len(handlers))
for h, c in handlers.most_common(20):
    fe = pi.func_at(h)
    print(f"  handler {h:#x} count={c} pdata-fn={fe}")
json.dump({hex(k): v for k, v in handlers.items()}, open("out_unwind_handlers.json", "w"), indent=0)
# alternative C++ EH magics
for magic in (b"\x21\x05\x93\x01", b"\x22\x05\x93\x01", b"\x20\x05\x93\x01"):
    tot = 0
    for name, lo, sz in img._SEC:
        hi = min(lo + sz, len(d))
        if name == ".data": hi = img.DATA_INIT_HI
        c = d.count(magic, lo, hi)
        tot += c
    print("magic", magic.hex(), "count", tot)
