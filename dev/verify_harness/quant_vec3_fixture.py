"""Inputs for `fn/ReadQuantizedVec3` (`0x140cadd80`).

Three pointees: the reader at `0x00` (word pointer at `+0x00` as a reloc to
`0x40`, the live window at `+0x08`, the total at `+0x18`, the position at
`+0x1c`), the 12-byte input vector the components fall back to, and the 12-byte
out the client writes.

A case is `(pos, total, flags, has_delta, input, fields)`. `fields` is the three
component streams spelled out as `(value, width)` pairs written
least-significant-bit first at consecutive positions from `pos`, so the fixture
never has to know which table a `flags` value selects:

```text
(0, 1)                       a component that did not move
(1, 1), (1, 1), (5, 8)       moved, first bucket, 8-bit value 5
(0, 1), (1, 1), (511, 10)    moved, second bucket, 10-bit value
```

| # | pos/total | flags | has_delta | what it pins |
|---|---|---|---|---|
| 0 | 0/64 | 0 | 0 | no group bit: every component decodes |
| 1 | 0/64 | 0 | 1 | group bit clear: the input comes back |
| 2 | 0/0 | 0 | 1 | `pos >= total` at entry: the input comes back |
| 3 | 0/128 | 0 | 1 | three 8-bit components, mixed signs |
| 4 | 0/128 | 2 | 1 | the 7-bit table through the group path |
| 5 | 0/256 | 0 | 1 | the second bucket and a 32-bit fallback component |
| 6 | 0/256 | 0 | 1 | the top bucket (24 bits) and two unmoved components |
| 7 | 0/64 | 0 | 0xff | a non-zero `has_delta` byte behaves like 1 |
| 8 | 0/64 | 0 | 0x100 | `has_delta` is read as a byte: 0x100 is zero |
| 9 | 0/64 | 0x10 | 1 | `flags & 0xe` ignores bit 4: still the 8-bit table |
| 10 | 63/128 | 0 | 1 | the group bit is at bit 63: the inline read reloads word 1 |
| 11 | 63/64 | 0 | 1 | the group bit at 63 with no second word: no reload |
| 12 | 0/64 | 0 | 1 | group bit set, all three components answer their input |
| 13 | 0/64 | 1 | 1 | `flags & 1`: the 1/1024 scale on all three |
| 14 | 60/64 | 0 | 1 | a component read that runs out of stream mid-vector |
| 15 | 0/128 | 0, 0 | 1 | `+inf`, `-inf` and `-0.0` in the input, none of them moved |
"""

from __future__ import annotations

import struct
from typing import List, Sequence, Tuple

from emu_oracle import ArgSpec

WORDS = 0x40
N_WORDS = 4
BLOCK = WORDS + 8 * N_WORDS

# A component that did not move, and the shapes of the four buckets.
STILL = [(0, 1)]


def field(flag: int, bucket: Sequence[Tuple[int, int]]) -> List[Tuple[int, int]]:
    """One component: its own has-delta bit, then `bucket` bits."""
    return ([(1, 1)] + list(bucket)) if flag else STILL


CASES: List[Tuple[int, int, int, int, Tuple[float, float, float], List[List[Tuple[int, int]]]]] = [
    (0, 64, 0, 0, (0.0, 0.0, 7.0), [
        [(1, 1), (1, 1), (5, 8)],
        [(1, 1), (1, 1), (6, 8)],
        STILL,
    ]),
    (0, 64, 0, 1, (1.5, -2.5, 3.25), [
        [(0, 1)],
    ]),
    (0, 0, 0, 1, (1.5, -2.5, 3.25), [
        [(0, 1)],
    ]),
    (0, 128, 0, 1, (0.0, 0.0, 0.0), [
        field(1, [(1, 1), (0x80, 8)]),
        field(1, [(1, 1), (0x7F, 8)]),
        field(1, [(1, 1), (0, 8)]),
    ]),
    (0, 128, 2, 1, (0.0, 0.0, 0.0), [
        field(1, [(1, 1), (0x40, 7)]),
        field(0, []),
        field(1, [(1, 1), (0x7F, 7)]),
    ]),
    (0, 256, 0, 1, (0.0, 0.0, 0.0), [
        field(1, [(0, 1), (1, 1), (0x1FF, 10)]),
        field(1, [(0, 1), (0, 1), (0, 1), (0x12345678, 32)]),
        field(0, []),
    ]),
    (0, 256, 0, 1, (0.0, 0.0, 0.0), [
        field(1, [(0, 1), (0, 1), (1, 1), (0x007FFFFF, 24)]),
        field(0, []),
        field(0, []),
    ]),
    (0, 64, 0, 0xFF, (9.0, 9.0, 9.0), [
        [(0, 1)],
    ]),
    (0, 64, 0, 0x100, (0.0, 0.0, 0.0), [
        [(1, 1), (1, 1), (5, 8)],
        [(1, 1), (1, 1), (6, 8)],
        [(1, 1), (1, 1), (7, 8)],
    ]),
    (0, 64, 0x10, 1, (0.0, 0.0, 0.0), [
        field(0, []),
        field(1, [(1, 1), (0x80, 8)]),
        field(0, []),
    ]),
    (63, 128, 0, 1, (0.0, 0.0, 0.0), [
        [(1, 1), (1, 1), (5, 8)],
        STILL,
        STILL,
    ]),
    (63, 64, 0, 1, (0.0, 0.0, 0.0), [
        [(0, 1)],
    ]),
    (0, 64, 0, 1, (2.0, 4.0, 8.0), [
        [(0, 1)],
        [(0, 1)],
        [(0, 1)],
    ]),
    (0, 128, 1, 1, (0.0, 0.0, 0.0), [
        field(1, [(1, 1), (3, 8)]),
        field(1, [(1, 1), (0x40, 8)]),
        field(1, [(1, 1), (0xFF, 8)]),
    ]),
    (60, 64, 0, 1, (0.0, 0.0, 0.0), [
        field(1, [(1, 1), (0x7F, 8)]),
        STILL,
        STILL,
    ]),
    (0, 128, 0, 1, (float("inf"), float("-inf"), -0.0), [
        [(0, 1)],
        [(0, 1)],
        [(0, 1)],
    ]),
]


def _bits_to_words(bits: List[int]) -> List[int]:
    words = [0] * N_WORDS
    for index, bit in enumerate(bits):
        if bit:
            words[index // 64] |= 1 << (index % 64)
    return words


def make_args(i: int):
    pos, total, flags, has_delta, input, fields = CASES[i % len(CASES)]
    flat = [item for component in fields for item in component]
    bits = [0] * max(pos + sum(width for _, width in flat), 1)
    at = pos
    for value, width in flat:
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

    packed = bytearray(12)
    for lane, value in enumerate(input):
        packed[lane * 4 : lane * 4 + 4] = struct.pack("<f", value)
    return [
        ArgSpec(kind="ptr", mem=bytes(block), relocs=(0x00,)),
        ArgSpec(kind="ptr", mem=bytes(packed)),
        ArgSpec(kind="ptr", mem=bytes(12)),
        ArgSpec(kind="u64", bits=flags),
        ArgSpec(kind="u64", bits=has_delta),
    ]
