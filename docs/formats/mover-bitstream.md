# The mover bit stream

The quantized field readers the mover's replicated state is decoded from. One
object owns a stream of bits and a small family of readers take fields out of it
in order; nothing in the family re-seeks, so a field's meaning is its position.

Evidence class: **read** from the image (addresses below), proved by the
emulator ladder. All four functions below are `verified`.

## The stream object

| offset | size | field |
|---|---|---|
| `+0x00` | 8 | pointer to the word array (`u64` each) |
| `+0x08` | 8 | the live window - the word at `bit >> 6` |
| `+0x18` | 4 | total bits (`u32`) |
| `+0x1c` | 4 | the bit position (`u32`) |

The position and the total are compared as **unsigned dwords** (`cmp`/`jae`), and
the test is `pos >= total`, not `pos + count > total`: a request that runs past
the end still returns the bits it can see, zero-extended.

## `0x1406232f0` - `ReadBits`: `(reader, count) -> u64`

`fn/ReadBits`, `ow_sim::bitstream::read_bits`. Five details decide the answer:

1. `pos >= total` answers 0 without touching the reader, and that test comes
   **before** the zero-count test.
2. `take = min(count, 64 - (pos & 63))` - a read that starts mid-word takes the
   rest of that word first, and only the remainder comes from the next.
3. A cross-word read zero-fills instead of faulting when the next word's index is
   at or past `ceil(total / 64)`.
4. The window is refreshed differently on the two paths: the single-word path
   reloads `+0x08` only when the word index changed **and** the new index is still
   inside the total; the cross-word path stores the second word back
   unconditionally, including the `0` it substituted for an out-of-range word.
5. Every shift is an x86 shift, so the count is taken modulo 64 - `take` reaches
   64 and `count - take` can be far larger. The port uses `wrapping_shl`/
   `wrapping_shr`.

## `0x140cadba0` - `ReadQuantizedFloat`: `(reader, base, out, flags, has_delta)`

`fn/ReadQuantizedFloat`, `ow_sim::bitstream::read_quantized_float`. A
sign-magnitude delta around `base` on a fixed-point grid:

```text
scale = (flags & 1) ? [0x143110768] = 1/1024 : [0x14311076c] = 1/256
if has_delta != 0:                     # tested as a byte
    if bit() == 0: out = base; return  # and a spent stream takes this exit too
for w in table:                        # table = flags & 0xe ? 0x143872c90 : 0x143872c80
    if pos >= total: continue          # a spent stream walks the whole table
    if bit() == 1: width = w; goto field
field:
    raw = read(width)                  # or read(32) when no bucket bit was set
    if chosen and raw >> (width-1):    # `bt eax, width-1; jae`
        raw |= ((1 << ((32-width)&31)) - 1) << (width&31)
out = cvtdq2ps(raw as int32) * scale + base
```

| table | `flags & 0xe == 0` | otherwise |
|---|---|---|
| address | `0x143872c80` | `0x143872c90` |
| widths | `{8, 10, 24}` | `{7, 10, 24}` |

The one-bit reads are the client's own **inlined copies** of `0x1406232f0` with
`count = 1`: same gate, same unconditional advance, same conditional window
reload, and `min(1, 64 - (pos & 63))` means the cross-word branch cannot be
reached, so the two forms are the same instructions. `flags` and `has_delta` are
both tested **as bytes** (`test r9b,1`, `test r9b,0xe`, `cmp byte ptr
[rsp+0x70],0`), so only their low bits matter; `has_delta` is the caller's first
stack argument. The multiply and the add follow the SSE operand order (`mulss`
then `addss`), and the int32→f32 conversion is `cvtdq2ps` (round to nearest).

## `0x140cadd80` - `ReadQuantizedVec3`: `(reader, in, out, flags, has_delta)`

`fn/ReadQuantizedVec3`, `ow_sim::bitstream::read_quantized_vec3`. A vec3 travels
as a group: `has_delta == 0` (byte test) skips the group bit and decodes all
three fields; otherwise one bit says whether the vector moved at all, and a
clear bit copies the three input floats to the output unchanged. Each of the
three component reads is called with `has_delta = 1`, so a component whose own
flag bit is clear keeps its input value even inside a vector that moved. The
third component is a **tail call**: the client writes the byte into its own
outgoing stack slot (the same address the 5th argument of the enclosing function
occupies), restores `rsp`, pops and `jmp`s. `flags` is handed to each component
untouched - this body never tests it.

