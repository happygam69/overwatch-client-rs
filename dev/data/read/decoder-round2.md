# Decoder, round 2 — who creates pool A records, and does the map chunk reach it?

Read-only session. Image `dev/data/offline_recover/module_offline.bin`, base `0x140000000`,
file offset = VA - base. Every claim below is **read** (disassembly) unless tagged otherwise.
`.pdata` (file RVA `0x450b000`, size `0x24d968`) gives unreliable extents in the
`0x14213a5xx`-`0x14213dxxx` region (consecutive entries look like compiler splits), so
reachability is taken from direct call/`jmp` scans, not from `.pdata` bounds.

## Answer in one paragraph

Pool A records are created in **exactly one function: `GeometryFinalize` (`0x14213d0b0`)** —
it drains the geometry object's **0x60-byte cell queue** (`GEO+0x108` ptr, `+0x110`
capacity, `+0x114` high-water, push `0x142136010`) into the pool at `GEO+0xb0`, one record
per cell, moving the cell's 0x60 bytes into the record and stealing its u16 array. The cell
queue itself has **one push site**, `0x142136010`, called from `0x14213c924`, inside the
**brush-tree build** (`GeometryBuild` `0x14213c440`, body `0x14213c5e6`-`0x14213c912`),
which fills a cell from `BrushTreeToMesh` (`0x142cf23c0`) + `MeshToColliderFaces`
(`0x142cf2010`). **The map chunk's collision container does not reach pool A.** It is
pointer-fixed at load and never read again by any path found: its only fixup caller is the
asset load (`0x141ff57f7`), the collision-chunk component module (`0x140f8e000`-`0x140f94000`)
holds no reference to `+0x68`, to the geometry module or to the mesh builder, and no
geometry-module function materialises a cell from a 17-qword record. The chunk-to-shape
ingest stays **open** (as already recorded in `docs/open-questions.md` section 6); this
session narrows where it cannot be.

## Lead 1 — the pool A insert / allocate path: FOUND

### 1.1 The pool container is 0x18 bytes, five fields

`{void* ptr @+0x00; u32 live @+0x08; u32 capacity @+0x0c; u32 high_water @+0x10; u32 free_head @+0x14}`
(free head `-1` = empty). Read from the push/grow pair below; consistent with the three
pool constructors `0x142138a70` (A), `0x142138b40` (C), `0x142138c10` (B).

For pool A at `GEO+0xb0` that is `ptr 0xb0 / live 0xb8 / capacity 0xbc / high-water 0xc0 /
free head 0xc4`. The earlier shorthand "live count at `GEO+0xc0`" is really the **high-water
mark**, the bound every pool iterator loops on; the number of occupied slots is `live` at
`0xb8`, the allocation size is `capacity` at `0xbc`.

### 1.2 Pool A push `0x142136130(container)` returns the slot index in `eax`

- `0x142136130`: if `free_head != -1`, jump to the pop tail `0x142136352`; otherwise grow
  (new capacity = `capacity/2 + 0x10`, min 2) by calling `0x142136160` on the same container.
- `0x142136160`: grow — allocate `newCap*0xb0` (`0x142cadee0`, memset `0x142efe950`),
  element-copy all `capacity` slots field by field, relink the appended tail slots into the
  free list (`0x1421362f3`-`0x142136321`), free the old block (`0x14213633a`), store `ptr`
  and `capacity`.
- Pop tail `0x142136356`-`0x142136391`: `idx = free_head = [c+0x14]`; `[c+0x14] = rec[idx].next`;
  `rec[idx]+0xa0 = idx`; `live++` (`+0x08`); `high_water = max(high_water, idx+1)` (`+0x10`);
  returns `idx` in `eax` (and leaves `base*0xb0` in `r8`/`rdx` for the caller).
- Callers of `0x142136130`: **one**, `0x14213d37a`, inside `GeometryFinalize`.
  `0x142136160` has no direct caller; it is reached only from `0x142136130`, whose body
  falls into it.
