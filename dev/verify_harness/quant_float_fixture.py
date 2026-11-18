"""Inputs for `fn/ReadQuantizedFloat` (`0x140cadba0`).

Two pointees: the reader at `0x00` (word pointer at `+0x00` as a reloc to
`0x40`, the live window at `+0x08`, the total at `+0x18`, the position at
`+0x1c`), then up to four words at `0x40`; and the 4-byte out the client writes
its answer to.

A case is `(pos, total, flags, has_delta, base_bits, seq)`: `seq` is a list of
`(value, width)` written least-significant-bit first at consecutive positions
starting at `pos`, so each case spells the bit stream the client is about to
read.

| # | pos/total | flags | has_delta | what it pins |
|---|---|---|---|---|
| 0 | 0/64 | 0 | 0 | no flag bit at all: the scan starts at bit 0 |
| 1 | 0/64 | 0 | 1 | flag bit clear: the answer is the base, reader advanced by 1 |
| 2 | 0/0 | 0 | 1 | `pos >= total` at entry: base, and no bit consumed |
| 3 | 0/64 | 0 | 1 | bucket 0, 8 bits, 0x7f: positive |
| 4 | 0/64 | 0 | 1 | bucket 0, 8 bits, 0xc0: sign-extended from bit 7 |
| 5 | 0/64 | 0 | 1 | bucket 1, 10 bits, 0x3ff: sign-extended from bit 9 |
| 6 | 0/64 | 0 | 1 | bucket 1, 10 bits, 0x1ff: positive |
| 7 | 0/128 | 0 | 1 | bucket 2, 24 bits, bit 23 clear: positive |
| 8 | 0/128 | 0 | 1 | bucket 2, 24 bits, bit 23 set: sign-extended |
| 9 | 0/128 | 0 | 1 | no bucket bit: the plain 32-bit read |
| 10 | 0/64 | 2 | 1 | `flags & 0xe != 0`: the 7-bit table, 0x7f is -1 |
| 11 | 0/64 | 0xe | 1 | the same table reached from bits 1..3 |
| 12 | 0/64 | 1 | 1 | `flags & 1`: the 1/1024 scale |
| 13 | 0/64 | 0x1_0000_0001 | 1 | only the low byte is tested: fine scale, wide table |
| 14 | 0/64 | 0 | 0x100 | `has_delta` is tested as a byte: 0x100 is zero |
| 15 | 0/64 | 0 | 0xff | and a byte of 0xff is non-zero |
| 16 | 63/64 | 0 | 1 | the flag bit is the last live bit; the scan finds nothing |
| 17 | 58/60 | 0 | 1 | one bucket bit read, then the stream is spent mid-scan |
| 18 | 63/200 | 0 | 1 | an 8-bit read starting at bit 65: it crosses a word |
| 19 | 0/256 | 0 | 1 | a 32-bit read of 0x7fffffff (rounds to 2^31) |
| 20 | 0/256 | 0 | 1 | a 32-bit read of 0x80000000 (int32::MIN) |
| 21 | 0/64 | 0 | 1 | base `+inf`, zero delta: `inf` either way |
| 22 | 0/64 | 0 | 1 | base `-inf`, bucket 0 holding 1 |
| 23 | 60/64 | 0 | 1 | bucket 0 at bit 62: the 8-bit read stops at the total |
| 24 | 0/64 | 0 | 1 | base `-0.0` off the flag bit: the sign survives the base path |
| 25 | 62/200 | 2 | 1 | the 7-bit scan's own bit read at bit 63, reloading word 1 |
| 26 | 62/64 | 2 | 1 | the same read with no second word: no reload |
| 27 | 63/64 | 2 | 1 | the scan's `pos >= total` edge: the whole table is walked |
| 28 | 0/64 | 2 | 1 | three zero bucket bits: the 7-bit scan runs out |
| 29 | 62/200 | 0 | 1 | the 8-bit scan's own bit read at bit 63, reloading |
| 30 | 62/64 | 0 | 1 | the same read with no second word |
| 31 | 0/64 | 0x10 | 1 | `flags & 0xe` ignores bit 4: 0x80 is -128, not 0 |
"""

from __future__ import annotations

from typing import List, Tuple

from emu_oracle import ArgSpec

WORDS = 0x40
N_WORDS = 4
BLOCK = WORDS + 8 * N_WORDS

