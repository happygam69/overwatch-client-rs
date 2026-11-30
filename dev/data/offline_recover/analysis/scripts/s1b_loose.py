import sys, os, struct, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img
d = img.image(); BASE = img.BASE
for n, lo, sz in img._SEC:
    hi = min(lo + sz, len(d))
    c1 = d.count(b".?A", lo, hi)
    c2 = d.count(b".?AV", lo, hi)
    print(f"{n:9s} {hex(lo):>10s}-{hex(hi):>10s} .?A={c1:6d} .?AV={c2:6d}")
