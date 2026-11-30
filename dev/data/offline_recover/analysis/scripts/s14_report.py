# -*- coding: utf-8 -*-
"""Assemble C-rtti-vtables.md from the measured JSON artefacts."""
import sys, os, json, collections, hashlib
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import img
d = img.image(); pi = img.PdataIndex()
rows = json.load(open("out_classes.json"))
vts = {v["vptr_pos"]: v for v in json.load(open("out_vtables.json"))}
tds = json.load(open("out_typedesc.json"))["data"]
byclass = {r["class_name"]: r for r in rows}
bytd = {r["td_rva"]: r for r in rows}
grp = json.load(open("out_rtti_layout.json"))
from demangle import demangle, DemangleError
alldem = {}
for _h in tds:
    try:
        alldem[_h["td_rva"]] = demangle(_h["name"])
    except DemangleError:
        alldem[_h["td_rva"]] = (_h["name"], "?")
out = []
w = out.append

w("# C - MSVC RTTI, vtables and C++ class structure of `module_offline.bin`\n")
w("Image: `dev/data/offline_recover/module_offline.bin` - PE32+ x86-64, image base "
  "`0x140000000`, 75,726,848 bytes, RVA-flat (file offset == RVA). Every RVA below is "
  "an offset in that file and every absolute address is `0x140000000 + RVA`.\n")
w("Every number was produced by the scripts in `analysis/scripts/` (`s1_*` ... `s14_*`); "
  "the raw intermediates are the `out_*.json` files next to this report. Nothing is "
  "copied from another document.\n")

w("## 0. Verdict in one page\n")
w("* **79 TypeDescriptors** exist in the whole image - and **none of them is a game "
  "class**. They belong to five namespaces only: `Enlighten` (48), `Geo` (10), "
  "global/unnamespaced third-party (12), `AK` (Wwise, 5), `std` (4).")
w("* **67 Complete Object Locators**, all with `signature == 1`, all with "
  "`pSelf == own RVA`, all in one contiguous 0x26d4-byte block at "
  "`.rdata 0x3619628..0x361bcfc`.")
w("* **67 vtables**, exactly one per COL, all in `.rdata 0x34a2210..0x35e3880`, "
  "**774 virtual slots**. Every slot target validates as code: 560 are `.pdata` "
  "function starts, 214 are leaf functions with no `.pdata` entry.")
w("* **RTTI is switched off for the game code (`/GR-`).** The evidence is not the low "
  "COL count alone - it is that the image contains **zero `.?A` mangled names outside "
  "those 79**: `.text`, `.rdata`, `.pdata`, `_RDATA`, `.rodata`, `.rsrc` and `.reloc` "
  "hold not one occurrence of the RTTI name prefix. A class with RTTI always carries "
  "its mangled name in the image, so the game's classes have none.")
w("* Consequence: **the game's class structure cannot be enumerated from RTTI.** What "
  "this report enumerates is the third-party C++ surface (Geomerics Enlighten, "
  "Geomerics `Geo`, Audiokinetic Wwise, Dolby Atmos Wwise plugin). `C-classes.csv` is "
  "that surface, complete: 67 classes, 100 %.")
w("* RTTI-free vtables are still visible as runs of `.text` pointers in `.rdata`: "
  "**296,847 code-pointer qwords in 2,551 runs**; the 774 RTTI-described slots are "
  "0.26 % of them. The largest two runs (40,030 and 39,016 slots) are far too big for "
  "one class, so each is a *chain* of vtables and/or plain function-pointer tables. "
  "Without cross-references the split points cannot be recovered (see section 10).")
w("* C++ exception handling is present but rare: **89 uncompressed `FuncInfo` "
  "records** (2 x magic `0x19930520`, 87 x `0x19930522`) plus a compressed "
  "(`__CxxFrameHandler4`) family used by ~960 functions. 8 distinct unwind handlers; "
  "8,789 of 201,246 functions carry an EHANDLER/UHANDLER flag, and the dominant "
  "handler is the stack-cookie checker.")
w("* `.data`'s initialised part is 820 pages / 419,520 qwords; 9.6 % of those qwords "
  "are in-image pointers and **zero** point at a COL, a vtable start or a "
  "TypeDescriptor. The BSS tail `0x3b79600..0x450a3bc` (10,030,524 bytes) is entirely "
  "zero.")
w("* Zero names failed to demangle (79/79 decoded; the numeric-alphabet assumption is "
  "cross-validated in section 2.4).\n")

