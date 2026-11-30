# Relationship map of `module_offline.bin`

Everything here is derived from the artifact's own bytes. `file offset == RVA`,
base `0x140000000`, `.text` = `0x1000..0x2F2B3D3` (49.46 MB).

| file | what it is |
|---|---|
| **`architecture.html`** | the interactive map. Open it in a browser (no server, no internet, no dependencies). Three views: **force** (who talks to whom; drag a "min edge" slider to cut weak links), **address map** (slices on a circle in RVA order, chords = calls) and **subsystems** (the 18 literal-identified subsystems). Hover any node for its RVA span, function count, call counts and the top functions in it; click to isolate a node's neighbourhood. |
| `architecture-heatmap.png` | the same adjacency as a matrix, address-ordered. Diagonal blocks = subsystems that mostly call themselves; the two bright crosses = the two hub slices. This is the clearest static view. |
| `architecture-backbone.png` | the 56 busiest slices, every edge ≥ 120 calls, spring layout. Subsystem islands hang off a dense engine core. |
| `architecture.dot` | Graphviz source (for anyone with `dot`). |
| `architecture-bin.graphml` | 63-slice graph for Gephi / yEd / Cytoscape. |
| `architecture.graphml` | 2,012-slice graph (fine grain, 21,721 edges) for tools that can handle it. |
| `bins.json`, `graph.json`, `full.json`, `families.json`, `meta.json` | the underlying data, if you want your own renderer. |

## How it was built

1. **Call edges** (23 s): one capstone sweep of `.text`; every `call` with a
   literal target gives an edge. 648,436 call sites land inside `.text`
   → 398,461 distinct (caller, callee) function pairs. Callers and callees are
   attributed to the *root* `.pdata` function (chained continuations folded into
   their primary, so one C++ function is one node).
2. **Slices**: `.text` cut into 63 slices of 768 KiB. A slice is a drawing
   convenience, not a software unit; the tooltip always lists its top functions
   so nothing is hidden behind the aggregation.
3. **Labels**: each slice is named after the subsystem whose *literals* its
   functions reference, but only when that subsystem dominates the slice's
   literals (≥ 40 % of references) **and** at least three of the slice's
   functions reference it — otherwise the slice is `engine/CRT (no literals)` or
   `engine (mixed literals)`. Without that second rule one debug string table
   renames a whole CRT slice (that is how the first draft mislabelled
   `0x2640000`).

## What the map shows

**1. The image is laid out subsystem by subsystem.** Slices in RVA order come
out as contiguous subsystem bands — Wwise `0x27C0000–0x2AC0000`, SQLite
`0x24C0000–0x2640000`, Enlighten `0x1D40000`/`0x1F80000`/`0x2AC0000`, protobuf
`0x2400000`/`0x2C40000`/`0x2D00000`, Battle.net `0x1BC0000`/`0x2280000`/
`0x2E80000`, D3D `0x1E00000`/`0x2640000`/`0x2BC0000`, Oodle `0x2700000`, ImGui
`0x1C80000`, Statescript `0x1680000`. That is the linker's object-file order
showing through, and it is why an address tells you the subsystem.

**2. Most calls cross slice boundaries, but locality is 11× random.** 17.5 % of
direct calls stay inside the caller's own 768 KiB slice; with 63 slices, random
calling would give 1.6 %.

**3. Some subsystems are islands.** Self-share of direct calls (calls that stay
inside the subsystem's own slices): **Oodle 64 %**, **Wwise 61 %**, **SQLite
42 %**, **ImGui 36 %**, Enlighten 29 %, protobuf/Jam 28 %, Battle.net 18 %,
NGX/DLSS 18 %, telemetry 17 %, while the engine slices sit at 10 %. Audio,
compression and the SQL store talk mostly to themselves — a strong hint that
they are self-contained libraries with a thin host interface, which matters when
deciding what to port first.

**4. Six slices carry most of the traffic**, and each one has a name:

| slice | what is actually in it | calls in+out |
|---|---|---:|
| `0x2640000` | `pm_dx12` renderer device layer (`pm_dx12::Device::CreateBuffer`, `CmdListImpl<…>::CreateCommandList`, `CreateCommittedResource Failed`) **plus** the CRT thread-static and guard helpers at `0x26C3xxx` (`_Init_thread_header`/`_footer` 30,778 each, `_guard_dispatch_icall` 8,216) | 86,410 |
| `0x21C0000` | shader/pipeline layer — `0x21CDFD0` alone takes 12,552 calls; literals `CompilerIDFilter`, `boxplus` | 42,208 |
| `0x1B00000` | the allocator slice — `0x1BAFF30` takes 17,291 calls (the `operator new` family), `Invalid string arguments`, `c:\Prometheus\CompiledAssets` | 30,007 |
| `0x0540000` | the client layer starts here right after the entry point: `ClntLive`, `ClntReplay`, `ClntGlobal`, `SteamUser022` | 21,533 |
| `0x0F00000` | protobuf/telemetry runtime — `0x0F80F80` takes 6,217 calls, the `CHECK failed: …IsStartupProtobufLibraryStarted` cluster, `Blizzard.Telemetry.Pro.Client.World.HotfixEvent` | 16,602 |
| `0x1BC0000` | Battle.net client (BGS) — `partner-us.api.blizzard.net`, `BGSServerCreds_Prod.json`, `https://geo.battle.net` | 15,195 |

## Limits (read before quoting the map)

* **Direct calls only.** 648 k of the 704 k call instructions. The 7,134
  `call [rip+qword]` sites and 48,252 other indirect calls are *not* in the
  graph, so every virtual dispatch is invisible: the map shows composition, not
  polymorphism.
* **Gap functions have no node of their own** (they have no `.pdata` record);
  their call sites are attributed to the slice, not to a function.
* **Slice labels are literal evidence, not semantics.** A slice named
  `Wwise` means "the dominant literals here are Wwise's"; it does not prove
  every function in it is audio.
* The graph is a property of *this build*, `2.25.0.23432`
  (sha256 `12ACFD11…EB6300`).

## Regenerate

```sh
cd dev/data/offline_recover
python analysis/scripts/callgraph.py    # 23 s  -> analysis/graph_call_edges.csv, analysis/graph_nodes.csv
python analysis/scripts/build_viz.py    #  2 s  -> analysis/graph/{bins,graph,full,families,meta}.json
python analysis/scripts/make_viz.py     #  3 s  -> analysis/graph/architecture.html + dot + graphml
python analysis/scripts/make_png.py     # 20 s  -> the two PNGs
```

## What REA contributes, and what it cannot

REA can produce graph-shaped evidence per request — `rea function` (calls,
references), `rea xrefs`, `rea trace` (a literal traced through the analysed
references), and `rea evidence-export` for the canonical JSON — but it has no
renderer, and **every CLI call re-imports and re-analyses the 75 MB image
(~30 min)** because the snapshot carries evidence, not the Ghidra program
database. A whole-binary graph through REA is therefore hours of wall clock for
what a 23-second sweep already gives from the bytes.

Where REA earns its place is **validating a specific edge or neighbourhood with
an evidence ID** — e.g. confirming that `0x142697AC0` is called from exactly the
places this graph says, or resolving an indirect target the sweep cannot see.
The one REA dossier taken in this pass (`S5` §4.1) is kept for that purpose.
