# Static collision: where the map's world comes from

The character sweeps a Domino world. This page answers where that world's
shapes come from, and which route is still unread. The character's own query is
[`character-collision.md`](character-collision.md); the pools are
[`shape-ingest.md`](shape-ingest.md); the world struct is
[`domino.md`](domino.md); descriptor `C` is
[`model-collision.md`](model-collision.md).

This page replaces eighteen sequential checks with their converged answer; the
check-by-check trail, including the two withdrawn intermediate verdicts, is in
the history of this file (`git log -p -- docs/formats/static-collision.md`).

## The answer

**The world is filled, per model, by a per-instance builder.** Every placed
instance of a mesh-carrying model builds one Domino body with one type-3 mesh
shape per holder. On the practice range all 272 mesh holders of the 161
mesh-carrying models pass the filter, so the range's world carries 272 shapes.

**The kind-`0x11` map chunk has no consumer in the read set.** Its payload's tail
element is a complete `MeshArrays` in the client's exact record layout (203,999
vertices / 236,957 nodes / 343,474 triangles), and the assembler `0x14209fc90` is
not a chunk consumer: its context is a `0x50`-byte object the same function
allocates empty (`Alloc(0x50, 0)` at `0x1420251d1`, constructor `0x14209ea30`),
and the list it walks is the **model's own holder list** — field `0xCB4D298D` at
`STUModel+0x140`, the same slot the per-model builder walks — filtered on the
holder's mode byte at `+0x2a` being `1`. That byte is a declared field of the
holder class (`0x89AABA94`, registered at `+0x2a` by `0x141510382`), so it is
model-asset data. None of the 279 holders carries it, so the assembler's four
counts sum to zero and it returns before allocating (`0x14209ff8a`).

The viewer is not the client here: `ow_tank::collision_level` reads the level
collider out of the chunk's tail element by hand (`tests/collision_level_real.rs`),
and the client function that consumes the same element is the open link.

## The entity route: a dead end

The range's entity chunks name **none** of the fracturable (`C`) assets: 0 of 550
placeables, 0 byte-level hits in 202,688 bytes. The entity GUIDs the chunks do
carry (`0x040000000000008b`, `0x040000000000011b`, ...) are populated and parse,
so this is a real zero, not a parser miss.

## The model route

`STU_537E56E4` sits on 161 of 229 models as 272 blocks. The per-model route:

| part | address | what it does |
|---|---|---|
| the collision list | `STUModel+0x140` | this build's slot, not the reference's `+0x118`; field `0xCB4D298D` |
| the reader | `FUN_14210bac0` (`0x14210bac0..0x14210bfa5`, 0x4e5 B) | `rcx = [rdi+0x140]`, bounds against `[rdi+0x148]`, at `0x14210bb6b` and `0x14210bc04` |
| the unpack | `0x141b53af0` | block -> mesh record |
| the record | `0x142cae540` (`MeshShapeFill`) | `0x4c` bytes, verified dword for dword |
| the query | `0x142caf6c0` | a query-only path: triangles tested in a stack buffer, nothing written |
| the query's caller | `FUN_1421088e0` (`0x1421088e0`, sites `0x142108bbf`, `0x142108d18`) | a broadphase: four bucket arrays at `param_1+0x1e8` |
| the query's owner | `FUN_14212e070` | scene-side static-collision query component, lazy broadphase at `+0x2d8` |

That path is **query-only** and cannot be the character's world. It is consumed
through `FUN_14202c3a0` and its hit callback `FUN_14203d6c0`, entered from
`FUN_141fb87e0` (called from `0x141fb69f0` and `0x141fb8460`).

## The per-instance builder

`0x14201ae60` (`0x14201ae60..0x14201c887`, six contiguous `.pdata` fragments) is
the builder. It has **four `E8` callers**, all state-sync functions of one
collision component:

| caller | meaning |
|---|---|
| `0x142022030` | "make the body match the state" |
| `0x1420195e0` | mask-membership change |
| `0x142014b50` | state sync |
| `0x142015f70` | state sync |

Two of them are reached from the component's per-frame update, and the
component's guards are runtime scene-graph reads (the node's model object
`+0xe8 -> +0x28`, the node's Domino owner id `+0x620 -> +0x31f8`), so the route
is live code, not an editor path.

