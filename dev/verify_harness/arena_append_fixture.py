"""Inputs for the four arena appends (`0x141946ac0`, `b40`, `bc0`, `c40`).

One pointee, pinned to the arena base so the fixture knows the guest address:
the header is `u16` count, `u16` cursor, 32 `{u16 kind, u16 offset}` pairs and
the records from `+0x90`. Every other byte is `0xAA`, so the `zero_fill` of the
new record is visible and so is its exact length.

The arena base itself rides in `rdx`, which the body overwrites before reading
it, so declaring it as the second argument changes nothing the client does.

The cases pin every decision:

| # | count | cursor | why |
|---|---|---|---|
| 0 | 0 | 0 | the first record |
| 1 | 0 | 1 | aligned up to 4 and to 0x10 |
| 2 | 0 | 0x18 | already aligned |
| 3 | 0x1f | 0 | the last free slot |
| 4 | 0x20 | 0 | a full table: null, nothing written |
| 5 | 0 | 0x7c0 | the last cursor a `0x30` record fits at |
| 6 | 0 | 0x7d1 | one past it: null |
| 7 | 0 | 0x7f0 | a 4-aligned record still fits |
| 8 | 0 | 0xfffe | the 16-bit alignment wraps to 0 |
| 9 | 7 | 0x118 | a populated arena: the entry lands at index 7 |
| 10 | 0x1f | 0xfff1 | a wrap and the last slot at once |
| 11 | 3 | 0x200 | a mid-window cursor |
| 12 | 0 | 0x7d0 | `0x7d0 + 0x30 == 0x800`: a `0x30` record exactly fits |
| 13 | 0 | 0x7e0 | `0x7e0 + 0x20 == 0x800`: a `0x20` record exactly fits |
"""

from __future__ import annotations

import struct
from typing import List

from emu_oracle import ARENA_BASE, ArgSpec

ARENA_LEN = 0x900
COUNT = 0x00
CURSOR = 0x02
ENTRIES = 0x04

# (count, cursor)
CASES = [
    (0, 0),
    (0, 1),
    (0, 0x18),
    (0x1F, 0),
    (0x20, 0),
    (0, 0x7C0),
    (0, 0x7D1),
    (0, 0x7F0),
    (0, 0xFFFE),
    (7, 0x118),
    (0x1F, 0xFFF1),
    (3, 0x200),
    (0, 0x7D0),
    (0, 0x7E0),
]


def make_args(i: int):
    count, cursor = CASES[i % len(CASES)]
    arena = bytearray(b"\xaa" * ARENA_LEN)
    struct.pack_into("<H", arena, COUNT, count)
    struct.pack_into("<H", arena, CURSOR, cursor)
    # A populated header: every existing entry says {kind 9, offset i*4}.
    for slot in range(count):
        struct.pack_into("<HH", arena, ENTRIES + slot * 4, 9, slot * 4)
    return [
        ArgSpec(kind="ptr", mem=bytes(arena), arena_offset=0),
        ArgSpec(kind="u64", bits=ARENA_BASE),
    ]
