# Maps, chunks and world assembly

A map is a set of chunk assets. A chunk holds a placeable list; each placeable names a model and a look. The install supplies the data; the client's streaming policy and collision path are
open.

## Current state

- **Read and implemented:** chunk assets, the placeable kind vocabulary, the kind byte in the asset GUID, the model/look joins, the map-to-chunk link (`FUN_141b32e20` `0x141b32e20` synthesises the chunk GUIDs from the selected map asset's index; the kind table it indexes is `Sources::chunk_kinds`), and the chunk set of a map asset (`LoadMapAssetChunks` `0x141ff5c80`).
- **Header payloads:** 42 of the 305 type-`0x09F` headers are in the encoded store, 263 in type-`0x09C` bundles. The bundle flag and lookup are read (`FUN_141fd5820` `0x141fd5820`) and implemented in `ow-tank::bundle`.
- **Map variations:** pairing and identifiers read; the client has **no** selector (below).
- **Practice-range and named-map resolution: viewer defaults.** `ow-tank::mapresolve::find_practice_range` finds the header whose `m_mapName` is `Maps\TrainingRoom\Training Room - Practice`, takes the first paired variation whose mode's `STUGameMode.displayName` (`0x5DB91CE2`) is exactly `Practice Range`, and resolves only that variation's chunk set. `--map <m_mapName> [--variation <index>]` selects any readable header by exact name and one of its paired variations; both call `resolve_scene` on the variation's `m_BF231F12` scene map, using the client's stored-refs-plus-synthesised chunk loader. The retired viewer drew the practice range. `MapSelection::SceneMap(guid)` is the client-faithful path: the scene map asset GUID the level-load message supplies; header metadata is attached only when a unique header variation names that scene map.
- **Persistent map world:** `ow_tank::world::MapWorld` keeps the selected source metadata, the resolved chunk set, entity placeables with their parsed component root classes, all trigger volumes (kind `0x17`), and area boxes (kind `0x0A`). `ow_scene::load` returns a `LoadedScene` retaining that world, the geometry, `ow_engine::runtime::EngineRuntime` and `loadstate::LoadMachine`; `LoadedScene::report()` gives stable text/JSON facts.
- **Model groups: expanded.** A kind-`0x01` placeable's own transform is identity; its groups carry the looks and its entries the world transforms.
- **Bundle directory: consumer verified, stream-prebuilt** (`fn/BundleDirectoryLookup`). The blob is copied out of the ResourceGraph `'trg'` content stream (`FUN_141feb350`); no client code assembles or sorts it.
- **Open:** the streaming policy (which chunks load when), the entity-placeable to live-engine component driver, and the cell decoder (collision → shapes). The walk uses the level collider (`formats/chunk-kinds.md` §4b).

## The chunk vocabulary

The client's own names (`formats/chunk-kinds.md` has the whole table and the decoder):

```text
placeable kinds  MAP_PLACEABLE_MODEL_GROUP  MAP_PLACEABLE_LIGHT
MAP_PLACEABLE_ENTITY  MAP_PLACEABLE_OCCLUDER  MAP_PLACEABLE_AREA
MAP_PLACEABLE_SOUND  MAP_PLACEABLE_REFLECTIONPOINT  MAP_PLACEABLE_LABEL
MAP_PLACEABLE_TEXT  MAP_PLACEABLE_EFFECT  MAP_PLACEABLE_FOG
MAP_PLACEABLE_UNKNOWN  teMAP_PLACEABLE_TYPE_FRACTURABLE_CHILD_BREAKABLE
teMAP_PLACEABLE_TYPE_SH_PROXY_VOLUME  teMAP_PLACEABLE_TYPE_DIFFUSE_GI_VOLUME
teMAP_PLACEABLE_TYPE_TRIGGER_VOLUME  MAP_PLACEABLE_DEPLOYMENT_ZONE_VOLUME

chunk kinds      MAP_CHUNK_COLLISION (0x11)  MAP_CHUNK_PATHING (0x12)
MAP_CHUNK_SOUNDAREA (0x13)  MAP_CHUNK_DYNAMIC_SPAWN_GROUPS (0x1B)
teMAP_CHUNK_ADDITIVE_COLLISION (0x10)  teMAP_CHUNK_ADDITIVE_PATHING (0x23)
teMAP_CHUNK_STREAMING (0x27)
```

The chunk's asset GUID holds the kind id in bits 32..39, so a chunk is parsed by its declared kind, not a guess.

## Placeable kinds

Walking each placeable by its declared size over the install:

| id | kind | assets read | placeables | reference fields |
|---|---|---|---|---|
| `0x01` | model group | 18 | 6,880 | 15,475/15,475 model refs |
| `0x04` | reflection point | 17 | 1,862 | no GUID fields |
| `0x07` | text | 2 | 98 | 294/294 |
| `0x09` | light | 17 | 9,076 | 2,090/2,090 |
| `0x0A` | area | 17 | 587 | no GUID fields |
| `0x0B` | entity | 20 | 39,156 | **0/39,156 resolve** |
| `0x0C` | sound | 17 | 2,641 | 2,641/2,641 |
| `0x0D` | effect | 15 | 2,734 | 2,734/2,734 |

Three boundaries:

- **No `0x08` bucket exists on this install**; the reference's `MAP_PLACEABLE_MODEL` (`0x08`) matches no chunk. The flat "Model" reading is the `0x01` model group.
- **The entity body is open**: its 39,156 reference-shaped qwords never resolve to an asset, so the field is not a GUID. The size walk itself is exact.
- **The sequence kind (`0x18`) is unmeasured**: 1,316 assets are in the registry, but all twenty sampled are not downloaded.

Reader: `ow-tank::mapchunk` (`Kind::from_type_id`; `MapChunk::parse` takes the declared kind). `crates/ow-tank/tests/mapchunk_kinds_real.rs` asserts, for every kind whose GUID declares it, that the walk is clean, every body fits the kind's struct and every typed reference resolves — with the two measured exceptions below.

### The reflection-point body is not always the reference size

The reference's `teMapPlaceableReflectionPoint` is 168 bytes (`0xA8`), and 1,840 of 1,862 placeables here are at least that long. **The other 22 sit in one chunk:** `0x0dd000043f7d3ca0` (62 placeables) carries bodies of 152, 168, 184 and 200 bytes in the same file, with valid transforms in every case. The tail the reference reads (seven floats and five ints past `+0x78`) is therefore not a fixed part of the record. The client's per-placeable dispatch — the chunk assembler is `0x14209fc90` (chain root, fragment `0x1420a02f6`; `docs/systems-coverage.md` row 12) — is not read. Until then the body read is bounded by each placeable's declared size (a short body yields defaults instead of the next placeable's UUID) and the sweep prints the fitted count instead of asserting a body size.

### The entity component vocabulary is data

An entity placeable's body is a table of `{u32 component id, u32 relative offset}` records (`ow_tank::mapchunk::InstanceDataRef`). The word is **not** an STU class hash: it is a small component id, and the STU asset at `record offset` is the component's data, whose **root instance hash names the class**. `crates/ow-tank/examples/map_entity_probe.rs` reads the practice range this way: 34 chunks, **550 entity placeables, 644 records, 13 distinct ids**, 475 carrying the model component.

| id | root class hash | class | entities |
|---|---|---|---|
| `0x02` | `0x02DEEEA0` | `STUModelComponentInstanceData` | 475 |
| `0x03` | `0x75526BC2` | `STUStatescriptComponentInstanceData` | 47 |
| `0x06` | `0xB1B9C667` | `STUWaypointInstanceData` | 10 |
| `0x09` | `0x83DEC8C7` | `STU_83DEC8C7` (unnamed) | 6 |
| `0x0b` | `0x64100592` | `STUTargetTagInstanceData` | 49 |
| `0x0d` | `0x0993C1FE` | `STU_0993C1FE` (unnamed) | 4 |
| `0x0f` | `0x50CC8187` | `STU_50CC8187` (unnamed) | 8 |
| `0x10` | `0x99257985` | `STUECAISpawnerInstanceData` | 1 |
| `0x11` | `0xF199249B` | `STUECHintPointInstanceData` | 30 |
| `0x17` | `0x5AD3B86B` | `STU_5AD3B86B` (unnamed) | 4 |
| `0x1a` | `0xA53894DC` | `STU_A53894DC` (unnamed) | 4 |
| `0x1e` | `0x139CCB2F` | `STU_139CCB2F` (unnamed) | 4 |
| `0x20` | `0x7D175935` | `STU_7D175935` (unnamed) | 2 |

Every named component's stream parses as a full STU v2 asset at its offset. The engine class behind each component id is the remaining link; `formats/static-collision.md` ties the collision builder's second argument (the 0x300-byte scene component) to the model component.

## Spawn records and the practice range's spawn room

**Data: read. Selector: none in this client.** The spawn-bearing chunks are kinds `0x16` (`MAP_PLACEABLE_TYPE_SPAWN_GROUP`), `0x19` (`MAP_PLACEABLE_SPAWN_VOLUME`), `0x1E` (`MAP_PLACEABLE_TYPE_DYNAMIC_SPAWN_POINT`) and `0x1B` (`MAP_CHUNK_DYNAMIC_SPAWN_GROUPS`). On the practice variation (`0x080000000F69002E`, map id `0x0F69002E`) the spawn-volume, dynamic-point and dynamic-group chunks are the empty 16-byte header and the 25 kind-`0x16` records are all AI bot groups. **The practice map ships no player spawn record.** Flood's complete `.text` read found no player-spawn selection routine (`PlayerStart`, `SpawnRoom`, team-spawn chooser): the client carries map spawn metadata and AI spawn-volume awareness (`InsideSpawnVolume`, `Avoid Spawn Blockers`), while the player's spawn is server/game-mode authoritative. `ow_tank::world::MapWorld` therefore reports spawn-placeable counts and every trigger volume as map data, never as a player spawn.

The two `teMAP_PLACEABLE_TYPE_TRIGGER_VOLUME` (kind `0x17`) placeables are readable: an STU blob at `+0x64` (4-byte payload length, then `STUD`), then