w("## 1. Method (so every count can be re-derived)\n")
w("| step | script | rule that decides a hit |")
w("|---|---|---|")
w("| `.pdata` index | `img.py` | 12-byte `RUNTIME_FUNCTION` walk over `0x450b000..0x474c968`, stop at `(0,0,0)`; **201,246** entries, monotonic, non-overlapping |")
w("| TypeDescriptor scan | `s1_typedesc.py` | bytes `.?A` at `N`; `u64(N-0x10)` is an in-image pointer; `N-0x08..N` all zero; name printable and NUL-terminated |")
w("| COL scan | `s2_cols.py` | 4-byte-aligned `u32 == 1` **and** `u32(r+0x14) == r` (signature 1 + `pSelf == own RVA`) |")
w("| vtable search | `s3_vtables.py` | every 8-byte-aligned qword in `.rdata` / `.data`-init whose value is `0x140000000 + COL_RVA`; that position **is** the vtable start (it is `vtable[-1]`) |")
w("| slot run | `s4_slots.py` | consecutive qwords from `vtable+8` that are `.text` addresses; the first non-`.text` qword ends the vtable |")
w("| slot validation | `s8_final.py` | target inside `.text` **and** (`= .pdata start`, or inside `.pdata` [0 seen], or *leaf*: not in `.pdata` but preceded by `0xCC` padding or a `0xC3` `ret`) |")
w("| hierarchy | `s6`, `s8` | CHD = `COL.pClassDescriptor` (65 of 67 sit at `COL+0x28`); BCA = `u32[CHD+0x0C]`; BCD = 28 bytes |")
w("| demangling | `demangle.py` | recursive descent; **the parse must consume the whole mangled string**, otherwise the mangled form is kept |")
w("| FuncInfo | `s5_funcinfo.py`, section 8.2 | dword `0x19930520` / `0x19930521` / `0x19930522` |")
w("| unwind handlers | `s10_unwind.py` | `UNWIND_INFO` flag bits 0/1, handler RVA after the unwind codes |")
w("| `.data` survey | `s9_data.py` | per 4 KiB page: nonzero qwords, qwords inside `0x140000000..0x148380000`, and their target section |")
w("\nLabels: **observed** = read from bytes by the rule above; **inferred** = a "
  "conclusion drawn from a pattern.\n")

w("## 2. TypeDescriptors\n")
w("### 2.1 Where they are\n")
w("All 79 live in `.data`, not in `.rdata`:\n")
w("| region | RVAs | count |")
w("|---|---|---|")
w("| isolated | `0x3ad8510` | 1 (`CSingletonCriticalSection`) |")
w("| contiguous group | `0x3b78280 .. 0x3b79450` | 78 |")
w("\nThe group ends 0x180 bytes before the `.data` initialised/BSS boundary at "
  "`0x3b79600`: the whole third-party RTTI group is the last thing the linker put into "
  "`.data`. **Observed.** MSVC normally emits `??_R0` TypeDescriptors into `.rdata`; "
  "here they are in `.data`. Explaining why needs the link map, which this image does "
  "not carry - **open** (section 12).\n")
w("All 79 share **one** `type_info` vftable pointer, `0x1434a31a8` "
  "(`.rdata 0x34a31a8`) - the image's `??_7type_info@@6B@`. **Observed.**\n")
w("### 2.2 The 79 names, demangled\n")
w("`C-classes.csv` carries all of them with RVAs; this is the demangled view with the "
  "RTTI plumbing each one got. `-` in the COL/vtable columns means the type carries a "
  "TypeDescriptor but no vtable of its own (pure interface, mixin, or a type reached "
  "only through `typeid` / `dynamic_cast`).\n")
w("| # | demangled | kind | TypeDescriptor | COL | vtable | slots |")
w("|---:|---|---|---|---|---|---:|")
for i, h in enumerate(tds, 1):
    r = bytd.get(h["td_rva"])
    nm, kind = (r["class_name"], r["kind"]) if r else alldem[h["td_rva"]]
    col = ("`%#x`" % r["col_rva"]) if r else "-"
    vt = ("`%#x`" % r["vtable_rva"]) if r else "-"
    sl = r["nslots"] if r else "-"
    w("| %d | `%s` | %s | `%#x` | %s | %s | %s |" % (i, nm, kind, h["td_rva"], col, vt, sl))
w("\n### 2.3 The 12 TypeDescriptors without a COL\n")
w("This is why the vtable count (67) is below the TypeDescriptor count (79):\n")
used = set(r["td_rva"] for r in rows)
for h in tds:
    if h["td_rva"] not in used:
        w("* `%s` (`%s`) - `%#x`" % (alldem[h["td_rva"]][0], h["name"], h["td_rva"]))
w("\nNote that `.?AVIDGTFAllocator@@` **has** a COL while `DGTFAllocatorWwise` also "
  "does; the abstract interface keeps its vtable, the concrete Wwise allocator has its "
  "own. Both are Dolby-Atmos / Wwise plugin types. **Observed.**\n")
w("### 2.4 Demangler coverage and the numeric-alphabet check\n")
w("* 79/79 names decoded, **0 failures**. No name needed a back-reference (`0`-`9`), so "
  "the demangler does not implement them; if a future scan meets one, the mangled form "
  "is kept verbatim and flagged (`demangled_ok = 0` in the CSV).")
w("* The only non-trivial production used is the literal template argument "
  "`$0<digits>@`. It is decoded base-16 with `A..P == 0..15`. That alphabet is an ABI "
  "convention and cannot be verified from the image in isolation - but the decoding is "
  "**corroborated by an independent signal in the same image**: "
  "`IDGTFProcessorFXVSA<float, 12>` is the interface behind the concrete class "
  "`DGTFProcessorFXVSA714HP` (7.1.4 speakers = 12 channels), and "
  "`IDGTFProcessorFXVSA<float, 17>` sits behind `DGTFProcessorFXVSA8144HP` "
  "(8+1+4+4 = 17 channels). Other candidate alphabets give 22/24 or 13/18 and break "
  "that match. **Inferred, well supported.**")