- The 0xb0-stride sibling for the pool at `GEO+0xc8` is push `0x1421363a0` + grow
  `0x1421363d1`; its single caller is `0x14213d725` (the pool B record creator, 3.2). Its
  copy shows pool B's record layout differs from pool A's (dword `+0x20`, byte `+0x24`,
  dword `+0x28`, qword `+0x2c`, word `+0x34`), so `0x142136160` remains the authoritative
  statement of the pool A field set.

### 1.3 The creator: `GeometryFinalize` `0x14213d0b0` (cell queue to pool A)

Called from `0x14213cb52` and from vtable slot `+0x58` (`0x14213ce50`). Body runs to
`0x14213d5b9`. Numbered steps, each with its address:

1. `0x14213d101` — build the **u16 id-remap table**: `0x142cee0e0(GEO+0x1d0, 2*[GEO+0x104])`
   (element count doubled); the table pointer is kept in `r13`.
2. `0x14213d132`-`0x14213d335` — walk the container at `GEO+0xf8` (count `[GEO+0x104]`) and
   fill the remap by pushing 0x50-stride records into the pool at `GEO+0xe0` (push inline:
   free head `[GEO+0xf4]`, `r14*0x50` grow at `0x14213d172`).
3. `0x14213d355` — loop bound `[GEO+0x114]` (cell high-water), base `[GEO+0x108]`, stride 0x60.
4. `0x14213d37a` — `idx = poolA_push(&GEO->poolA)`; `0x14213d37f`-`0x14213d390` compute
   `rec = [GEO+0xb0] + idx*0xb0`.
5. `0x14213d393` — clear `rec+0x58` (word: built/dirty flags).
6. `0x14213d39b`-`0x14213d3cc` — move the cell's five `vec4`s into the record:
   cell `+0x00` and `+0x10` to rec `+0x00` and `+0x10`; cell `+0x20`, `+0x30`, `+0x40` to
   rec `+0x20`, `+0x30`, `+0x40` (the 0x30-byte type-3 mesh source).
   Field meaning after the move: `+0x00` vertex array (0x20-byte elements), `+0x08` triangle
   array (0x28-byte elements), `+0x10` vertex count, `+0x14` triangle count, `+0x18` third
   count — all as produced by `MeshToColliderFaces` in the brush path.
7. `0x14213d3d1`-`0x14213d3f1` — **steal** the u16 array: cell `+0x50` to rec `+0x90`,
   cell `+0x58` to rec `+0x98` (count), cell `+0x5c` to rec `+0x9c` (owns);
   `0x14213d3f9`-`0x14213d408` zero the cell's `+0x50/+0x58/+0x5c`.
8. `0x14213d420`-`0x14213d449` — rewrite every u16 through the remap table built in steps 1-2.
9. `0x14213d44d`-`0x14213d4c3` — build the stack descriptor: mesh-source pointer `rec+0x20`,
   this slot index, `GEO+0x0a` (u16 shape id), `GEO+0x44`-`0x5c` floats, constants `100.0f`,
   `1.0f`, `0.1f`, `FLT_MAX`, `0xffff0000`, `0x3000100`.
10. `0x14213d530` — `ShapeAddToBody` (`0x142cb3940`); `0x14213d535` stores the handle at
    `rec+0x50`.
11. `0x14213d548`/`0x14213d558` — after the loop: cell count `[GEO+0x114] = 0`, free the
    queue (`0x14213d576`) and re-allocate it with the old capacity times 0x60 (`0x14213d59b`).

Fields the finalize does **not** write (still open where exactly):
`+0x28` distance, `+0x34/+0x35` skip flags, `+0x5c`-`+0x6c` six floats, `+0x70`
class-validated source object, `+0x78`-`0x80` position, `+0x84`-`0x8c` extent.
`+0xa0` (slot index) is written by the push itself (1.2).

### 1.4 The only producer of a cell: `0x14213c924` (brush-tree build)

