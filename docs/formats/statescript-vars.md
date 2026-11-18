# The Statescript runtime variable pool

Read 2026-11-15 from `Overwatch.exe` in the working project (`0x140000000`
frame). Addresses and conclusions only; the client's bytes stay in the project.

This is the thing a mode's script writes a hero into. `docs/hero-plan.md`
listed "what binds runtime variable 940" as the pick, open since 2026-11-09;
this page closes the *variable table* half of that question and shows that the
other half cannot be closed by an immediate scan.

## 1. The objects

| address | size | what it is |
|---|---:|---|
| `0x1421530B0` `StatescriptVarPoolConstruct` | 375 | `pool* ctor(pool* rcx, void* instance)`; the only ctor used by `0x140A27960` |
| `0x142153230` | 106 | the other ctor: same pool, but the element factory comes from the owner at `+0x4B0` |
| `0x142153430` | 74 | `pool* dtor` |
| `0x142153390` | 148 | destroys the 16-bucket table at `pool+0x20` |
| `0x142153950` | 345 | `element* element_alloc(factory* = pool+0x10)` |
| `0x140909800` | — | a stack-vector `push_back` used by the bucket append |
| `0x142153AB0` | 191 | `key(configVar*, ctx*)` — turns a config var into a pool key |
| `0x142157910` `StatescriptSlotResolve` | 178 | the **inserter**: bucket select, `push_back`, id and element store |
| `0x1421551E0` | 154 | the getter that is called with the real pool object |
| `0x142155280` `StatescriptApplyPass` | 270 | walks the second table at `instance+0x4A0` |
| `0x140A27960` | 152 | `pool_ensure(instance)`: `Alloc(0x240)` -> ctor -> `[instance+0x15A8]` -> `ApplyPass` |
| `0x140A263A0` | 104 | re-runs `StatescriptApplyPass` only |
| `0x140A259D0` / `0x140A25AF0` | 173 / 208 | instance destructors: pool dtor, then `Free(pool, 0x240)` |

A statescript instance therefore carries its pool at **`instance+0x15A8`** and a
second table of the identical shape at **`instance+0x4A0`**.

## 2. The pool's layout (`0x240` bytes)

| offset | holds |
|---|---|
| `+0x00` | `u32` element count |
| `+0x08` | the owning script instance (the pointer the ctor was handed) |
| `+0x10` | the element-factory object (`Alloc(0x68)`), block size **`0xB8`** |
| `+0x18` | `u32`, left zero by the ctor |
| `+0x20 .. +0x21F` | **16 buckets**, `0x20` bytes each |
| `+0x220` | `u32` bucket count, written as `0x10` |
| `+0x230` | one byte, zero at construction, read by `0x142157910` only |

`+0x224..+0x22F` are written by neither ctor and `Alloc` does not zero in its
own body, so they are **uninitialised**; no reader was found. Whether `+0x230`
has a setter outside this family, or is dead in this build, is not settled.

### A bucket (`0x20` bytes) and its entries

A bucket is an inline small-vector:

| offset | holds |
|---|---|
| `+0x00` | `qword` data pointer |
| `+0x08` | `u32` count |
| `+0x0C` | `u32` capacity with `0x80000000` = "inline" |
| `+0x10` | the first inline entry |

An **entry** is `0x10` bytes: `{ u32 identifier; u32 pad; qword element }`. The
bucket for an identifier is `pool + 0x20 + 0x20 * (identifier & 0xF)` — no hash
function, no rehash, no deletion anywhere in the family.

## 3. The lookup

The same 19-instruction skeleton appears in thirteen functions: pick the bucket
from `id & 0xF`, walk the entries **backwards**, compare the entry's `u32`
against the identifier, and on a miss call `StatescriptSlotResolve 0x142157910`
to create the binding. `0x1421551E0` takes the identifier from its node's
`+0xAC`; the numbered getters take it as an argument.

| address | signature | identifier from |
|---|---|---|
| `0x1421551E0` | `element* get(table*, node*)` | `node+0xAC` |
| `0x142154600` | `element* get(table*, ctx*, u32 id, qword* out)` | `r8d` |
| `0x1421544E0` | `element* get(table*, ctx*, u32 id, qword* out, bool allow)` | `r8d` |
| `0x1421543D0` | `element* get(table*, ctx*, u32 id, void* out, bool)` | `r8d` |
| `0x142154B50` | `element* get(table*, ctx*, configVar*, qword* out)` | `cv+0x10`, scope `cv+0x14` |
| `0x142158450` | `void get(table*, u32 id, element**, qword*, bool)` | `edx` |
| `0x1421583B0` | same, table := `*(table+8)+0x4A0` | `edx` |
| `0x1421580A0` | `void get(table*, node*, element**, qword*, b,b,b)` | `node+4` |
| `0x142153EA0` | `element* get(pool*, node*)` + value refresh | `node+4`, scope `node+0` |
| `0x1421540E0` | `element* get(pool*, node*)` | `node+4`, scope `node+0` |