w("* No name in this report remains as raw mangled text.\n")

w("## 3. Complete Object Locators\n")
w("**67 COLs. All 67** have `signature == 1`, **all** have `pSelf == own RVA`, **all** "
  "have `offset == 0` and `cdOffset == 0` - no class here uses a virtual base with a "
  "non-zero displacement in its own COL, and none needs a multiple-inheritance "
  "`cdOffset`. **Observed.**\n")
w("| region | RVAs | count |")
w("|---|---|---|")
w("| COLs | `0x3619628 .. 0x361bc90` | 67 |")
w("| CHDs | `0x3619650 .. 0x361bcb8` | 79 (67 for a class, 12 for a base-class-only hierarchy) |")
w("| BCAs | inside the same block | 79 |")
w("| BCDs (28 bytes each) | inside the same block | 80 |")
w("\n### 3.1 The RTTI block is one allocation, fully explained\n")
w("Walking every COL -> CHD -> BCA -> BCD recursively (a base-class BCD carries its "
  "*own* CHD) covers the block with no ambiguity:\n")
w("| item | value |")
w("|---|---|")
w("| block extent | `0x3619628 .. 0x361bcfc` = `0x26d4` (9,940) bytes |")
w("| distinct structures | **305** = 67 COL + 79 CHD + 79 BCA + 80 BCD |")
w("| bytes covered by structures | 5,884 |")
w("| bytes of alignment padding | 4,056, every byte `00` |")
w("| overlapping structures after recursion | none |")
w("\nThe block starts immediately after the TLS directory (`0x3619600..0x3619628`). All "
  "67 COLs are inside it, so there is no second RTTI island anywhere in the image, and "
  "the 12 COL-less TypeDescriptors have no hidden locator elsewhere. **Observed.**\n")
w("Layout detail for a re-implementation: the usual per-class group is "
  "`COL(24) + 16 pad + CHD(16) + 8 pad + BCA(4*n) + pad + BCD(28)*...` - 65 of the 67 "
  "COLs have their CHD at exactly `COL+0x28`; the other two point at a CHD emitted "
  "elsewhere in the block (deltas -0x50 and -0x2A0). A base class's BCD is **shared** "
  "by every hierarchy that contains it - e.g. the four `std::` exception hierarchies "
  "all point at the same BCD `0x3619678`. **Observed.**\n")

w("## 4. Vtables\n")
w("Every COL has **exactly one** vtable pointer in `.rdata`; none has two, none has "
  "zero. The pointer sits at `vtable[-1]`, so the vtable RVA reported everywhere here "
  "is the position of the first *virtual function* slot. **Observed.**\n")
w("| item | value |")
w("|---|---|")
w("| vtables | **67** |")
w("| COLs resolved to a class name | **67 / 67** |")
w("| COLs with no vtable found | **0** |")
w("| vtable RVAs | `0x34a2210 .. 0x35e3880` |")
w("| total slots | **774** |")
w("| distinct slot targets | **364** |")
w("| slots = `_purecall` (`0x26c7c4c`) | 118 |")
w("| slots = `ret 0` (`0x53a420`) | 36 |")
w("| slots validating as code | 774 / 774 |")
w("| ... of which `.pdata` function starts | 560 |")
w("| ... of which leaf functions with **no** `.pdata` | 214 |")
w("\nThe 214 leaf slots are not a defect of the scan. `.pdata` covers only functions "
  "that need unwind data; a one-instruction getter has none. Each of the 214 was "
  "checked to start in an inter-function pad (`0xCC` before it) or immediately after a "
  "`ret` (`0xC3`), and to decode as a complete instruction sequence. Example: "
  "`0xbb72b0` = `mov rax,[rcx+0x2b0]; ret` - a field getter with no unwind info and no "
  "`.pdata` entry, but a real virtual slot. **Observed.**\n")
w("### 4.1 Slot-count histogram\n")
w("| slots in vtable | classes |")
w("|---:|---:|")
for k, c in sorted(collections.Counter(r["nslots"] for r in rows).items()):
    w("| %d | %d |" % (k, c))
