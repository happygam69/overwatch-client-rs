# Open questions archive - moved 2026-11-12

Two blocks moved verbatim out of `docs/open-questions.md`:

- the closed chain-fragment answer and the image-repair backlog (12-69);
- the character-collision round log (918-2139), including the closed
  "the character's own shape is a capsule" section.

Durable copies: the chain repair in `docs/ghidra-image-audit.md`; the
collision findings in `docs/formats/character-controller.md`, `maps.md`,
`static-collision.md`, `brush-collision.md`, `chunk-kinds.md` and
`brush-mesh.md`. The live residual is one entry in `docs/open-questions.md`.
The numbers are frozen at their session; a correction is a new entry in the
live file, never an edit here.

The prose arrived verbatim, including its links: they are written from the
repository root, because they were written in `docs/open-questions.md`. It was
condensed on 2026-11-21 - see the note below.

**Thinned on doc passes 2-3 (no new claim).** The round-by-round narrative of
the character-collision search is gone; every closed answer it reached is kept
here with its addresses and measured values, and the rounds' dead ends survive as
one line each where a future session would otherwise repeat them. The capsule
section is kept in full detail - it is the closed answer, not a log.

## Chain fragments whose seam the parent never reaches - answered 2026-11-08

Closed by measurement, not by argument. Walking the CFG from each entry over the
function's own flow inside its `.pdata` union: 25,597 of 25,638 roots enter
fragment bytes, and only **41** never do (none named). The 1,615 figure in the
audit was "last instruction does not transfer" - an upper bound, since an earlier
branch usually enters the fragment. The 41 were reverted to their real extent by
`MergeChainBodies.java revert` and are in `C:/Temp/owaudit/seam_unreached.txt`.
The merge now carries the check itself (`NO-SEAM` gate), so a re-run cannot
re-widen them.

## Before anything else: the image repair backlog (2026-11-04)

**Status: the no-risk repairs are done in the live project (saved, from a
restorable copy at `C:/Temp/ghidra_snapshot/owmod_clean.rep`). Numbers, evidence
and the repair procedure are in
[`ghidra-image-audit.md`](../ghidra-image-audit.md), section 11.**

Done. No `.pdata` extent, chain count or function count changed; the one thing
that did move was the over-reach of three bodies (§11, same cause unresolved):

- **110 of the 179 `noreturn` flags are cleared** - the flagged function's own
  body contains a `RET`, so it returns on that path. They blinded 11,552 call
  sites in 6,355 functions; the program now reports 69 flags and 28,412 call
  sites. Restorable with `ClearFalseNoReturn.java restore`.
- **The analyzers that caused it are off**: `Non-Returning Functions - Known`,
  `PDB Universal` (no symbol file ships with the install) and `... Discovered.
  Repair Flow Damage`.
- **The function-creation paths are closed.** `RecoverPointerFunctions.java`
  now creates a function only at a real `.pdata` start (measured: it would have
  created up to 72,786, now 4), and `dev/gh_apply_names.py` renames only - it
  was calling `disassemble_bytes` plus `create_function` when a rename failed,
  which is how chain-start and mid-body "functions" appeared. The 38 real
  starts that have no object are repaired by the same guarded script, not by
  the analyzer.
- **The 10 malformed `function-names.csv` rows are re-quoted** and four rows that
  named a chained continuation now carry `container=<real start>`, which
  `dev/frame_check.py` rule 4 re-verifies against the unwind records
  (`docs/function-names.csv`, the front matter explains the column).
- **Still open:** the merge of 25,184 chained fragments, the map repair (283
  chain-start objects, 38 missing starts, 251 multi-range bodies), the 118,578
  body/extent mismatches, data typing, prototypes, 47 shared names and the 79
  RTTI names with no pointer. The merge is not "low risk": every body it
  changes must be diffed, so it starts with `BodySnapshot.java`.
- **Function-less code targets stay open** (33,684 of them, 382 with ten or more
  references, worst 4,225): they have no `.pdata` entry, so a body would be an
  inference. This is the same rule as the one that bit the project before -
  more "functions" is not a better image.

`ImageWorklist.java` prints all of these lists in one run.

No gameplay read should be trusted from a function whose body stops at a
chained continuation: the decompile is truncated at a boundary the client
itself declares. That is why the merge is the next repair and not a cosmetic
one.

---

## 6. Character collision

**Question.** The client's character step/ledge/slope collision is unread. The
map mesh is currently visual only; the default client draws the practice-range
geometry but has no character collision. `--no-map` still offers the flat
stand-in plane and boxes for viewer work.