| offset | type | meaning |
|---|---|---|
| `+0xA0` | `f32[3]` | unit yaw axis `(x, 0, z)` |
| `+0xAC` | `f32[3]` | box centre, world space |
| `+0xB8` | `f32[3]` | half extents `(x, y, z)` |

The practice volumes are `(71.169, 0.948, 53.110)` with half extents `(11.861, 5.179, 7.608)` and `(58.663, 15.800, -22.654)` with half extents `(3.500, 9.000, 9.250)`. The first centre lies inside the `MAP_PLACEABLE_AREA` box centred `(70.546, 0.498, 53.797)` (half extents `(12.663, 6.326, 8.184)`) and contains the `Change Hero` (`(66.913, -0.937, 45.648)`), `Settings` (`(80.274, -2.139, 53.563)`), `Reset` (`(78.632, -2.139, 55.879)`) and `Activate` (`(68.149, -4.000, 56.987)`) text placeables; the collision floor under its centre is `y = -4.006` (the box's bottom is `-4.231`).

`ow-tank::mapresolve::spawn_room` reads the first volume whose centre lies in an area box (a diagnostic helper, not a spawn selector); `ow_tank::range_world::RangeWorld` still carries that field, and `ow_tank::world::MapWorld::trigger_volumes` keeps every valid kind-`0x17` box. The retired viewer used the volume as a declared camera default; the current viewer uses the median placement origin and reports the trigger volumes as map facts. Install test `spawn_room_real` pins the helper.

## The model and look join

A placement carries two references: `+0x00` the model (`0x00C`) and `+0x20` the model's **look** (`0x01A`). Every one of 14,093 placements in a 40-chunk census names a look, and all 8,331 distinct looks resolve. A look is `STUModelLook` (`0x5207484B`); its first field (`0xBAFDAFBA`) is an inline array of `STUModelMaterial` (`0x494B66C1`) with `0x33E51FDC` = `m_material` (asset `0x008`) and `0xDC05EA3B` = `MaterialID`. The join is the model's material id against the look's id; the chain to a texture is in `formats/materials.md`.

## Map headers and the map-to-chunk link

`STUMapHeader` is registered at `0x14031c580` with class `0x02514B6A` and size `0x240`. Its assets are tool type **`0x09F`** (GUID prefix `0x0790...`), not `0x079`; the client's type table lists 305 type-`0x09F` assets, all present in both base manifests of both regions and in the enUS text and speech manifests. 42 have a payload in the encoded store and parse as class `0x02514B6A` with `mapName` (`0x506FA8D8`) and a map reference (`0x4E87690F`); the other 263 have no encoding entry and live in bundles. The publisher's type `0x079` (prefix `0x01e0...`) is `VoiceCategory` and its 25 records are not in the map chain.

### The chain

```text
map selection
  -> STUMapHeader (type 0x09F, class 0x02514B6A)
  -> a paired m_D97BC44F mode entry / m_78715D57 variation
  -> the variation's m_BF231F12 scene map asset (type 0x002)
  -> chunk GUIDs: 4 stored references + the client's synthesised slots
```

The chunk GUIDs are not stored in the header. `FUN_141b32e20` computes each:

```text
guid = 0x0DD0000000000000 | (chunkKind[typeIndex] << 32) | (mapGuid & 0xFFFFFFFF)
```

`chunkKind[]` is the 0x24-entry table at `0x1439aa320`, stride `0x20`, kind at `+8`; `FUN_141b32e70` maps `(guid >> 32) & 0xFF` back through the same table. The loader `FUN_141ff5c80` takes the selected map GUID from `+0x70` of the loaded map object and calls `FUN_141b32e20` for type indices `0x1F`, `0x20`, `0x23` and `1..=0x1C`.

Those indices are **table slots**, and four kinds sit outside the loader's set:

| slot | kind | chunks in the manifest |
|---|---|---|
| `0x1D` | `0x11` | 305 |
| `0x1E` | `0x12` | 305 |
| `0x21` | `0x10` | 82 |
| `0x22` | `0x23` | 323 |

1,015 manifest type-`0x0BC` records are outside the 31 slots, and they are not a second path: the map asset stores those GUIDs. `LoadMapAssetChunks` reads, in order:

```text
+0x1B8         u64   one chunk GUID (kind 0x11 on every map seen)
+0x1B0/+0x1B4  u32 count, u32 relative offset -> count more chunk GUIDs
+0x1C0         u64   one chunk GUID (kind 0x12 on every map seen)
+0x1C8         u64   one chunk GUID (kind 0x23 on every map seen)
then slots 0x1F, 0x20, 0x23 and 1..=0x1C through FUN_141b32e20
```

A stored zero is the client's "nothing here" (`FUN_141fd3950` `0x141fd3950` returns `-1` and the loader does not register the handle). `+0x1B0` is the only slot for kind `0x10`; `0x11`, `0x12` and `0x23` have fixed fields and can also appear in the list. `ow-tank::mapresolve` reproduces the loader's order; `tests/map_resolve_real.rs` walks the practice range's 34 chunks.

### The loader's runtime fields in the map blob

The map asset is a **plain binary** (type `0x002`), and the loader writes runtime state into the same buffer beyond the shipped fields. `0x141ff5c80` stores one asset **handle** per requested chunk:

| handle | source |
|---|---|
| `+0x1D0` | `+0x1B8` (kind `0x11`, collision) |
| `+0x1D8` | `+0x1C0` (kind `0x12`, pathing) |
| `+0x1E0` | `+0x1C8` (kind `0x23` on every map seen) |
| `+0x1F0` | slot `0x1F` (kind `0x13`, sound area) |
| `+0x1E8` | slot `0x20` (kind `0x1B`, dynamic spawn groups) |
| `+0x1F8` | slot `0x23` (kind `0x27`, streaming) |
| `+0x208 + 8*i` | slot `1..=0x1C` (the scene/placeable chunks) |
| `+0x2E8` | the `+0x1B0`/`+0x1B4` extra-GUID list |

The chunk completion `0x142e49400` (registered per request through `0x140550660(handle, callback, map, 0)`) decodes every handle (`handle & ~0x3f`, tag check `^ [block+8] & 0x3f`, payload at `[block]`) and writes the **payload pointers** into the blob: `+0x2F8` kind `0x11`, `+0x300` kind `0x12`, `+0x308` kind `0x23`, `+0x310` slot `0x20`, `+0x318` slot `0x1F`, `+0x320` slot `0x23`, and `+0x2F0` the extra-chunk payload array. `+0x410` is set when the map is loaded (predicate `0x141ff5bd0` runs `0x142e48c50` -> `0x142e49400` while it is zero). So the chunk payloads are reachable from the map blob with no further lookup, and `+0x2F8` is the collision chunk's handoff to its consumer.

**Install proof:** the map asset `0x0800000000F47508` (type `0x002`, 2928 bytes) is readable, and the manifest holds exactly the 31 chunk GUIDs the table predicts (`0x0DD0000100F47508`, `0x0DD0000300F47508` … `0x0DD0002800F47508`) with the same kind ids. The manifest's 41,811 type-`0x0BC` assets are these plus the stored ones.

**Proof against the client's bytes:** unit `fn/ChunkGuid` (`dev/verify_harness/units/fn-ChunkGuid.json`) compares `ow_tank::mapguid::chunk_guid` with `MapChunkGuid` at `0x141b32e20` differentially. The shift is a 64-bit register shift, so only the kind's low 32 bits reach bits 32..63, and the map argument is a `uint`; the former `kind & 0xFFFF` mask was wrong for kind `0x1_0000` and was removed.

### Base map and variation map

A `STUMapHeader` names two different type-`0x002` assets:

| header field | offset | meaning |
|---|---|---|
| `m_map` (`0x4E87690F`) | `+0xA0` | the base map: bounds/settings and the collision/pathing chunks |
| `m_364ADD04` | `+0x150` | the layer key (a type-`0x002` GUID with bit 40 set; not a registered asset) |
| `m_D97BC44F` | `+0xF0` | one `STU_71B2D30A` mode entry per variation |
| `m_78715D57` | `+0x110` | one `STU_7FB10A24` variation per mode entry |
| mode entry `m_A9253C68` | mode `+0x38` | the map-variant **identifier** (`STUIdentifier`, class `0x9CADF2EC`: `0xD800000000000000 \| u32`, not an asset) |
| variation `m_BF231F12` | variation `+0xD0` | that variation's **scene** map asset |
| variation `m_364ADD04` | variation `+0xC0` | that variation's layer key |

The offsets are the ones the client registers at `RegisterStuMapHeaderFields` (`0x14143b5c0`) and `RegisterStuMapHeaderTail` (`0x14143bbe5`); `STU_7FB10A24` at `RegisterStuMapVariation` (`0x14142dbf0`) and `STU_71B2D30A` at `RegisterStuMapVariationMode` (`0x14142ee0c`), where `m_A9253C68` is registered through `FUN_140f81de0` with class `0x9CADF2EC` (8 bytes). `m_78715D57` and `m_D97BC44F` are paired **by index**, which their lengths prove on the install: the practice header 3/3, Cairo 10/10, header `0x07900000000000d4` 63/63. `m_C0CA4671` is a different display list (21 entries for that 63-variation header; on Cairo its 10 modes are in another order).

The identifier census (all 305 headers, 1,612 mode entries) finds **30 distinct identifiers**. The practice header's three entries all carry `0xD800000000008F9D`; header `0x07900000000000d4` carries three, 21 entries each over 20 modes. A variation is a `(m_gameMode, m_A9253C68)` pair, and the pair is still not unique: on that header mode `0x0230000000000016` names six entries, two scene maps per identifier. No mode-only or mode-plus-identifier rule selects one scene map.

Cairo separates the two map GUIDs: the header's `m_map` is `0x080000000000005B`, which has only the two collision/pathing chunks, while its ten variations name ten different `m_BF231F12` assets. Variation 0's `0x08000000EB17A0F1` is 2144 B and has the 31 scene chunks under its own index plus the base map's two collision GUIDs at `+0x1B8`/`+0x1C0`. `m_364ADD04` is `0x080001000000005B` for every Cairo variation, so it is a layer key. For the practice range the two indices coincide, but the resolver uses `m_BF231F12` because Cairo proves that is the asset the loader opens.

### Who chooses a variation: not the client

The image contains **no function that reads a header's mode or variation array** — a static-search result:

- `m_D97BC44F` occurs in `.text` only at `0x14143ba49` (inside `RegisterStuMapHeaderFields` `0x14143b5c0`); `m_78715D57` only at `0x14143bc95` (inside `RegisterStuMapHeaderTail` `0x14143bbe5`).
- Class `0x02514B6A` occurs at only two addresses: `0x14031c5e2` (inside `RegisterStuMapHeader` `0x14031c580`) and `0x1403216b8` (inside the lazy asset-type descriptor init `0x1403216a0`, which stores tool type `0x09F` at `0x143ed6948` and the class at `0x143ed694c`). Neither is a consumer.
- The field descriptors (`0x143ed7580`, `0x143ed75f0`, `0x143ed68b0`) and the class definition `0x143eebf70` are referenced only by registration and initialisation.
- A whole-image scan (10,946,277 instructions) found no function touching `+0xF0` and `+0x110` on one base register with the element stride (`0x58`, `0xD8`) and a distinctive header offset (`+0x150`, `+0x170`) — the shape an index-based reader would need.

What the client does instead is load the map it is given:

1. **The game's map identity is the base map.** The replay header's map field (`replay.rs` block `+0x08`) holds a type-`0x002` GUID; `0x080000000000069E` is the `m_map` of header `0x079000000000069E` and the `m_BF231F12` of none of the 305 headers (`tests/map_resolve_real.rs::a_replay_map_guid_is_the_base_map_not_a_scene_map`). The map catalog (`STUMapCatalog` `0x25DA0DF5`, asset `0x01c0000000000041`) pairs every header GUID with that base-map GUID.
2. **Level load is a message, received only.** Jam message `0x501B` is dispatched by the opcode switch at `0x14063b3f0`; its handler `0x140618b30` copies four GUID vectors from message offsets `+0x78`, `+0x90`, `+0xA8`, `+0xC0` (field descriptors at `0x143b437f0`) and calls the preload at `0x14077b7d0`, which registers the `+0x78`/`+0x90` lists into GUID tables (`FUN_140847be0`, `FUN_140847cc0`), requests the `+0xA8`/`+0xC0` lists as assets (`FUN_141fe1610`) and opens the map catalog (`FUN_14077c8a0`). The `+0x78` table is filtered later by `FUN_140843800`, which loads each GUID and reads flags at `+0x388`/`+0x389`. **There is no client-side producer of those GUID vectors**: `0x501B` appears only at the receive dispatch, so the level-load lists arrive from the server. The client's own map catalog path `FUN_14077c8a0` loads `STUMapCatalog` asset `0x01c0000000000041`, iterates each header's map-GUID list and inserts `guid | 0x10000000000` into capability slot `0xc5`; it does not read the variation arrays.
3. **The variation is already resolved when the message is built.** The read path never sees a `(mode, variant)` request, only GUIDs; the choice is server/mode driven, not a client selector.

Consequence: `ow-tank` must not invent a mode→variation selector.

### Where a header payload comes from

A type-`0x09F` record's bytes are not always in the encoded store. The CMF record's byte at `+12` (the `unknown` field in `manifest.rs`) tracks where the payload lives: values `0..6` are in the store, the same values with bit 7 set (`128..134`) are bundle-hosted. On a 150-record sample per value the low classes read 149–150/150 and the high classes 0–12/150. The flag wins when both exist: the practice-range map asset is bundle-hosted **and** has an encoding entry, and the client reads the bundle. For map headers the split is exact:

| record byte | headers | payload location |
|---|---|---|
| `4` | 42 | encoded store (`open_ckey` succeeds) |
| `132` (`4 \| 0x80`) | 263 | a bundle entry table; no encoding entry |

The 263 are in bundle assets of the same manifest this project opens (`Win_SPWin_RDEV_EExt.cmf`, ckey `06FE7940166B50A134509E172B02135D`, build 154504). `docs/formats/casc.md` records the record byte; the client's chain:

1. **Manifest merge** `FUN_141feff80`: copies a raw 29-byte record into the in-memory 32-byte record, keeps the class bits in the low byte of the flags dword at `+0xc`, moves byte bit 7 to **flags bit 16** (`(byte[12] & 0x80) << 9`), and sets bits 17/19 when the content key is all zero.
2. **Query** `FUN_141fef610`: returns `{size, class byte, flags, content key, manifest}` for a GUID and maps flag bit 16 to **result flag bit 9** (`0x200`).
3. **Load** `FUN_141fd4a50`: bit 9 clear → the encoded store (`FUN_141fd3950` `0x141fd3950`); bit 9 set → the **bundle directory** (`DAT_1441b3b88`), with **no fallback** to the store even when the content key has an encoding entry.

#### The bundle entry table (read)

A bundle is a type-`0x09C` asset (prefix `0x0D90...`). `FUN_141fd5820` reads its payload:

```text
+0x00  i32  entry count
+0x04  u8   offset width (1, 2 or 4; any other value has no stride)
+0x05  entry * count   { u64 GUID; offset, `width` bytes, relative to the payload }
```

Entries are **GUID-sorted** and the client binary-searches them; offset `0` means "not in this bundle"; the lookup carries **no length** (the asset's length is the CMF record's declared size, which the caller passes); the client does not bound-check the offset, and `ow-tank` reports an out-of-range span instead. `fn/BundleLookup` (`dev/verify_harness/units/fn-BundleLookup.json`) compares `ow_tank::bundle::offset_of` and `bundle::entry_lookup` with `BundleEntryLookup` at `0x141fd5820` differentially. The read settled the walk: `0` to `count - 1`, not half-open, midpoint `(lo + hi) >> 1`.

#### The bundle directory (format read, stream-prebuilt)

The client keeps a per-type directory (`DAT_1441b3b88`); the job that builds the asset requests from it is `FUN_141fd53a0` and the GUID lookup `FUN_141fd5160`:

```text
type block          u16 type at +0xe, u16 group count at +0xc, next-block
                    stride at +8 (u32), group array at +0 (base-relative)
group (0x28 B)      +0x00 GUID list        (count: i16 at +0x24)
                    +0x08 sorted GUID array (count: i32 at +0x20)
                    +0x10 u16 index array, one per sorted GUID
                    +0x18 the bundle's own GUID
```

`FUN_141fd5160` finds the type block, binary-searches the group's sorted GUIDs and returns the request handle of the group's bundle. The client hands this blob to the job from its content database (`FUN_141fcbb10` → `FUN_141fe81d0`, fields `+0x70` and `+0x264`). **Where that blob is produced is not read.**

`fn/BundleDirectoryLookup` compares `ow_tank::bundle::directory_lookup` with `BundleDirectoryLookup` at `0x141fd5160` differentially, with a 93% coverage gate (one guarded edge is a declared gap, below). The state region places the directory object at its own image address (`0x1441b3b88`) because the function reads the type-entry pointer twice, once through `+0x18` and once through the fixed qword at `0x1441b3ba0`; the blob carries absolute guest pointers, and `FUN_141fd53a0` rebases the producer's base-relative fields before the lookup runs.

What the unit added to the read: the object is a type-entry array at `+0x18` and an `i32` type count at `+0x20`, an entry being `0x20` bytes (`+0` `i32` key, `+8` type block, `+0x10` bundle-handle array), with the block's `+8` stride and `+0x0e` type id unread. The type key is the asset type id — the bit-reversed 12-bit field at GUID bits 48..59 plus one, sign-extended from 12 bits, the same as `ow_tank::guid::type_of` except field `0xFFF`, where the client's sign extension wraps to `0` (a first read of the mask agreed on every `0x0D90...` GUID and was wrong for `0xA72C...` → `847`; the harness caught it). A hit's index entry is its position in the bundle's listed GUID array, and the running sum of the preceding groups' `i16` listed counts (`+0x24`) makes one handle array span all groups of a type; a loaded handle (status 4) returns at once, the first unready handle is remembered and a later loaded group wins, and no hit yields `-1`. The handle state comes from `FUN_141fd3970`: a `-1` handle, a handle that masks to zero and a low-six-bit tag mismatch are unusable, `obj+0xa` bit 0 clear means unready, `obj+8` bit 15 set means known-but-not-loaded, otherwise loaded (the decompiler printed the last test as `& 0xffffff01`; the disassembly is `SHR EAX,0xf` then `AND AL,1`, and the first differential run diverged on a bit-31 object because of it). The loaded-bundle guard is `FUN_141fcbf40`, and only its GUID-`0` answer is reachable in emulation: a non-zero GUID tail-calls `FUN_141fcf330` with a pointer derived from the runtime-patched qword at `0x1439aef30`, null in the shipped image — that false edge is the declared gap behind the 93% gate.

The blob arrives prebuilt in the ResourceGraph `'trg'` content stream (0x58-byte header, `'trg'`/version `0x0e` check in `FUN_141feb9e0`; the blob section is `db+0x70`, count `db+0x264` in `FUN_141feb350`). `FUN_141fd53a0` only rebases the base-relative pointers and requests every listed GUID; no client code computes the sorted GUID arrays, group lists or index arrays, and what writes the stream is external. This verifies a **consumer** of the blob; the producer is outside the client image.

#### What the producer side reads as

`BundleDirectoryRequestAssets` (`0x141fd53a0`) is phase 5 of the bundle job (dispatched by `FUN_141fd48f0` `0x141fd48f0`; phase 2 teardown `FUN_141fd5700` `0x141fd5700`). It takes the blob from the job's `+0x28`, the type count from the content database (`FUN_141fcbb10` `0x141fcbb10` → `FUN_141fe81d0` `0x141fe81d0`, fields `+0x70` blob and `+0x264` count, moved out and zeroed), sizes the type-entry vector (`FUN_141fd5020`, `FUN_141fd4920`), rebases every base-relative pointer in the blob in place, then requests every listed GUID (`FUN_141fd3950`). `AssetRequestBundleAware` (`0x141fd4a50`) sends a bundle-hosted record (query flag `0x200`) to `BundleDirectoryLookup` and `FUN_141fd6a50`, everything else to the store. The content database publishes `+0x70`/`+0x264` in `FUN_141feb350` (same body in `0x141feb4a8`/`0x141feb69e`): it copies four sections verbatim out of a content stream (sizes and counts from the stream's `0x58`-byte header, magic check `FUN_141feb9e0`) into `+0x78` (`0x1e`-stride records), `+0x160` (variable-stride bundle records, rebased and hash-inserted via `FUN_141fe79a0`), `+0x58`/`+0x50`, and the `+0x70`/`+0x264` blob (`FUN_141feb190` is the dup). The grouping, sorted GUID arrays, index arrays and base-relative emission are **not** computed here: they arrive prebuilt. The `+0x160` readers are `FUN_141fe89a0` (first entry of a type) and `FUN_141fe8f90` (GUID match, then the `FUN_141fcbf40` guard on element `+0x10`); the collector `FUN_141fea840` copies loaded-bundle elements into a flat `0x20`-stride array with a compact pass. So the blob is copied out of the content stream, not assembled from bundle payloads; what writes that stream is open, and `ow-tank` keeps its manifest scan.
An install check over the base manifest's type-`0x09C` records, read-only: 38,316 records on prefix `0x0D90`, of which 38,313 parse with that layout (offset widths 1: 461, 2: 37,303, 4: 549) and 598,302 entries in total; 263 of the 305 map-header GUIDs appear in an entry list — exactly the 263 without an encoding entry, none of the 42 store-resident ones — held by five bundles (`0x0d90847bfc92c67c`, `0x0d90892e32cab495`, `0x0d90968e484f8c33`, `0x0d90b51ea991b1ad`, `0x0d90bfbbabedd823`); all 263 slices parse as class `0x02514B6A` with 263 distinct `mapName` values. Through `BundleIndex` over the base **and** text manifests: 38,320 bundles, 0 malformed tables, 721,204 entry rows, **0 duplicate GUIDs** — every asset lives in exactly one bundle, so "first bundle wins" cannot differ from the client's directory order — and all 305 type-`0x09F` headers open through `GameData::open_asset` (42 store, 263 bundles).

