# Inflate port notes (Z block path)

Task: port client inflate `0x1425233d0` to Rust, prove 1:1, switch `Z` path in
`crates/ow-casc/src/blte.rs`.

## Identity

The client's inflate is **zlib 1.3** (string `inflate 1.3 Copyright 1995-2023`
at image `0x143477751`; `deflate 1.3` at `0x143476111`). The state constants
`0x3f34..0x3f53` are zlib's `inflate_mode` enum. The state layout below is
zlib 1.3's `struct inflate_state` compiled for **Windows x64 (32-bit long)**.

## Contract: `inflate(z_streamp strm, int flush)` @ `0x1425233d0`

- Args: `rcx = strm` (0x58-byte z_stream), `edx = flush`.
- Returns: zlib code (`0` Z_OK, `1` Z_STREAM_END, `2` Z_NEED_DICT, `-2`
  Z_STREAM_ERROR, `-3` Z_DATA_ERROR, `-4` Z_MEM_ERROR, `-5` Z_BUF_ERROR).
- `inflateStateCheck`: `strm == 0`, `strm->state == 0`, `strm->zalloc == 0`,
  `strm->zfree == 0`, `state->strm != strm`, `mode < 0x3f34 || mode > 0x3f53`
  -> return -2. Then `strm->next_out == 0`, or (`strm->next_in == 0` and
  `avail_in != 0`) -> return -2.
- `if (mode == TYPE) mode = TYPEDO;` (skip check).
- Main loop over the mode jump table at `0x142524c8c` (32 entries, base
  `0x140000000`).

## State layout (zlib 1.3, Windows x64, `long` = 4 bytes)

| off | field | type |
|---|---|---|
| 0x00 | strm | u64 |
| 0x08 | mode | u32 |
| 0x0c | last | i32 |
| 0x10 | wrap | i32 |
| 0x14 | havedict | i32 |
| 0x18 | flags | i32 |
| 0x1c | dmax | u32 |
| 0x20 | check | u32 |
| 0x24 | total | u32 |
| 0x28 | head | u64 |
| 0x30 | wbits | u32 |
| 0x34 | wsize | u32 |
| 0x38 | whave | u32 |
| 0x3c | wnext | u32 |
| 0x40 | window | u64 |
| 0x48 | hold | u64 |
| 0x50 | bits | u32 |
| 0x54 | length | u32 |
| 0x58 | offset | u32 |
| 0x5c | extra | u32 |
| 0x60 | lencode | u64 |
| 0x68 | distcode | u64 |
| 0x70 | lenbits | u32 |
| 0x74 | distbits | u32 |
| 0x78 | ncode | u32 |
| 0x7c | nlen | u32 |
| 0x80 | ndist | u32 |
| 0x84 | have | u32 |
| 0x88 | next | u64 |
| 0x90 | lens[320] | u16 |
| 0x310 | work[288] | u16 |
| 0x550 | codes[1444] | code {op u8, bits u8, val u16} |
| 0x1be0 | sane | i32 |
| 0x1be4 | back | i32 |
| 0x1be8 | was | u32 |

Total 0x1bf0 (allocated by `inflateInit2_` @ `0x142524d90`). `ENOUGH` = 1444.

## z_stream layout (0x58 bytes)

| off | field |
|---|---|
| 0x00 | next_in |
| 0x08 | avail_in u32 |
| 0x0c | total_in u32 |
| 0x10 | next_out |
| 0x18 | avail_out u32 |
| 0x1c | total_out u32 |
| 0x20 | msg |
| 0x28 | state |
| 0x30 | zalloc |
| 0x38 | zfree |
| 0x40 | opaque |
| 0x48 | data_type i32 |
| 0x4c | adler u32 |
| 0x50 | reserved u32 |

## Helpers (callees of inflate)

- `0x142528250` = **crc32**(crc, buf, len) -> u32.
- `0x142527e70` = **adler32**(adler, buf, len) -> u32.
- `0x142525030` = **updatewindow**(strm, end, copy) -> 0 ok / 1 mem error.
- `0x142528700` = **inflate_table**(type, lens, codes, table*, bits*, work*)
  -> 0 ok / -1. Called 3x (CODELENS, LENS, DISTS).
- `0x142528cc0` = **inflate_fast**(strm, out) — the fast path.
- CRT `memcpy` `0x142efe2b0`.

## `BlteBlockReadZlib` @ `0x1424d7ca0` (the wrapper)