**The sweep, read 2026-11-01.** The sweep is `0x142cbcee0`
(`RunCharacterControllerSweep` -> `0x142cf5660` -> `0x142cf3f80`), called from
`MoverAdvance` with `([body+0x1ad8], world, &block)`; the resolved position comes
back from `0x142cbcd10`. The block is `{desired vec4, scale_b,
body[0x628]*scale_b, 0.005, step_state[0x94] clamped by body[0x1a88],
step_state[0x9a]}`. The sweep's contacts are `[world+0x200]`, count
`[world+0x20c]`, stride `0x20`; the advance projects each contact's first quad
onto the normalised service vector `[service+0x40]` (fallback `(0,1,0,0)`), keeps
the minimum in `body+0x19b8`, and calls the service object's `+0x40` slot per
contact. The `>= 4` contacts branch (`0x140ca8643`) and the `+0x40` response slot
were open then (both closed later; see the 2026-11-21 page). The sweep reads
precomputed triangle records (normal `+0xc0`, count `+0xf6`, 0x30-byte vertices
from `+0x18`), never map chunk bytes.

**The live collider is the model's brush tree, not the 17-array chunk
(2026-11-02).** `GeometryBuild` (`0x14213c440`) is read end to end and is the only
producer of a `0x60` cell: it takes the node's model (`node+0x88` -> `+0x38` ->
`+0x40` -> `+0x48`), copies the collision parameters (`0x142132cf0`), pushes one
cell from `geometry+0x108` (`0x142136010`, single call site), builds the mesh from
the object's `+0x98` instance array (`0x142cec9e0`/`0x142ced620`/`0x142ced990`),
runs `BrushTreeToMesh` (`0x142cf23c0`) then `MeshToColliderFaces` (`0x142cf2010`)
with the collision radius and the object's `+0x0a` id, stamps the brush's two
`u16` ids into each `0x20`-byte face at `+0x18`/`+0x1a`, appends the cell's `u16`
array (`0x142139080`), normalises `geometry+0x42` by `sqrt(a*a + b*b)`, creates
the body (`OwnerCreateBody`) and finalises (`0x14213d0b0`, whose pool-A push
`0x142136130` also has one call site). Nothing else in the image pushes a cell or
a pool-A record, so the shape records the sweep walks are built from **brush trees
carried by models**, and the chunk's 17 arrays are pointer-fixed at load with no
reader found.

**`MeshToColliderFaces` detail (corrected 2026-11-02).** The thickening is **z
only**: the first vertex block is `(x + 0.0, y + 0.0, z + radius, w + 0.0)` and
the second `(x, y, z - radius, w)`, so the faces are a z-extruded prism pair, not
a uniform inflate. The brush's own triangles survive; the id stamp at
`+0x18`/`+0x1a` is what the sweep uses to name the hit.

**Closed answers, in the order they were reached.**

- **The node-type table is enumerated.** The "walk the 100 thunks" route is
  closed: node types dispatch through one table, and the collision component
  attaches at the node.
- **The pool side is read.** The fixture/pool write path is `ShapePoolAlloc` /
  `ShapeEntryFromDescriptor` (`0x142cb7f10`), with the pool at `world+0x2e8` for
  type 1 and the per-type pools enumerated at `world+0x288`/`+0x2b8`.
- **Field-hash and class-name searches were both tried and settled.** Neither
  finds the component: its interface tables are COMDAT-folded (shared base, no
  RTTI, no self-pointer, the interface `this` 0x20 past the worker object).
- **The STU load path explains the fixup.** The chunk's payload pointers arrive
  as file offsets and are fixed up at load; the map blob carries those pointers
  (round 19) and the node record is read field by field (round 18), including the
  19-pool capacity template at `+0x20`..`+0x70` in the world record.
- **The cell container is decoded and its consumer chain is read.** The cell
  entry is `0x60` bytes; the consumer is exact; the container stage is
  implemented and the fixup verified.
- **The brush ingest is read, and the cell path is not that array:** the chunk's
  17 arrays are not the collision cell source.
- **The `0x30`-byte mesh source is the decoder's output form**, and the type-3
  shape's producers are mapped (`MeshShapeFill` and its siblings).
- **The collider surface is a shell.** The emitter - the last unread link - is the
  collider-face writer above, closed 2026-11-02.