What it does: walks `[model+0x140]`, filters the holders on the mode byte, and
emits one Domino shape each through `ShapeAddToBody` / `OwnerCreateBody`. The
filter is the mask all-ones, the filter byte and the shape mode default `0`, so
on this map every holder becomes a shape.

## The world slot

The owner id the builder hands over is a Domino **world slot**, not a pointer:
`[node+0x620]+0x31f8` (`0x14202f800`), decoded through the same table
(`0x1442a0bc0`) and the same encoded-pointer decode the character sweep uses.
With no `+0x620` record the accessor returns `0xffff`, which both
`OwnerCreateBody` and `0x142cc3f50` reject. A node also creates its own static
body in that slot (`[node+0x620]+0x31fc`), so per-model bodies and the character
are siblings in the node's world.

`[node+0x454]` bit `0x200` gates both routes at once. What produces the creation
record that carries that bit is **open**: all 632 dispatch sites of the
`WorldBase` slot-8 entry (`0x143367670`) are enumerated, and none passes a
creation record.

## The collision component

| part | address / value |
|---|---|
| constructor | `0x14200a9a0` |
| allocation | `0x14200a5f0`, size `0xad0` |
| registration | `0x14200bab0`, kind flags `0x14`, size `0xad0`, name `Unknown` |
| primary vtable | `0x142f7d608` |
| base interface | `0x142f7d648` (not `0x142f7d320`, a neighbouring folded vtable) |
| pair-with-a-node | `0x14200f840` -> primary slot 4 = `0x14201cf40` |
| attach hook | `0x14200ee80` (interface slot 1), node from `[entity+0x250]` |

Whether an entity carries this component is decided in the engine's component
driver, which is **unread**. The pair-with-a-node entry supplies
`FUN_142017010`'s arguments from its *entity* argument, and the attach hook tests
no asset-derived condition.

## Check 17–18: the map-load and node-record tail

- The `WorldBase` slot-2 entry is a release, and the map-load entry
  `0x14055a0f0` is read; the streaming world path is not.
- The node record's `+0x18` is a Domino **settings description**, not a
  placement: `DmWorldConstruct` (`0x142cbeb70`) reads the pool counts at
  `+0x20..+0x3c` from it. That is the same description
  [`domino.md`](domino.md) documents; this check is the second reader that
  corroborates it.

## What is left, in order

1. **The kind-`0x11` chunk's producer.** The largest unread block of collision
   data in the client. Next: the callers of `FinishMapChunkAsset`'s slot-`0x1d`/
   `0x21` path, or `FUN_141fe37a0`'s consumer of `work+0x60`.
   Addresses: `0x142e492a0`, `0x141fe37a0`, `0x141ff54e0`.
2. **The entity-side driver** that instantiates the collision component for a
   node: the component list walker around `0x14077f000`, caller of
   `0x1433633c8 + 8`.
3. **The `WorldBase` slot-8 creation record** producer (the `+0x454` bit
   `0x200` and the settings description).
4. **The asset-preload completion poller** — the completion drain is
   `FUN_141fe0ac0` (`FUN_141fcd2c0` → `FUN_141fe5e20`); flood finds no function
   start at `0x141fe0f80`, which it places in the padding after
   `FUN_141fe0ac0`. The Ghidra label `SetPreloadLoaded` for `0x141fe0f80` is
   the callback that sets the loaded byte at `+0x78`.
5. **The per-model transform writer** for a placed map entity: `0x142000620`
   writes the scene component's `+0xd0`/`+0xe0`/`+0xf0` and is verified as
   `fn/ShapeWorldTransform`, but who writes it for a placed prop is unread.
6. **The `[component+0xc8]` arrays' consumer** — four arrays (mesh `0x60`, point
   cloud `0x70`+header, capsule `0x50`, sphere `0x40`) are built and dropped.
7. **`BuildBvh`'s sector-reader candidates** `0x142ccb1b0` (reachable from
   `0x142cca7d9`, `0x142ccb2db`, `0x142ccbc1c`) — nobody has read them for a
   sector-array access.
