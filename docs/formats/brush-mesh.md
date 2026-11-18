# The brush → mesh walk

`BrushTreeToMesh` (`0x142cf23c0`) is the only place a brush becomes triangles.
This page records the **hull stage**, the **status tree** (insert fixup, erase
and rebalance, both rotations, the three-way insert key), the **six op bodies**,
the **emission** (ear predicate, clipping tail, face writer) and the **model
descriptor `C`** the whole route starts from (encoding read, class open). All of
it is implemented in `ow_tank::brush_convert` + `ow_tank::brush_mesh`, and all
four pinned meshes reproduce bit for bit against the client's own code under the
emulator.

It continues [`brush-collision.md`](brush-collision.md), which stops at the
per-node op classification. Addresses are `0x140000000` + RVA. Evidence class is
marked per claim: **decompiled** (read from `owmod_clean`), **assembly** (from
the instruction stream / flat map), **emulated** (the client's code run under
`dev/verify_harness/emu_oracle.py`, output pinned), **install** (measured on the
operator's installation).

## Status

| brush | client output (vertex, half-edge × 3) | port |
|---|---|---|
| square ccw | `(3,−1,0,−1,1,3)`, `(3,2,1,−1,2,−1)` | exact |
| triangle ccw | `(2,−1,0,−1,1,−1)` | exact |
| five-point L | `(5,−1,0,−1,1,3)`, `(5,2,1,−1,2,10)`, `(3,−1,4,−1,5,9)`, `(3,8,5,5,2,−1)` | exact |
| five-point arrow | `(3,6,0,−1,1,3)`, `(3,2,1,−1,2,−1)`, `(0,0,3,−1,4,−1)` | exact |

The L is the strong case: a reflex corner, two ear clips, both re-tests, the
ear-list repair, and interlocking marks (`2`, `10`, `9`). The square pins the
three-node chain path; the arrow pins op-5 re-close, the op-2 splice, the
four-hull chain and the last-three fan.

Four inputs are refused as `Error`, never a mesh: a clockwise ring and a
two-node ring (both fault at `0x142cf265f`), a two-ring brush whose chains do not
fill the allocation (`0x142cf0b6b`), and the `+0x58 == 0` emission variant
(`FUN_142cef7f0`), which is read only structurally.

`C`'s instance **encoding** is read; `C`'s **class** is not (see the last
section).

## The shared context (decompiled)

`BrushTreeToMesh(out, args)` builds one stack context and passes it to every
callee. `args[0]` is the `0x28`-byte brush snapshot record
(`{vertices, nodes, u32 vertexCount @ +0x10, u32 nodeCount @ +0x14, u32 root @
+0x18, u32 pad, u32 index @ +0x20}`); `args[1]` is an arena, `0` meaning "use the
image's global allocator" (`0x142cadee0` / `0x142cadf00`); `args[2]` is the
emission variant, stored in the context at `+0x58`.

The context is a stack struct of 18 fields; `ow_tank::brush_mesh::Context` is
the same layout. Six arrays, each preceded by its count where it has one:
workspace vertices (`0x30` bytes each, count = node count), hulls (`0x60`,
`3 × triangles`), faces (8, one hull pointer), the sorted vertex-pointer array
(8), edge pairs (`0x10`, node count) and groups (8, the first hull of a chain).
Then `+0x30` u32 mesh vertex count, `+0x34` next free hull index (starts at the
node count), `+0x38` face counter, `+0x3c` group counter, `+0x40` hull count =
`3 × triangles`, `+0x44` node count, `+0x48` triangle count, `+0x4c` op-dispatch
index, `+0x50` the status-tree root (ops 0/1/2/4 and the lookup `0x142cefd70`),
`+0x58` the emission variant, `+0x5c` ring count from the `next_ring` walk.

Two counts stated exactly: the **triangle count is `nodeCount − 2 + 2 × rings`**,
and the mesh **vertex count is the node count**, not the brush's vertex count — a
source brush can have more nodes than vertices and the workspace array is sized
from the node count. `GeometryBuild` (`0x14213c440`) stores `1` in the word just
past its two-word argument struct, so the node-type-2 route uses the **non-zero**
emission variant; the other brush appender's value is not read.

## The hull stage (`0x142cf0360`) — read and implemented

One workspace vertex and one hull per ring node, in ring-walk order.

- Rings are walked from `record+0x18` (the root) through each node's `+0x04`
  (`next`) until the walk returns to the ring's first node, then from that node's
  `+0x10` (`next_ring`) to the next ring, `−1` ending the list. The global index
  is the ring-walk position and indexes all five arrays.
- The **workspace vertex** (`0x30`) is `{x: i64; y: i64; divisor: i64}` — a
  straight copy of the brush vertex record's first `0x18` bytes — plus the owning
  hull pointer at `+0x20` and the op at `+0x28`. `+0x18` is left uninitialised.
  The position is **not** decoded here: `BrushTreeToMesh` overwrites the first
  `0x10` bytes with `0x142ced510`'s `vec4` afterwards, which is why this stage's
  comparator works on integers.
- The **hull** (`0x60`): `+0x00` parent, `+0x08`/`+0x10` children, `+0x18`
  colour (zero here; ops 0/1/2/4 fill it), `+0x20` twin (zero until the emission
  pairs a half-edge), `+0x28` `prev`, `+0x30` `next`, `+0x38` the workspace
  vertex, `+0x40` the closure pointer (zero), `+0x48` this node's edge pair;
  `+0x50`/`+0x58` are the emission's scratch ear list.
- `prev` starts at `max(0, i − 1)` and `next` at `min(nodeCount − 1, i + 1)` over
  the **global** index; then each ring's ends are closed (first hull's `prev` =
  ring's last hull, last hull's `next` = ring's first). A one-ring brush is a
  plain cycle; a multi-ring brush is several cycles joined only by `next_ring`
  order.
- The **edge pair** (`0x10`) is `{i32 x; i32 y; i32 prev_x; i32 prev_y}` from node
  `+0x14`/`+0x18`/`+0x1c`/`+0x20` — the edge this node starts, already in the
  ordering pass's order.
- The **op** table has **four** rows: own = predecessor = `1` → **op 2**; the two
  cross products

  ```text
  cross1 = (py − y) · (x_p − px_p) − (y_p − py_p) · (px − x)
  cross2 = (y − py) · (px_p − x_p) − (py_p − y_p) · (x − px)
  ```

  where the unsubscripted names are this node's `+0x14…+0x20` and `_p` its ring
  predecessor's. Each parenthesised difference is a **32-bit** subtraction
  sign-extended to 64 bits, the products are subtracted in 64 bits, and the test
  is `> 0` (the client widens to double and compares with `0.0`, same answer at
  this width). `own = 1, predecessor = 0` → op 4, or op 0 when `cross1 > 0`;
  `own = 0, predecessor = 1` → op 5, or op 1 when `cross2 > 0`.
- Finally the pointer array is sorted by the image's `std::sort`-shaped
  `0x142ceeb40` with comparator `0x142ceee80`; `+0x4c` is zeroed and `+0x58`
  written from `args[2]`.

The sort key `FUN_142ceca80` (`0x142ceca80`) compares two vertices as the exact
rationals `x / divisor`, `y / divisor` with products in **signed 128 bits**
(`SEXT816` of each `i64`, so `divisor · y` cannot wrap) and flips the answer when
the divisors' sign bits differ. **`y` descending, then `x` ascending.**
`FUN_142ceee80` answers `true` for the raw `1`, and an equal key falls back to
comparing the two workspace vertices' **addresses**; the array is filled in ring
order at a `0x30` stride, so address order is index order and the comparator is a
**total order** — the sorted sequence is unique, so `sort_by` reproduces it.

`dev/brush_mesh_oracle.py` runs `0x142cf0360` under the emulator on four synthetic
brushes (square, triangle, two-ring, five-node zigzag) and prints the workspace
vertices, ring links, edge pairs, per-node op and sorted order; the seven unit
tests pin that output field for field, including all six op classes (square 2, 1,
3, 0; two-ring 0, 5, 4, 1, 3; zigzag 2, 1, 0, 5, 4).

## The six ops (decompiled + assembly)

`BrushTreeToMesh` dispatches on each node's op **in sorted order** — the ops
apply in sweep order, not ring order. Every op receives the workspace vertex and
reaches its hull through `+0x20`. Three arrays grow as the ops run: two hulls per
allocation (`+0x34 += 2`) and one face slot per triangle (`faces[+0x38] = …`).
Nothing else in the walk allocates.

The **splice** shared by ops 1, 2, 3, 4 and 5 allocates two hulls `A`, `B` at
`+0x34` and `+0x34 + 1`, zeroes their tree links and colour, twinning them, gives
`A` the current node's workspace vertex and `B` the **closure's**, and rewires
four links after reading `C.prev` and `h.prev` into locals first:

```text
A.next = C            C.prev = A
A.prev = h.prev       h.prev.next = A
B.next = h            h.prev = B
B.prev = C.prev       C.prev.next = B
```

So the pair is threaded between `h.prev` and `C`: `h.prev → A → … → C` and the
stub `h → B → (old C.prev)` replace the edge that ran into `h`. That is why a
spliced hull's `prev` becomes a fresh hull while its `next` is untouched, which
the face writer depends on.

| op | body | rule |
|---|---|---|
| 0 | `case 0` of `0x142cf23c0` | insert the hull into the status tree (`FUN_142cf07d0`, intrusive red-black, geometric compare) and set its closure `+0x40` to **itself**. No allocation, no splice. The "start" vertex: the node begins an edge running to its right. |
| 1 | `case 1` | `C = h.prev.closure`; if that vertex's op is 5, splice with `C`; then **erase `h.prev`** — the hull saved *before* the splice — from the tree (`FUN_142cf0cc0`). The closure is not re-set. |
| 2 | `case 2` | `C = h.prev.closure`; splice if its op is 5; then **erase `h.prev`, insert `h`**, and `h.closure = h`. |
| 3 | `case 3` | `T = lookup(vertex)` (`FUN_142cefd70`); `C = T.closure`; splice and `T.closure = A` if its op is 5, **otherwise `T.closure = h`**. No insert, no erase. |
| 4 | `case 4` | save `h`; `T = lookup(vertex)`; splice **unconditionally** (no op-5 test); `T.closure = A`; then insert `h` and `h.closure = h`. |
| 5 | `FUN_142cf01b0` (`0x142cf01b0`) | `C = h.prev.closure`; splice if its op is 5; **erase `h.prev`**; then `T = lookup(vertex)` again and, if `T.closure`'s op is 5, splice a **second** pair and `T.closure = A'`, otherwise `T.closure = h`. The only body allocating **four** hulls. |

Ops 1, 2 and 5 all read the **`+0x28`** (`prev`) link, not `+0x30` — superseded an
earlier pass. That is invisible until an op splices: on the arrow the client's op
2 splices, and erasing `h.next` instead of `h.prev` keeps a different tree node,
so no closure points at an op-5 vertex and the splice never fires. Hooking the
client's call sites settles it — `erase(hull2)` from op 5 on hull3
(`hull3.prev`) and `erase(hull4)` from op 2 on hull0 (`hull0.prev`) — and the ring
is `0 → 1 → 2 → 6 → 0` with twins `5/6`. The tag values were read too (8 on four
hulls, untouched on the fifth), which disproved the collinearity hypothesis.

Read carefully:

- `lookup` (`FUN_142cefd70`, `0x142cefd70`) binary-searches the tree keyed by the
  workspace vertex: at each hull it compares with `FUN_142cecb60` and descends
  `+0x08`/`+0x10` on the sign, returning the last hull visited (the loop runs to a
  null child, so it always answers the nearest node, never "not found").
- `FUN_142cecb60` is a side-of-edge predicate: for edge points `A`, `B` and the
  vertex's `{x, y, divisor}` it answers the sign of `(B − A) × (P − A)` with `P`
  read as `(x / divisor, y / divisor)`, formed as
  `(P.y − A.y)·(B.x − A.x) − (P.x − A.x)·(B.y − A.y)` after multiplying through by
  the divisor, in **signed 128 bits**, then multiplied by the divisor's sign.
  `FUN_142ceca20` (`0x142ceca20`) is the same record's equality test.
- **The tree ordering is read.** `0x142ced450` is a 13-byte argument-reorder thunk
  (swaps `rcx`/`rdx` and jumps) into **`FUN_142ced380`** (`0x142ced380`, 170 B, a
  real `.pdata` function), and `0x142cecb10` is a **no-`.pdata` leaf** (one of the
  226 in this image, [`../ghidra-project.md`](../ghidra-project.md)) decoded
  linearly from the flat map. `FUN_142ced380(a, b)` answers *"does `a` sort
  before `b`"*:

  ```text
  dy = b.div·a.y − a.div·b.y
  dy > 0  -> "same sign bit on a.div and b.div"
  dy < 0  -> "different sign bits"
  dy == 0: dx = b.div·a.x − a.div·b.x
           dx < 0 -> "same sign bit"     dx > 0 -> "different sign bits"
           dx == 0 -> false
  ```

  So `y` descending, `x` ascending — the hull stage's order — with the sign-bit
  normalisation that makes a negative divisor meaningful. The thunk makes the
  insert read backwards: `0x142ced450(X, Y)` **is** `FUN_142ced380(Y, X)`.
  The insert's key (`FUN_142cf0900`) is a three-way choice on the two hulls'
  *representative* points (a hull's representative is the lesser of its own vertex
  and its `+0x30` neighbour's under `FUN_142ced380`): same rational point
  (`FUN_142ceca20`) → `cross(pair[0] − pair[1], new_pair[1] − pair[1]) < 0`
  through `0x142cecb10`; the node's representative sorts first →
  `sign(cross(pair[0] − pair[1], other − pair[1])) == 1` through
  `FUN_142cecb60`; otherwise the same predicate on the **new** hull's pair with
  the opposite sign. `true` descends right (`+0x10`), `false` left (`+0x08`).
  `0x142cecb10(A, B, C)` on three `i32` point pairs answers `−1` when
  `(C.y − A.y)(B.x − A.x) − (B.y − A.y)(C.x − A.x) > 0`, `+1` when `< 0`, `0` when
  `= 0`.
- **The insert fixup** (`FUN_142cf07d0`, `0x142cf07d0`): colours **1 = black,
  2 = red**; the loop stops at a black parent; the uncle case blackens parent and
  uncle and reddens the grandparent; the rotation branch sets the (possibly
  re-pointed) `x` **black** and the old grandparent **red** (`0x142cf1060` left
  rotate, `0x142cf10a0` right rotate). Textbook.
- **The erase** (`FUN_142cf0cc0`, `0x142cf0cc0`, rebalance `FUN_142cefe30`,
  `0x142cefe30`) is read from the instruction stream, because its decompile drops
  the rotation call arguments. Textbook four cases (root pre-fix, leaf, one child,
  two children via the successor) plus the standard `(x, sibling, parent)`
  rebalance; every path ends by refreshing the root slot from the parents, which
  **is** the client's root update and why the rotations never touch it. It clears
  **only** the four tree fields of the removed hull (`+0x00`, `+0x08`, `+0x10`,
  `+0x18`); ring links and vertex survive because the emission still walks them.

Two consequences: the ops never *unlink* a hull — "erase" removes it from the
status tree while the ring keeps every node, which is why the ring the emission
walks is several chains; and a hull's `+0x20` twin is written **only** by the
splice and the emission, so an untwinned edge is **open** and becomes `−1` in the
triangle record.

## The emission

After the ops, four more things happen.

1. **Clear.** Every hull's `+0x40` is set to `0` for `0 … nextFreeHull − 1`.
2. **Group.** For each hull index in order, a `+0x40` of `0` makes it a group
   (`groups[g++] = &hull[i]`) and the chain reachable through `+0x30` is marked by
   writing the face array's base pointer into `+0x40`. A group is one closed chain
   — one ring after the ops cut it, or the whole ring when they cut nothing.
3. **Decode.** For each of the `nodeCount` workspace vertices, `0x142ced510`
   writes the position `vec4` over the first `0x10` bytes — the only place the
   quantised record becomes a coordinate, and it happens **after** the sort and
   the ops, so every op key is an integer.
4. **Triangulate one group at a time**, variant chosen by `+0x58`: `== 0` →
   `FUN_142cef7f0` (`0x142cef7f0`); otherwise → `FUN_142ceeee0`
   (`0x142ceeee0`), the one `GeometryBuild` selects. Then `FUN_142cf0ae0`
   (`0x142cf0ae0`) writes the mesh.

`FUN_142ceeee0` per group (**decompiled + assembly**; the lane order is the
`SHUFPS` immediates, cross-checked against the decompiler's algebra):

- a chain of exactly three hulls (`h.next.next == h.prev`) books one face
  (`faces[+0x38] = h.prev`), points all three hulls' `+0x40` at that slot, and
  allocates nothing;
- otherwise one pass around the chain writes an ear tag into each node's
  workspace-vertex op field:

  ```text
  cur = chain node, A = cur.prev, B = cur, C = cur.next
  u = pos(B) − pos(A)        v = pos(C) − pos(B)
  reflex = cross2(u, v) < 0      -> tag 6, no candidate scan
  otherwise tag 8, then scan every hull from C.next up to (not including) A:
      w = pos(cand) − pos(B)
      require  w · perp(u) < 0
      require  w · perp(v) < 0
      require  (pos(cand) − pos(A)) · perp(pos(A) − pos(C)) < 0
      any hull passing all three  -> tag 7 (a point inside, so not an ear)
  cross2(u, v) = u.x·v.y − u.y·v.x   and   perp(x, y) = (y, −x)
  ```

  Every vertex tagged 8 is appended to a scratch circular list threaded through
  the hulls' `+0x50`/`+0x58` (zeroed at each test). `FUN_142cf0ae0` never reads
  the tag; it exists only for this loop.
- then it clips the list: per ear it allocates the twin pair (`+0x34 += 2`), books
  a face slot, and rewires the ring so the face's **stored** hull is the ear's
  `prev` and that hull's `prev` becomes the fresh hull carrying the ear's `next`'s
  vertex. The written triangle is `(ear.prev, ear, ear.next)` even though it is
  stored on `ear.prev`, because the writer always reads a face as
  `(h, h.next, h.prev)`.
- after each clip it re-tests the triangle at the ear's `prev` with the same three
  tests, re-links the ear list, and finally clips the last three.

The clipping loop's three cases per neighbour:

| old tag | new tag | action |
|---|---|---|
| 8 | 8 | **move** the ear link to the fresh hull that now carries its triangle (`A` on the `prev` side); the list head follows if it was the neighbour |
| not 8 | 8 | append the fresh hull (`prev` side) or the neighbour (`next` side) to the tail |
| 8 | not 8 | unlink the neighbour; the head becomes its `+0x58` successor, or the list empties |

The last-three path (`0x142cef6c4` … `0x142cef7e6`) fans the remaining chain one
node at a time: while more than three hulls remain it books a face on the running
hull, splices a twin pair whose vertices are that hull's and its `next.next`'s,
and advances; the final triple is booked with the three hulls' closures pointing
at the last slot. `+0x34 === 3` (or an empty ear list) selects it.

`FUN_142cf0ae0` is plain scalar code and **is** read. It writes:

- **vertices**: `nodeCount` × `0x10` bytes, the workspace vertex's decoded `vec4`
  — so `z = w = 0` and the brush is flat;
- **triangles**: `0x18` bytes each, six `i32` at `+0x00 … +0x14`:

  ```text
  +0x00 index(faces[k])            +0x04 mark(twin(faces[k]))
  +0x08 index(faces[k].next)       +0x0c mark(twin(faces[k].next))
  +0x10 index(faces[k].prev)       +0x14 mark(twin(faces[k].prev))
  ```

  where `index` is `(workspaceVertex − workspaceBase) / 0x30` (the ring-walk index)
  and `mark` is the **adjacent half-edge**: `−1` when the twin is null, otherwise
  `3 · (slot − facesBase) / 8` when the twin *is* the hull stored in that slot,
  `+1` when the slot hull's `next` is the twin, `+2` otherwise. This is the same
  six-word record `MeshToColliderFaces` reads its open-edge marks from.

Three facts about the triangle list:

- **The triangle is `(h, h.next, h.prev)`**, `h` the hull stored in the face slot —
  the same three nodes in the same rotational order for every face, so winding is
  decided by the order the ops and the emission leave the chain in. The three-node
  case pins it: the oracle's triangle brush writes `(2, 0, 1)` for a ring `0 → 1 →
  2 → 0` booked on `0.prev = 2`.
- **Winding is not normalised.** The square's faces are `(3, 0, 1)` and
  `(3, 2, 1)` — one counter-clockwise, one clockwise — consistent with the
  consumer: `MeshToColliderFaces` emits every face twice (outward and inward) and
  stitches, so a brush face is an unoriented surface.
- **A vertex can appear twice in one triangle.** The clipping books a face on a
  hull whose `prev` was just replaced, and the three-node path books `h.prev`;
  where the ops have closed a chain onto itself the two neighbour slots can name
  the same workspace vertex, and the client does not filter it.
  `MeshToColliderFaces` counts a triangle whose *second* mark is `−1` as
  "flattened", and `ColliderTriangleDegenerate` (`0x142cd56e0`, a verified unit)
  later rejects it.

**Final triangle order**: faces are appended as the emission books them — groups
in group order, ears in collection order, then the final three. No sort.

## The chain to `C`, walked backwards (partly read)

`GeometryBuild` reaches the brush through `geometry+0x80` → `[node+0x38]` →
`[object+0x40]` → `[instance+0x48]` = `C`. Each link was followed structurally,
from constructors and tables, never from an offset match.

**1. `geometry+0x80` is the node, written by the geometry class's vtable slot
`+0x08`.** The geometry object comes from the node-type factory `FUN_1420d0ef0`
(`0x1420d0ef0`), which picks between two classes on `[node+0x29]`: `== 0` →
`Alloc(0x240)` + constructor `0x142135c10` (the class `GeometryBuild` fills,
fields to `+0x224`), otherwise `Alloc(0xf0)` + `0x142132f20`. `0x142135c10`
installs vtable **`0x1433950b8`** at `+0x00` (slot `+0x08` = `0x142138ce0`, slot
`+0x18` = `GeometryBuild`) and `0x1433950b0` at `+0xa0`, and only *zeroes*
`+0x80`/`+0x88`; the factory calls slot `+0x08` as `(self, node, &flag)`, and
**`0x142138ce0` stores `geometry+0x80 = node`**, `geometry+0x78 = *flag`, and
builds `geometry+0x88` (the model object for the shape id and transform). The
factory has one direct caller at `0x14204ccb2` and one table entry at
`0x14469c5e0`.

**2. The node is a map-placeable record, and the node-type-2 update
`0x14204cbce..0x14204cfc9` consumes the whole chain.** It writes
**`[node+0x38]` at `0x14204cc20`** as a **move out of `[node+0xe8]`** (cleared at
`0x14204cc24`) after releasing the previous `+0x38`/`+0x40` through
`0x141b251d0`; reads `[node+0x38]` → `[+0x40]` → `[+0x48]` at `0x14204cc7b`,
`0x14204cc7f`, `0x14204cc88` (`[+0x48]` only *compared* against zero — the same
three loads `GeometryBuild` performs); tests `[object+0x1c] & 0x40` at
`0x14204cc2b`; creates or refreshes the geometry at
**`[node+0x30] = factory(node, &node+0x28)`** (`0x14204ccab`..`0x14204ccb7`), so
`geometry+0x78` is the node's `+0x28` byte and `+0x29` chooses the class; and
feeds `[model_object+0x250]` into the shape-id resolver `0x14202f800`
(`0x14204cc3e`..`0x14204cc5d`). So `node+0x30` → geometry → `geometry+0x80` →
node is a mutual link; the node also carries `+0x28`/`+0x29` (byte flags),
`+0x90`/`+0x98`/`+0xa0`/`+0xa8` (arrays), `+0xb0`/`+0xb4` (counters), `+0xe8`.

**3. What was not found.** `[node+0x38]` is stored at `0x14204cc20` (a move from
`[node+0xe8]`), but the creator is whoever fills `[node+0xe8]`; `[object+0x40]`
is only read (`0x14204cc07`) and cleared (`0x14204cc15`) here; `[instance+0x48]`
is only compared (`0x14204cc88`). All three producers are **open**.

**Correction about tables.** The image's function tables hold **4-byte RVAs**,
while an earlier scan looked for `E8`/`E9`/8-byte pointers. `0x14208edf6` — the
writer of `C`'s parameter-block field set — **is** a computed-jump target from
`0x14208e75f` (inside `0x14208d109..0x14208ed29`), dispatched from the real jump
table at `0x14208e74e` (`mov ecx,[base+rax*4+0x2090988]; add; jmp rcx`); its
sibling `0x14208d109` likewise. Their `.pdata`-copy entries are `0x144699a84` and
`0x144699a6c` (the same 12-byte triples), so that cluster is a table-driven body
split into `.pdata` fragments and the lead is alive. The `0x14469xxxx` region is a
**`.pdata` copy**, not a dispatch table: 12-byte `{unwind RVA, begin RVA, end RVA}`
triples (e.g. `{0x0377A8F8, 0x0204CBCE, 0x0204CFC9}` for the handler,
`{0x0377E888, 0x0208EDF6, 0x0209087F}` for the parameter-block writer).

## `[node+0xe8]`: the store was not found (measured negative)

Three probes, none found it, and the probes are the result.

1. **Field-set fingerprint `{+0x28, +0x29, +0xe8}`** (store census over `disp8`
   and `disp32`, grouped by containing `.pdata` function): exactly one function,
   `0x141ad6670` — a **false positive**: its caller `0x141ad6ad0` is a hash-table
   rebuild, so it is that table's record relocator. **Discarded.**
2. **GUID-resolver intersection**: functions that call the GUID resolver
   `0x141fd3a90` (or type extractor `0x141fd3b20`) **and** write a qword
   `[reg+0xe8]` with a non-stack base — 742 store sites in 612 functions against
   1,004 resolver callers; intersection **0**.
3. **Module confinement**: no function in the node-type module
   (`0x14204…`/`0x14205…`) writes a qword `[reg+0xe8]` at all.

The node-type-2 handler itself has **no code reference**: the only references to
`0x14204cbce` are `.rdata` unwind entries (`0x14377a918`, `…934`, `…94c`, `…95c`)
and the `.pdata` copy, and a scan for its RVA (`0x0204CBCE`) or VA finds nothing
else, so its dispatcher cannot be located by reference scanning either.

## The model descriptor `C` (encoding read; class open)

`GeometryBuild` (`0x14213c440`) reads, exactly:

- `n = C+0xa0`; `p = [C+0x98]`, a pointer to a **two-word** record;
- `n == 1` → the words are **`{points, count}`**; otherwise **`{count, points}`**
  — in both cases the *count* is a `u32` in the low half of its word;
- the guard is "count ≠ 0", read from the same word either way (`C+0x98 + 8` as an
  `i32` when `n == 1`, `C+0x98 + 0` otherwise);
- the points go to `FUN_142ced620` (`0x142ced620`, the ring builder
  `ow_tank::brush::build_from_instances` implements) with the count and a two-lane
  scale `s, s` where `s = [geometry+0x88]+0xe0`, **clamped up to `1.0`** below it.

So the encoding rule from [`brush-collision.md`](brush-collision.md) is settled:
`C+0x98` points at a two-word descriptor and `C+0xa0 == 1` selects
pointer-then-count, any other value count-then-pointer. Not settled: **which the
install uses** (`C+0xa0`'s writer is unread) and **what class `C` is**. `C`
carries a reference block at `+0x24`/`+0x28` resolved by `0x141b5cfb0`, a value
copied to `geometry+0x90` from `+0xf0`, the collision parameters
`GeometryCopyParams` (`0x142132cf0`) copies (`+0xc0` a rotation, floats at
`+0x110 … +0x16c` with that function's clamps, two descriptor words at
`+0x178`/`+0x186` through `0x141b53c40`, bytes at `+0x194`/`+0x195`) and the
instance descriptor — a **runtime object**, not a chunk. `GeometryBuild` never
loads a vtable from `C` and the image has no RTTI (no `.?AV` strings), so the
class cannot be named from type information.

One access cannot be followed statically at all: the node's fallback transform is
read through a **decrypted pointer** (the word at `[geometry+0x80]+0x8` is folded
with a two-step rotate/xor and a constant, then dereferenced). It is used only
when the node's scale is below `1.0` and does not block the brush, but it means
`GeometryBuild` is not readable "purely".

**The store census, run with `disp8`.** `dev/find_field_writes.py` scans `disp8`
as well as `disp32` (every displacement below `0x80` assembles as `disp8`, which
is why it once reported **zero** stores for `+0x48`). Whole `.text`, grouped by
containing `.pdata` function — stores per field: `+0x98` 5,789, `+0xa0` 4,866,
`+0xc0` 3,367, `+0xf0` 2,392, `+0x110` 1,993, `+0x178` 931, `+0x186` **5**,
`+0x194` 136, `+0x195` **1**.

Intersections by containing function: `{+0x98, +0xc0, +0xf0, +0x110}` → **180**;
`{+0x98, +0xa0, +0x194, +0xc0, +0xf0}` → **13**;
`{+0x98, +0xa0, +0x194, +0xc0, +0x110, +0x186}` → **0**; `{+0x98, +0x194,
+0x195}` → **0**. So **no function stores both `+0x186` and `+0x98`** — the two
halves of `C`'s layout are never filled by one writer. The single `+0x195` store
(`0x142915c1f`, in `0x142915b60`) is a different layout (`+0x168 … +0x214`): a
displacement coincidence. The five `+0x186` sites are `0x14081a99c`,
`0x142090594`, `0x140dd307a`, `0x14194b68c`, `0x140a1572b`; the second
(`0x14208edf6 … 0x14209087f`) writes a near-perfect match for the field set
`GeometryCopyParams` reads (`+0xc0`, `+0xf0`, `+0x110`, `+0x11c`, `+0x120`,
`+0x130`, `+0x13c`, `+0x140`, `+0x14c`, `+0x150`, `+0x160`, `+0x170`, `+0x174`,
`+0x17c`, `+0x186`) but not `+0x98`/`+0xa0`, so it cannot be confirmed as `C`'s
writer. **A displacement is not a type**: several classes share offsets, which is
why the tight intersections collapse to zero while the loose ones stay in the
hundreds. The next anchor is the *producer of `[instance+0x48]`*, read backwards
from `GeometryBuild`'s chain, not another census.

## The two emission variants

`+0x58` is written by the hull stage from `args[2]`, so the caller picks the
triangulator. `GeometryBuild` passes `1`, so the node-type-2 route runs
`FUN_142ceeee0`. The other brush appender's value is unread, so whether
`FUN_142cef7f0` is live in this build is **open**; it is the same shape of
group-at-a-time triangulator with its own ear criterion and chain walking, read
only structurally.

## The whole conversion, pinned by the emulator

`dev/brush_mesh_oracle.py` (`mesh()`) calls `0x142cf23c0` itself and returns the
mesh struct (`{vertices, u32 count, pad, triangles, u32 count}`) plus every
vertex's four `u32` bit patterns and every triangle's six `i32`. Its fixture is
generated by a Python copy of `0x142ced620` (`build_brush`, `roundf` as two `f32`
steps plus the same ordering pass), so the node records are ones the client's own
builder would write, including multi-ring brushes.

| brush | nodes | vertices | triangles |
|---|---:|---:|---:|
| square, ccw | 4 | 4 | 2 |
| triangle, ccw | 3 | 3 | 1 |
| five-point L (one reflex corner) | 6 | 6 | 4 |
| five-point arrow (one reflex tip) | 5 | 5 | 3 |

A sixth fixture, a square with a triangular hole, does **not** produce a mesh (see
the refusals), so the multi-ring path is pinned by the hull stage's two-ring test
only. `ow_tank::brush_convert::tree_to_mesh` is the read expression of
`0x142cf23c0` end to end in the client's phase order, with
`ow_tank::brush_mesh::hull_stage` as its first stage. Both differentials are
`dev/brush_mesh_oracle.py`, which runs the client's code with the bump-allocator
stub at `0x1442a0158`.

### The refusals

| input | client | here |
|---|---|---|
| clockwise ring (triangle or square) | reads address `0x40` at `0x142cf265f`: the op-3 lookup answers the null tree root, because a clockwise ring's first vertex in sweep order is an op 3 | `Err` |
| a ring of two nodes | the same place: the emission's `next.next == prev` test is written for three hulls | `Err` |
| a two-ring brush whose chains do not fill the allocation | reads address `0x20` in the face writer at `0x142cf0b6b` — `nodes − 2 + 2·rings` slots are allocated, the independent chains book fewer | `Err` |
| `+0x58 == 0` (the other variant) | `FUN_142cef7f0` | `Err`, not implemented |

The face-count formula holds only once the ops have **bridged** the hole into the
outer ring, and that fixture's op sequence does not. Whether a differently ordered
two-ring brush bridges (client bug or a fixture the client never sees) is **open**
— it needs a ring order from a real brush, which is the `C` read above. An
implementation must reproduce these faults or refuse the input; it must not emit
a mesh the client never would.

## Checks

`dev/brush_mesh_oracle.py` is the differential; the verdicts live in the unit
JSONs (`python dev/queue.py`). Sizes and the six context array positions:
`brush_mesh::tests`. Hull ring, both clamps, the per-ring close:
`the_square_hull_stage_matches_the_client`,
`the_triangle_hull_stage_matches_the_client`,
`two_rings_walk_and_close_independently`. Six op classes and sweep order:
`the_zigzag_covers_all_but_one_op`, `the_comparator_is_the_rational_one`,
`the_op_table_is_the_client_one`. The four pinned meshes:
`brush_convert::tests::{the_square,the_triangle,the_ell,the_arrow}_mesh_matches_the_client`.
Refusals: `a_clockwise_ring_is_refused`, `a_two_node_ring_is_refused`,
`the_other_variant_is_not_implemented`. The sweep predicate, the side tests, the
ear predicate and the erase are read from the flat map (**assembly**) and
exercised end to end by the three matching meshes. The `+0x98`/`+0xa0` encoding
rule is **not tested** — nothing builds a `C`.

## What is open

1. **`C`'s class, the value of `C+0xa0`, and why a displacement census cannot
   reach them** — the numbers above; the next anchor is the producer of
   `[instance+0x48]`.
2. **`C`'s producer: the writer of `[node+0xe8]` was searched for and not found**,
   as were the writers of `[object+0x40]` and `[instance+0x48]`. `0x14208edf6` is
   reachable only through the real jump table at `0x142090988` (dispatch at
   `0x14208e74e`).
3. **Whether a two-ring brush can bridge** — open until a real brush is decoded
   (item 2).
4. **`FUN_142cef7f0`** (the `+0x58 == 0` variant) is read only structurally.
5. **A `dev/verify_harness` unit for either stage.** Both differentials are the
   emulator probe (the stages allocate through the image's allocator hook, so the
   probe installs the stub at `0x1442a0158`). A cargo unit needs an entry in
   `crates/ow-tank/src/bin/verify_probe.rs`.

## Addresses from the older derivation

Two helper entries the op walk cited and that no other page carries: `0x142cecb60`
(a ring/neighbour helper reached from the op bodies) and `0x142cf0900` (an op
helper inside `BrushTreeToMesh`'s body). Their instruction-level context is in
`git log -p -- docs/formats/brush-mesh.md`.