- **Chunk kind dispatch is not the collision chunk** (`0x140c66540`): the labels
  were inverted, and the chunk that reaches movement is `pathing`, which explains
  why the 28-function producer census found no consumer.
- **The world and its pools are read; the fixture *pop* is not.**

**The classification verdict (2026-11-02): the model-mesh path is query-only, and
no read path fills the character's Domino world with the range's static
collision.** `0x142caf6c0` writes **nothing persistent** - it bounds the query
points, collects candidate triangles into an inline `0x80`-entry stack buffer, and runs
`0x142cc6740` per triangle. Its owner `FUN_14212e070` is a scene-side static-collision
**query** owner (0x18-byte entries at `+0x2b0`, count `+0x2b8`, six `0x50` bounding
volumes, a lazily built broadphase at `+0x2d8`), not the Domino world (whose `+0x2b8` is
a `0xc0`-stride pool). The character's own ingest entry `0x142cbcd40` has exactly six
callers - `0x140801c24`, `0x140ca6123` (inside `MoverAdvance`), `0x140dc6e14`,
`0x140eb7b22`, `0x140f1528b`, `0x140f17f4a` - all in the mover/AI ranges
(`0x140c`..`0x140f`), none a map loader; `RunCharacterControllerSweep`'s nine `E8` sites
are likewise all in `0x140c`..`0x140f`. The ingest chain `0x142cbcd40 -> 0x142cf35a0 ->
ShapeAddToOwner -> 0x142cd4350 -> ShapeEntryFromDescriptor` is character-only, and the
map-side producers we read (`GeometryBuild`, the brush sources) need a `C` the range does
not have.

**The sweep's world is the Domino world - no vtable, no scene owner (2026-11-02).** The
world struct's first dword is a **variant tag**: `1` selects handle `[world+0x10]` and
the `0x142cb5xxx` accessors, otherwise `[world+0x08]` and `0x142cd4fxx`/`0x142cd5xxx`.
Every accessor decodes the handle like the query driver (`slot = handle>>0x30`, rejected
>= `0x3fff`, then `*(0x1442a0bc0 + slot*8)` XOR/add decode), and `FUN_142cd4d90` walks
`[world+0x2b8]` (stride `0xc0`, next `+0x54`, link `+0x48`) and `[world+0x348]` (stride
`0x58`). All four `.pdata` chunks contain **zero indirect calls** and no call to
`FUN_14212e070`, `FUN_1421088e0`, `FUN_14210bac0`, `0x142caf6c0` or `0x142caea70`. So
**no read path inserts the practice range's static collision into the character's
world** - a scope statement, not a missing instruction: either the client receives that
collision from outside the binary (server-authoritative movement), or a system not yet
read inserts it. One unread anchor remains if the search continues: the pool-A importer
`0x1421363d1`.

**The per-model route is live (round 6, 2026-11-02).** Collision is a property of
the model. The builder is `0x14201ae60..0x14201c887` (a six-entry `.pdata` chain;
the earlier `0x14201af49`/`0x14201b1cd` were **fragment starts** inside it, which
is why the first reference search found nothing). Its root has **four `E8`
callers** - `0x142022030`, `0x1420195e0`, `0x142014b50`, `0x142015f70` (call sites
`0x142022219`, `0x14201985c`, `0x142014d07`, `0x142016129`), all runtime state-sync
functions of one collision component, two of them interface slots of the table at
`0x142f7d320` driven by the per-frame update `0x142019880`. It walks
`[model+0x140]` (tag `+0x148`), filters `[holder+0x2a] == 0`, `[holder+0x08] != 0`
and the mask word (bit 25 of `[component+0x420]` selects `+0x580` else `+0x470`),
and for each selected holder emits a Domino shape through `ShapeAddToBody`
(`0x142cb3940`) on a body from `OwnerCreateBody` (`0x142cc3d90`); mode `0` is
descriptor type 3 (the mesh, unpacked by `0x141b53af0`), modes `1`/`2`/`4` are
types 2/1/0. Read and implemented in `ow_tank::model_body` (8 unit tests; install
test `model_body_real`). **The range's plan:** 163 of 229 models carry a holder
list (279 holders, 272 mesh blocks); every mask is all ones, and the filter byte
and shape mode are at the class default `0`, so **all 272 mesh holders become
type-3 mesh shapes** over 161 models. No runtime body count has been observed -
everything above is the plan from the install's bytes plus the read filter.

