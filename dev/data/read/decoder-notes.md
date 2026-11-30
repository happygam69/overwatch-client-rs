# Collision cell decoder: what is read, what is not

Image: `dev/data/offline_recover/module_offline.bin`, base VA `0x140000000`
(file offset = VA - base). Read with `dev/rd.py`
and byte-pattern scans; `*` marks a fact confirmed twice (prologue/padding scan
plus a call-site or store).

Status at the end of this session: **the geometry-object side is read end to
end** (who writes the `0x60` cell entries and the `0x100` sector entries, from
what record, in which order, to which offsets), **the chunk-container side is
not**: no code in the geometry class reads `chunk+0x2428`, and the function
that fills the two runtime record pools from the 17 fixed-up arrays is still
unidentified. Details and the next addresses are in section 7.

Vocabulary. `GEO` = the collision geometry object created by
`0x142138ce0`. `CELL` = one `0x60`-byte cell entry in the array at
`GEO+0x108`. `SECTOR` = one `0x100`-byte sector entry in the array at
`GEO+0x118`. "Pool A" = the `0xb0`-stride record pool at `GEO+0xb0`; "pool B"
= the pool at `GEO+0xc8`; "pool C" = the pool at `GEO+0xe0`.

---

## 1. Entry addresses and how each boundary was established

