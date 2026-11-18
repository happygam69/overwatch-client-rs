# Collision parsing: what we do, what the client does that we do not, and what is proven

Audit date: 2026-11-06. Every address is a current-image address in
`dev/ghidra_run/owmod_clean` / `Overwatch.exe`.

This file answers three questions for the collision data path only (bytes on
disk -> meshes -> query):

1. what our code parses and what it refuses;
2. what the client's own code does at each stage that our code does not do;
3. which stages are *proven* (differential against the client's bytes) and
   which are only *read*, *measured* or *inferred*.

Nothing here changes code. Where this audit disagrees with a doc, the doc is
named so it can be fixed.

**Thinned on doc passes 2-3 (no new claim).** §1's stage-by-stage walkthrough and
§3-§5 are gone; §2's ranked gaps, §2.8's stricter-than-the-client list and §6's code
defects are kept whole, because they are what the audit found. The gap table in §2.1
carries the same routes and verdicts.

---

## 0. The pipeline, and where our coverage stops

```text
MAP_CHUNK_COLLISION (kind 0x11) / additive (0x10)     MAP_CHUNK_PATHING (kind 0x12/0x23)
  0x38 header + A[0x58] + B[0x38]                         STUD -> STU_9199BF6B -> 220 cells x 17 arrays
  FUN_142e492a0 : fixup only                              MapChunkCellBytesFixup 0x141ff51a0 : fixup only
        |                                                        |
        |  NO CLIENT CONSUMER FOUND (open)                      |  NO CLIENT CONSUMER FOUND (open)
        v                                                        v
  collision_level.rs: one prebuilt BVH (inference)         collision.rs: cells kept as 17 opaque slices
        |                                                        |
        +------------------+     +-------------------------------+
                           |     |
  MODEL asset: STU_537E56E4 holder meshes (read route)   BRUSH route (node type 2 / GUID type 0x0A)
  model_body.rs -> mesh_shape.rs -> mesh_world.rs          brush.rs -> brush_mesh.rs -> brush_convert.rs
        |                                                        |
        |  type 3 mesh, arrays as stored (client converts none)  |  shell thickening = collider.rs::shell
        v                                                        v
  ow_sim::collide::mesh_sweep (0x142caed30)  <- verified       MeshToColliderFaces 0x142cf2010 (read)
        |                                                          |
        v                                                          v
  hit record -> ow_sim::walk / ow-client                      *** our coverage ENDS here ***
                                                             0x14213acf0 / 0x14213a510 ingest, 0x14213c240
                                                             accept, 0x1421360a0 entry, 0x14213d0b0
                                                             finalize, ShapeAddToBody: all unimplemented
```

Two independent producers of collision geometry exist in the client and we
implement the *second half of one of them*, plus a scene-side query path that the
character sweep does not even use. The gaps are listed in section 2.

---

## 2. What the install does that our parsing does not — ranked

### 2.1 The second and third collision-entry producers (biggest gap)

`docs/formats/maps.md` and `character-controller.md` name `GeometryBuild`
(`0x14213c440`) as *the* collision producer. There are at least three appenders, and
we implement only the second half of the first:

| route | entry point | what it does | ours |
|---|---|---|---|
| A | `0x14213c440` node-type-2 build | brush tree -> mesh -> `MeshToColliderFaces` -> BVH, appends a `0x60` cell at `geometry+0x108` (`0x142136010`) | brush->mesh yes, shell yes, BVH partly (`BuildBvh` verified, adjacency missing), ingest **no** |
| B | `0x14213acf0` over the source array at `geometry+0xb0` (stride `0xb0`) | per source: guards, chord test, per-node distance clamp, `BrushTreeToMesh`, accept test, `0x100`-byte sector entry at `geometry+0x118` (`0x1421360a0`) | **nothing** |
| C | `0x14213a510` `AppendCollisionEntryFromBrushSource` | prebuilt brush -> `0x100` entry, GUID type `0x0A` gate | **nothing** |

Route B, decompiled in this audit (no address of it appears in any `.rs`), in order:

1. **Source guards.** `geometry+0x28 <= source+0x28`, `source+0x34 == 0`,
   `source+0x24 == 0`.
2. **Chord test** `0x142cee720` -> `0x141b33060` (a `0x30`-byte object) ->
   `0x142d19ce0(object, source)` and on success `0x142cee360(object)`. If it fails
   the whole source is skipped.
3. **Per node** (`0x28` stride) a distance is chosen: `geometry+0x2c` when the
   node's `+0x20` index is `-1`, else the float at `vertex + 4` of the record
   `*(source[0]+0x10) + idx*0xc`, then clamped against the source's float at
   `+0x20`. If both are `>= 0` the distance is the smaller one and the "exactly
   zero" byte (`+0x24` of the entry) is `1` when that value is `0` **and**
   `geometry+0x30` is `0`; if the larger is `< 0` the distance becomes `-1.0`; a
   negative pair frees the node.
4. `BrushTreeToMesh` per node, then the **accept test** `0x14213c240` - a two-stage
   filter: `0x142cf1160(ctx, mesh, 0x10, geometry+0x24 ^ 0x80000000)` clips/merges
   the mesh (the XOR flips a float's sign bit, so the second argument is a negated
   distance/limit), then per produced polygon `0x142cd75d0(ctx, mesh_vertices +
   idx*0x10, count, geometry+0x20)` builds an **extruded prism**: `2n` vertices at
   `p +/- (0,0,radius)`, a `2n`-normal array with the `0x80000000`/`-1.0` seed lanes,
   a `2n*6` index array with the `1, 0xff` record form, and a `2n+2`-entry offset
   array. If no polygon survives the arrays are freed and the mesh dropped.
5. **The `0x100`-byte entry fill** at `geometry+0x118`: node transform (0x20 bytes),
   `+0x20` distance, `+0x24` the "exactly zero" byte, `+0x28` a value derived from
   the mesh, `+0x30`/`+0x34` the accepted polygon array and its count, the four
   extrude arrays at `+0x40`/`+0x50`, the entity words at `+0xc0`/`+0xd0`, the `u16`
   id arrays through `0x142139080`, an array copy through `0x141c66b30`, and a
   two-lane `rsqrtss` normalisation written back at `+0xd0`/`+0x34`.
6. `GeometryFinalize` (`0x14213d0b0`) then remaps every `u16` through `0x142cee0e0`
   and calls `ShapeAddToBody` with the constant package (`100.0`, `1.0`, `0.1`,
   `FLT_MAX`, `0xffff0000`, `0x3000100`).

We have the brush *records*, the vertex decode, the ring builder and the mesh
conversion - the steps before this pipeline - and none of the pipeline itself. So
for a real map's brush collision we would emit **the wrong geometry**: the client
extrudes each accepted, clipped polygon by `geometry+0x20` and drops polygons the
accept test rejects; we would take every triangle of the raw mesh.

### 2.2 The cell (pathing) 17-array semantics

Nothing reads the 17 arrays. If the map's navigation/pathing collision really is in
there, we cannot build it. This is the item `docs/open-questions.md` item 6 calls
the "chunk decoder", and it is the one parse stage with **no code at all** on our
side - not a partial implementation.

### 2.3 The collision chunk's non-BVH data

The sector array (`0x58`, 36 elements on the range) has four runs we only measure:
12-byte vertices, 1-byte attributes, 16-byte records, 4-byte indices
(`docs/formats/maps.md`). We do not decode them, and the client has no reader we
could follow. Additive collision (`kind 0x10`) goes through the same fixup but was
**never opened on a sample** (`chunk-kinds.md` section 6.3), so we do not even know
whether its `count_b` is 1 - which our level parser requires.

### 2.4 The C descriptor (model collision) - the two open links

`C` is class `0x564B1018`; the instance-point array is field `0x88FCECD7` at
`C+0x90` read through `C+0x98`/`C+0xa0`; seven type-`0x112` assets are decoded and
their 4-point rings pinned through the brush builder. Open: **the writer of
`[node+0xe8]`** (the object that owns `+0x48` -> `C`) and **the writer of
`[geometry+0x88]+0xe0`** (the ring's scale). Both were searched with
displacement/GUID-resolver intersections and found zero matches; the scale is the
reason every decoded ring sits at the clamp floor.

### 2.5 Filter/descriptor fields that decide what a query sees

`model_body` stops before the descriptor's `+0x00`/`+0x10` bounds quads, its filter
words, and its `+0x5c..+0x62` ids. We substitute all-ones. Also missing: the
entity's placement transform (`+0xd0`/`+0xf0`, writer open). On the practice range
these are inert; on any map with layered collision they are the difference between
hitting a wall and walking through it.

### 2.6 Narrowphase coverage -> parsing coverage

Types 2 and 4+ are read but unimplemented, so a parsed shape of those types cannot
be queried. Conversely the practice range is entirely type 3, which is why this has
not blocked the walk.

### 2.7 Non-mesh shape modes are silently dropped

`range_world.rs:394-397` keeps a holder only when its shape mode maps to
`Shape::Mesh` (mode `0`, descriptor type 3). The client's mapping in `0x14201ae60`
is `0`->3, `1`->2 (convex hull), `2`->1 (capsule), `4`->0 (sphere, and it also
creates the second body). Every other mode is skipped with no log line. On the
practice range all 272 mesh holders are mode `0`, so there is no loss today - on any
map with capsule/sphere/point-cloud holders our world is silently missing that
collision, and the only reason it could not be swept anyway is that types 2 and 4+
report `UnreadType` (2.6). Two gaps that mask each other; worth one line in the load
report so the next map's miss is visible.

### 2.8 Where we are *stricter* than the client (a 1:1 risk, not a gap)

- negative `count_a`/`count_b`: client no-ops, we error;
- cell boundaries must be sorted and tile the block list: client reads them
  unchecked; we reject;
- level mesh: exact tiling, root box sane, every corner in range; client does not
  check any of that (it has no reader at all here);
- `count_b != 1` on a collision chunk: client would fix up all of them, we refuse
  the payload.

Guards are good engineering; they are not 1:1. For every one of these, a real
payload the client accepts would make our client fail. Worth an explicit decision in
`docs/deviations.md`.

---

## 6. Code defects found while auditing (not doc bugs)

These are in the source, not the prose. All six were re-checked by hand.

1. **`domino_world::WORLD_TABLE = 0x1442_0bc0` is the wrong address.** The client's
   table is `0x1442a0bc0` (read from `OwnerCreateBody` `0x142cc3d90` and the
   allocator `0x142cc3c80`); the constant is `0x14420bc0`, `0x9000` low. It is
   currently **unused** (one declaration, no reads), so nothing misbehaves - but it
   is a wrong address sitting in source under a doc comment that quotes the right
   one, which is the trap the address rule exists to prevent. Fix the literal or
   delete the constant.
2. **`mesh_shape::array_header` does not implement its own rule.** Its body is
   `let _ = header_offset(slot[1]); header` - it ignores the tag at `slot[1]` and
   returns the caller's `header` unchanged. The tag rule is real (disassembled
   `0x141b53a90`: `cmp [rdx+0x10],1` / `lea rax,[r8+8]` / `cmovnz`), and
   `header_offset` models it, but this function does not apply it. It is **unused**
   (one definition, no calls), so the parsed blocks are unaffected. Either read the
   header at `slot[0] + header_offset(slot[1])` or delete it; a
   documented-but-inert function is worse than none.
3. **`collider::build`'s doc names a variant that does not exist:**
   "*... returns [`Unread::BinCost`]*" (`collider.rs:321`) - the enum has no
   `BinCost`. The link does not resolve, so the one place the code says *why* a path
   is unread points at nothing.
4. **`model_collision`'s module doc links `[instance_array]`,** which is not an item
   in that module (the type is `ArrayRecord`, the rule is the tag rule). Broken
   intra-doc link.
5. **`ow_tank::brush` has no production consumer.** `Brush`, `build_from_instances`
   and `rings` are exercised by unit tests and `tests/brush_real.rs` only; nothing in
   `range_world`, `ow-sim` or `ow-client` calls into the module. The brush route's
   *input half* is proven and wired to nothing - consistent with 2.1, and worth
   stating plainly in its module doc.
6. **`ow_sim::walk` runs on fitted numbers that no doc lists.**
   `SLIDE_ITERATIONS = 3` (`walk.rs:70`), `WALKABLE_SLOPE = 0.7` (`:87`), the
   `normal[1] > 0.5` ground threshold (`:282`, `:382`) and the `1e-6` residual break
   (`:336`). The client's iteration cap is `step_state+0x94` clamped by
   `body[0x1a88]`, and its contact response is the unported Domino pair bookkeeping.
   `docs/open-questions.md` 1b declares the slide and `GRAVITY` as non-client but does
   not name these four numbers; `docs/deviations.md` has no row for them. For a live
   path this is the most consequential honesty gap in the collision set: the walk is
   exact until the first contact and fitted afterwards.

## 7. How to reproduce this audit

```bash
python dev/verify_harness/cli.py MapChunkCellBytesFixup
python dev/verify_harness/cli.py MeshSweep
python dev/verify_harness/cli.py list            # every unit id

# the emulator oracles (need dev/data/offline_recover/module_offline.bin)
python dev/brush_mesh_oracle.py
python dev/mesh_support_diff.py

# install-side collision numbers (read-only)
cargo test --release -p ow-tank --test chunkkind_real -- --nocapture
cargo test --release -p ow-tank --test collision_level_real -- --nocapture
cargo test --release -p ow-tank --test range_world_real -- --nocapture
```

## Tokens dropped with the narrative

Kept here so they stay greppable; the sentences that carried them are in git
history (`git log -p -- docs/archive/collision-audit-2026-11-06.md`).

`0x14201c507`, `0x14201c817`