## `0x140cade80` - `ReadComponentVec3`: `(reader, in, out, flags, has_group)`

`fn/ReadComponentVec3`, `ow_sim::bitstream::read_component_vec3`. The same vec3
travel, with the selector word doing two jobs at once:

| mask | what it carries |
|---|---|
| `flags & 3` | component 0's sub-word: bit 0 the scale, bit 1 its table |
| `flags & 5` | component 1: bit 0 the scale, bit 2 its table |
| `flags & 9` | component 2: bit 0 the scale, bit 3 its table |
| `flags & 0x70` | non-zero: the packet **may** carry one component only |
| `0x10` / `0x20` / `0x40` | which one, tested in that order |

The masks are the client's own `and r11d,3`, `and ebp,5`, `and r14d,9` on the
incoming `r9d`, so the bits that reach `0x140cadba0` for component *n* are bit 0
plus that component's own bit - exactly the `flags & 0xe` table test in the
callee. So the per-component table bit and the 7/8-bit table are the same bit,
seen from two ends. The read order: (1) the caller's group byte, tested as a
byte - one bit, and a clear bit (or a spent stream) copies the three inputs;
(2) only when `flags & 0x70 != 0`, one more bit: set means one component, and the
other two lanes are zeroed with a `xor eax,eax` store - a positive `0.0`, not the
input value; the `0x40` test's failure edge never runs (reaching it means one of
the three bits was set and the first two failed, which leaves `0x40`, so the unit
declares that edge dead); (3) otherwise all three components are read, each with
`has_delta = 1`.

## The two record heads

`0x140ca28c0` is the one caller that matters: it sets the selector word before
the call (`or r9d,4`, a byte from its own state) and passes a 16-byte stack
slot as the out vector, so a vec4 record field is filled three floats at a
time. `0x140cadd80` calls the float reader three times; `0x140cade80` calls it
up to three times. Above them sit the two record heads, both read (2026-12-27)
and ported in `ow_sim::bitstream` (`read_head_8b0`, `read_head_bdd0`).

### `0x140c9b8b0` — the `+0x90` sub-record (0x18 bytes)

The caller's `*out & 0x10` gate calls it with `out + 0x24` and the prior
record's `+0x24` sub-record (or NULL when the prior flag is clear). Fields:
the quantized vec3 at `+0x00` (base = the prior record's three floats, or the
**all-zero row `0x14328cd40..cd4c`** when there is no prior record — the
research corpus's constant audit shows no initialiser writes that row; the
white row is `0x14328cd70..cd7c`), a zero-widened `u16` at `+0x10`, and a
zero-widened `u8` at `+0x14`. Stream order: the `u8` flag bit and payload
**first**, then the vec3 (`FUN_140cadd80` with `flags = 1`, so the fine
1/1024 scale and the wide `{8, 10, 24}` bank), then the `u16` flag bit and
payload. A spent stream keeps the default field values and consumes nothing.

### `0x140c9bdd0` — the `+0xc0` sub-record (≥0x34 bytes)

The caller's `*out & 0x10000000` gate calls it with `out + 0x30` and the
prior record's `+0x30` sub-record (or NULL). Fields: a widened `u8` at
`+0x00`, three plain quantized floats at `+0x04`/`+0x08`/`+0x10` (bases from
the prior record, zero without one), a widened `u16` at `+0x0c`, the
quantized vec3 at `+0x20` (same null-base rule), and one **unguarded** raw
bit whose value lands in the `+0x30` byte - a spent stream still writes that
byte, as 0, because the client's own gate stores on the not-taken side. The
three floats go through `0x140cad350`, a 15-byte thunk: `movzx eax,[rsp+0x28]`
+ `movzx r9d,r9b` (the flags and `has_delta` bytes, zero-extended) and a
tail-jump to **`0x140cadba0`**, the verified float reader - which is why the
port passes the same `(flags = 1, has_delta = 1)` call every time. Stream
order: `u8` flag/payload, the three floats, the `u16` flag/payload, the vec3,
the raw bit.

Still open, and declared in the units' `acknowledgedGaps`: which record member
each field of the stream is, and which caller chooses `flags` bit 0 and the
7/8-bit table (the vector reader passes its word through, so the choice is
upstream); and what the group bit means in the stream's own terms.