Signature (MS x64): `(state /*RCX*/, dst /*RDX*/, dst_len u32 /*R8D*/,
src /*R9*/, src_len u32 /*stack5*/, out_consumed u32* /*stack6*/,
out_decoded u32* /*stack7*/) -> u8 status`.

- `*out_decoded = 0; *out_consumed = 0;`
- status 3 for null dst/src.
- state flag at `+0x10`: if non-zero, require `src_len >= 1`, mode byte must be
  `'Z'` (0x5a), consume it, flag = 0, `*out_consumed += 1`, state `+0xc`
  (running total) `+= 1`; if src == end -> status 0.
- if src == end: if state `+0xc` (total) < state `+0x08` (declared decoded)
  -> status 0; else fall through.
- set `strm->next_out = dst`, `avail_out = dst_len`, `next_in = src`,
  `avail_in = end - src`; call `inflate(strm, 1)` (flush = 1).
- if ret > 1 -> status 8; else status 0.
- `consumed = src_len - strm->avail_in`; `*out_consumed += consumed`;
  `decoded = dst_len - strm->avail_out`; `*out_decoded += decoded`;
  state `+0xc` += consumed.

The block-reader object (0x18 bytes) at `+0x08` = declared decoded size,
`+0x0c` = running total, `+0x10` = mode-consumed flag; `+0x18` = the z_stream
pointer (allocated 0x58 bytes, initialized by `0x1424d7b90` /
`0x1424d8030`).

## TODO

- [ ] finish reading inflate.asm (states TYPE..SYNC)
- [ ] port to Rust
- [ ] harness unit

## STATUS (2026-11-10): port written, NOT correct, `Z` path still on flate2

`crates/ow-casc/src/inflate.rs` (2,200 lines) holds the port; a copy is at
`dev/data/scratch/inflate_port.rs`. It compiles, clippy is clean, and
`inflate::tests::a_zlib_stream_round_trips` passes (empty, 1 byte, 100 KB of
zeros, 100 KB of `'a'`, "hello hello...", levels 0/1/6/9). It is **wired to
nothing**: `blte.rs` keeps `flate2` on the `Z` path.

### Two bugs found and fixed

1. **`CODELENS` did not drop the code's bits.** The port read
   `here = lencode[hold & ((1<<lenbits)-1)]` and then used `here.bits` extra
   bits without first doing `hold >>= here.bits; bits -= here.bits`. zlib does
   `DROPBITS(here.bits)` in every branch. Symptom: `invalid literal/lengths
   set` (-3) on any payload whose dynamic header needed more than a few
   code-length codes.
2. **The Huffman lookup did not re-read the entry after pulling bytes.** zlib
   is `for(;;) { here = lencode[BITS(lenbits)]; if (here.bits <= bits) break;
   PULLBYTE(); }`. The port read the entry once and then called `needbits!`.
   The pulled bits land *inside* the low `lenbits` window, so the index really
   does change: with `hold = 1` (one bit buffered) `hold & 3` is `01`, and
   after pulling it is `11`. Symptom: the wrong symbol decoded whenever the
   entry was read with fewer than `lenbits` bits buffered. Fixed with a
   `getcode!` macro used in `CODELENS`, `LEN` and `DIST`.

### What still fails

* `inflate::tests::a_repetitive_sequence_round_trips` (ignored): payload
  `"000000\n000001\n..."` for 20 000 records. Level 1 decodes 140007 bytes
  (expected 140000); levels 6 and 9 decode 140000 bytes but with two bytes of
  record 686 replaced by zero. First divergence at output offset 4796 (record
  685 -> 686 boundary): `want "000684\n000685\n"`, `got "000684\n0\0\0685\n"`.
  So a match copy writes zeros: either `from` points into a never-written part
  of the window, or the match length/distance is wrong. `whave`/`wnext` and
  the `updatewindow` logic were checked against zlib and look right; the
  remaining suspect is `inflate_fast`'s `copy_match!` window path (the
  `wnext == 0`, `wnext < op` and contiguous cases) or the `produced` count
  (`out - left`) that decides "from output" vs "from window".
* The install suite `blte_real` fails with `inflate: -5` (Z_BUF_ERROR).

### Not done

* No `fn/Inflate` harness unit. Nothing here is claimed as 1:1.
* The dead duplicate `crates/ow-casc/src/blte/inflate.rs` (a `Mem`-based
  variant that hangs) was deleted; a copy is at
  `dev/data/scratch/inflate_blte_duplicate.rs`.

### Resume here