**The owner id is a Domino world slot (round 7).** `0x14202f800` (no-`.pdata` leaf)
returns the `u16` at `[[node+0x620]+0x31f8]`; `OwnerCreateBody` (`0x142cc3d90`)
rejects `>= 0x3fff` and the empty slot, decodes
`(*(u64*)(0x1442a0bc0 + id*8) + 0xb3269b88d44d5fb2) ^ 0x77600ba5adcc265c`, and
allocates in `[world+0x288]` at stride `0x1c0`. That is exactly the sweep's handle
decode. The world allocator `0x142cc3c80` stores the inverse, and the two constant
sums are 0 mod 2^64, so the empty slot is `encode(0)` - `ow_tank::domino_world`
(7 tests). A node allocates **two worlds** per `0x14202c660` (`+0x31f8`/`+0x31fa`)
and creates its own static body from `+0x31f8` at `0x14202d268` (handle at
`+0x31fc`), so per-model bodies are siblings of the node's own body in the node's
world.

**The attachment gate, read field by field:** `[node+0x454]` bit `0x200` (copied
from the node creation record's `+0x10`; without it the node has no `+0x620`
record, hence no id), pending node `+0x490` promoted to `+0x250`, node `u16` at
`+0x1c` with bit `0x20` set and bit `0x40` clear, `[node+0xe8]` model object with
`+0x84` bit `0x80`, `[second+0x242]` bit 7 clear, and model `+0x28` non-null.
**None of these is model-asset data**, so whether the range's placed props pass is
the unread node-creation record - not a data test. The component is named (round
8): ctor `0x14200a9a0` (`0xad0` bytes; primary vtable `0x142f7d608`, base interface
`0x142f7d648` at `+0x20`, third vtable `0x142f7d458` at `+0x118`), registration
`0x14200bab0` (`RegisterTypeWithSize`, kind `0x14`, size `0xad0`, name decodes to
`Unknown`), type-object vtable `0x1433633c8` with slot 1 the factory `0x14200a5f0`,
pair-with-node `0x14200f840` -> `0x14201cf40(object, entity)`. **The character and
the per-model bodies share the node's world slot:** `[controller+0x1ad8]` is
written only at `0x140ca6132` from `0x142cbcd40`'s return, the mover's descriptor
`+0x46` is `0x14202f800(node)` - the same `u16` the per-model builder reads - and
`RunCharacterControllerSweep` is called with it at `0x140ee8ad1`.

**The node creation record is `WorldBase` slot 8** (vtable `0x143367630`;
`0x143367630 + 8*8 = 0x143367670`; the earlier "slot 32" measured `0x100` from a
neighbouring table base). `WorldBase` is `0x910` bytes (ctor `0x1420271d0`,
allocator `0x1420266d0`), and NodeType2's factory `0x142029f00` registers that
`0x910` class with kind `0x14`. The record is read structurally as
`{+0x10 flags, +0x18 world/transform descriptor}`; `+0x18` is read at its `+0x10`
into `[node+0x630]` (`0x14202d1c6`) and handed to the world allocator
`0x142cc3c80` twice for the two world slots, so the gate word and the node's
placement arrive in the same record. **Its producer is still the anchor.**

**Tool defect fixed, and the count pinned.** `call qword ptr [reg+disp]` has a
**disp8** form (`FF 5x 40`). The image has **0** disp32 `+0x40` call forms and
**505** disp8 byte patterns, so a disp32-only slot scan reports a false negative
for every slot below `0x80`; `dev/call_slot_scan.py` now scans both. Re-measured
2026-11-17 by `dev/corpus.py index` (decode-anchored, instruction boundaries
only): **523 `call [base+0x40]` instructions = 485 on a register base + 38 on
`rsp`/`r12`** (SIB, a stack-local call-through, not a vtable slot). Against that,
`call_slot_scan.py` finds 505 raw byte patterns and confirms 492 by back-decoding;
473 sites are in both sets, 12 are decode-only and 19 are byte-scan-only (a
`FF 5x 40` at an address that is not an instruction boundary in the linear stream
- the desync class this file warns about elsewhere). The **485** is the pinned
number (`GOLDEN_SLOT40` in `dev/corpus.py`), the base register is stored per site,
and `rax` carries 434 of them. None of the sites passes a creation record.

**Round 10-13, closed.** The support-point hull is exact and the GJK accept is read
- all mesh cases agree; the 4-simplex `0x142cc7740` is read and implemented; two
false leads were removed. The evaluator runs end to end offline on a built world
(the key byte is the constant `0x26`), and `crates/ow-tank/examples/mesh_world_dump.rs`
runs the real geometry.

