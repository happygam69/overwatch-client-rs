# Effects: the `EFCT` container and its component chunks

An effect is an ordinary chunked asset (`0xF123456F`) whose root chunk is
`EFCT`. Its children are *components*: a model to play, an entity to spawn, a
sound, a nested effect, a ribbon, a particle system, and so on. Each component
is a chunk tag of its own, and the client keeps a fixed vocabulary of them.

Six asset types carry an effect root: **`0x00D`, `0x04A`, `0x08E`, `0x08F`,
`0x0D4`, `0x12B`**. On the reference install that is 66,293 assets
(34,027 + 15,696 + 980 + 15,228 + 332 + 30); 66,289 open and every one of those
parses as `EFCT`. The four that do not open are CASC misses (type `0x08F`), not
layout failures.

Reader: `ow-tank::effect` (`Effect::parse`, `Chunk::model` and the other typed
accessors). Reader tests: `crates/ow-tank/tests/effect_real.rs`.

## The kind table (`0x143610490`)

The client keeps 0x35 records at `0x143610490`, `{u32 tag, u8 slot, 3 bytes
zero}`, the first empty and record `i` carrying slot `i`, so 0x34 tags have a
slot. **The tag is stored as the little-endian dword** (`.rdata` reads `BLEE` for
the file's `EELB`). The slot is what the runtime record's `+0xb8` carries; a
search that finds nothing writes `0x35` (the record count). The builder
(`FUN_142e4a780`) performs that search inline for every branch, so the table *is*
the client's list of "chunks that become runtime components". All 52 non-empty
tags match `ow_tank::effect::KIND_TABLE` exactly, in order — the transcription is
verified against the image, not assumed, so the table itself lives in the crate.

## The builder's prologue

`EffectComponentBuild` (`0x142e4a780`, **9,432 bytes in three `.pdata` pieces**)
is the client's component constructor and the largest function `ow-tank` cites.
Every branch — 31 `if` chains and 6 `switch` cases, covering the 52 tags the kind
table names — runs the same prologue first, then copies its component's payload.

Arguments: `param_1` is the chunk context (`+0x08` the chunk's record, `+0x10`
its payload, `+0x18`/`+0x20` two optional array sub-records), `param_3` the
runtime record being built. All offsets below are **payload** offsets (`payload =
record + 0x10`), the frame this crate uses.

### The header copy: record `+0x20..+0x75` into runtime `+0x60..+0xbb`

Runtime `+0x60..+0xbb` (`+0x60`, `+0x68`, `+0x70` as 8; `+0x78..+0x88` as 4;
`+0x90..+0x96` and `+0x98..+0xae` as 2; `+0xb0` as 4) takes payload `+0x10`,
`+0x18`, `+0x20`, then `+0x40`, `+0x28`, `+0x2c`, `+0x30`, `+0x34`, then
`+0x38`, `+0x3a`, `+0x3c`, `+0x3e`, `+0x44`, `+0x46`, `+0x48`, `+0x4a`, `+0x4c`,
`+0x4e`, `+0x50`, `+0x52`, `+0x54`, `+0x56`, `+0x58`, then `+0x5c` as a 4. Then
seven bytes: `+0xb4`←`+0x60`, `+0xb5`←`+0x61`, `+0xb6`←`+0x66` (**the run
count**, copied *and* used), `+0xb7`←`+0x62`, `+0xb9`←`+0x63`, `+0xba`←`+0x64`,
`+0xbb`←`+0x65`; `+0xb8` is the **kind slot**, written by the tag branch. Five
payload bytes in that window are **not** copied: `+0x36`, `+0x40..+0x43`,
`+0x5a`, `+0x5b`, `+0x5d..+0x5f`.

This is why `ow-tank::effect::header::DWORDS` reads `[0x40, 0x28, 0x2c, 0x30,
0x34]`, `QWORDS` `[0x10, 0x18, 0x20]` and `ARRAYS` `[0x00, 0x08]`; the earlier
`DWORDS`/`ARRAYS` mixed the record and payload frames.

### Two f32 runs converted to Q12

The record carries **two runs of `count` numbers**, at runtime `+0xc0`:

```text
count  = payload[0x66]                        ; the byte copied to runtime +0xb6
run A  = quantize_q12(payload + 0x00, count)  ; into runtime +0xc0
run B  = quantize_q12(payload + 0x08, count)  ; into runtime +0xc0 + 4 * count
runtime +0x50 = runtime +0xc0                 ; pointer to run A
runtime +0x58 = runtime +0xc0 + 4 * count     ; pointer to run B
```

The conversion is the client's `ScaleFloatRunToQ12` (`0x141c6c830`), already read
and verified as `fn/FloatToQ12` (value × 4096, truncated, saturating) and shipped
as `ow_sim::fixed::quantize_q12`. `ow-tank` does not run it: nothing in the crate
consumes the runtime record yet, so the port waits for that consumer. Both runs'
sources are the payload's first two qwords, which is what `header::ARRAYS` names.

**On this install the runs are empty.** The count byte at `payload + 0x66` is `0`
on **all 7,342 sampled effects** (every asset of the six types, capped per type),
so `+0xc0` is never written with data and both run pointers point at each other.
`tests/effect_real.rs` prints the count histogram and asserts the run windows stay
inside the payload either way, so a patch that starts shipping run data is
visible rather than silent.

### The aligned component payload and the two optional sub-records

The prologue occupies `0xc0 + 8 * count` bytes of the runtime record; it rounds
that up to 16 and stores the result as a **32-bit offset at runtime `+0x8c`**.
Every tag branch writes its fields at `runtime + that offset + N`, so the copied
payload is a separate, 16-byte-aligned region and the header copy above is
fixed-size.

`param_1 + 0x18` and `param_1 + 0x20` are optional; each is a chunk record whose
payload starts at `+0x10`. `+0x18` → `FUN_142e4fbe0(context, sub + 0x10, runtime,
&size)`, the array sub-chunk handler, which advances the record's size and aborts
on a `0` return; the same handler is called inside several tag branches (`ECLT`,
`ECPR`, `ECRM`), which is how a component's variable-length array gets its place.
`+0x20` → a fixed two-run copy: `count = sub[0x20]` into runtime `+0x48`, the
first run (`4 * count` bytes) from `sub + 0x10` with its pointer at runtime
`+0x38`, then the second from `sub + 0x18` with its pointer at `+0x40`.

## Payload layouts the client reads

`FUN_142e4a780` builds one runtime record per chunk; each tag's branch copies a
fixed set of fields out of the payload. `payload = record + 0x10`, so a source
offset `0x10 + n` is the payload's byte `n`. Only fields whose meaning is pinned
by the data are named: a `u64` at the same offset carrying one asset type on every
occurrence of the tag is a reference to that type, not an integer. The counts are
the sweep's; `install` class throughout.

| tag | payload | pinned references (offset → type, hit rate) and the rest |
|---|---|---|
| `ECMD` model, v1 | 0x20 | model `+0x00` → `0x00C` 3,369/3,369; look `+0x08` → `0x01A` 3,369/3,369; animation `+0x10` → `0x006` 1,854/1,854 non-zero; `+0x18`/`+0x19` unknown bytes |
| `ECEF` nested effect, v0 | 0x20 | effect `+0x00` → `0x00D` 4,647/4,647; five unknown bytes `+0x08..+0x0c` |
| `ECEN` entity, v2 | 0x50 | entity `+0x00` → `0x003` 2,434/2,434; identifier `+0x08` → `0x01C` 1,026/1,026 non-zero; `+0x10` → `0x0A6` 84/84; `+0x18` → `0x0CE` 20/20; then `+0x20` (8), `+0x28` (4), nine words at `+0x2c..+0x3e`, seven bytes at `+0x3e..+0x45`, all unknown |
| `ECEC` entity control, v0 | 0x40 | animation `+0x00` → `0x006` 3,251/3,251 non-zero; identifier `+0x10` → `0x01C` 8,543/8,543 non-zero (the reference puts it at `+0x08`); `+0x08`, `+0x18`, `+0x20`, nine words at `+0x24..+0x36` and a word at `+0x36` unknown |
| `ECSO` sound, v0 | 0x20 | sound `+0x00` → `0x02C` 72,654/72,654; `+0x08`, `+0x10`, `+0x12` unknown (the record's `+0x18` bit 3 also feeds the `+0x12` byte) |
| `ECVS` voice stimulus, v1 | 0x30 | stimulus `+0x00` → `0x078` 1,846/1,846; `+0x08`, `+0x0c`, `+0x10`, `+0x14`, `+0x18`, `+0x20` unknown |
| `ECRR` ribbon renderer, v0 | 0x40 | model `+0x00` → `0x00C` 9,479/9,479; then unknown words `+0x08`, `+0x0c..+0x1a`, `+0x1c..+0x24`, `+0x26..+0x38` and a byte at `+0x38` |

The reference reader names the same `ECMD` references in the same order but stops
at 24 bytes. The reference's `ECEC` `Action` byte (Show/PlayAnim) has no
counterpart: the client copies no byte after `+0x36`.

**The rest.** `FUN_142e4a780`'s body names 45 chunk tags. Forty are in the kind
table; the other five (`ECCn`, `ECDM`, `ECET`, `ECRF`, `EcCT`) are older
spellings or tags the table does not carry. Twelve kind-table entries are **not**
in this builder — the `TC*` family (`TCCE`, `TCCT`, `TCCC`, `TCER`, `TCGM`,
`TCCO`, `TCDF`, `TCMF`, `TCMB`, `TCSE`) plus `PRTR` and `SHBR` — and this module
keeps them raw.

Some components carry counts and offset arrays; their branches hand off to
`FUN_142e4fbe0` (five arrays: one of `u32`, four of `u8`, count at `+0x28`) and
`FUN_142e50110` (a `u16` array plus a byte array, count at `+0x51`). The fixup
`FUN_142e4e8e0` converts the stored offsets to pointers in place. No field
meaning beyond the seven components above was read, so `effect.rs` keeps those
payloads raw rather than inventing names.

Chunk versions are constant per tag on this install; the module pins the 20
measured ones in `OBSERVED_VERSIONS`. The fixup does compare a version for some
tags before converting an offset, but the tag a compare belongs to was not
recovered reliably enough to publish per-tag gates; the table is marked
**install**, not **read**.

## What the client does not read

Five tags that the reference reader treats as effect chunks have **no read site in
this image**:

| tag | reference name | payload on the install |
|---|---|---|
| `ECMP` | timing/prefix chunk | 112..608 B, version 0 |
| `ECSS` | shader setup | 96..128 B, version 2 |
| `ECAT` | effect category hardpoint | 16 B, version 0 |
| `ESHT` | effect sheet hardpoint | 32 B, version 0 |
| `ECCV` | (not in the reference) | 80..20,208 B |

The evidence: each tag's four-byte id occurs **nowhere** in the image in either
byte order (a byte-pattern search over the whole program), and none of them is in
the kind table or the builder's tag chain. `ECSS` payloads *do* hold the
material/material-data pair at `+0x08`/`+0x10` (types `0x008`/`0x0B3` on
226,056/226,056), and `ECAT`/`ESHT` hold a hardpoint GUID (`0x03C`) at `+0x00`,
so the bytes are meaningful — the shipping client simply does not read them. They
stay raw in `effect.rs`.

OWLib's `teEffectChunkShaderSetup`, `teEffectChunkComponent` (timing) and
`teEffect_CAT`/`teEffect_SHT` therefore describe tags the client has no code for:
no 1:1 implementation of them can exist from this image.

## The reference's component structs are stale

`TankLib/Chunks/teEffectComponent*.cs` describes the **pre-2.x** payloads. Sizes
measured over the whole install, reference → this build: `ECMD` 24 → **32 B**
(+2 bytes), `ECEF` 8 (1 GUID) → **32 B**, `ECEN` 16 → **80 B**, `ECEC` 17 → **64
B** (identifier moved to `+0x10`), `ECSO` 8 → **32 B**, `ECVS` 8 → **48 B**,
`ECRR` 8 → **64 B**, `ECPR` 40 → **112 B**, `ECAT` 8 → 16 B, `ESHT` 8 → 32 B.

The project's old `effect.rs` was a port of those structs, so it read the first
8/24 bytes of each payload and presented them as the whole component. It is
replaced by the client's copies above.

## Verification

```text
cargo test -p ow-tank --lib effect
cargo test -p ow-tank --release --test effect_real -- --nocapture
```

The unit tests build each component at the exact offsets the client copies and
check the accessors, the kind table's round trip and the rejections. The install
test parses the six types and asserts every component's GUID type, the payload
size each component has, and that every measured version matches.

## Open

- The meaning of the unnamed fields in every component (the reference's names
  cannot be carried over: the layout moved).
- The runtime record layout: only the payload side is read, not what each
  destination field means at run time.
- The array sub-chunk handlers (`FUN_142e4fbe0`, `FUN_142e50110`): the count and
  the arrays are copied, but the consumer of the arrays is not read.
- The timing/prefix chunks (`ECMP`) and the shader setup (`ECSS`): data only, no
  client reader in this image.
- The effect system's runtime behaviour (spawn, playback, replacement) is out of
  scope here and belongs to `docs/open-questions.md`.