# (pos, total, flags, has_delta, base, seq) - `seq` is [(value, width), ...]
CASES: List[Tuple[int, int, int, int, float, List[Tuple[int, int]]]] = [
    (0, 64, 0, 0, 2.5, [(1, 1), (0x7F, 8)]),
    (0, 64, 0, 1, 2.5, [(0, 1)]),
    (0, 0, 0, 1, 2.5, []),
    (0, 64, 0, 1, 0.0, [(1, 1), (1, 1), (0x7F, 8)]),
    (0, 64, 0, 1, 0.0, [(1, 1), (1, 1), (0xC0, 8)]),
    (0, 64, 0, 1, 0.0, [(1, 1), (0, 1), (1, 1), (0x3FF, 10)]),
    (0, 64, 0, 1, 1.0, [(1, 1), (0, 1), (1, 1), (0x1FF, 10)]),
    (0, 128, 0, 1, 0.0, [(1, 1), (0, 1), (0, 1), (1, 1), (0x007FFFFF, 24)]),
    (0, 128, 0, 1, 0.0, [(1, 1), (0, 1), (0, 1), (1, 1), (0x00FFFFFF, 24)]),
    (0, 128, 0, 1, 0.0, [(1, 1), (0, 1), (0, 1), (0, 1), (0x0000ABCD, 32)]),
    (0, 64, 2, 1, 0.0, [(1, 1), (1, 1), (0x7F, 7)]),
    (0, 64, 0xE, 1, 0.0, [(1, 1), (0, 1), (1, 1), (0x3FF, 10)]),
    (0, 64, 1, 1, 0.0, [(1, 1), (1, 1), (3, 8)]),
    (0, 64, 0x1_0000_0001, 1, 0.0, [(1, 1), (1, 1), (0xC0, 8)]),
    (0, 64, 0, 0x100, 4.0, [(1, 1), (5, 8)]),
    (0, 64, 0, 0xFF, 4.0, [(0, 1)]),
    (63, 64, 0, 1, 9.0, [(0, 1)]),
    (58, 60, 0, 1, 0.0, [(1, 1), (0, 1)]),
    (63, 200, 0, 1, 0.0, [(1, 1), (1, 1), (0x7F, 8)]),
    (0, 256, 0, 1, 0.0, [(1, 1), (0, 1), (0, 1), (0, 1), (0x7FFFFFFF, 32)]),
    (0, 256, 0, 1, 0.0, [(1, 1), (0, 1), (0, 1), (0, 1), (0x80000000, 32)]),
    (0, 64, 0, 1, float("inf"), [(1, 1), (0, 1), (0, 1), (0, 1), (0, 32)]),
    (0, 64, 0, 1, float("-inf"), [(1, 1), (1, 1), (1, 8)]),
    (60, 64, 0, 1, 0.0, [(1, 1), (1, 1), (0x7F, 8)]),
    (0, 64, 0, 1, -0.0, [(0, 1)]),
    # the two bucket scans have their own inlined one-bit read, so each copy
    # needs its own word-boundary case: enter at bit 62 and read the bucket bit
    # at 63, once with a second word present and once at the last word
    (62, 200, 2, 1, 0.0, [(1, 1), (0, 1), (0, 1), (0, 1), (0x1234, 32)]),
    (62, 64, 2, 1, 0.0, [(1, 1), (0, 1)]),
    (63, 64, 2, 1, 9.0, [(1, 1)]),
    (0, 64, 2, 1, 0.0, [(1, 1), (0, 1), (0, 1), (0, 1), (0, 32)]),
    (62, 200, 0, 1, 0.0, [(1, 1), (0, 1), (0, 1), (0, 1), (0x1234, 32)]),
    (62, 64, 0, 1, 0.0, [(1, 1), (0, 1)]),
    # only bits 1..3 pick the table: flag bit 4 alone must stay on the 8-bit
    # table, where 0x80 is -128 rather than 0 from a 7-bit read
    (0, 64, 0x10, 1, 0.0, [(1, 1), (1, 1), (0x80, 8)]),
]


def _bits_to_words(bits: List[int]) -> List[int]:
    words = [0] * N_WORDS
    for index, bit in enumerate(bits):
        if bit:
            words[index // 64] |= 1 << (index % 64)
    return words


def make_args(i: int):
    pos, total, flags, has_delta, base, seq = CASES[i % len(CASES)]
    bits = [0] * max(pos + sum(width for _, width in seq), 1)
    at = pos
    for value, width in seq:
        for k in range(width):
            bits[at + k] = (value >> k) & 1
        at += width
    words = _bits_to_words(bits)

    block = bytearray(BLOCK)
    block[0x00:0x08] = WORDS.to_bytes(8, "little")
    live = words[pos // 64] if (pos // 64) < N_WORDS else 0
    block[0x08:0x10] = live.to_bytes(8, "little")
    block[0x18:0x1C] = total.to_bytes(4, "little")
    block[0x1C:0x20] = pos.to_bytes(4, "little")
    for k, w in enumerate(words):
        block[WORDS + 8 * k : WORDS + 8 * k + 8] = w.to_bytes(8, "little")

    out = bytearray(4)
    return [
        ArgSpec(kind="ptr", mem=bytes(block), relocs=(0x00,)),
        ArgSpec(kind="f32", value=base),
        ArgSpec(kind="ptr", mem=bytes(out)),
        ArgSpec(kind="u64", bits=flags),
        ArgSpec(kind="u64", bits=has_delta),
    ]
