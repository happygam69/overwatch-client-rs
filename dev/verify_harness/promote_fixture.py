"""Inputs for `fn/Promote` (`0x142d19690`), the promote loop.

Same pointee as `linkage_fixture`: a 0x28-byte header whose `+0x20` is a reloc to
the array at `0x100`, then eight 24-byte records. Here a record is
`(f4, f8, fc, flag)`: `f4` is the parent, `f8`/`fc` the children, and the byte at
`+0x10` is the flag the loop reads and writes.

Every case writes all eight records, because the loop climbs a chain and the two
leaves it calls touch their neighbours. A link is `-1` or a real index: the
leaves dereference `next` without a test, so a `-1` there would read outside the
pointee and cannot be recorded.

| case | what it holds |
|---|---|
| 0 | `rec[i].f4 == -1`: the immediate exit, which still clears `i`'s flag |
| 1 | the parent's flag is clear: a plain return with no write |
| 2 | promote, then the next parent is settled: two iterations |
| 3 | promote, then `rec[gp].f4 == -1`: the flag is set and then cleared |
| 4 | sibling path, `p` is the `f8` child, `e != i`: rotate `p` then `gp` |
| 5 | the same with `e == i`: no first rotation, so the clear lands on `p` |
| 6 | sibling path, `p` is the `fc` child, `e != i`: rotate `p` then `gp` |
| 7 | the same with `e == i` |
| 8 | the sibling is null (`c == -1`) and `e == i` |
| 9 | the sibling exists with a flag that is neither 0 nor 1 |
"""

from __future__ import annotations

from typing import List, Tuple

from emu_oracle import ArgSpec
from linkage_fixture import ARRAY, COUNT, F4, F8, FC, STRIDE

HEADER = 0x28
FLAG = 0x10
BLOCK = ARRAY + STRIDE * COUNT

Record = Tuple[int, int, int, int]  # (f4, f8, fc, flag)

N = -1
# a filler record: no parent, both children present, clear flag
_F = (N, 1, 2, 0)

CASES: List[Tuple[int, List[Record]]] = [
    # 0: nothing to climb - the flag is cleared anyway
    (0, [(N, 1, 2, 1), _F, _F, _F, _F, _F, _F, _F]),
    # 1: the parent is settled
    (0, [(1, 2, 3, 0), (3, 4, 5, 0), _F, _F, _F, _F, _F, _F]),
    # 2: promote once, then stop on a settled parent
    (0, [(1, 2, 3, 0), (3, 4, 5, 1), _F, (5, 1, 4, 0), (6, 0, 7, 1), (N, 6, 7, 0), _F, _F]),
    # 3: promote once, then the grandparent is the root
    (0, [(1, 2, 3, 0), (3, 4, 5, 1), _F, (N, 1, 4, 0), (6, 0, 7, 1), _F, _F, _F]),
    # 4: p is the f8 child, e != i - both rotations run
    (0, [(1, 2, 3, 0), (2, 3, 5, 1), (4, 1, 6, 0), _F, (N, 0, 7, 0), _F, _F, _F]),
    # 5: p is the f8 child, e == i - the first rotation is skipped
    (0, [(1, 2, 3, 0), (2, 0, 5, 1), (4, 1, 6, 0), _F, (N, 0, 7, 0), _F, _F, _F]),
    # 6: p is the fc child, e != i
    (0, [(1, 2, 3, 0), (2, 3, 5, 1), (4, 6, 1, 0), _F, (N, 0, 7, 0), _F, _F, _F]),
    # 7: p is the fc child, e == i
    (0, [(1, 2, 3, 0), (2, 0, 5, 1), (4, 6, 1, 0), _F, (N, 0, 7, 0), _F, _F, _F]),
    # 8: the sibling is null
    (0, [(1, 2, 3, 0), (2, 0, 5, 1), (4, 1, N, 0), _F, (N, 0, 7, 0), _F, _F, _F]),
    # 9: the sibling's flag is neither 0 nor 1
    (0, [(1, 2, 3, 0), (2, 3, 5, 1), (4, 1, 6, 0), _F, (N, 0, 7, 2), _F, _F, _F]),
]


def _block(records: List[Record]) -> Tuple[bytes, Tuple[int, ...]]:
    block = bytearray(BLOCK)
    for k, rec in enumerate(records):
        at = ARRAY + STRIDE * k
        for field, value in zip((F4, F8, FC), rec[:3]):
            block[at + field : at + field + 4] = (value & 0xFFFFFFFF).to_bytes(4, "little")
        block[at + FLAG] = rec[3]
        block[at] = 0xA5
        block[at + 1 : at + 4] = bytes((0xA5, 0xA5, 0xA5))
        block[at + 0x14] = 0x5A
    block[0x20:0x28] = ARRAY.to_bytes(8, "little")
    return bytes(block), (0x20,)


def make_args(i: int):
    index, records = CASES[i % len(CASES)]
    block, relocs = _block(records)
    return [
        ArgSpec(kind="ptr", mem=block, relocs=relocs),
        ArgSpec(kind="u64", bits=index),
    ]