- The cell push is `0x142136010(&GEO->cellQueue /* GEO+0x108 */)`; the cell is 0x60 bytes and
  the push has exactly **one** call site, `0x14213c924`.
- That call sits in the body at `0x14213c912` (continuation of `0x14213c5e6` /
  `0x14213c8b4`), the tail of `GeometryBuild` `0x14213c440` (vtable `+0x18`): it copies the
  collision parameters (`0x142132cf0`, `GeometryCopyParams`), computes the transform from the
  source object's instance block (`0x14213c5ef` calling `0x141ffab90`), thickens the mesh
  (`MeshToColliderFaces` `0x142cf2010` at `0x14213c9d7`), writes the cell's `+0x00`/`+0x10`
  from the builder result (`0x14213c995`/`0x14213c998`), writes the 0x30-byte mesh source at
  cell `+0x20` (`0x14213c9ca`-`0x14213c9d7`), stamps the brush's u16 ids into each face
  (`0x14213c9f0`-), and appends the u16 array to `GEO+0xf8` (`0x142139080`).
- The mesh-builder API used here and by its siblings: `0x142cec9e0`, `0x142ced620`,
  `0x142ced990`, `0x142ceca00`, `0x142cf23c0`, `0x142cf2010`. Direct callers of those four
  builder entries are **only** `0x14213a71a`, `0x14213ae9d`, `0x14213c25f`, `0x14213c912` —
  all four are brush/primitive producers inside the geometry module. No caller anywhere else
  in the image builds a mesh through them.

## Lead 2 — the unread GEO vtable slots: NOT the creator