**The placeable transform is read and applied (round 20, 2026-11-06).** The
builder's second argument is the **0x300-byte scene component** (ctor
`0x141ff90e0`, kind `0x14`, vtables `0x1433632e0`/`0x143363320`), attached to the
node's component list `[node+0x520]`/`[node+0x52c]`; its vtable `+0x20` slot is
`0x142003720`, which copies three quads out of the component's instance data
(`+0x160` position, `+0x150` scale, `+0x140` quaternion) and hands them to
`0x142000620`, the writer of `+0xd0`/`+0xe0`/`+0xf0`. The map chunk carries the
same triple per placed model (`ModelGroupEntry`), and the probe reproduces the
client's answer with all 3,017 instances placed. The 13 placeable kinds carry no
collision component, matching the collision component attaching at the node.

**Next for this item:** (a) the record's producer, now constrained to a writer that
supplies a Domino **settings** description with the flags word; (b) a Rust
implementation of the four-pass driver, so the probe's oracle can become a
`fn/CandidateHitPolicy` unit; (c) the geometry's variant table for negative ids;
(d) the **serialised** mapping from the `STUModelComponentInstanceData` stream to
the `(position, scale, quaternion)` triple - the client reads it through the
component's accessor, so a Rust reader that wants the component's own value rather
than the map chunk's must read `m_pose` (class `0x936A1A00`, not in the reference
class list).

### The character's own shape: a capsule, and both links are closed (2026-11-07)

`ow_sim::walk`'s `0.35` m sphere is a **declared proxy**. The read that replaces
it is complete on the shape side; what is left is three runtime scalars.

**The shape is a capsule, not a sphere.** The chain is `0x142cbcd40` (record) ->
`0x142cf5440` (`Alloc(0x590)`) -> `0x142cf35a0` (descriptors) -> `0x142cc3f50`
(owner pool) + `0x142cd4ef0` -> `0x142cb7f10` `ShapeEntryFromDescriptor`. The record
builder `0x142cbcd40` was read in full: the mode at `+0x00` is **always `0`** (it
writes `local_b8[0] = 0`), so the character always takes the shape-add path and
never the body path.

**Where the capsule comes from (all read).** `0x140ca5db0` is the single caller of
`0x142cbcd40`; it builds the `0x60`-byte source from the mover object and
`0x142cbcd40` copies it field for field. The capsule is `A = (0, r, 0)`,
`B = (0, r + d, 0)` with

- `r = max(0.02, [mover+0x5a4])`,
- `d = max(0.1*r, [mover+0x5a0] - ([mover+0x5a8] + 2*r))`,

so it is a **vertical capsule of radius `r` spanning `y` in `[0, 2r + d]`**, in the
character's local space, with the lower sphere centre `r` above the origin.
`record+0x30` carries `r`; `record+0x10`/`+0x20` carry `A`/`B` as `vec4`.
`record+0x40` is the mover's world point and `record+0x50` is the constant
`(0,0,0,1)`; `record+0x80` is `{shape id at +0x46 of the source, 0x10b9 or
0x10a1}` and `record+0x88` is `0x3fd55555` (`1/1.5`); `record+0x98` is the physics
object pointer.

**The type-1 element (link 1, closed).** `ShapeEntryFromDescriptor` does write
`entry+0x24`: it calls `ShapePoolAllocType1(world+0x2e8)`, stores the index, and
fills the `0x30`-byte element directly with `{P0, P1, radius}` from descriptor
`+0x70`/`+0x80`/`+0x90`, plus `entry+0x5c` = the radius and `entry+0x60` =
`max(|P0|, |P1|)`. The type byte is at **descriptor `+0x67`** (the builder writes
`0x0100` at `+0x66`), which is what selects this branch. `entry+0x20` = the type,
`entry+0x24` = the index.

**The radius (link 2, closed).** `record+0x30` -> descriptor `+0x90` -> element
`+0x20`, which is exactly where `0x142ccd7b0` reads it.

**The descriptor is two structs, not one.** `0x142cf35a0` builds an **owner**
descriptor `{+0x00 qword, +0x10 quad, +0x20 quad, +0x30/0x32 u16}` for
`0x142cc3f50` and a **shape** descriptor - the generic `ShapeEntryFromDescriptor`
source - for `0x142cd4ef0`. Modelling them as one struct with the kind at `+0x34`
was wrong; `crates/ow-tank/src/character_collision.rs` now models both and its 10
tests pin every offset.