w("| **total** | **%d** |" % len(rows))
ns = sorted(r["nslots"] for r in rows)
w("\nMedian %d slots, mean %.1f. The three 1-slot vtables are "
  "`CSingletonCriticalSection` and the two `IDGTFProcessorFXVSA<float, ...>` "
  "interfaces.\n" % (ns[len(ns)//2], sum(ns)/float(len(ns))))

w("## 5. Class inventory\n")
w("`C-classes.csv` - 67 rows, one per class, sorted by slot count descending. Columns: "
  "`class_name, kind, td_rva, col_rva, chd_rva, vtable_rva, nslots, "
  "slots_validated_code, slots_leaf_no_pdata, slots_bad, base_count, hierarchy_depth, "
  "immediate_bases, all_bases, col_offset, col_cd_offset, chd_attributes, "
  "demangled_ok, slot_sha, mangled_name, slot_targets`.\n")
w("`immediate_bases` is computed, not assumed: a BCA entry is a *direct* base if and "
  "only if no other BCA entry in the same hierarchy lists it as its own base. "
  "`all_bases` is the raw BCA order (index 0 is the class itself and is omitted). "
  "`hierarchy_depth` = `BCD[0].numContainedBases + 1`.\n")
w("### 5.1 The 15 largest vtables\n")
w("| # | class | slots | distinct | `_purecall` | `ret 0` | vtable | COL | depth | bases |")
w("|---:|---|---:|---:|---:|---:|---|---|---:|---|")
for i, r in enumerate(rows[:15], 1):
    tg = [s["rva"] for s in vts[r["vtable_rva"]]["slots"]]
    w("| %d | `%s` | %d | %d | %d | %d | `%#x` | `%#x` | %d | %d |" %
      (i, r["class_name"], r["nslots"], len(set(tg)), tg.count(0x26c7c4c),
       tg.count(0x53a420), r["vtable_rva"], r["col_rva"], r["depth"], r["base_count"]))
w("\n### 5.2 Inheritance\n")
w("| hierarchy depth | classes |")
w("|---:|---:|")
for k, c in sorted(collections.Counter(r["depth"] for r in rows).items()):
    w("| %d | %d |" % (k, c))
w("\nDepth-5 hierarchies (the most derived in the image):\n")
for r in rows:
    if r["depth"] == 5:
        w("* `%s` - %s" % (r["class_name"], r["allb"]))
w("\nThe deepest chain is 5 classes and every one of them is inside Enlighten or "
  "`Geo`. **Observed.**\n")
w("### 5.3 Identical vtables (`/OPT:ICF` folding)\n")
bysha = collections.defaultdict(list)
for r in rows:
    sha = hashlib.sha256(",".join(str(s["rva"]) for s in vts[r["vtable_rva"]]["slots"]).encode()).hexdigest()
    bysha[sha].append(r["class_name"])
for sha, names in bysha.items():
    if len(names) > 1:
        w("* `%s` shared by %d classes: %s" % (sha[:12], len(names),
          ", ".join("`%s`" % n for n in names)))
w("**The `std::` group is an anomaly, not folding.** The four `std::` exception "
  "vtables are four *separate* vtable objects (COL pointers at `0x34a2210`, "
  "`0x34a2250`, `0x34a2268`, `0x34a33d0`) whose two slots are the identical pair "
  "`0x26c3770` (a destructor that also destroys a `std::string` at `+8`) and "
  "`0x26c37c8` (`what()`: returns `[rcx+8]` or the literal `Unknown exception`). Read "
  "literally, `std::exception` and `std::bad_exception` - which have no string member - "
  "would be handed a vtable that destroys a string at `+8`, and `logic_error` / "
  "`length_error` would not override `what()`. Neither matches a stock MSVC STL. The "
  "cause is **not established**, so these four entries must not be used as evidence for "
  "the memory layout of the `std` types. **Open.**\n")
w("\nThis is normal identical-COMDAT folding of template instantiations whose virtual "
  "functions were emitted identically (or left pure). Consequence for the port: a slot "
  "dump alone cannot tell `WorkerFunctionParameterCommand<int>` from "
  "`WorkerFunctionParameterCommand<Enlighten::BaseSystem *>` - the TypeDescriptor/COL "
  "in front of the vtable is the only discriminator. **Observed.**\n")

w("## 6. Slot dumps\n")
w("Ten of the largest / most interesting vtables, one row per slot: target RVA and its "
  "`.pdata` function extent (start .. end, byte length). `leaf, no .pdata entry` is a "
  "real function that has no unwind info (section 4). Three are full dumps "
  "(`BaseUpdateManager` 71, `CpuUpdateManager` 71, `MultithreadCpuWorker` 69), three "
  "more are short enough to show whole (`GeoMemoryStream`, `IAkPlugin`, `DolbyWwiseFX`), "
  "and the rest are truncated with the remainder left to `C-classes.csv`.\n")
w(open("out_dumps.md", encoding="utf-8").read())
w("\nReading the dumps: `BaseUpdateManager` slots 2-4 and 23 are `_purecall`, slots "
  "6/12-15/64 are leaf getters - a wide interface with only part of it implemented. "
  "`CpuUpdateManager` repeats slots 6-63 **literally** (identical target RVAs) and "
  "diverges at 2-5, 23-24, 64-70: that divergence *is* the override boundary between "
  "the base and the derived class, visible without any symbol. **Observed.**\n")
w("`Geo::GeoMemoryStream` (8 slots) is the image's only multiple-inheritance vtable "
  "and carries `Geo::NonCopyable` at `mdisp = 8`; `AK::IAkPlugin` (6 slots) is the pure "
  "Wwise plugin interface.\n")

w("## 7. Aggregate and scope prefixes\n")
w("| item | value |")
w("|---|---|")
w("| total classes with a vtable | **67** |")
w("| total vtables | **67** |")
w("| total virtual slots | **774** |")
w("| distinct slot targets | **364** |")
w("| TypeDescriptors | **79** |")
w("| TypeDescriptors without COL | **12** |")
w("| deepest hierarchy | **5** |")
w("| largest vtable | **71** slots (`Enlighten::BaseUpdateManager`, `Enlighten::CpuUpdateManager`) |")
w("| namespaces seen | **5** |")
w("\n`C-scope-prefixes.csv` (prefix = text before the first `::`):\n")
pref = collections.Counter(r["class_name"].split("::")[0] if "::" in r["class_name"] else "(global)" for r in rows)
td_pref = collections.Counter()
for h in tds:
    nm = alldem[h["td_rva"]][0]
    td_pref[nm.split("::")[0] if "::" in nm else "(global)"] += 1
w("| prefix | classes with a COL | slots | TypeDescriptors |")
w("|---|---:|---:|---:|")
for p, c in pref.most_common():
    slots = sum(r["nslots"] for r in rows if (r["class_name"].split("::")[0] if "::" in r["class_name"] else "(global)") == p)
    w("| `%s` | %d | %d | %d |" % (p, c, slots, td_pref[p]))
w("\n**What is *not* in that table is the point**: no `Engine`, no `Overwatch`, no `LM`, "
  "no `Net`, no `PhysX`, no `UObject`, no `<lambda>`, no `stdext`, no `boost`. The "
  "scope-prefix census cannot name a game subsystem because the image holds no "
  "game-subsystem mangled name at all. A prefix table that shows such entries was not "
  "produced from this file.\n")

w("## 8. Secondary structures\n")
w("### 8.1 Base-class adjacency (`_s__RTTIBaseClassArray` style)\n")
w("Per-class group as emitted, all RVAs in `.rdata`:\n")
w("| class | COL | CHD | BCA | BCDs (class itself first) |")
w("|---|---|---|---|---|")
for col, chd, pbca, nbc, bcds in grp[:12]:
    nm = next((r["class_name"] for r in rows if r["col_rva"] == col), "?")
    w("| `%s` | `%#x` | `%#x` | `%#x` | %s |" % (nm, col, chd, pbca, ", ".join("`%#x`" % b for b in bcds)))
w("| ... 55 more rows in `out_rtti_layout.json` | | | | |")
w("\nTwo hierarchies worth quoting for a re-implementation:\n")
r = byclass["Geo::GeoMemoryStream"]
w("* `Geo::GeoMemoryStream` COL `%#x`, depth %d. BCA order: `%s` - `Geo::NonCopyable` "
  "appears with `mdisp = 8`, i.e. as the second base subobject at offset 8 of the "
  "object. Its BCD attributes are `0x4d` (`0x40|0x04|0x08|0x01`) against `0x40` for "
  "every ordinary base. **Observed.**" % (r["col_rva"], r["depth"], r["allb"]))
r = byclass["Geo::IffWriter"]
w("* `Geo::IffWriter` COL `%#x`, depth %d, depth chain: `%s`." % (r["col_rva"], r["depth"], r["allb"]))
w("\nCHD `attributes` values seen: `0x0` and `0x1` only (bit 0 = the hierarchy "
  "contains a virtual base, per `rttidata.h`). Reading individual BCD attribute bits "
  "beyond bit 0 is **inferred** from the SDK header, not read from this image.\n")
w("### 8.2 C++ exception-handling tables (`FuncInfo`)\n")
w("| magic | `.text` (immediate operands) | `.rdata` (real FuncInfos) |")
w("|---|---:|---:|")
w("| `0x19930520` | 20 | **2** (`0x34a32b0`, `0x34a3350`, both all-zero bodies) |")
w("| `0x19930521` | 5 | **0** |")
w("| `0x19930522` | 7 | **87** (`0x34a8418`, `0x34a8ac0`, `0x34b5078` ... `0x3549470`) |")
w("| `0x19930524` | 0 | 0 |")
w("\nSo the image carries **89 uncompressed `FuncInfo` records**, clustered in "
  "`.rdata 0x34a8418..0x3549470`. A `0x19930522` record decodes as, for example, "
  "`magic, maxState=1, pUnwindMap=0x37da828, nTryBlocks=0, pTryBlockMap=0, "
  "nIPMapEntries=2, pIPToStateMap=0x37da830` - unwinding (destructor funclets) with no "
  "`catch`. Field values **observed**; the field *order* is the documented `FuncInfo` "
  "layout, **inferred**.\n")
w("A first pass looked for the magic as the byte string `20 05 93 01` and found "
  "nothing. The correct little-endian encoding of `0x19930520` is `20 05 93 19`. "
  "Recorded because the mistake is easy to repeat.\n")
w("### 8.3 Unwind handlers in `.pdata`\n")
w("All 201,246 `UNWIND_INFO` records were parsed (every `.pdata` entry's third dword "
  "points into `.rdata`, and all of them resolve):\n")
w("| UNWIND_INFO flags | entries | meaning |")
w("|---|---:|---|")
w("| 0 | 111,013 | no handler |")
w("| 1 (`EHANDLER`) | 64 | exception handler |")
w("| 2 (`UHANDLER`) | 490 | termination handler |")
w("| 3 (both) | 8,235 | exception + termination |")
w("| 4 (`CHAININFO`) | 81,444 | chained to a primary record |")
w("\n| handler RVA | functions | shape |")
w("|---|---:|---|")
w("| `0x26c3c48` | 7,795 | `__GSHandlerCheck` - decodes the GS cookie location from `[r8]` flags and compares against `__security_cookie` |")
w("| `0x26c8aac` | 562 | C++ EH with **compressed** handler data (no magic in the blob) - `__CxxFrameHandler4` family |")
w("| `0x26c4678` | 204 | same family |")
w("| `0x26c8b74` | 129 | same family |")
w("| `0x26c8a24` | 65 | **full** `FuncInfo`, magic `0x19930522` - `__CxxFrameHandler3` family |")
w("| `0x2ebae9c` | 22 | full `FuncInfo` `0x19930522`, calls `0x26c3c68` (the GS body) first - `__GSHandlerCheck_EH` shape |")
w("| `0x26c4044` | 11 | handler data RVA = 1 (no handler data) |")
w("| `0x2ebcb2c` | 1 | single use |")
w("\nThe RVAs and counts are **observed**; the handler *names* are **inferred** from "
  "the x64 calling convention (`rcx`=ExceptionRecord, `rdx`=EstablisherFrame, "
  "`r8`=ContextRecord, `r9`=DispatcherContext) and the handler-data shape. The "
  "dominant handler is the stack-cookie checker, not a C++ dispatcher - consistent "
  "with only 89 full FuncInfos across 201,246 functions.\n")
w("### 8.4 Game-domain class names\n")
w("The brief asks for the top 200 game-domain `.?AV` names. **There are none.** The "
  "complete set of `.?AV` names in the image is the 79 rows of section 2.2, and every "
  "one is middleware or `std`. Reported as a result, not as a gap: the absence is "
  "exactly what proves `/GR-` on the game's own translation units. Section 11 lists "
  "what the image *does* name.\n")

w("## 9. `.data` survey\n")
w("Initialised part `0x3846000..0x3b79600` = 3,356,160 bytes = 820 pages of 4 KiB "
  "(`C-data-pages.csv`: one row per page).\n")
w("| metric | value |")
w("|---|---|")
w("| 8-byte qwords | 419,520 |")
w("| qwords with any nonzero byte | 292,921 (69.8 %) |")
w("| nonzero bytes | 1,551,296 of 3,356,160 (46.2 %) |")
w("| qwords that are in-image pointers | **40,181 (9.6 %)** |")
w("| ... into `.text` | 8,838 |")
w("| ... into `.rdata` | 22,488 |")
w("| ... into `.data` | 8,854 |")
w("| ... into any other section | 1 |")
w("| qwords pointing at a COL | **0** |")
w("| qwords pointing at a vtable start | **0** |")
w("| qwords pointing at a TypeDescriptor | **0** |")
w("\nPage density (in-image pointers per 4 KiB page):\n")
w("| pointers on page | pages |")
w("|---|---:|")
w("| 0 | 370 |")
w("| 1-2 | 28 |")
w("| 3-16 | 93 |")
w("| 17-128 | 215 |")
w("| 129-512 | 114 |")
w("\nThe densest pages are pointer tables, not objects: `0x39fb000..0x3a00fff` is six "
  "pages of 512/512 `.text` pointers (3,072 consecutive code pointers in `.data`); "
  "`0x3ad3000` is 512/512 `.rdata` pointers; `0x3a0e000` is 450 `.data` pointers (a "
  "free-list or intrusive list, **inferred**). **Observed.**\n")
w("### 9.1 BSS confirmed\n")
w("`0x3b79600..0x450a3bc` is **10,030,524 bytes, every one `0x00`**, and the padding "
  "`0x450a3bc..0x450b000` is zero too. A zero read in that range is not a value - it "
  "is memory the loader creates. This matters for RTTI work: `.data` holds **no** RTTI "
  "(0 COL/vtable/TypeDescriptor pointers), so no vtable can be reached through a "
  "global by RTTI alone. **Observed.**\n")

w("## 10. The RTTI-free vtable problem\n")
w("`.rdata` is 1,192,427 8-byte qwords. **296,847** of them are `.text` addresses, "
  "forming 2,551 contiguous runs (2,012 of length >= 2, 1,574 of length >= 8, 902 of "
  "length >= 32). Only 774 slots - **0.26 %** - are described by RTTI.\n")
w("| run start | slots | bytes | note |")
w("|---|---:|---:|---|")
for s, n in ((0x31744f8, 40030), (0x2f2e588, 39016), (0x3253760, 18159), (0x31c2858, 12387),
             (0x32403c0, 9843), (0x3219440, 8108), (0x315d9d0, 7593), (0x320aea8, 7074),
             (0x31e0728, 6022), (0x3234a78, 5928), (0x32291b0, 5909), (0x3148f18, 5404)):
    note = ""
    if s == 0x31744f8:
        note = "starts right after a float constant table"
    elif s == 0x2f2e588:
        note = "starts right after the IAT (`0x2f2d000+0x1548`)"
    w("| `%#x` | %d | %d | %s |" % (s, n, n * 8, note))
w("\n**Why these cannot be split into classes from bytes alone.** With `/GR-` MSVC "
  "emits a vtable as nothing but consecutive virtual-function pointers - no COL slot, "
  "no length, no separator - and the linker packs every vtable of the module "
  "back-to-back. A run of 40,030 pointers is therefore a *chain* of vtables, of "
  "function-pointer tables, or both, and the boundary between two classes is "
  "invisible. Two corroborating observations: (a) the same 8-slot shape "
  "`[ret 0, f, f, f, getter, f, 0x21c3230, 0x54a2f0]` recurs at `0x31744f8`, "
  "`0x3253760` and `0x31c2858` - three separate places in `.rdata` with identical "
  "layout, i.e. a template family rather than one class; (b) run lengths are not class "
  "counts, so any 'N classes' figure derived from them would be invented.\n")
w("One alternative explanation is ruled out from the bytes: these runs are not a "
  "Control Flow Guard target table. The load config at `0x3614c50` reads "
  "`GuardCFFunctionTable (+0x80) = 0` and `GuardCFFunctionCount (+0x88) = 0`, and a CFG "
  "table would hold 4-byte RVAs, not 8-byte addresses. **Observed.**\n")
w("**What would recover it**: cross-references. A vtable is referenced from its "
  "class's constructor (`mov [this], offset ??_7...`) and its constructor's `new` size "
  "gives the instance size. That is a disassembler job (Ghidra xref walk), not a "
  "byte-pattern job, and it is outside this analysis. **Open.**\n")

w("## 11. Which libraries are linked (naming evidence)\n")
w("The part of the brief's question 4 that *can* be answered for this image, from "
  "evidence other than RTTI.\n")
w("### 11.1 Imports - one\n")
w("| DLL | functions |")
w("|---|---|")
w("| `Overwatch_loader.dll` | 1 (ordinal 1) |")
w("\nThe module imports exactly one ordinal from one DLL. The static CRT is linked in "
  "(`_purecall` at `0x26c7c4c`, `__security_cookie` checks through "
  "`__GSHandlerCheck`), consistent with `/MT` and with the 65 MB image. "
  "**Observed.**\n")
w("### 11.2 Exports - 94 functions, 76 named\n")
w("The export table names the SDKs the image deliberately re-exports:\n")
w("| export group | examples (RVA) | count |")
w("|---|---|---|")
w("| NVIDIA NGX / DLSS | `NVSDK_NGX_D3D12_CreateFeature` `0x283c0d0`, `NVSDK_NGX_Parameter_SetF` `0x283cbc0`, `NVSDK_NGX_UpdateFeature` `0x283ff80` | 41 |")
w("| AMD GPU Services (AGS) | `agsInitialize` `0x2c09570`, `agsDriverExtensionsDX12_CreateDevice` `0x2c0b4b0`, `agsSetDisplayMode` `0x2c0df90` | 30 |")
w("| D3D12 SDK | `D3D12SDKVersion` `0x348f4f0`, `D3D12SDKPath` `0x3ab61e8` | 2 |")
w("| driver hints | `NvOptimusEnablement` `0x3846310`, `AmdPowerXpressRequestHighPerformance` `0x3846314` | 2 |")
w("| Wwise plugin registry | `g_pAKPluginList` `0x4293a38` - **inside the BSS tail**, zero on disk | 1 |")
w("\n`g_pAKPluginList` at RVA `0x4293a38` lies in `0x3b79600..0x450a3bc`, so the "
  "exported symbol's storage reads as zero in this file and is filled by "
  "`AK::SoundEngine::Init` at runtime. **Observed.**\n")
w("### 11.3 Middleware strings (source paths and diagnostics)\n")
w("| library | markers | example anchor |")
w("|---|---:|---|")
w("| Audiokinetic Wwise 2022 | 105 | `0x3510a40` `D:\\DEV\\Prometheus\\3rdPartyArchive\\Audiokinetic\\Wwise2022\\SDK\\samples\\Plugins\\AkAudioInput\\...` |")
w("| Geomerics Enlighten 3 | 22 | `0x331cdc0` `D:\\Madness\\production\\Worker\\2_25_0_1\\3rdparty\\EnlightenSDK\\Src\\EnlightenAPI\\LibSrc\\Enlighten3\\EnlightenUtils...` |")
w("| Google protobuf telemetry | 95 | `0x3142a20` `CHECK failed: ::google::protobuf::internal::IsStartupProtobufLibraryStarted()` |")
w("| jemalloc / mimalloc | 32 / 6 | `0x34c5478` `<jemalloc>: Error setting TSD`, `0x346e390` `mimalloc: ` |")
w("| libcurl | 8 | `0x35e3dfa` `# This file was generated by libcurl!` |")
w("| Steam | 8 | `0x2f7d188` `SteamClient020` |")
w("| Vivox | 1 | `0x2f80ec0` `VivoxSDK` |")
w("| Battle.net voice client | 43 | `0x33a69d0` `...\\3rdparty\\Battle.net.labs\\voice_client\\4.0.9\\source\\lib-telemetry\\proto\\...` |")
w("| Intel XeSS | 2 | `0x335ecf8` `XeSS: xessD3D12Init causes an exception` |")
w("| Blizzard telemetry protos | 149 | `0x3142af0` `Blizzard.Telemetry.Pro.Client.World.HotfixEvent` |")
w("\nThe build roots in those strings (`D:\\Madness\\production\\Worker\\2_25_0_1\\`, "
  "`D:\DEV\Prometheus\`, `c:\Prometheus\CompiledAssets`) identify the build as "
  "**Overwatch 2.25.0.1**. That is the only in-image evidence of the game's own "
  "identity; `.text` holds **zero** `.?A` bytes, so no game class name leaks through "
  "an assert or a log line. **Observed.**\n")
w("Both `jemalloc` and `mimalloc` have strings in this image. Whether both are "
  "*active* cannot be decided from strings; **open.**\n")

w("## 12. Anomalies, open questions, and what this means for the port\n")
w("| # | finding | class |")
w("|---:|---|---|")
w("| 1 | RTTI present for exactly five namespaces, zero game classes | observed |")
w("| 2 | All 79 TypeDescriptors in `.data` (MSVC normally uses `.rdata`); the group ends 0x180 bytes before BSS | observed; cause **open** |")
w("| 3 | 12 TypeDescriptors have no COL (interfaces / mixins) - listed in 2.3 | observed |")
w("| 4 | 214 of 774 slots point at functions with no `.pdata` entry (leaf getters) | observed; each verified as code |")
w("| 5 | 3 slot vectors shared by 7 / 2 / 4 classes (`/OPT:ICF`) | observed |")
w("| 6 | 0 COLs without a vtable, 0 vtables without a COL, 0 slot targets outside `.text` | observed |")
w("| 7 | 0 demangle failures, 0 names needing back-references | observed |")
w("| 8 | 296,847 `.rdata` code-pointer qwords vs 774 RTTI slots (0.26 %) | observed |")
w("| 9 | vtable chains cannot be split without xrefs (largest run 40,030 slots) | **open** |")
w("| 10 | 89 full `FuncInfo` + ~960 compressed-handler functions; dominant unwind handler is the GS cookie checker | observed / inferred |")
w("| 11 | `g_pAKPluginList` exported into BSS - reads as zero in this file | observed |")
w("| 12 | 1 import (one ordinal) from `Overwatch_loader.dll` | observed |")
w("| 13 | The four `std::` exception vtables are byte-identical but describe a `logic_error`-shaped object; not explainable as ICF folding | **open** |")
w("| 14 | 20 `.text` hits of the bytes `20 05 93 19` are immediate operands, not FuncInfos | observed |")
w("\n**For the port (AGENTS.md rules):** section 2.2 is the *complete* RTTI-derived "
  "class list of this image; there is nothing further to enumerate with RTTI. Class "
  "structure for the game's own systems has to come from the vtable/xref route "
  "(Ghidra), and this report supplies what that route needs: 67 known-good RTTI "
  "anchors to calibrate a vtable recogniser, and the fact that a game-class vtable "
  "carries **no** `[-1]` COL slot. The 79 demangled names with their "
  "TypeDescriptor/COL/vtable RVAs are tier-B facts (read value plus proof) and usable "
  "directly.\n")
w("## Appendix - files\n")
w("| file | contents |")
w("|---|---|")
w("| `C-classes.csv` | 67 rows: the full class inventory, sorted by slot count |")
w("| `C-scope-prefixes.csv` | 5 rows: namespace census |")
w("| `C-data-pages.csv` | 820 rows: `.data` page-level pointer density |")
w("| `out_typedesc.json` | 79 TypeDescriptors (79 in `.data`, 0 in `.rdata`) |")
w("| `out_cols.json` | 67 COLs |")
w("| `out_vptr_raw.json`, `out_vtables.json` | vtable pointers and resolved slot runs |")
w("| `out_classes.json` | per-class record (basis of the CSV) |")
w("| `out_rtti_layout.json` | COL/CHD/BCA/BCD groups |")
w("| `out_dumps.md` | the slot dumps of section 6 |")
w("| `out_funcinfo.json`, `out_funcinfo_dec.json`, `out_unwind_handlers.json` | EH tables |")
w("| `out_orphans.json`, `out_strings.json` | RTTI-free runs, middleware string census |")
w("| `scripts/img.py` | PE / RVA / `.pdata` helpers (RVA-flat aware) |")
w("| `scripts/demangle.py` | the MSVC type-name demangler used here |")
w("| `scripts/s1_*` ... `s14_*` | the measurement steps, in the order of this report |")
w("\nReproduce from scratch:\n")
w("```sh")
w("cd analysis")
w("python scripts/s1_typedesc.py && python scripts/s2_cols.py && python scripts/s3_vtables.py")
w("python scripts/s4_slots.py && python scripts/s6_inventory.py && python scripts/s11_map.py")
w("python scripts/s12b_dumps.py && python scripts/s9_data.py && python scripts/s10_unwind.py")
w("python scripts/s5_funcinfo.py && python scripts/s13_strings.py && python scripts/s14_report.py")
w("```")
w("")
open("C-rtti-vtables.md", "w", encoding="utf-8").write("\n".join(out) + "\n")
print("wrote C-rtti-vtables.md", os.path.getsize("C-rtti-vtables.md"), "bytes")