| address | role | evidence for the boundary |
|---|---|---|
| `0x142138ce0` | `GEO` constructor / initialiser: stores the owner, the flag byte, and allocates every container | no `E8` caller (reached through vtable slot `+0x08`); vtable entry at `0x1433950c0`; followed by 11 bytes of `int3` padding; next entry `0x142139080` |
| `0x14213a310` | `GEO` release: frees and zeroes every container | vtable slot `+0x10` (`0x1433950c8`); `int3` padding before; `ret` at `0x14213a436` is followed by `int3` |
| `0x142136010` | **cell push_back**: appends one `0x60` entry to `&GEO->cells`, returns the new entry | prologue at `0x142136010` (`push rdi; sub rsp,0x30`), `ret` at `0x14213609c` + padding; its *only* `E8` caller is `0x14213c924` |
| `0x1421360a0` | **sector push_back**: appends one `0x100` entry to `&GEO->sectors`, returns it | prologue at `0x1421360a0`, `ret`/`int3` at `0x142136124`; only callers `0x14213aadc`, `0x14213b00c` |
| `0x14213a510` | **builder #1**: pool A record -> mesh -> CELL + SECTOR | entry found by padding scan; stack-cookie prologue (`xor` of the cookie with `rsp`, frame `0x1e8`); `ret` before `0x14213acf0`; only caller `0x14213bd61` |
| `0x14213acf0` | **builder #2**: pool B record -> mesh -> CELL + SECTOR | entry by padding scan (frame `0x1e8`-class); only caller `0x14213beaf` |
| `0x14213bbc0` | **driver** ("rebuild cells and sectors"): walks both pools and calls the two builders | entry by padding scan (`push rbp/rsi; lea rbp,[rax-0x5f]; sub rsp,0xc8`); no `E8` caller, vtable slot `+0x78` (`0x143395130`) |
| `0x14213c440` | brush/spatial node path: builds **one** CELL + SECTOR from the object's own model, then creates the body and finalises | given anchor; vtable slot `+0x18` (`0x1433950d0`); `int3` padding; calls `0x142136010` at `0x14213c924` |
| `0x14213d0b0` | `GeometryFinalize`: CELL -> `0xb0` record -> one body + one type-3 mesh shape | given anchor; only `E8` caller `0x14213cb52`, plus the tail `jmp` at `0x14213ce6f` |
| `0x14213ce50` | small dispatcher that tail-jumps into `0x14213d0b0` | `int3` padding before `0x14213ce50`, `jmp 0x14213d0b0` at `0x14213ce6f`, next entry `0x14213ce80` |
| `0x14213c240` | accept test used by builder #1 before it writes a SECTOR (returns bool, four out-pointers) | entry `0x14213c240` (frame `0x2e8`-class), called at `0x14213aab7` |
| `0x142139080` | per-CELL finalise step (transform/box) called by both builders and by the brush path | called at `0x14213ca5e` (brush), and at `0x14213aa24` (builder #1, after the CELL is pushed) |
| `0x1421399f0` | release all pool B handles | vtable slot `+0xa0` (`0x143395158`) |
| `0x142139a70` | bulk remove of live pool A records (returns them to the free list) | vtable-class helper, frees record+0x90, pushes index onto `[GEO+0xc4]` |

The full vtable of `GEO` is at `0x1433950b8` (slots `+0x00 .. +0xd0`); the
entries that matter here are `+0x08` init `0x142138ce0`, `+0x10` release
`0x14213a310`, `+0x18` brush build `0x14213c440`, `+0x28` `0x1421384e0`
(the "clear" that `GeometryFinalize`'s caller uses), `+0x78` driver
`0x14213bbc0`, `+0xa0` release-all `0x1421399f0`. Slot `+0xd8` is null.
`0x1433951a0` and `0x1433951b0` next to the table hold the constants
`3.0f,3.0f` and `0.5f,0.5f`.

All address claims above are current-image VAs (`0x140000000 + RVA`).

---

## 2. `GEO` layout (the object every step below writes)

Every container is the same 16-byte shape: `{void* ptr; u32 capacity; u32 count}`
(so the capacity is at `+8` and the count at `+0xc` relative to the container).

| offset | type | meaning |
|---|---|---|
| `+0x00` | ptr | vtable, table `0x1433950b8` |
| `+0x0a` | u16 | copied into every collider triangle's index pair high word; passed as `r9d` to `0x142cf2010` |
| `+0x20` | f32 | scale passed to `0x142cf2010` (both builder sites) |
| `+0x28` | f32 | distance compared against a pool A record's `+0x28` |
| `+0x2c` | f32 | fallback distance when the mesh lookup returns null (`0x14213aa53`) |
| `+0x38` | f32 | multiplier of a squared length (`0x14213a8c3`) used to reject the cell |
| `+0x60` | struct | 16/32-byte block handed to the per-cell finalise `0x142139080` |
| `+0x78` | byte | flag copied from `*r8` by the constructor (`0x142138cf4`); gates the driver (`0x14213bc0a`) and both builders (`0x14213a5f2`) |
| `+0x80` | ptr | **owner object** (constructor stores `rdx`; the driver passes `GEO+0x80` to the publish pair `0x142047dd0` / `0x142047c30`) |
| `+0x88` | ptr | mesh/model node (constructor stores the decoded one; the brush path reads `[x+0x250]`, `[x+0x298]`, and `[x+0xd0..+0xf0]` as a transform) |
| `+0x90` | qword | copied from `[meshNode+0xf0]` in the brush path |
| `+0x9c` | u16 | copied from a word of the mesh source (`0x14213c5a3`) |
| `+0xa0` | ptr | physics world (`OwnerCreateBody` gets it) |
| `+0xa8`,`+0xaa` | u16,u16 | the index pair written into **every** collider triangle at `+0x18`/`+0x1a` (see §3.2, §3.3) |
| `+0xb0` | container | **pool A**, stride `0xb0`, `+0xc0` count, `+0xc4` free-list head (`-1` = empty) |
| `+0xc8` | container | **pool B**, `+0xd8` count, `+0xdc` free head |
| `+0xe0` | container | **pool C**, `+0xf0` count, `+0xf4` free head |
| `+0xf8` | container | stride `0x50` (transforms), default capacity `0x400` |
| `+0x108` | container | **CELL array**, stride `0x60`, default capacity `0x10` |
| `+0x118` | container | **SECTOR array**, stride `0x100`, default capacity `0x40` |
| `+0x128` | container | stride 4 (u32), default capacity `0x10` |
| `+0x138` | container | stride 4 (u32), default capacity `0x40` |
| `+0x148` | struct | extra argument block for `0x142139080` |
| `+0x1d0` | object | sub-object released through `0x142cee280` |
| `+0x210`..`+0x224` | mixed | registration counters/indices in the owner's three dirty lists (`+0x210/+0x214`, `+0x218/+0x21c`, `+0x220/+0x224`), written at the end of the brush path |
| `+0x228`..`+0x22b` | bytes | mode flags read by the driver (`0x14213bc0a`, `0x14213bc1d`) and builder #1 (`0x14213a565`) |
| `+0x22c`, `+0x230` | f32 | last scale pair mirrored out of the descriptor |

Constructor behaviour (`0x142138ce0`), in order: `GEO+0x78 = *r8`;
`GEO+0x80 = rdx`; decode the obfuscated pointer at `[owner+8]` (add
`0x1e2421a4798a328`, rotate right `0x22`, xor `0xe1379e3cb308170d`, rotate
right `0x2b`); hash-lookup that key in the global registry
(`0x142001f80`, popcount-style fold, byte table at `+0x130`, table at
`[+0x80]`), de-obfuscate the result (rotate right `0x38`, add
`0x4d79452d486f9431`, xor a global at `+0x198`, xor `0xec99e783d64e4c83`,
subtract `0x327aecc3f519246f`), call `0x140543440` with the decoded pointer;
store the masked result at `GEO+0x88`; then initialise pool A
(`0x142138a70(GEO+0xb0, 1 or 0x40)` - the flag byte chooses 1, otherwise
`0x40`), pool B (`0x142138c10(GEO+0xc8,0x40)`), pool C
(`0x142138b40(GEO+0xe0,0x400)`), then the five allocate-only containers:
cells minimum capacity `0x10` (`cap*0x60` bytes), sectors minimum `0x40`
(`cap*0x100`), `+0x128` minimum `0x10` (`cap*4`), `+0x138` minimum `0x40`
(`cap*4`), `+0xf8` minimum `0x400` (`cap*0x50`). Each is
free-old / set-capacity / allocate / store-ptr; the counts are left as they
were (`0`).

Note the shape of the two push_backs, because they are the only writers of the
two arrays: growth is `capacity + capacity/2`, minimum `2` (aligned allocator
`0x142cadee0`, copy `0x142efe2b0`, free `0x142cadf00`), then `count++` and the
entry pointer is `base + oldCount*stride`. Builder #1 inlines the same
template for the CELL array at `0x14213a8dc..0x14213a947`, so a Rust port
should share one growable-array type for the `0x60` and `0x100` elements.

---

## 3. Algorithm, step by step, with the address of each step

### 3.1 Driver `0x14213bbc0(GEO)`

1. `0x14213bbd0`: if the global at `[rip+0x2012885]` equals `2`, return
   immediately (a client mode/state gate, not a data condition).
2. `0x14213bc0a`..`0x14213bc39`: build three flag bytes from `GEO+0x78`,
   `GEO+0x22a`, `GEO+0x22b`. "Force" = (`GEO+0x78 == 0` and `GEO+0x22a == 0`)
   or `GEO+0x22b != 0`; it is stored at `[rbp+0x6f]`, its inverse at
   `[rbp+0x7f]`, and itself at `[rbp+0x77]`.
3. **Phase A** (`0x14213bc3d`..`0x14213bd89`), `for i in 0..GEO->poolA.count`:
   `record = GEO->poolA.ptr + i*0xb0`. Skip unless `record+0xa0 == i` (each
   record carries its own slot index), `record+0x58 == 0` (not built) and
   `record+0x59 != 0` (dirty); clear `record+0x59`. Then validate the source
   object `record+0x70`: class query `0x141fd3b20` must return `0xa`
   (type 10), `0x141fd3a90` must accept it, and its vtable `+0x28` name must
   equal the runtime class name (`0x1421ce150` against the buffer at
   `0x1443305c0`, filled at runtime - all zeros in the image). On success
   build a `0x40`-byte descriptor on the stack - `{u64 name; u64 0;
   f32 rec+0x78; f32 rec+0x7c; u64 0; f32 rec+0x84; f32 rec+0x88; u64 0;
   f32 rec+0x80; f32 rec+0x8c}` - and call **builder #1**
   `0x14213a510(GEO, i, &desc, forceByte, [rsp+0x20])` at `0x14213bd61`.
   Success sets the "anything built" bit.
4. **Phase B** (`0x14213bda1`..`0x14213bed7`), `for i in 0..GEO->poolB.count`:
   `record = GEO->poolB.ptr + i*stride`. Skip unless `record+0xa8 == i`,
   `record+0x34 != 1`, `record+0x35 != 0`; clear `record+0x35`; same class
   validation on `record+0x50`; descriptor from
   `record+0x58/0x5c/0x60/0x64/0x68/0x6c`; call **builder #2** `0x14213acf0`
   at `0x14213beaf` with an extra mesh out-parameter.
5. Exit (`0x14213bedd`..`0x14213bf26`): if anything was built, call
   `0x142047dd0(GEO+0x80)` and, when the force byte is set,
   `0x142047c30(GEO+0x80)` - the owner's publish/notify pair.
### 3.2 Builder #1 `0x14213a510(GEO, index, desc, force, out)`

1. `0x14213a542`: `rec = GEO->poolA.ptr + index*0xb0`; bail out at
   `0x14213a55b` if `rec+0x58 != 0` (already built).
2. `0x14213a565`..`0x14213a5e5`: if `GEO+0x228 == 0`, mirror `desc+0x10` and
   `desc+0x14` into `GEO+0x22c` and `GEO+0x230`; build the mesh request
   `{u64 desc+0x00; vec4 desc+0x10; vec4 desc+0x20; f32 desc+0x30;
   f32 desc+0x34; u64 rec}` on the stack and call the mesh cache
   `0x142cee720(GEO+0x1d0, &mesh, &request)`.
3. **Cache miss** (`0x14213a5fc`..`0x14213a69c`): allocate a `0x28`-byte mesh
   record (`0x141bb00e0`, align `0x10`), set `mesh+0x20 = 0xffffffff`, copy the
   counts `mesh+0x10 = rec+0x10`, `mesh+0x14 = rec+0x14`,
   `mesh+0x18 = rec+0x18`, allocate the vertex array `rec+0x10 * 0x20` bytes at
   `mesh+0x00`, allocate the triangle array `rec+0x14 * 0x28` bytes at
   `mesh+0x08`, then copy `rec+0x10 * 0x20` bytes from `rec+0x00` and
   `rec+0x14 * 0x28` bytes from `rec+0x08`.
   So the pool A record already holds **decoded geometry**: an `0x20`-stride
   vertex array at `+0x00`, an `0x28`-stride triangle array at `+0x08`, and the
   vertex/triangle/third counts at `+0x10/+0x14/+0x18`.
4. `0x14213a7ab`: convert the mesh through `0x142cf23c0` (the shared
   brush-tree/mesh conversion) with `{u64 model, u64 mesh, u32 1}`.
5. Push a **CELL** into `&GEO->cells` (inlined push_back,
   `0x14213a8dc`..`0x14213a964`), then:
   - `0x14213a96f`..`0x14213a985`: copy `0x20` bytes of the mesh record to
     `CELL+0x00` and `CELL+0x10` (two `vec4`, copied, never computed);
   - `0x14213a976`..`0x14213a995`: `0x142cf2010(&CELL+0x20, mesh, GEO+0x20,
     GEO+0x0a)` fills the `0x30`-byte mesh source at `CELL+0x20`;
   - `0x14213a99a`..`0x14213a9d6`: `for k in 0..CELL.triCount`: write the u16
     pair `(GEO+0xa8, GEO+0xaa)` at `[CELL+0x30] + k*0x20 + 0x18` and `+0x1a`
     (each `0x20`-byte triangle's two index words). The base comes from
     `CELL+0x30` and the count from `CELL+0x40`, both written by the previous
     step - both offsets are *inside* the `0x30`-byte source (see section 6);
   - `0x14213aa24`: `0x142139080(&GEO+0xf8, &CELL+0x50, &CELL+0x58,
     &CELL+0x5c, ..., GEO+0x60, GEO+0x148, scale, &CELL's transform)` - this
     produces the `{ptr,count,flag}` u16 face list that `GeometryFinalize`
     later steals, into `CELL+0x50/+0x58/+0x5c`.
6. **SECTOR** (`0x14213aa60`..`0x14213ab57`): compute the candidate distance
   (`maxss`/`minss` on `[mesh+0x04]`, fallback `GEO+0x2c`), confirm with
   `0x14213c240(GEO, &transform, &a, &b, &c)`, then
   `sector = 0x1421360a0(&GEO->sectors)` at `0x14213aadc` and fill:
   `+0x00..0x1f` 32 bytes copied from the transform, `+0x20` f32 distance,
   `+0x24` byte flag ("distance was exactly zero"), `+0x28` f32 from
   `GEO+0x2c` (or `[mesh+0x08]`), `+0x30` pointer from the accept test,
   `+0x38` u32 from the accept test, `+0x40` and `+0x50` two `vec4`, `+0x60`
   byte `0`, `+0xa0` 16 bytes from the out-parameter, and three out-words at
   `+0xe0/+0xe8/+0xec`. Finally set the mesh state and `rec+0x58 = 1`.

### 3.3 Builder #2 `0x14213acf0`

Same skeleton against pool B: record = `GEO->poolB.ptr + index*stride`,
descriptor from `rec+0x58..+0x6c`, mesh handed in by the caller, one SECTOR
pushed with `0x1421360a0` at `0x14213b00c` and one CELL. It differs from
builder #1 in that it does not build a cache record and does not consult
`GEO+0x228`.
### 3.4 Brush path `0x14213c440(GEO)`

1. `0x14213c466`: virtual call `GEO->vtable[+0x28]`.
2. `0x14213c470`: the same global `== 2` gate as the driver.
3. `0x14213c483`..`0x14213c4f3`: `owner = [GEO+0x80]`; decode the obfuscated
   pointer at `[owner+8]` (same five constants as the constructor); walk
   `[owner+0x38] -> +0x40 -> +0x48` to the brush/model object; copy `[+0xf0]`
   to `GEO+0x90` and a u16 to `GEO+0x9c`.
4. `0x14213c4f3`..`0x14213c895`: compute the object transform from
   `[GEO+0x88]` (`+0xd0/+0xe0/+0xf0`, `+0x298`, `+0x230`), scaled by
   `GEO+0x20`, using the SIMD constants at `0x1433951a0` and `0x1433951b0`.
5. `0x14213c8b4`..`0x14213c924`: build the mesh from the brush
   (`0x142cec9e0`, `0x142ced620`, `0x142ced990`, `0x142ceca00`), then push
   **one** CELL with `0x142136010(&GEO->cells)` at `0x14213c924`.
6. `0x14213c9c0`..`0x14213ca5e`: `0x142cf23c0` converts the tree,
   `0x142cf2010(&CELL+0x20, ..., GEO+0x20, GEO+0xa)` fills the mesh source,
   the same triangle-index loop writes `(GEO+0xa8, GEO+0xaa)` into
   `[CELL+0x30] + k*0x20 + 0x18`, and `0x142139080` fills
   `CELL+0x50/+0x58/+0x5c`.
7. `0x14213cb43`: `OwnerCreateBody`; `0x14213cb52`: `GeometryFinalize`.
8. `0x14213cb6e`..`0x14213cc6a`: register the object in the owner's three
   dirty lists (`+0x1e4`, and the tables off `[container+0x258]`,
   atomically).

The brush path and builder #1 therefore share steps 5-7 verbatim: one
`push_cell_from_mesh(mesh, scale, indexPair)` helper should serve both.

### 3.5 Consumer `GeometryFinalize 0x14213d0b0`

Walks `GEO->cells` (ptr `+0x108`, count `+0x114`, stride `0x60`; the first
entry is skipped, `0x14213d595`): copies the entry's five `vec4` (`0x50`
bytes) into a fresh `0xb0` record, takes over `CELL+0x50/+0x58/+0x5c` (the u16
face list plus count/flag) instead of copying them, creates one body
(`OwnerCreateBody 0x142cc3d90`) and one **type-3 mesh** shape (`ShapeAddToBody`,
mesh source = `record+0x20`, scale `1.0f`, type byte `+0x67`), and stores the
shape handle at `record+0x50`. Order per cell: body, then shape, then handle.

---

## 4. Inputs, field by field

### 4.1 The pool A record (`0xb0`), as read by builder #1

| offset | type | meaning |
|---|---|---|
| `+0x00` | ptr | vertex array, elements `0x20` bytes (copied verbatim) |
| `+0x08` | ptr | triangle array, elements `0x28` bytes (copied verbatim) |
| `+0x10` | u32 | vertex count (allocation `count*0x20`) |
| `+0x14` | u32 | triangle count (allocation `count*0x28`) |
| `+0x18` | u32 | third count, copied to `mesh+0x18` |
| `+0x20` | | `0x30`-byte mesh source (the `ShapeAddToBody` type-3 form) |
| `+0x28` | f32 | distance compared with `GEO+0x28` |
| `+0x34`,`+0x35` | bytes | skip flags (phase B: `+0x34 != 1`, `+0x35 != 0`) |
| `+0x50` | ptr | physics body/shape handle (written by `GeometryFinalize`) |
| `+0x58` | byte | "built" flag (set by the builder, checked by the driver) |
| `+0x59` | byte | "dirty" flag (cleared by the driver before building) |
| `+0x5c..+0x6c` | 6 floats | descriptor used for pool B |
| `+0x70` | ptr | source object, class-checked (type 10 plus a name match) |
| `+0x78..+0x80` | 3 floats | position `(x,y,z)` of the primitive |
| `+0x84..+0x8c` | 3 floats | size/extent `(x,y,z)` of the primitive |
| `+0x90` | ptr | u16 array owned by the record (freed by `0x14213a440`) |
| `+0x98` | u32 | that array's count |
| `+0x9c` | u32 | owns-flag for that array |
| `+0xa0` | u32 | the record's own slot index (must equal the loop index) |
| `+0xa8` | u32 | pool B only: the record's own slot index |
### 4.2 What is not an input

No site in the geometry class reads `chunk+0x2428` or `chunk+0x2478`. That
17-qword record is written inline into a resource object (`0x141d7f4c7` stores
qwords at `+0x2428`, `+0x2430`, `+0x2438`, `+0x2448`, `+0x2450`, and
`0x141d7b380` selects `0x2428` or `0x2478` by the byte at `[rbp+0x7f]`), but
its consumer is not reachable from the `GEO` vtable: a scan of every
occurrence of the immediate `0x2428` in the image (14 hits) finds none in a
physics or geometry function. The chunk data therefore reaches the geometry
object only after conversion into a pool record.

---

## 5. Outputs

| written | size | content |
|---|---|---|
| `GEO+0x108` element | `0x60` | CELL: `+0x00..0x1f` two `vec4` copied from the source mesh record; `+0x20` `0x30`-byte type-3 mesh source; triangle index pairs at `triangleBase + k*0x20 + 0x18/+0x1a`, each pair `(GEO+0xa8, GEO+0xaa)`; `+0x50/+0x58/+0x5c` the `{u16*, u32 count, u32 flag}` face list from `0x142139080` |
| `GEO+0x118` element | `0x100` | SECTOR: `+0x00..0x1f` transform, `+0x20` f32 distance, `+0x24` byte "distance exactly zero", `+0x28` f32 limit, `+0x30` ptr and `+0x38` u32 from `0x14213c240`, `+0x40` and `+0x50` two `vec4`, `+0x60` byte, `+0xa0` 16 bytes, `+0xe0/+0xe8/+0xec` three out-words |
| `GEO+0xf8` element | `0x50` | transform/box record written by `0x142139080` |
| pool A record | `+0x50`, `+0x58` | shape handle, built flag |
| `GEO+0x210..0x224`, `+0x1e4` | | owner dirty-list registration (brush path only) |
| `GEO+0x228/+0x22a/+0x22b/+0x22c/+0x230` | | mode/flag cache, scale mirror |
| new `0xb0` record | | body plus type-3 shape plus handle, made by `GeometryFinalize` |

Write order: CELL first (grow, copy `0x20` header, fill source, index loop,
face list), then SECTOR (grow, then fields low to high), then the record
flags, then - at the end of the brush path - body, finalize, registration.

---

## 6. Where this disagrees with the existing notes

- `ow_tank::collision` reads the *resource* container (header, 220 cells, 17
  self-relative qwords per cell, tiling check). That container is not the
  runtime structure described here: the runtime CELL is `0x60` bytes with two
  `vec4`, an `0x30`-byte mesh source at `+0x20`, and a face list at `+0x50`.
  The parser feeds the missing stage, not these builders.
- The `0x30`-byte mesh source is documented as
  `{u64 nodes; u64 second; u64 third; u32 count; 5 floats}`. At the two call
  sites here the entry is addressed as `+0x20 nodes`, `+0x28 second`,
  `+0x30 third`, and the index loop reads its triangle count from `+0x40`,
  which is a *float* under that layout. The writer `0x142cf2010`
  (`MeshToColliderFaces`) settles which is right; that is the first thing to
  read next.
- `docs/open-questions.md` calls `0x1421384e0` "`GeometryClear`"; the function
  that actually frees and zeroes every container is `0x14213a310` (vtable
  `+0x10`). `0x1421384e0` is vtable `+0x28` and is the clear the brush path
  invokes first.
---

## 7. Open, with the next address to read

1. **The chunk-to-pool-record decoder is still missing.** Its output form is
   now known exactly (section 4.1): `+0x00` `0x20`-stride vertex array, `+0x08`
   `0x28`-stride triangle array, `+0x10/+0x14/+0x18` counts, `+0x20` mesh
   source. Next, in this order:
   - `0x142cf2010` (`MeshToColliderFaces`): which offsets of the `0x30`-byte
     source it writes and which of the floats it leaves zero. This pins the
     shared struct before anything else is ported.
   - `0x142139a70` and its tail (`0x142139b7b`+): the only code that mutates
     pool A (free list `GEO+0xc4`, live count `GEO+0xb8`). The insert path that
     hands out a fresh `0xb0` record is here or in `0x1421399f0`.
   - every `0xb0`-stride consumer in the geometry module, found by scanning the
     image for `imul ...,0xb0`: `0x14213692f`, `0x142136d5c`, `0x1421372c0`,
     `0x14213752e`, `0x142137940`, `0x142138b25`, `0x142138cc5`,
     `0x142139b0e`, `0x14213a1a2`, `0x14213ad19`, `0x14213b845` (plus the two
     already mapped, `0x14213a542` and `0x14213d737`). The one that also stores
     `+0x00/+0x08/+0x10/+0x14` is the decoder.
   - the unread `GEO` vtable slots: `0x142136800`, `0x1421370c0`,
     `0x142137480`, `0x142137f20`, `0x14213b890`, `0x14213bfd0`,
     `0x14213b240`. One of them is the "read my source node" entry that a node
     factory calls with the chunk object.
2. **The class-name test in the driver** compares against a buffer the image
   cannot supply (`0x1443305c0`, all zeros). Until that string is captured from
   a live session, a port can only assert "class type 10" via `0x141fd3b20`.
3. **Builder #2** was read only at its interfaces: the record stride, the
   `+0x20` mesh source and the descriptor field use are inferred from the
   driver, not instruction by instruction.
4. **`0x14213c240`** (accept test, four out-parameters) and **`0x142cee720`**
   (mesh cache) were read only at their interfaces.
5. **Not tested.** Nothing here has a Rust implementation or a golden vector;
   these are read conclusions only.

## 8. Reproduce

```
python dev/rd.py 0x14213bbc0 0x14213bf50    # driver skeleton
python dev/rd.py 0x14213a510 0x14213a680    # builder #1, mesh allocation
python dev/rd.py 0x14213a8a0 0x14213aa60    # cell push_back, index loop
python dev/rd.py 0x14213aa60 0x14213ab60    # sector fill
python dev/rd.py 0x14213c91d 0x14213ca60    # brush path cell fill
python dev/rd.py 0x142136010 0x14213609d    # cell push_back
python dev/rd.py 0x1421360a0 0x142136124    # sector push_back
python dev/rd.py 0x14213a310 0x14213a440    # release: every container
python dev/rd.py 0x142138ce0 0x142139080    # constructor and capacities
```

## Collider mesh chain (item 1, primitive side) — 2026-11-02

The pool records the cell/sector builders consume do NOT come from the 17-array
chunk container. This is the chain that produces them, with the entry points:

| address | role |
|---|---|
| `0x142ccb060` | pool A / pool B slot setup for a geometry object |
| `0x142ccc120` | `ColliderMeshEmit(obj, mesh_src, out)`: per-face emit; returns AL |
| `0x142cca460` | `ColliderFaceAppend(...)`: append one face, de-dup by last corner |
| `0x142cd56e0` | `ColliderTriangleDegenerate`: skip test, returns AL 0/1 |
| `0x142cf2010` | `MeshToColliderFaces(out, mesh_src, tolerance, material)` |
| `0x142cf23c0` | `BrushTreeToMesh(out, tree)`: temp arrays, calls `0x142cf0360` |
| `0x1421363d1` | record creator (`imul rbx,rax,0xb0`), fills `+0x00/+0x08/+0x10/+0x14` |
| `0x14213a6aa` | the only writer of a pool record's vertex/triangle pointers |
| `0x14213bbc0` | driver (vtable `+0x78`): walks both pools, calls both builders |

`MeshToColliderFaces` contract: `rcx` = out face array (`0x28` per face),
`rdx` = mesh source (`+0x00` vertices `0x20`, `+0x08` triangles `0x18`), `xmm2`
= tolerance compared against `0.00499999989`, `r9w` = material. When the
tolerance is at or above that constant it first walks the triangle array to
count entries whose second index dword is `-1` (a flattened triangle), then
allocates `0x28 * (2*triangles + flattened)` for the faces and `0x20 * vertices`
for a corner copy, expands the flattened indices by the vertex count, and calls
`ColliderMeshEmit`; both temporaries are freed afterwards.

Verified by differential unit so far: `ColliderTriangleDegenerate`
(`dev/verify_harness/units/fn-TriangleDegenerate.json`, PASS, 100% branch
coverage, mutation kill rate 100% (9/9 probed of 12 generated)). Its
four tests, in order: any of the three
corner lanes non-finite (`andps` with the inf mask, `cmpeqps`, low three lanes),
a box extent above `1e6` per lane, any edge squared below `6.24999984e-06`, and
the cross length below `2.49999994e-05`; the two exit blocks return `AL` 0 or 1.

## `MeshToColliderFaces` (0x142cf2010) — the double-sided shell builder

Read in full; not implemented yet. Contract:
`void f(rcx = geometry object, rdx = mesh source, xmm2 = epsilon, r9w = mode flag)`.

The source is `{ +0x00 = vertex array (vec4 each), +0x08 = int vertex count
(nv), +0x10 = face record array, +0x18 = int face count (nf) }`, where a face
record is `0x18` bytes holding three vertex indices at `+0`, `+0x08`, `+0x10`
(each a 64-bit pair whose low dword is the index and whose high dword is `-1`
when the sub-face is present).

1. `mode = (epsilon >= [0x142f897c4])`. In mode the emitted count is
   `2*(nf + n_extra)` where `n_extra` counts, per face record, how many of the
   three `+4`/`+0xc`/`+0x14` index dwords are not `-1`; in plain mode it is
   `2*nf`. Two allocations follow through the allocator wrapper `0x142cadee0`
   (allocator object `0x142f7aa00`, alignment `0x10`): an index array of
   `count * 0x14` bytes and a vertex array of `nv * 0x20` bytes.
2. The vertex array holds two vec4 blocks: the first `nv` entries are
   `v + epsilon` (the expanded surface), the second `nv` are `v - epsilon`
   (the shrunk surface).
3. Per face, two `0x14` index records are filled: the first with the raw
   indices in order `(+0, +0x8, +0x10)`, the second `nf` records later with
   the same indices `+nv` and in reversed order `(+0x10, +0x8, +0)` — so the
   collider is a closed shell: an outward triangle and an inward triangle with
   opposite winding. Each record is `{u32 i0, u32 i1, u32 i2, u32 0,
   u16 mode}`.
4. In mode, each face record whose `+0`/`+0x08`/`+0x10` high dword equals `-1`
   additionally emits a pair of `0x14` records (a `0x28`-byte block) stitching
   that vertex to the next slot's vertex across the expanded and shrunk
   surfaces — the shell's side wall along a boundary edge:
   `(a_out, a_in, b_in)` and `(b_in, b_out, a_out)`.
5. Finally it calls `ColliderMeshEmit` (`0x142ccc120`) with the geometry object
   and the two arrays, then frees both.

Consequence for item 1: the collider geometry is a shell inflated by the
caller's epsilon, so the brush's own surface is *inside* it; a sweep sees the
expanded surface and the shrunk surface as two separate triangles pairs.

### The two calls after it

`ColliderMeshEmit` (`0x142ccc120`) is a thin wrapper, read in full: it zeroes a
`0x40`-byte local whose three owned pointers sit at `+0x10`, `+0x20`, `+0x30`,
calls `ColliderFaceAppend` (`0x142cca460`) with `(local, geometry object,
arrays)`, frees the three arrays and returns the append's `bool`. The routine
at `0x142ccc1e0` next door is a segment/plane distance helper used by the
appender's per-triangle test: it reads a segment (`[r8]` to `[r9]`, direction
`[r8+0x10]`), a triangle at `[rcx]`/`[rcx+0x10]`, a scalar at `[rcx+0x20]`,
builds the plane normal by the same rotate-three cross product as the sweep,
clamps the distance with the constants at `0x14306ad20` / `0x142f84a00` and
rescales it into the triangle's own space.

`ColliderFaceAppend` (`0x142cca460`, body `0x142cca460`-`0x142ccad72`, read up to
the sort at `0x142cca810`) is `bool f(rcx = builder state, rdx = out (0x30 bytes,
zeroed first), r8 = source)`. Source record count is `[r8+0x10]`, clamped to
`0x4000000`; `[r8]` is the index-entry pointer array and `[r8+8]` the vertex
array. An index entry is `0x14` bytes: `i32 i0, i32 i1, i32 i2, u16 mode,
u16 a, u16 b`. Vertices are `0x10` bytes each (a vec4), and the same array holds
the expanded block then the shrunk block, so an index past `nv` selects the
inner surface.

Per entry it: reads the three vertices, calls `ColliderTriangleDegenerate`
(`0x142cd56e0`) and skips the entry when it says degenerate; otherwise appends a
`0x60`-byte record to the builder's face array at `[state+0x20]` (capacity
`[state+0x28]`, count `[state+0x2c]`, grown by 1.5x, minimum 2, reallocated at
`[state+0x2c] = 0x142cca695` and copied with `0x142efe2b0`). The record:

- `+0x00` vec4 = component-wise `min` of the three vertices;
- `+0x10` vec4 = component-wise `max`;
- `+0x20` vec4 = `(min + max) * 0.5` (constant `0x142f844e0`);
- `+0x30` = `{ i32 -1, f32 area, i32 i0, i32 i1 }` where area is `|cross| * 0.5`
  (the normal is the same rotate-three cross as the sweep, `|cross|` is twice
  the area, `0x142f80ff8` = 0.5);
- `+0x40` = `{ i32 i2, i32 -1, i32 -1, i32 -1 }`;
- `+0x50` = `{ u16 mode, u16 a, u16 b, u16 0 }`.

Alongside it tracks `max(i)+1` over the three indices and accumulates `float`
area into `[out+0x28]`. An empty result zeroes the whole `0x30`-byte out struct
and returns `count <= 0`.

With at least one face the tail (`0x142cca810`-`0x142ccad72`) does four things,
now read in full:

1. `0x142ccb060` is **not a sort** it is a pooled hash-array init: the bucket
   count is `round_up_pow2(n)` for `n = 3 * faceCount` (the usual
   `n |= n>>1 ... n++` bit trick, stored at `[container+0x20]`); it allocates
   `count * 4` bytes of `i32` buckets at `[container+0x18]` filled with `-1`,
   and `count * 0x20` bytes of cells at `[container+0]`, memset to zero, then
   threads them on a free list (`cell[+0x10] = i+1`, last `-1`, head at
   `[container+0x14]`, used count `[container+0x8]`, capacity
   `[container+0x0c]`). The appender passes it into the `[rbp-0x80]` local.
