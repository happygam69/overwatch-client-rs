"""Inputs for `fn/KindVec4` (`0x141ceade0`).

Two pointees: the component block (the same layout
`component_scale_fixture` uses, so the scaled kind has a real chain to resolve)
and the 16-byte out the client writes on the two handled kinds only.

| # | kind | what it pins |
|---|---|---|
| 0 | 9 | the broadcast path: lane 0 of the component scale four times |
| 1 | 0x4a | the copy path: the block's own quad at `+0x140` |
| 2 | 0 | the fall-through: no write, answer false |
| 3 | 1 | one below the copy kind |
| 4 | 0x49 | one below the copy kind |
| 5 | 0x4b | one above the copy kind |
| 6 | 0xffffffff | a kind with every bit set |
| 7 | 9 | the broadcast of a chain product, not of the node's own scale |
| 8 | 0x4a | a quad with negatives and `-0.0` |
"""

from __future__ import annotations

import struct
from typing import List, Tuple

from emu_oracle import ArgSpec

ARG = 0x000
OBJECT = 0x200
HOLDER = 0x400
NODE1 = 0x700
SIZE = 0xD00

QUAD = 0x140
LINK = 0x298
SCALE_FLAGS = 0x230
SCALE_VEC4 = 0xE0
OBJECT_ENABLED = 0x138

Vec4 = Tuple[float, float, float, float]

CASES: List[Tuple[int, Vec4, Vec4, List[Vec4]]] = [
    (9, (7.0, 7.0, 7.0, 7.0), (2.0, 3.0, 4.0, 5.0), [(0, (2.0, 3.0, 4.0, 5.0))]),
    (0x4A, (-1.0, 2.0, -3.0, 4.0), (9.0, 9.0, 9.0, 9.0), [(0, (1.0, 1.0, 1.0, 1.0))]),
    (0, (-1.0, 2.0, -3.0, 4.0), (9.0, 9.0, 9.0, 9.0), [(0, (1.0, 1.0, 1.0, 1.0))]),
    (1, (-1.0, 2.0, -3.0, 4.0), (9.0, 9.0, 9.0, 9.0), [(0, (1.0, 1.0, 1.0, 1.0))]),
    (0x49, (-1.0, 2.0, -3.0, 4.0), (9.0, 9.0, 9.0, 9.0), [(0, (1.0, 1.0, 1.0, 1.0))]),
    (0x4B, (-1.0, 2.0, -3.0, 4.0), (9.0, 9.0, 9.0, 9.0), [(0, (1.0, 1.0, 1.0, 1.0))]),
    (0xFFFFFFFF, (-1.0, 2.0, -3.0, 4.0), (9.0, 9.0, 9.0, 9.0), [(0, (1.0, 1.0, 1.0, 1.0))]),
    # a chain: the broadcast must be the product's lane 0, not the node's own
    (9, (7.0, 7.0, 7.0, 7.0), (0.0, 0.0, 0.0, 0.0), [(0, (2.0, 3.0, 4.0, 5.0)), (0, (0.5, 8.0, 8.0, 8.0))]),
    (0x4A, (-0.0, 0.0, -3.5, 1.25), (1.0, 2.0, 3.0, 4.0), [(0, (1.0, 1.0, 1.0, 1.0))]),
]


def make_args(i: int):
    kind, quad, _, chain = CASES[i % len(CASES)]
    # the regions must not overlap: each needs its own 0x2a0 bytes
    assert NODE1 + 0x2A0 <= SIZE
    assert OBJECT + OBJECT_ENABLED + 1 <= HOLDER
    assert HOLDER + LINK + 8 <= NODE1
    block = bytearray(SIZE)
    relocs: List[int] = []

    def put_ptr(slot: int, target: int) -> None:
        block[slot : slot + 8] = target.to_bytes(8, "little")
        relocs.append(slot)

    put_ptr(ARG + 0x18, OBJECT)
    put_ptr(ARG + 0xE0, HOLDER)
    block[OBJECT + OBJECT_ENABLED] = 1
    put_ptr(HOLDER + LINK, NODE1)
    for index, (flags, scale) in enumerate(chain):
        node = NODE1 + index * 0x300
        block[node + SCALE_FLAGS : node + SCALE_FLAGS + 8] = flags.to_bytes(8, "little")
        for lane, value in enumerate(scale):
            at = node + SCALE_VEC4 + lane * 4
            block[at : at + 4] = struct.pack("<f", value)
        if index + 1 < len(chain):
            put_ptr(node + LINK, node + 0x300)
    for lane, value in enumerate(quad):
        at = QUAD + lane * 4
        block[at : at + 4] = struct.pack("<f", value)

    out = bytearray(16)
    for lane, value in enumerate((11.0, 12.0, 13.0, 14.0)):
        out[lane * 4 : lane * 4 + 4] = struct.pack("<f", value)
    return [
        ArgSpec(kind="ptr", mem=bytes(block), relocs=tuple(relocs)),
        ArgSpec(kind="ptr", mem=bytes(out)),
        ArgSpec(kind="u64", bits=kind),
    ]
