"""Inputs for `fn/FillBitArrays` (`0x141b46f70`).

One pointee holding the record and three bit arrays, each addressed by a reloc
inside the record:

```text
+0x000  the record: +0x268 -> array 0, +0x270 bits, and the same pair at
        +0x2a0/+0x2a8 and +0x2d8/+0x2e0
+0x300  array 0 (0x40 bytes)
+0x340  array 1 (0x40 bytes)
+0x380  array 2 (0x40 bytes)
```

Every array starts as noise, so the bytes past `(bits + 7) / 8` must come back
untouched; a bit count of zero fills nothing at all.

| # | bits 0/1/2 | what it pins |
|---|---|---|
| 0 | 0/0/0 | no array is touched |
| 1 | 1/1/1 | one byte each |
| 2 | 8/9/17 | one, two and three bytes |
| 3 | 7/8/9 | the `+7 >> 3` rounding on both sides of a byte |
| 4 | 64/64/64 | eight bytes each (a whole `rep stosd` run) |
| 5 | 512/511/0x100 | the full array, one short, and 0x20 |
| 6 | 512/512/512 | every array filled to its last byte |
| 7 | 0xffffffff/1/2 | `0xffffffff + 7` wraps to 6, so the first array fills nothing |
"""

from __future__ import annotations

from typing import List, Tuple

from emu_oracle import ArgSpec

ARRAYS = (0x300, 0x340, 0x380)
RECORD_FIELDS = ((0x268, 0x270), (0x2A0, 0x2A8), (0x2D8, 0x2E0))
SIZE = 0x400
ARRAY_LEN = 0x40

CASES: List[Tuple[int, int, int]] = [
    (0, 0, 0),
    (1, 1, 1),
    (8, 9, 17),
    (7, 8, 9),
    (64, 64, 64),
    (512, 511, 0x100),
    (512, 512, 512),
    (0xFFFFFFFF, 1, 2),
]


def make_args(i: int):
    counts = CASES[i % len(CASES)]
    # 0x40 bytes is 512 bits, so no case may ask for more than that: the client
    # would run into the next array (or past the pointee), which is out of scope
    for count in counts:
        if count != 0xFFFFFFFF:
            assert count <= ARRAY_LEN * 8
    block = bytearray(SIZE)
    relocs: List[int] = []
    for index, (pointer_at, count_at) in enumerate(RECORD_FIELDS):
        block[pointer_at : pointer_at + 8] = ARRAYS[index].to_bytes(8, "little")
        relocs.append(pointer_at)
        block[count_at : count_at + 4] = counts[index].to_bytes(4, "little")
    for base in ARRAYS:
        for k in range(ARRAY_LEN):
            block[base + k] = (base + k * 11 + 1) & 0xFF
    return [ArgSpec(kind="ptr", mem=bytes(block), relocs=tuple(relocs))]