2. It walks every face's three edges maintaining that hash of **undirected
   vertex-pair keys**: the key packs the two indices as `(hi << 32) | lo`, both
   orders are probed, the mixer is `h *= 0x15; h ^= h >> 11; h *= 0x41;
   h ^= h >> 22` masked with `bucketCount - 1`, collisions chain through the
   `i32` at cell `+0x10`, the key is compared at `+0x8`. When the same pair
   arrives from a second face the two faces are linked through the five `i32`
   edge slots at `+0x3c`, `+0x40`, `+0x44`, `+0x48`, `+0x4c` of the `0x60`-byte
   face record (neighbour face per edge, and which of the neighbour's edges
   points back).
3. It allocates the compacted vertex array at `out+0x08`: `(maxIndex+1)` vec4s
   of `0x10` bytes, each copied with its `w` lane forced to `0`.
4. It allocates `(2 * faceCount - 1) * 0x50` bytes at `[state+0x30]` as the
   **BVH build nodes** (`[state+0x38]` = used count, `[state+0x3c]` =
   capacity), calls the builder `0x142ccb1b0` (returns the root node index),
   then calls the finalizer `0x142ccad80` and frees the hash cells and the face
   array.

### The BVH build node (`0x50` bytes, builder `0x142ccb1b0`)