**The values (closed 2026-11-07).** The three mover scalars are copies of
`STUCharacterMoverComponent` fields: class `+0x78` `0x1972C687` (extent, maxed by
`ConstructMoverBody` against `2.1 * radius + offset`), `+0x7c` `0x7A70E3E3` (**the
radius**) and `+0x80` `0x4A576BC2` (the height the segment is derived against).
`ow_tank::character_collision::capsule_from_mover` is the client's construction and
`ow_tank::entity::mover_capsule_of` reads it per hero; the install test
`every_hero_declares_a_collision_capsule` measures 54 playable heroes (37 at
`0.5 / 1.5`, 15 at radius `0.7`, two outliers, and one landing exactly on the
`0.1 * r` floor). On the query side, `ow_sim::walk::World::sweep_capsule` sweeps
that shape through the verified mesh leaf (`collide::mesh_sweep_with_points`
supplies the two centres).

**The step limits (closed 2026-11-07).** `ConstructMoverBody` (`0x140ca9730`)
stores the mover's vertical step range at `+0x688`/`+0x68c`:
`min = -max(c84 + c8c, c78 + c80)` and `max = max(0, 2 * c_a4)`, with both capsule
extents maxed first. `ow_tank::character_collision::step_limits_from_mover` is
that construction, `ow_tank::entity::mover_step_limits_of` reads it per hero (36 of
54 at `2.5 / 1.0`, the large ones at `2.8 / 1.0`), and `ow-client`'s floor probe
now uses it instead of an invented `1.5` m. The second capsule triple
(`0x84`/`0x88`/`0x8c`) is crouch-sized (`1.3 / 0.5 / 0.25`) but which state selects
it is still unread.

**The capsule is now swept (2026-11-11).** `ow-client`'s walk no longer calls the
sphere form. `ow_sim::walk::Capsule` carries the shape, `advance_capsule` and
`snap_to_floor_capsule` are the capsule's two queries (the same fold, the same
depenetration, the same slide - only the shape in the query differs), and the
walker's position is the capsule's **origin**, at its feet. A picked hero's own
capsule comes from `ow_tank::entity::mover_capsule_of`; a launch with no pick uses
the install-wide common values (`extent 2.0`, `radius 0.5`, `offset 0.5` -> `r =
0.5`, `d = 0.5`, height `1.5`). Five units in `ow-sim` pin the difference, and
`crates/ow-client/tests/walk_real.rs` pins the walk's numbers on the install.

**What is still open.** The same two stages as section 6: the runtime's own
depenetration (`0x142cd4610` and the contact collection behind it) and the pair build's
world structures. The Domino solver `0x142cf3f80` is read on the shape side and on the
resolve loop - it iterates the entry's paired shapes (`0x142cd4d90`, the pair getter
`0x142cbb260`), collects contacts and resolves with `0x142cd5270` until the **squared**
correction is below `eps = 0.005` (the bound is the sweep block's `+0x1c`, which the
advance fills from `step_state[0x94]`), with the resolved position at `body+0x620` and
the iteration count at `body+0x664`. **The client's resolve has no slide**: it puts the
body where it was asked to go and lets the Domino runtime push it out. So the walk's
`8 m` grid, its slide and its floor stage remain declared deviations - and the slide is
now known to be the *wrong* rule, not just a different one.

## Tokens dropped with the narrative

Kept here so they stay greppable; the sentences that carried them are in git
history (`git log -p -- docs/archive/open-questions-2026-11-19.md`).

`0x06A1888C`, `0x0d0000000000078c`, `0x14034af00`, `0x14054a010`, `0x14077b5e0`, `0x141bce330`, `0x141c5b950`, `0x141ff57f7`, `0x141ff90d0`, `0x141ff9750`, `0x14202c6e4`, `0x142075d00`, `0x142076ab0`, `0x14212c210`, `0x142136160`, `0x14213a6aa`, `0x14213a71a`, `0x14213ad6b`, `0x14213b8bd`, `0x14213b995`, `0x14213bf60`, `0x14213bfd0`, `0x1421a45b0`, `0x1421bc930`, `0x142cae600`, `0x142cba920`, `0x142cbacc0`, `0x142cbb020`, `0x142cbb300`, `0x142ccad80`, `0x142ccbc17`, `0x142ceca00`, `0x143395050`, `0x143829a20`, `0x143aa51b8`, `0x14473d368`, `0x9199bf6b`