So **a read creates the binding**: a miss inserts an element with flags `0x800`
(plus `0x40` when `pool+0x230` is set, and `0x400` for identifiers
`0xFF3F..0xFFFE`). This is why "who wrote 940" cannot be answered by looking for
a store: the read is the first write.

## 4. The element (`0xB8` bytes)

| offset | holds |
|---|---|
| `+0x00` | a self pointer |
| `+0x40` | the binding/record array |
| `+0x48` | its count; `>0` means the variable is dynamically bound |
| `+0x50` | the **stored** value, `0x10` bytes `{qword payload; u32 aux; u32 type}` |
| `+0x60` | the **live/cached** value, same layout; refreshed from `+0x50` by `0x1421587D0` |
| `+0x70` | free-list link |
| `+0x90` | the owning table |
| `+0x98` | `-1` |
| `+0xAC` | the identifier |
| `+0xB0` | flags dword (`0x800` at birth, `0x40`, `0x400`, `0x20`, `0x180`) |

`0x141941500` is the value writer (type at `+0xC`, `0xFF` = empty) and
`0x14193D210` the 23-byte value copy-assign; both are the engine's generic
parameter helpers.

A write to a variable is *not* a plain store: `0x142153770` -> `0x142157730`
selects an existing binding slot by priority (`[rec+0x3C]` float compare,
`[element+0x40]` array, stride `0x48`) and stores through `0x142152DF0` /
`0x1421550D0`, then applies it with `0x142152040`. Callers of `0x142153770`:
`0x14214F540`, `0x14214F6B0`, `0x14214FD00`, `0x142151B90`, `0x142156F30`.

## 5. `STUConfigVarDynamic`'s layout is pinned

`0x142153AB0` (config var -> key) reads the identifier and the scope straight
off the object, and `0x142154B50` uses the same two offsets:

| offset | field |
|---|---|
| `+0x00` | vtable (class `0x4B093107`, registered by `0x140184AA0`) |
| `+0x10` | **`m_identifier`** (`0x4D2DB658`) |
| `+0x14` | a scope byte |

That is an independent confirmation of the class registration recorded in
`frontend-pipeline.md` section 4b, from the *reader* side rather than the
descriptor side.

## 6. The consequence for runtime variable 940

**The number 940 is never an immediate in the code.** `0x3AC` occurs in 70
instructions on this image; every one of them is a struct displacement
(`[reg+0x3ac]`), an unrelated bound (`cmp [rbx+0x3ac], 0x10`), or part of an
unrelated constant. None sits in the pool family
(`0x142153030..0x142159xxx`) and none is passed as an identifier to any getter
or writer above.

The identifier reaches the pool **only as data**: the graph's
`STUConfigVarDynamic` object carries it at `+0x10`, `0x142153AB0` turns it into
a key, and one of the getters above binds it. So:

- "the store that writes 940" is not a store this image can be searched for;
- the pick arrives from outside the mode's data, i.e. from whichever executor
  hands the graph that config-var object — the client's copy of the player's
  hero, or the value the server sends with the spawn;
- the candidate set for the executor is the writer table of section 4
  (`0x142156F30`, `0x1421565E0`, `0x14214F540`, `0x14214F6B0`, `0x14214FD00`,
  `0x142151B90`). Distinguishing them needs the **graph node type** the mode
  executes, not another immediate scan.

`dev/data/rea/imm940.json` (154 candidate sites, 2026-11-15) is therefore a
dead end by construction: an identifier scan cannot find a data-borne
identifier. It is kept only as the record of a negative result.

## 7. What is open

1. Which executor consumes the hero node's config var (section 6). Next read:
   the statescript node types of the mode's controller graph, then which of the
   six writers is reachable from the graph interpreter.
2. `pool+0x224..+0x22F` (no writer, no reader) and `pool+0x230` (one reader, no
   writer).
3. The element factory `0x68` object beyond the fields the ctor writes, and
   `0x1421579D0` / `0x14238F3F0`.
4. Who writes `[instance+0x4B0]`.

## 8. Tier and next step

`statescript` is a **tier-A** system (`docs/tiers.md`): an implementation is
done only when the emulator ladder proves it, so the pool is a *read*, not a
port. Nothing in this page is implemented; `crates/*` has no statescript
variable table. The selector works from the mode's *data*
(`ow_tank::hero_select::mode_applied_hero`), which is tier B and proved over the
install, and it says plainly that a runtime variable's value is the player's
pick.

## Provenance

Read 2026-11-15 by a single instrumented pass over
`dev/data/offline_recover/module_offline.bin` with `python dev/fn.py`
(`read`, `callers`, `callees`, `find`) plus a linear sweep of the pool
family; the image is the same bytes as the program in the Ghidra project
(`docs/ghidra-image-audit.md` section 2.1). No decompiled text is reproduced
here; every claim is an address plus a conclusion.