A leaf is taken whenever the face count is `<= 4`. Leaf fields written by the
builder: `+0x00` min and `+0x10` max accumulated over the leaf's faces,
`+0x20` = 0, `+0x28` = the first face pointer, `+0x30` = `-1`, `+0x34` = `-1`,
`+0x3c` = face count, `+0x40` = 1 (leaf), `+0x44` = bitwise OR of the faces'
`+0x54` words. The split path starts at `0x142ccb2a2` and is not yet read.

### The mesh source the finalizer produces (`0x30` bytes, `0x142ccad80`)

`+0x00` nodes (allocated `buildNodeCount * 0x20`), `+0x08` vertices (the
compacted `0x10`-stride array), `+0x10` a per-face array (`faceCount * 0x20`),
`+0x18` build node count, `+0x1c` vertex count, `+0x20` face count, `+0x28`
summed triangle area. The traversal rewrites each `0x50` build node into a
`0x20`-byte runtime node, writing the face index at `+0x18`, a byte `3` at
`+0x1e` and the count at `+0x1f`; that `0x20`-byte node is exactly what the
verified `fn/MeshSweep` walks, so the two ends of the chain now agree.

### The BVH split rule, first path (builder `0x142ccb1b0`, read to `0x142ccb462`)

Signature: `u32 build(state, faces, count, scratchA, scratchB)`; leaves at
`count <= 4`. Otherwise:

1. Union the leaf-style box over all `count` faces (`0x60` stride); `d = max - min`.
2. If all three extents are `>= 0.005` (`0x142f897c4`): axis = the largest of
   `d.x`, `d.y`, `d.z`, with `z` as the default (comparison order is
   `if d.x > d.y { if d.x > d.z {0} else {2} } else { if d.y > d.z {1} else {2} }`).
3. Emit an internal node at `[state+0x38]++`, stride `0x50`: `+0x00`/`+0x10` =
   the union box, `+0x20` = 0, `+0x28` = 0, `+0x30` = **split axis**,
   `+0x34` = `-1` then the first child index, `+0x38` = second child index,
   `+0x3c` = 0, `+0x40` = 1 then `max(child heights) + 1`, `+0x44` = the OR of
   the children's `+0x44` words.
4. Split by **array half**, not spatially: `half = count >> 1`, first child on
   `faces[0..half]`, second on `faces[half..count]`. So the tree is balanced by
   index order and the face array's order is the only spatial input.

If any extent is below `0.005` the builder takes the second path at
`0x142ccb462`, which pre-normalises by `1 / extent[axis]` (`0x142f7aae4` = 1.0)
into **eight `0x30`-byte bucket entries** initialised to `+inf` /
`-inf` (constants `0x1435ecd00`, `0x142f817a0`), i.e. an octant bucket split for
degenerate/flat geometry. That path (to `0x142ccbd37`) is the remaining read.

### The finalizer's box padding

`0x142ccad80` starts from `0.01` and `max()`es it with `0.005`
(`0x14311e0c0`, `0x1435ecd10`), so the runtime `0x20`-byte node boxes are padded
by at least `0.01` per side.