### The practice-range header

```text
GUID          0x0790000000000688
CMF record    1132 B, record byte 132, ckey c53097e194cd50fcfcc17b43eeee10ea
store         no encoding entry in any manifest; no CDN route in any local index
bundle        0x0d90968e484f8c33, entry 1, offset 3593
bytes         1132 B at 3593..4725 of the 203,817-byte bundle payload
parse         STUMapHeader, mapName "Maps\TrainingRoom\Training Room - Practice",
              m_map 0x0800000000000688, m_mapType 0
```

`tests/map_header_bundle_real.rs` reproduces it through `ow-tank`'s own implementation of the client path.

The map asset (`0x0800000000000688`, 1056 B) is **bundle-hosted too**: its record byte is `134` (`6 | 0x80`), not `6`. Its content key does have an encoding entry (a 154-byte stored record) which the client does **not** use, because the flag wins. The two chunk assets the manifest registers under that index (`0x0dd0001100000688`, `0x0dd0001200000688`) are in the encoded store (byte `6`). This base map is not the scene: it has no stored chunk GUIDs, its 31 synthesised GUIDs are absent from the manifest, and its index carries the two collision/pathing chunk records the variations name explicitly.

#### The practice-range variations and scene

The header's `m_78715D57` has three entries, paired with `m_D97BC44F` by index. The variant name text asset (`m_0342E00E.m_D978BBDC`, `0x0de00000000185d1`) is `"Evening"` for all three.

