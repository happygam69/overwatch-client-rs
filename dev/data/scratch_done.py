"""Scratch: the queue's done set, and what a candidate address would add."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import queue as q  # noqa: E402

funcs, roots, _ = q.load_index()
units, proofs = q.load_units(), q.load_proofs()
uni = q.universe(funcs, units, proofs)
done: dict[str, set] = {t: set() for t in ("A", "B", "C", "unclassified")}
for u in units.values():
    if u["status"] == "verified":
        tier = uni[u["fn"]]["tier"]
        if tier != "unclassified":
            done[tier].add(u["fn"])
for pr in proofs.values():
    if pr["status"] != "passed":
        continue
    for rva in pr["covers"]:
        if rva in uni and uni[rva]["tier"] == "B":
            done["B"].add(rva)

alldone = done["A"] | done["B"] | done["C"]
BASE = 0x140000000
for a in sys.argv[1:]:
    rva = int(a, 16) - BASE
    tier = uni.get(rva, {}).get("tier", "?")
    mark = "DONE" if rva in alldone else "new "
    print(f"{a}  tier {tier:12} {mark}")
print(f"done A={len(done['A'])} B={len(done['B'])} C={len(done['C'])} "
      f"total={len(alldone)}")