Read in the earlier session: `+0x40 0x14213b7e0` (primitive placement query; reads the source
object's own pool slots `+0x18`/`+0x1c`), `+0x90 0x142137f20` (LOD bake over both pools),
`+0x98 0x14213b240` (bounds), `+0x60 0x142137480` (class-test wrapper).
Addition this session: the vtable at `0x1433950b8` is exactly 0xdc bytes (`+0x00`-`+0xd8`);
`+0xe0` and beyond is data, so there is no hidden "fill my source from a node" slot.
Still unread: `+0x68 0x1421370c0`, `+0x70 0x142136800`, `+0x80 0x14213b890`,
`+0xb0 0x14213bfd0`. None of them can be the record creator: the image contains exactly one
pool A push call site, `0x14213d37a`, and it is not inside any of those four functions.

## Lead 3 — the class-type-10 factory: not needed for this question

Type 10 is the *source object* a pool A record points at from `+0x70`; that field is not
written by `GeometryFinalize` (1.3). A type-10 object is produced by whatever fills `+0x70`
— the driver `0x14213bbc0` / builder 1 `0x14213a510` path — a different question from "who
makes the record", so it was not pursued.

### 3.2 The pool B record creator `0x14213d5b9` (adjacent body, for contrast)

Read incidentally while following the pool pushes. It creates records in the pool at
`GEO+0xc8` from a primitive source object: push `0x1421363a0` at `0x14213d725`, then copies
the source's transform (`+0x00`-`+0x1f`), `+0x20`/`+0x24`/`+0x28`, the source's u16 array
(`+0xe0`/`+0xe8`/`+0xec` to rec `+0x90`/`+0x98`/`+0x9c`, source zeroed), the source's
`+0xf0` slot index to rec `+0xa0`, `+0xa4 = 0`, calls `OwnerCreateBody` (`0x142cc3d90`) at
`0x14213d88d` and stores `{index, generation, owner}` at `rec+0x2c`, then remaps the u16s
through the table in `r13`. **The pool B record therefore also carries no chunk-derived
data**, and the same source-object shape (`+0x98`/`+0xa0` instance array, `+0xe0` u16 array)
reappears — a model/brush primitive.

## Lead 4 — what pool A records do come from, and the chunk

**They come from the brush/primitive tree of a model node** (`GeometryBuild` `0x14213c440`,
node `+0x88` to `+0x38` to `+0x40` to `+0x48` per `docs/formats/maps.md`), never from a
17-qword cell-bytes record. Evidence that the chunk does not join that path:

1. `MapChunkCellBytesFixup` (`0x141ff51a0`) has exactly **one** caller, `0x141ff57f7` inside
   `FinishMapChunkAsset` (`0x141ff54ec`): load-time pointer conversion only.
2. The collision-chunk component module `0x140f8e000`-`0x140f94000` (registration
   `0x1400fdcb0`, hash `0x9199bf6b`, ctor `0x140f91550`, vtable `0x14314acc8`) contains
   **no** `[reg+0x68]` memory operand (all six textual hits are `[rsp+0x68]` stack slots),
   no call into `0x14213*`, `0x142ce*`, `0x142cf*` or `0x141ff*`, and no pool access at all.
   It is a plain data holder.
3. The cell count `GEO+0x114` is written only at `0x1421388dc` (bulk release, to 0),
   `0x14213a964` (inside producer `0x14213a71a`) and `0x14213d558` (finalize, to 0). The
   cell push `0x142136010` has the single call site `0x14213c924` (1.4). There is no fifth
   writer, so no other function can hand a cell to the finalize.
4. Container-relative immediates used by the Rust reader (`0x2428`, `0x31f8`, `0x3208`,
   `0x60ff8`) do not exist in the image as immediates (re-confirmed for `0x2428` and
   `0x31f8`; the earlier negative for `0x3208`/`0x60ff8` stands). The earlier `0x3208`
   "hits" were RIP-relative displacements of unrelated 0x33-byte blob builders
   (`0x140f2db90` and five twins), not container offsets.

**Open, with the next scan.** The chunk-to-shape ingest must build a type-3 mesh shape
somewhere other than GEO. The candidate set is the non-brush callers of
`ShapeAddToBody 0x142cb3940` / `OwnerCreateBody 0x142cc3d90`, which cluster in the map-world
module: `0x1420c685d`, `0x1420cade1`, `0x14208d109`, `0x14206877c`, `0x14201b1cd`,
`0x142065184`, `0x140ca4f1c`. A spot check shows `0x1420c685d` and `0x1420cade1` use
neither the container-relative constants nor cell-like `+0xa0` record arithmetic, so the
ingest is more likely reached through the node-type registry route already proposed in
`docs/formats/maps.md`: the 100 caller thunks of the node-type registry add `0x141c5ff40`,
one per node type; the build of the collision-chunk node type is the next function to read.
Secondary route: `0x140f91550` constructs the component, and the class id returned by the
registrar `0x1421cd360` is stored by a caller reachable only through a static pointer table
(there is no direct caller of `0x1400fdcb0`); finding that store yields the global id, and
its readers are the complete consumer list.

## Evidence class per claim

| claim | class |
|---|---|
| pool container layout, push/grow, slot index at `+0xa0` | read (`0x142136130`, `0x142136160`) |
| `GeometryFinalize` drains cells into pool A, field by field, `ShapeAddToBody` handle at `rec+0x50` | read (`0x14213d0b0`) |
| single cell push site, brush-tree source | read (`0x142136010` xref; `0x14213c912` body) |
| builder API used only by four brush producers | read (xref of `0x142cf23c0`, `0x142cf2010`, `0x142ceca00`, `0x142ced620`) |
| chunk container is read only by the load fixup | read (xref of `0x141ff51a0`; component-module sweep) |
| GEO vtable is 0xdc bytes, no hidden slot | read (dump of `0x1433950b8`) |
| pool B record creator `0x14213d5b9` takes a primitive source | read |
| `GeometryBuild` / `BrushTreeToMesh` / `MeshToColliderFaces` roles | **not read this session** — taken from `docs/function-names.csv` and `docs/formats/maps.md` |
| "no other writer of the cell queue" | read for the geometry module (disp `0x114` sweep of `0x142130000`-`0x142150000`); image-wide sweep not done |