| index | mode (`m_gameMode`) | variant (`m_A9253C68`) | mode name | layer key (`m_364ADD04`) | scene map (`m_BF231F12`) |
|---|---|---|---|---|---|
| 0 | `0x0230000000000018` | `0xD800000000008F9D` | Practice Range | `0x080001000f69002e` | `0x080000000f69002e` |
| 1 | `0x0230000000000143` | `0xD800000000008F9D` | Stadium | `0x0800010038792434` | `0x0800000038792434` |
| 2 | `0x023000000000005a` | `0xD800000000008F9D` | Practice Range | `0x08000100878409c8` | `0x08000000878409c8` |

The three mode entries share one identifier, and the identifier is not a registered asset (`tests/map_resolve_real.rs` asserts both). The two "Practice Range" modes are distinct entries.

#### The launch's selection rule (a viewer default)

`ow-tank::mapresolve::find_practice_range` is a data query, not a seed:

1. Enumerate every type-`0x09F` record and open it through `GameData::open_asset` + `STUMapHeader` (all 305 open).
2. Keep the one whose `m_mapName` is byte-equal to `Maps\TrainingRoom\Training Room - Practice`; zero or more than one is an error, never a guess.
3. For each paired `STU_71B2D30A`, open its `m_gameMode` (`0x023000...`) as `STUGameMode` (`0x494C33C4`) and read `displayName` (`0x5DB91CE2`), a `teString` asset.
4. Take the first variation, in header order, whose display name is exactly `Practice Range`.

Two entries name `Practice Range` — mode `0x18` (variation 0) and mode `0x5a` (variation 2) — and the rule takes variation 0. That first-in-header-order choice was a **viewer default**: the client never reads this header at runtime. The retired viewer's `--list-maps` printed both rows so the ambiguity was visible. `find_practice_range` reports a failure (no header, duplicate header, no matching mode, an unregistered or unopened chunk) with the resolver's reason and never falls back to a stand-in.

#### Model-group geometry

The practice variation's kind-`0x01` chunk (252,816 B) holds 229 model-group placeables. A group placeable's own translation/scale/rotation is identity; its `teMapPlaceableModelGroup` body carries one model, then 304 groups (each with a look) and 2,449 entries (each with its world transform). `ow-scene` expands the entries, groups instances by `(model, look)` and joins each submesh's `MDLC` id to the look's `MaterialID`. Measured: 229 distinct models, 2,449 placed instances, 872 draws, 289 looks, 120 base-colour textures decoded, 817 textured submesh draws, 55 placeholder draws (148 flat-fill and 3 no-sRGB material entries are reported, not painted). The resolver's 1,358 placeables include non-model kinds (550 entity, 143 light, 193 effect, …); only model kinds contribute geometry.

`tests/map_resolve_real.rs` opens mode `0x18`'s variation 0 and its scene map `0x080000000f69002e` (1440 B), which stores three chunk GUIDs in loader order:

```text
+0x1B8  0x0dd0001100000688   kind 0x11, under the base map's index 0x0688
+0x1C0  0x0dd0001200000688   kind 0x12, under the base map's index 0x0688
+0x1C8  0x0dd000231aaeb587   kind 0x23, under 0x1aaeb587
+0x1B0   0 extra GUIDs
```

The 31 synthesised chunks under `0x0f69002e` are exactly the manifest's type-`0x0BC` records for that index, one per loader slot (`0x01, 0x03, 0x04, 0x06, 0x07, 0x09, 0x0a, 0x0b, 0x0c, 0x0d, 0x0e, 0x0f, 0x13, 0x15, 0x16, 0x17, 0x18, 0x19, 0x1a, 0x1b, 0x1c, 0x1d, 0x1e, 0x20, 0x21, 0x22, 0x24, 0x25, 0x26, 0x27, 0x28`). The full request is 34 chunks and all 34 open:

```text
requested       34
opened          34
placeables      1,358  (229 naming a model, 550 naming an entity)
bounds min      (-82.19081, -32.118107, -138.51625)
bounds max      (189.49182, 61.90211, 101.723595)
```

The bounds are pinned bit-exact. Kind `0x01` carries 229 placeables, kind `0x0B` 550, and the 21.8 MB kind-`0x11` and 8.8 MB kind-`0x12` chunks carry none — they are the collision/pathing payloads, shared with the base map. Variations 1 and 2 are byte-identical in all 31 chunk content keys; variation 0 differs in kind `0x0B` (202,688 vs 336,208 B) and kind `0x16` (43,296 vs 60,288 B). The model-group chunk is shared, so the geometry is the same and the entity/spawn set is what differs.

### Streaming and selection

`teMAP_CHUNK_STREAMING` names the streaming kind. The policy — which chunks load when — is **not read**. The chunk set for a map asset, including the four stored kinds and the 31 synthesised GUIDs, is read and implemented. The variation choice is not a client function, and **a chunk list is not a map**: a chunk list is not a substitute for the client's synthesised set for one map GUID.

## Collision

The map ships collision chunks kind `0x11` (`MAP_CHUNK_COLLISION`) and kind `0x10` (`teMAP_CHUNK_ADDITIVE_COLLISION`); pathing is kind `0x12` (`MAP_CHUNK_PATHING`) and `0x23` (additive) — read from the client's own kind table and name decoder, full evidence in `formats/chunk-kinds.md`. The 220-cell container described below is therefore the **pathing** chunk. The walk's collision comes from the level collider (`formats/chunk-kinds.md` §4b, `ow_tank::collision_level`, install test `collision_level_real`), not from this container.

### The pathing chunk's container: 220 cells

The practice range's pathing chunk `0x0DD0001200000688` (kind `0x12`, the base map's `+0x1C0` reference) is **8,792,256** bytes (`0x8628C0`). It is a self-describing container, not a flat mesh:

```text
+0x00000  u64  RVA 0x00020      -> the first STUD blob
+0x00008  u64  RVA 0x862720     -> the second STUD blob
+0x00010  u64  1
+0x00018  u64  RVA 0x862878     -> a 0x48-byte matrix block
+0x00020  STUD v1 blob: magic u32 0x53545544 (`DUTS` on disk), count 1,
          record {i32 0x20, u32 0}
+0x00040  the one instance of the first blob
+0x862720  STUD v1 blob (same shape); +0x862740 its instance
+0x862878  4x4 matrix (1.0 diagonal, then 51.59, -10.49, -6.36, 205.8 ...)
```