Read `dev/data/scratch/inflate.asm` (the 6,460-byte body) against
`crates/ow-casc/src/inflate.rs`'s `inflate_fast` and `copy_match!`. The bug is
in the match/window copy: find an input where the client's `inflate` and the
port disagree on `state->offset`, `state->length` or the `from` pointer, then
port the client's expression exactly. Then write `fn/Inflate` with a fixture
from the install (`dev/data/scratch/dump_z_chunks.rs` dumps real `Z` chunks)
and only then switch `blte.rs` off `flate2`.

## 2026-11-10 later: a delegate rewrote the port; the tests were lost

A worker delegate (`del_mwa584sj_f4ba`) spent 29 minutes on the port and
produced `crates/ow-casc/src/inflate.rs` at 4,764 lines, adding:

* the fixed tables copied as constants (`const FIXED_LENS: [u16; 512]` and
  `const FIXED_DISTS: [u16; 32]`, read from the image at `0x143475650` /
  `0x143475e50`);
* `InflateState::new()` initialising every field (including the old table
  pointers and `sane`/`back`/`was`);
* the full `inflate` state machine: `updatewindow`, `load4`, `load2`,
  `needbits`, `left`, `next`, `crc32`, `adler32`, and all 32 modes
  (`head`, `flags`, `time`, `os`, `exlen`, `extra`, `name`, `comment`,
  `hcrc`, `dictid`, `dict`, `type_`, `typelen`, `typemore`, `copy_`, `table`,
  `codelen`, `codelens`, `len_`, `len`, `lend`, `dist`, `distd`, `match_`,
  `lens`, `codes`, `check`, `length_`, `done`, `bad`, `mem`, `sync`,
  `finish`);
* the fixed-table path in `inflate_table`, the client's `state->next`
  mechanics, `state->lencode`/`distcode` pointing at `state->codes`, and the
  fixed tables taking precedence over the dynamic header in `inflate_fast`;
* a rewrite of `inflate_fast` with all the `needy`, `inf_leave` and `copy`
  paths, the client's early `inf_leave` returns, and `updatewindow` before
  the distance check;
* `inflate_init2` (`0x142524d90`) and a safe `inflate_zlib` wrapper.

**The delegate's own tests were removed from the tree during its cleanup**
(`inflate.rs` has only the two original tests; the 130-passed run it reported
included four new inflate tests that are no longer in the file). The
repetitive-payload failure is unchanged: level 1 gives 140007 bytes, levels 6
and 9 give 140000 bytes with two bytes of record 686 replaced by zero, and the
install suite still fails with `inflate: -5`.

`cargo clippy -p ow-casc --all-targets -- -D warnings` is clean and
`cargo test -p ow-casc --lib` is 135 passed / 1 ignored.

**Resume here:** the port is in the tree but has no unit tests. Re-add the
per-mode units (lens, prim, codes, updatewindow, inflate_fast), then re-run
the ignored test and the install suite. The bug is still in the
match/window copy of `inflate_fast`.

## The two subagent attempts (2026-11-10), both unverifiable

Two worker delegates were handed the port. **Neither result was usable.**

* `del_mwa584sj_f4ba` (exit 0, 483 MB resident) left `crates/ow-casc/src/inflate.rs`
  at 4,764 lines - a *different* implementation from the one in this file, using
  a `LOAD`/`DROPBITS`/`NEEDBITS`/`PULLBYTE` macro set and its own
  `inflate_init2(strm, state, window_bits)`. It **deleted every `inflate::tests`
  item**, including the `#[ignore]`d repetitive-case record, and left no
  `fn/Inflate` unit. A copy is kept at
  `dev/data/scratch/inflate_delegate_port.rs`.
* `del_mwa2rhjp_xuf9` (exit 0) produced a **0-byte** result file; its summary
  claims "140000/140000 EXACT MATCH" for the repetitive payload and names
  `dev/verify_harness/probe_inflate.py` and `probe_inflate_final.py`, **neither of
  which exists**. Those claims could not be reproduced.
* `del_mwa2gqdo_ew6v` (killed by the 30-minute watchdog) left no artifacts at all.

**The delegate port does not work.** Run against it, the repetitive payload
returns `inflate: -3` (`Z_DATA_ERROR`, "invalid literal/lengths set") - the
failure this file's `getcode!` fix was written for. Its own
`inflate_zlib(body, expected)` cannot be called the way the summary describes
either. The working 2,233-line port (this file, copy at
`dev/data/scratch/inflate_port.rs`) was restored over it.

Lesson for the next session: a worker's summary of an unverifiable port is not
evidence. Check `cargo test -p ow-casc --lib inflate` and the presence of the
`fn/Inflate` unit before believing it.