**The first component is a registered client class.** Its instance starts `{u32 class hash; u32 next}` = `0x9199BF6B`, `0`. Registered by `0x1400fdcb0` through `RegisterComponentTypeDescriptor` (`0x1421cd360`, descriptor at BSS `0x143c3f060`): type `0x9199BF6B`, **size `0x78`**, align 8, constructor `0x140f91550` (vtable `0x14314acc8`, destructor `0x140f8f310`), four declared fields. Its field values in the practice payload are RVAs into the same payload: `+0x10 -> 0x98`, `+0x58 -> 0x2358`, `+0x68 -> 0x2428`, plus a u64 `0x0F3E456F3835B2C6` at `+0x20`. The three targets are a small hash/offset table at `0x98`, a per-sector table at `0x2358` (a count and repeated `{u32 7, quad bounds}` records) and the **cell array** at `0x2428`.

**The second component is not registered.** Its class hash `0x99F089FE` has no immediate anywhere in the image, so the loader must skip it. Its fields repeat the sector pattern (`0x88`, `0x11C`, `6`, `0x98` and `{u32 7, quad bounds}` records), so it reads like tool-side metadata for the same sectors.

**The chunk asset fixes the RVAs in place.** `FinishMapChunkAsset` (`0x141ff54e0`) handles the chunk through its slot `0x1E` branch: `0x142e49360` converts the header's `+0x00`, `+0x08` and `+0x18` RVAs to pointers, `FUN_1421d26d0` (`0x1421d26d0`, the STUD loader) loads the blob at `+0x20`, and `FUN_141ff51a0` (`0x141ff51a0`) runs a 17-pointer fixup pass over the record at `+0x68`. The relocator family: `0x142e49270` (two pointers), `0x142e492a0` (two counted arrays, `0x58`/`0x38` stride), `0x142e49360` (three pointers), `0x142e493a0` (`+0x2E8`/`+0x2F0`), `0x142e493e0` (`+0x08`). Each treats a stored `0` as null and adds the payload base to every non-zero RVA.

**`0x142e49360` is implemented and verified.** The body is 61 bytes: each conversion is a `lea` of the value plus the record's own address, a `test`, and a `cmove` back to zero. `chunkkind::fixup_header_in_place` is that expression and `fn/MapChunkHeaderFixup` proves it. On the practice pathing chunk the stored values are `0x20`, `0x862720`, `0x862878`. The other three relocators (`0x142e49270`, `0x142e493a0`, `0x142e493e0`) are read but **not implemented**.

### The cell container, decoded

Offsets are relative to the first STUD blob (its magic dword). The client compares that dword with `0x53545544` (`StuLoadSubAssets`, `0x1421d26d0`), so the on-disk bytes are `44 55 54 53` (`DUTS`). All 220 entries validate and the cells tile the payload without gaps.

```text
container + 0x2428   array header {u32 count; u32 pad; u32 data_off}
container + data_off entries[count], 16 B each  {u64 cell_off; u64 0}
container + cell_off cell                       {u64 block_size; u64 record_off}
container + record_off record                  17 x u64 self-relative offsets,
                                               then 0x18 B of header, then the
                                               17 arrays; array k starts at
                                               offset[k], array 16 runs to
                                               record + block_size
```

Practice chunk (**file** offsets; blob at `0x20`): count 220, header at `0x2448`, entries at `0x2458` (the last ends exactly at the first cell, `0x3218`), first record `0x3228`, first block size `0x67F8`, and the last cell ends at `0x862720` — exactly where the second STUD blob begins. Container-relative: `0x2428` (header), `0x2438` (entries), `0x31F8` (first cell), `0x3208` (first record), `0x862700` (last cell's end). `record + block_size` is the next cell, so the first record's 17 offsets are `0xA0, 0xC8, 0x130, 0x1E0, 0x228, 0x280, 0x388, 0x648, 0x888, 0x8D0, 0x998, 0xD78, 0x1188, 0x1548, 0x2A58, 0x5618, 0x65F8`. **Empty arrays are zero-length**: a cell with no geometry has equal boundaries (cell 86 has `0xA0` six times, then `0xA8`), so an offset is a boundary, never a sentinel. The `0x18`-byte record header carries two packed bitfields, two `0xFFFFFFFF` sentinels and two counts that match array 0 (8-byte items: 5/8/15 in cells 0/1/219) and array 9 (25/16/40), so it is a real per-cell descriptor. The arrays are visible from their contents: `arr3`/`arr11` are u16 index runs with `0xFF` separators, `arr12` interleaves `{u16 index; u16 0xFF}`, `arr8`/`arr16` are byte attributes, `arr13`/`arr14` hold 4-byte quantized vertex data. Sizes are not a single stride across cells, so the decode is per-array.

**The container and the runtime fixup are implemented and tested.** `ow_tank::collision::parse` reads the container header, the v1 `STUD` record table, the `0x78`-byte component, its `+0x68` cell array and every cell's 17 array slices, validating tiling and boundaries; `crates/ow-tank/tests/collision_cells_real.rs` pins the count, first cell, the 17 boundaries, the last cell's end and every array's extent. `ow_tank::collision::fixup_cell_bytes` is the read expression of `MapChunkCellBytesFixup` (`0x141ff51a0`) and `fn/MapChunkCellBytesFixup` proves it; the two allocate-then-deref-null mode-0 branches are declared dead (the allocator dereferences the process heap vtable at `0x144188200`, null in the offline image). The file-to-runtime entry conversion (`{cell_off, 0}` to `{record pointer, 1}`) is the loader's, not this function's (`formats/domino.md`), and remains unverified.

**The consumer path is read.** The geometry object (the `0x910`-byte class registered by the node-type-2 factory) is finalised by `GeometryFinalize` (`0x14213d0b0`); its layout is fixed by `GeometryClear` (`0x1421384e0`):

| field | stride | role |
|---|---|---|
| `+0xf8`/`+0x104` | 0x50 | transform sources (copied to the `+0xe0` pool, `+0xf0` count) |
| `+0x108`/`+0x114` | **0x60** | **cell entries** |
| `+0x118`/`+0x124` | 0x100 | a second entry array (freed entry-wise, `+0x30` sub-array) |
| `+0x128`/`+0x134`, `+0x138`/`+0x144` | 4 | u32 lists |
| `+0xb0`/`+0xc0`, `+0xc8`/`+0xd8` | 0xb0 | record pools with free-list at `+0xa8` |

Finalise copies the `0x50`-stride transforms into `+0xe0` and, per **0x60-byte cell entry**, allocates a `0xb0` record from the `+0xb0` pool, copies the entry's five `vec4`s (`+0x00..0x50`), **steals** the entry's u16 array (`{u64 ptr; u32 count; u8 flag}` at `+0x50`/`+0x58`/`+0x5c` moves to the record's `+0x90`/`+0x98`/`+0x9c`, entry copy zeroed), creates one **body** with `OwnerCreateBody` (`0x142cc3d90`; the owner index and an eight-float config of two quads, rejects infinities and a zero length, requires `owner+0x15c == 0`, allocates with `0x142cbff20`, returns `{index, generation, owner}` at the record's `+0x2c`), builds a **type-3 (mesh) source on the stack** and calls `ShapeAddToBody` (type byte at `+0x67`, scale `1.0f` at `+0x68`, mesh source pointer at `+0x70` = **record + 0x20**, the shape id from `geometry+0x0a`, the geometry's floats from `geometry+0x44..0x5c`; the handle is stored at the record's `+0x50`), then rewrites the stolen u16 indices through the id table from the transform loop and applies `geometry+0x310`'s transform. So the **cell entry is 0x60 bytes** and each entry yields one body and one mesh shape.

**The brush-built path is a different geometry.** `GeometryBuild` (`0x14213c440`) never reads the collision chunk: it takes the node's model (`node+0x88` -> `+0x38` -> `+0x40` -> `+0x48`, a brush tree), copies collision parameters (`0x142132cf0`), allocates one `0x60` cell entry from `geometry+0x108`, builds its transform from the object's `+0x98` instance array (`FUN_142ced620`), converts the brush tree to a mesh (`0x142cf23c0`), thickens and closes it (`0x142cf2010`), appends the entry's u16 array to `geometry+0xf8` (`0x142139080`), creates the owner's body and finalises. So the 220-cell STU chunk feeds a **different node type**. `RegisterNodeType` (`0x141c5ff40`) has **144** call sites, one per node type; the type table is static data 0x28 apart from `0x143b8e5c8`, and `dev/probe_node_types.py` dumps it.

**What the brush build writes.** The 0x60 cell entry's `+0x20` is a **0x30-byte type-3 mesh source** (`{u64 nodes; u64 second; u64 third; u32 count; 5 floats}`), which `ShapeEntryFromDescriptor` (`0x142cb7f10`) copies into the type-3 pool record and `MeshShapeFill` (`0x142cae540`) builds the walkable mesh from. `MeshToColliderFaces` (`0x142cf2010`) is called with `entry+0x20`; a loop stamps the brush's two u16 ids (`+0xa8`/`+0xaa`) into each 0x20-byte face's `+0x18`/`+0x1a`; `0x142139080` appends the entry's u16 array; `GeometryFinalize`'s only call site (`0x14213cb52`) turns the entry into one body and one type-3 shape. Direct-caller maps put `BrushTreeToMesh` at exactly four sites (`0x14213a7ab`, `0x14213af82`, `0x14213c2c8`, `0x14213c9c0`) and `MeshToColliderFaces` at two (`0x14213a995`, `0x14213c9d7`), all brush paths. The one unread piece is the **BVH builder** that fills the node block the narrowphase walks.

**The consumer wants three arrays of 0x60-byte records.** `GeometryIngestCandidateB` (`0x14213528a`, 3097 bytes) is the per-entry shape builder: the outer loop runs while a counter is below `[node+0xd8]` and walks two cursors — `0x30` per step through the **mesh-source array** (`[node+0xf8]` pointer, `[node+0x100]` count) and `0x14` per step through the **entry array** it fills; the `0x30`-byte source is **three `{pointer, count}` pairs** at `+8`/`+0x10`, `+0x38`/`+0x40` and `+0x68`/`+0x70`, and `func_141b53b70` copies `record[i]` at a **`0x60` stride** from each pair's array. Per entry it creates one body (`OwnerCreateBody` with the node's `+0x9c` shape id and floats) and one shape per source record (`ShapeAddToBody` with a stack descriptor whose type word at `+0x1e` is `0x100`, id at `+0x7a`, the two stamp ids at `+0x7e`/`+0x20`, `0x100ffff`/`0x200` at `+0x82`/`+0x86`), connects them with `FUN_142cb34f0(body, quad, point, 1)` where the point is the **nearest** from `FUN_142cb9a50(shape, quad)` (squared distance to the node's `+0xb0` triple), then zeroes `+0xb0..+0xcc` and sets `+0xe4`/`+0xe6`. The decoder's contract is therefore three arrays of `0x60`-byte records plus their counts, per entry, in a `0x30`-byte source; what fills them from the 17 cell arrays is open.

**Negative: the 17 arrays are not record views.** Over the practice range's 220 cells no array is a `0x60`- (or `0x30`-, or `0x20`-) stride view: `arr7` divides by `0x60` in 44/220 cells, `arr12` in 14/220, `arr14` in 22/220, the rest in fewer; every array is 4-byte granular in every cell measured, and 26 cells have an empty first eight arrays. Totals: `arr0` 11,984; `arr1` 56,488; `arr2` 62,800; `arr3` 43,336; `arr4` 54,160; `arr5` 168,472; `arr6` 400,184; `arr7` 148,928; `arr8` 19,352; `arr9` 23,368; `arr10` 250,720; `arr11` 277,496; `arr12` 319,360; `arr13` 1,781,600; `arr14` 4,338,448; `arr15` 695,816; `arr16` 87,784. Cell 0's lengths: 40, 104, 176, 72, 88, 264, 704, 576, 72, 200, 992, 1040, 960, 5392, 11200, 4064, 512. The data is **built** into the `0x60` records, not reinterpreted from an array — consistent with the brush path, where `MeshToColliderFaces` writes the source.

**The geometry object, and the brush ingest end to end.** The object every ingest path writes, from its constructor (`0x142135c10`, vtable `0x143394ed0` then `0x1433950b8`), its two destructors (`0x142135e30`, `0x14213a310`) and the ingest: `+0xb0` source array base (count `+0xc0`, last-id u32 init `-1` at `+0xc4`, **stride `0xb0`**); `+0xd0..+0xf4` three `{base, base2, u32 count, u32 last-id = -1}` groups, `0x18` bytes each, ending exactly at `+0xf8`; `+0xf8`, `+0x108`, `+0x118`, `+0x128`, `+0x138` five vector headers, `0x10` bytes each `{void *data; u32 capacity; u32 count}` — so `+0x108` is `{data, cap @ +0x110, count @ +0x114}` and `+0x118` is `{data, cap @ +0x120, count @ +0x124}`, with the counts **inside** the header. **Correction:** the ingest appends **one `0x100`-byte entry** to `geometry+0x118` through `0x1421360a0` (called at `0x14213aadc`) and fills it through `+0xf0`; the `0x60` entries belong to `GeometryBuild` (`0x142136010`'s only caller is `0x14213c924`), so "one `0x60` entry per snapshot record" and `MeshToColliderFaces(entry+0x20, …)` are withdrawn and the entry's fill offsets past those stores are **open**. The `0x100` appender has two callers, this ingest and `0x14213acf0` (`0x14213b00c`), both brush. Detail: `formats/shape-ingest.md`.

`AppendCollisionEntryFromBrushSource` (`0x14213a510`, 2011 bytes) is the brush ingest: it snapshots the source's brush (`this+0xb0 + index*0xb0`) into a `0x28`-byte heap record — `{vertices, nodes, u32 vertexCount @ +0x10, u32 nodeCount @ +0x14, u32 @ +0x18, u32 index @ +0x20 = -1}`, copying `count<<5` bytes of 0x20-byte vertices and `count*0x28` bytes of tree nodes, then marking `source+0x58 = 1`; runs `BrushTreeToMesh` and measures the mesh (`0x142cf10e0`); applies the area test chosen by `this+0x34` (non-zero appends as soon as **any** tree node is a leaf, `node+0x24 != 0`; otherwise the scale `this+0x38` must be positive and, for every leaf node, the chord length between the node's vertex (`+0x8`, index `*0x20` into the vertex array) and its child's vertex (`node[+0x4].+0x8`), scaled by `this+0x38`, must exceed the measure squared, else the mesh is **skipped**); and appends one `0x60` entry per `0x28`-byte snapshot record, growing when `count == capacity` (`capacity += capacity>>1`, minimum 2, `capacity * 0x60` bytes), copying the record's first `0x20` bytes into `entry[0x00..0x20]` (`entry+0x20` is the `0x30`-byte mesh source), calling `MeshToColliderFaces(entry+0x20, mesh, this+0x20, word[this+0x0a])`, and per generated face (`source.count @ entry+0x40`, array @ `entry+0x30`, stride `0x20`) storing `face+0x18 = this[0xa8]`, `face+0x1a = this[0xaa]` and appending the handle with `FUN_142139080(this+0xf8, entry+0x50)`. Its driver (calling at `0x14213bd61`) walks the source array by index, requires `source+0xa0 == 0`, avoids `source+0x58 == 1` and requires `source+0x59 != 0`; resolves the source's asset through `0x141fd3a90`, requires **kind `0xa`** (from `0x141fd3b20`), checks its class with `0x1421ce150` against the rdata at `0x143f505c0`, builds the descriptor from the source's floats `+0x78/+0x7c/+0x80/+0x84/+0x88/+0x8c` and calls the ingest. So `+0xb0` holds brush assets, not cells. The build pass then turns entries into world shapes: per entry it calls `ShapeAddToBody` and stores the handle at `entry+0x50`, then walks the `+0x118` records calling `FUN_142cd7b20` on each face (array `+0x30`, count `+0x38`, stride `0x40`).

**Negative: this object is brush-only, so the cells are elsewhere.** Stores to the `0x60` entry count `+0x114` image-wide are exactly **three**, all in the geometry module (`0x14213a965` the brush ingest, `0x1421388dd` a clear, `0x14213d559` the build's reset); the `+0x118` element size is **`0x100`** (its append helper `0x1421360a0`, 19 bytes, grows `capacity += capacity>>1` with a `capacity << 8` allocation, copies `count << 8` bytes and returns `count * 0x100 + base`); and that helper's two callers are both brush ingests (`0x14213aadc`, `0x14213acf0`/`0x14213b00c`). Combined with the measurement that no cell array is a `0x60`-stride view, **the chunk's cells do not feed this node class at all**. Next anchor: the node class that owns the chunk component the fixup writes (`sub+0x68` for slot `0x1e`, `sub+0x08` for slot `0x22`).

**The shape path has no chunk input.** The Domino world's shape entries (`[record+0x2b8]`, element `0xc0`) and the five per-type pools (`+0x2d0..+0x330`) can only be created through `ShapeAddToBody` or `ShapeAddToOwner`, both of which route through `ShapeEntryFromDescriptor`; every caller of either add path that appends collision material is a brush-mesh producer, and a verified store census of the pool fields finds their only writer besides construct/clear/reset is those add paths (`formats/shape-ingest.md`, 119,802 decoded function groups, the `-1` free-head sentinel as the discriminator). The collision chunk (kind `0x11`) is therefore **not** the Domino shape source; the remaining possibility is an inline appender growing `geometry+0x114`/`+0x124` without either helper, which no decoded store shows but a displacement scan cannot exclude.

**Ghidra was hiding this function behind false `noreturn`s.** `0x14213a510` was stored as 167 bytes; its real body is 2011. Three callees were marked non-returning although every call site continues: `0x141bb00e0` (the size/alignment allocator), `0x142ced8f0` (a throw helper) and `0x142efe2b0` (the vector-grow memcpy); any function that allocates or grows a vector after one of them was truncated. The audit recipe is in `ghidra-project.md`.

**What that leaves.** The chunk-side navigation is exact, the payload's cell layout is decoded, and the consumer chain is read up to the geometry finaliser (`0x14213d0b0`) and `OwnerCreateBody` (`0x142cc3d90`). The one open link is the **cell decoder**: whoever writes `geometry+0x108`/`+0x114` from a 17-array record. Searching for the payload's 64-bit values as immediates finds nothing, and the class's own methods are the generic STU getters. The Domino-side ingest is read (`formats/domino.md`: `ShapePoolAlloc` `0x142cb00c0`, `ShapeEntryFromDescriptor` `0x142cb7f10`, `ShapeAddToBody` `0x142cb3940`, `ShapeAddToOwner` `0x142cd4ef0`), consuming a descriptor with a type byte at `+0x67` and per-type data at `+0x68`/`+0x70`. The **array encoding the fixup expects** is observed (`formats/domino.md`, "The cell array's runtime form"), so the decoder's output form is known.

**The class's field table is not in the image.** The registered descriptor (`0x143c3f060`) stores its field table at `+0x28` (pointer) and `+0x98` (count = 4); `FUN_140f84590` installs `0x143c3c620`, and `0x1421cdb90` only sorts/finalises it (`desc+0x28 + desc+0x98*0x38`, jumping to `0x1421cce50`). In the installed image both `0x143c3c620` and `0x143c3efc0` (`desc+0x08`) are **all zero**, so the four field hashes/offsets are built at runtime and **do not exist as immediates**. `FUN_1421cdfd0(desc, object)` walks the table and calls `[field_type+0x48]` with `object + entry[8]`, so a field entry is `{?, offset@+8, type@+0x10}` with a 0x38 stride. That walk is read and ported (`ow-sim/src/reflect.rs`, `visit_fields`): the parent chain is walked first, by a recursive call at `0x1421cdfe9` passing `rcx = [rcx+0x20]` and leaving the object base in `rdx`; the count (`+0x98`) and the table pointer (`+0x28`) are re-read on every step (`cmp ecx,[rdx+0x98]`, `add rax,[rdx+0x28]`), so a visit slot that edits the descriptor steers the next step; and the `[desc+0x20]` continuation *inside* the loop (`0x1421ce051`) is **dead** (it compares `[rsp+0x2c]`, stored `0` at `0x1421cdff3` and never written, with `bl` from the `xor ebx,ebx` at `0x1421ce012`). `fn/DescriptorVisitFields` proves the walk differentially, with slot `0x48` pointed at the image's own `mov [rdx],rcx; ret` (`0x142142cee`); coverage stops at 80% because the `je` at `0x1421ce05e` sits inside the block the dead guard skips.

**Real names come from the reference registry, matched by hash.** Class names in the image are stripped (stored XOR-obfuscated as `[u32: length in the low 24 bits, 4th byte = encoded flag][name bytes]`, the name XORed with the eight bytes immediately before the header — `0x1438846c0` for this class — and the collision component's name at `0x1438846cc` decodes to **`Unknown`**, as does the 0x910-byte class registered at `0x143aa024c` by `0x142029f00`). The local OWLib checkout's registry resolves the class hash exactly (`cargo run -p ow-tank --bin stu -- --class 0x9199BF6B`):

```text
0x9199BF6B  STU_9199BF6B  size 120 (0x78)
  +0x08  field 0x81DEFC98  inline, 40 bytes
  +0x30  field 0xFC6A2C09  inline, 40 bytes
  +0x58  field 0x9DBA1F4E  array of instances, 16 bytes
  +0x68  field 0xD7C9DAAC  m_cellBytes, array, 16 bytes
```

Size and all four offsets match the client's registration and the payload's instance, so the mapping is a check, not an invention: field 4 (`+0x68` = RVA `0x2428`) is **`m_cellBytes`** (count `0xDC` = 220 at the head), and field 3 (`+0x58` = RVA `0x2358`) is the array that goes with it — the tables there hold repeated `{u32 7, quad bounds}` records and a 220-entry RVA list, so *cells* is the working reading. The other three fields are hash-named in the reference too; the second component's hash `0x99F089FE` is not in the reference either.

**The ingest's navigation is read.** The chunk *asset* does not parse its payload: `0x141ff33f0` registers the map asset (type `1`) and the chunk asset (type `0xBC`, size `0x1f`), with slots `LoadMapAssetChunks` (`0x141ff5c80`), `0x141ff5bd0`, `ReleaseMapAssetChunks` (`0x141ff58b0`), `FinishMapChunkAsset` (`0x141ff54e0`) and `0x141ff53e0`. `0x141ff53e0` is the only virtual that walks bytes: for **chunk slot `8`** it treats the payload as a container of GUID-keyed sub-chunks (`[+0]` count, `[+8]` offset to the first record, `0x141b32e50` to resolve a GUID, `0x1421c3780` per record). So the collision reader lives with the consumer, not the asset: the query resolves a `u16` handle through the table at `0x1442a0bc0` to a record whose fixture pool is `+0x2b8` and whose per-type geometry pools are `+0x2d0..+0x330`.

**The two collision chunks are identified by slot.** `FinishMapChunkAsset` (964 bytes after the false-`noreturn` repair) dispatches on `ChunkSlotForGuid(work+0x70)`; the case list is `7`, `8`, `0xf`, `0x1d`, `0x1e`, `0x1f`, `0x21`, `0x22`, `0x23`, every case falls through to `FUN_141fe37a0(work, data, work+0x1c, 1)` and the function returns `0x11`. Both collision slots:

```text
slot 0x1e:  MapChunkHeaderFixup(payload); sub = StuLoadSubAssets(cache, *payload, 0)
            MapChunkCellBytesFixup(sub + 0x68)
slot 0x22:  MapChunkHeaderFixup(payload); sub = StuLoadSubAssets(cache, *payload, 0)
            MapChunkCellBytesFixup(sub + 0x08)
both:       if (payload[1] != 0) StuLoadSubAssets(cache, payload[1], 0)
```

So the cell container the fixup rewrites is the chunk's STU sub-asset plus a per-slot header (`0x68` for slot `0x1e`, `0x08` for slot `0x22`). Neighbouring slots: `0x1d` and `0x21` call `FUN_142e492a0`, `0x1f` calls `FUN_142e493e0` (soundarea), `0x23` calls `FUN_142e49270` (streaming); see "Which chunk kind is which" in `formats/chunk-kinds.md`. Slots `7`/`0xf` do their own inline relinking (0x40-stride records with a 0x10 array; 0x58-stride with 0x20), and slot `8` is the GUID-keyed STU container.

**The consumer of those cells is still unwritten.** The fixup only rewrites pointers:

| half | state |
|---|---|
| chunk → STU sub-asset → cell container (slot `0x1e`/`0x22`, header, 17 arrays, pointer fixup) | **read, `fn/MapChunkCellBytesFixup` verified** |
| cell container → shape records in the query world | **open** |

**Ruled out on the consumer side, do not retry:** *the geometry object's vectors* (brush-only, above); *`FUN_1420c63b0`* (10,500 bytes, four `ShapeAddToBody` sites, the obvious "world ingest") — **no code caller** and no plain pointer to it: its three data references (`0x14378243c`, `0x1437824dc`, `0x14469c0c4`) sit in tables whose neighbouring words are RVAs pointing inside the same function (internal switch tables), and its only call xref is a self-recursion at `0x1420c8db5`. For whoever picks this up: the fixup rewrites the cell records **in place**, so the arrays become `{pointer, count}` pairs at the same offsets, and the cell block is reached as `StuLoadSubAssets(cache, chunk->payload[0], 0) + 0x68` or `+ 0x08`; `ow_tank::collision` already produces exactly that shape from the practice range's chunk.

**The handle table's single writer is the registry install.** The image has exactly one store to `0x1442a0bc0`: `0x142cc3bb0`, which stores the registry object's array pointer and, at `0x142cc3bd1`, the sibling global `0x1442a0bc8`. `0x142cc3c80` is the registry's teardown and `0x142cc3be0` a per-record body-reset pass (it walks `[record+0x288]`'s `0x1c0`-stride bodies zeroing `+0x120`/`+0x130` after a `+0x15c` lock check). Handles are engine state; the map's collision record is created by the world-side path, which is where the fixture/geometry fill must be found.

**The tree is built from the fixture pool, lazily.** `DmBroadphaseReinit` (`0x142cbdc60`) is a BVH builder, not an ingest: its first argument is the pass sub-record base (`record+0x1b0`), it reads the query descriptor's eight quads (`R8 + 0x00..0x70`), calls the verified `0x142cd5540` (`fn/CollisionSweepBounds`) for the swept bounds, walks the per-pass record array at `+0x44` (`R14 = RCX + 0x44`, where the root index lives — `-1` means empty), and splits with a `0x100`-entry stack node pool (`[RBP+0xa8]`, count at `[RBP+0x4ac]`) using the epsilons at `0x1435ecad0`/`0x1435ecaf0`. The tree's *shape* is a function of the fixture set at query time; the open question is one level down — **who fills `[record+0x2b8]`'s fixtures**. The region at `0x14473d800`, which looked like a function-offset table, is `.pdata` in an RVA+checksum encoding.

**The node-type table is recovered.** `RegisterNodeType` is `0x141c5ff40` (52 bytes, 144 call sites): `slot[1] = descriptor[0]` (u16 type id), `slot[2] = descriptor[1]` (class registrar), `slot[3] = descriptor[2]` (context), `slot[0] = head; head = slot` — a singly-linked list headed at `0x144188170`. The slots are **static per-type data**, 0x28 bytes apart from `0x143b8e5c8`, so the type table reads out of the image without disassembly; each type's registrar is a small `SUB RSP,0x48` stub reading `MOV ECX,<type>`, `LEA RCX,[<class registrar>]`, `LEA RCX,[<slot>]` and calling `RegisterNodeType`, and `dev/probe_node_types.py` scans for the call and reads both constants.

**A class registrar obfuscates its own name, and names are useless as an anchor.** A class registrar (type `0x13` = `0x142191d00`, 44 bytes) allocates a `0x30`-byte descriptor, stores the type id at `byte[+8]`, decodes a name in place (`name[i] ^= key[i & 7]`, length `[len] & 0xffffff`, key at `len-8`, name at `len+4`) and calls `RegisterTypeWithSize`; type `0x13`'s two triples decode to `"Unknown"` and `"Unknown"`.

**Project defect to know about.** `GeometryBuild` (`0x14213c440`) is stored as an **84-byte** function with no callers and no callees, while its real body is `0x14213c440..~0x14213d0b0` (3,184 bytes; the probe reaches 430 instructions before the sweep stops at conditional edges). Read it from the recovered image, not from the project.

**Where that leaves the ingest.** The type table is enumerable (144 types), the brush path is fully read, the chunk container is parsed and byte-fixed, and the cell layout is decoded. Unwritten is the **chunk node type's build**: which of the 144 types takes the collision chunk and turns its cells into the `0x30`-byte type-3 mesh source. The discriminator is the class size handed to `RegisterTypeWithSize` plus the class vtable's build slot — a chunk build must fill that mesh source from the cell's quantized vertices (`arr13`/`arr14`) and its `0xFF`-separated index runs (`arr3`/`arr11`/`arr12`) **without** calling `BrushTreeToMesh`. `dev/probe_node_types.py --ingest` lists types whose build touches a collider producer as a starting filter.
### The pathing container's consumer: open

Nothing in the read set turns its cells into shapes, which is what a server-side pathing artifact should look like. Next: the callers of the collision chunk's slot-`0x1d`/`0x21` path and `FUN_141fe37a0` (`formats/static-collision.md`, "What is left").

### The pathing component's three arrays tile the blob

All offsets are container-relative (the blob starts at payload `+0x20`), and each header is the same `{u32 count; u32 pad; u32 data_off}` v1 header as the verified `m_cellBytes` field:

```text
+0x98   {222, pad, 0xA8}     222 x 0x28  -> 0x2358   nested in the field at +0x08
+0x2358 {6,   pad, 0x2368}     6 x 0x20  -> 0x2428   the field at +0x58
+0x2428 {220, pad, 0x2438}   220 x 0x10  -> 0x31F8   m_cellBytes, the cells
```

The strides are **derived, not read**: each array runs from its data offset to the next structure's header and the stride is that span divided by the count (`0x22B0/222 = 0x28`, `0xC0/6 = 0x20`, `0xDC0/220 = 0x10`). A span that does not divide exactly is refused rather than rounded (`ow_tank::collision::tables`, `Error::ArrayNotTiled`).

The element contents were **observed, not interpreted**, and nothing here names a field: the six `0x20`-byte elements each hold eight zero bytes, `07 00 00 00`, four zero bytes, then sixteen bytes whose first three lanes read as plausible coordinates and whose fourth is zero; the `0x28`-byte elements hold two 8-byte hashes, a `u32` that increases by one or two between neighbours, four zero bytes, a `u64` that is the same in all 222 (`0x0208BF0D9A50FD55`), and an 8-byte value that equals a cell's block size; 220 of the 222 elements carry the cells' block sizes in cell order, with one extra element before the correspondence shifts — elements `0..=121` match cells `0..=121`, elements `122` and `133` carry the same value (`0xA30`) and are extras, and after them the shift is two (`element 221` matches `cell 219`). The meaning of the extras is unread.

**Evidence class:** data read from the install plus a tiling proof; there is no read expression for the element meaning or the stride constant. Install test
`collision_cells_real::the_collision_component_holds_three_tiled_arrays` pins the three headers, the tiling chain, the strides and the raw bytes of the first element of each array.

## Verification

```text
cargo test --release -p ow-tank --test map_header_bundle_real -- --nocapture
cargo test --release -p ow-tank --test map_resolve_real -- --nocapture
cargo test --release -p ow-tank --test practice_range_real -- --nocapture
cargo test --release -p ow-tank --test mapchunk_kinds_real
cargo test --release -p ow-tank --test manifest_154504_real -- --nocapture
cargo test --release -p ow-tank --test collision_cells_real
cargo run -p ow-tank --bin look -- --why 0x0790000000000688
cargo run -p ow-tank --bin look -- --why 0x0800000000000688
cargo run -p ow-tank --bin look -- --why 0x0dd0001100000688
cargo run -p ow-tank --bin look -- --hex 0x0800000000000688 --len 1056
cargo run -p ow-tank --bin look -- --root --filter "Win_SPWin_RDEV_"
cargo run -p ow-tank --bin assoc -- --type 0x09F --limit 30
cargo run -p ow-tank --bin assoc -- --type 0x0BC --limit 5
```

`--why` prints the CMF record byte and whether the record is bundle-hosted; `--hex` opens through the same client path, so a bundle-hosted asset dumps too.

`tests/map_header_bundle_real.rs` is the header oracle: it opens the practice header through `GameData::open_asset`, asserts the record byte, bundle GUID and offset, the 1132-byte length, class `0x02514B6A`, `mapName` and `m_map`, opens the base map asset, reads the chunk-kind table from the installed executable, finds the two chunk assets under the base map's index, checks each GUID against the formula, opens and parses both, and asserts that the base map's 31 synthesised slots yield nothing local. It prints the index size (38,320 bundles, 0 malformed, 721,204 entries, 0 duplicates) and the header census (305/305). `tests/map_resolve_real.rs` is the scene oracle: it opens the same header, reads the three `(mode, variant, layer, scene map)` variations, selects mode `0x18`'s single variation, opens its `m_BF231F12` map asset, asserts the four stored chunk references, checks the 31 synthesised GUIDs against the manifest's records under the variation map's index, opens and walks all 34 chunks, and pins the placeable count (1,358), the model and entity counts (229/550) and the bounds bit-for-bit. It also proves the base map opens no chunk, that variation 0 differs from variation 1 in the entity chunk while sharing the model-group chunk, that the 63-variation header has three identifiers (21 entries each) with one mode naming six entries and two scene maps per identifier, that the replay header's map GUID (`0x080000000000069E`) is a header's `m_map` and not any variation's scene map, and that the shared `STUIdentifier` variant is not an asset.

**Not tested:** the client's bundle-directory producer (the blob is prebuilt in the external ResourceGraph stream; the index is our scan of the same relation); the client-side player spawn selection (none exists in the image; the player spawn is server/game-mode authoritative); the chunk body layout of kind `0x12` at the placeable level (its size walk stops at the first placeable, so the test reports rather than asserts the count). `crates/ow-tank/tests/world_real.rs` pins `MapWorld`'s practice/Cairo metadata, 550 entities / 644 component records / 2 trigger volumes / area boxes; `crates/ow-scene/tests/loaded_world_real.rs` pins the retained `LoadedScene` report (geometry, load history, engine runtime).

The retired `ow-client` launcher drew the practice range's resolver-set chunks and model-group entries with its `wgpu` renderer — presentation, not a claim that the client's renderer is reimplemented. `ow-scene` still assembles the geometry; `--chunks-from` was an explicit diagnostic.
## Addresses from the older derivation

Search sites and instruction addresses whose prose was cut; grouped by the question they answered. None changes a conclusion.

- **consumer census (do not re-run):** `0x14208d010`, `0x142090e00`, `0x142015510`, `0x142083d50`, `0x1420919b7`, `0x1420917f5`, `0x1420cade1`, `0x1421c30b0`, `0x142402824`, `0x1420a07a0`, `0x1420a075d`, `0x142024d30`, `0x142019944`, `0x142001f80`, `0x14201fbe3`, `0x14201b6c0`, `0x142065184`, `0x1420652d7`, `0x1420686b1`, `0x14206877c`, `0x142078562`, `0x14209a8f0`, `0x142134ba2`, `0x14213ca9f`, `0x14213d0d9`, `0x14213d5b9`, `0x142cd7200`, `0x142cd7b20`, `0x142cb4f20`, `0x142cc4a90`, `0x142cdf9f2`, `0x142e47a30`, `0x141ffab90`, `0x141b53b70`.
- **mover-side readers:** `0x14077c8a0`, `0x140c2813f`, `0x140ca4f1c`, `0x140ca6227`, `0x140ca6478`, `0x140ca649e`.
- **census data values and ranges:** `0x1e2421a4798a328`, `0xe1379e3cb308170d`, `0x142f7d688`, `0x143391530`, `0x14473d0d4`, `0x14200000`, `0x142d0000`.
- **rejected search routes:** `imul reg, reg, 0xc0` (24 hits, none in the collision module; `0x142c90be0`/`0x142c93190` multiply by `0xc0` for an unrelated `0x20`-stride matcher); a raw disp32 scan for `0x2b8`/`0x2d0`/`0x2e8`/`0x300`/`0x318`/`0x330` (~1,700 functions — a pool reference needs its instruction context); the strings `COLLISION`, `Collision`, `collision`, `ADDITIVE`, `Additive` are **absent from the image**, so the chunk-kind names come from the install's data only. An image-wide search for the two strides together (`0x58` and `0x38` immediates) leaves 10 functions outside the fixup, and none of the two examined reads a count at `+0x08`/`+0x0C` with a pointer at `+0x20`/`+0x28`.
- **collision-chunk build sites:** `0x14213a965`, `0x1421388dd`, `0x14213d559`, `0x142136010` (`0x60` appender, one caller `0x14213c924`), `0x1421360a0` (`0x100` appender, callers `0x14213aadc`, `0x14213acf0`), `0x14213b00c`, `0x14213bbc0`, `0x14213bd61`, `0x14213bc8f`, `0x141b53c40`, `0x14213d0b0`, `0x1421384e0`, `0x142cc3d90`, `0x142cbff20`, `0x142cc3bb0`, `0x142cc3bd1`, `0x142cc3c80`, `0x142cc3be0`.
- **geometry class registration:** `0x142135c10`, `0x142135e30`, `0x14213a310`, `0x14202c660`, `0x14209a8f0`, `0x143367678`, `0x14209ae30`, `0x142cc4af0`, `0x143aa0238`, `0x143367670`, `0x142028270`, `0x14209d850`, `0x14209d900`, `0x14209d9b0`, `0x14209da60`, `0x14209db10`, `0x14209bf50`, `0x1420271d0`, `0x143367630`, `0x1420266d0`, `0x141c4b270`, `0x1404f6e10`, `0x142029f00`, `0x1433654a0`, `0x141c4b050`, `0x1407803f0`, `0x141c5f420`, `0x141c5ef30`, `0x143394ed0`, `0x1433950b8`.

## Lighting

A map's asset surface includes a lighting manifest: a flat table that lists the map's lighting chunks by GUID. It is the only thing the install ships that names a map's lighting chunks. Evidence class: **install**; no client function was read for it.

### Layout (install)

```text
0x00  u32 magic "EEDC"   (= 0x43444545 little-endian)
0x04  u32 data_size      asset length - 8
0x08  u32 unknown1       constant 45 on every manifest inspected
0x0C  u32 unknown2       0 on 26 of 27 manifests, 1 on the other
0x10  u32 unknown3       0 on every manifest inspected
0x14  u32 unknown4       equal to unknown5, or exactly 32 greater
0x18  u32 unknown5       a multiple of 32
0x1C  u32 chunk_count    40 + 8 * count == asset length
0x20  u32 unknown6       0
0x24  u32 unknown7       0
0x28  u64 chunk GUID x chunk_count, every one type 0x0BE
```

Sweep: **27 of 323** registry manifests openable (296 are the streamed-content wall), **0 parse failures**; 9,998 chunk GUIDs named, all 9,998 type `0x0BE`; both length invariants held 27/27.

`unknown4`/`unknown5` look like a pair of byte offsets or sizes into the chunk (the observed pairs include `800/800`, `992/992`, `1056/1024`), but their consumer is not read.

### In the code

`ow-tank::lighting` (`crates/ow-tank/src/lighting.rs`): `TYPE` `0x0BD`, `CHUNK_TYPE` `0x0BE`, `MAGIC`, `parse(data) -> LightingManifest` with the header fields and `Vec<Chunk>`. Synthetic tests pin every header field against hand-written bytes; `crates/ow-tank/tests/lighting_real.rs` is the install pass.

### Open

- What a lighting chunk (`0x0BE`) holds — only the manifest is parsed.
- The meaning of `unknown1..7`.
- Whether the reference's 32-byte shape is an older layout or a different asset.
