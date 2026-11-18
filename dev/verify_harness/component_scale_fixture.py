"""Inputs for `fn/ComponentScale` (`0x1420b3520`).

One pointee with four regions, all addressed by relocs so both sides rebase the
same slots:

```text
+0x000  arg0:  +0x18 -> OBJECT, +0xe0 -> HOLDER
+0x100  OBJECT: the subscription byte at +0x138
+0x300  HOLDER: +0x298 -> the first chain node
+0x600  NODE 1: +0x298 -> NODE 2, +0x230 flags, +0xe0 scale vec4
+0x900  NODE 2: the same shape
+0xC00  NODE 3: the same shape
```

A case is `(object_enabled, holder_has_node, chain)`; `chain` is a list of
`(flags, scale)` from NODE 1 outwards, and a node's link is set only when the
next entry exists (a null link is left as a plain zero, with no reloc).

| # | object | holder | chain | what it pins |
|---|---|---|---|---|
| 0 | byte 0 | yes | one node | the `+0x138` bit is clear: the identity |
| 1 | byte 1 | no | - | the holder's link is null: the identity |
| 2 | byte 1 | yes | one node | the node's own scale, link null |
| 3 | byte 1 | yes | two nodes | the stop flag on the first node: its own scale, no recursion |
| 4 | byte 1 | yes | two nodes | one chain step, `mulps` with the accumulator first |
| 5 | byte 1 | yes | three nodes | two steps |
| 6 | byte 1 | yes | three nodes | negative and zero lanes |
| 7 | byte 1 | yes | two nodes | bit 30 is not in the stop mask: still recurses |
| 8 | byte 1 | yes | two nodes | bit 32 alone is in the mask: stops |
| 9 | byte 1 | yes | two nodes | the top bit of the object byte set alone |
| 10 | byte 2 | yes | two nodes | only bit 0 subscribes: a byte of 2 is still the identity |
"""

from __future__ import annotations

from typing import List, Tuple

from emu_oracle import ArgSpec

# Regions are laid out one stride apart: a node needs 0x2a0 bytes of its own, so
# the next one starts 0x300 further on and no field of one lands on another's.
ARG = 0x000
OBJECT = 0x100
HOLDER = 0x300
NODES = (0x600, 0x900, 0xC00)
SIZE = 0xF00

LINK = 0x298
SCALE_FLAGS = 0x230
SCALE_VEC4 = 0xE0
OBJECT_ENABLED = 0x138

Vec4 = Tuple[float, float, float, float]
CASES: List[Tuple[int, bool, List[Tuple[int, Vec4]]]] = [
    (0, True, [(0, (2.0, 2.0, 2.0, 2.0))]),
    (1, False, []),
    (1, True, [(0, (2.0, 3.0, 4.0, 5.0))]),
    (1, True, [(0x180000000, (2.0, 3.0, 4.0, 5.0)), (0, (10.0, 20.0, 30.0, 40.0))]),
    (1, True, [(0, (2.0, 3.0, 4.0, 5.0)), (0, (10.0, 20.0, 30.0, 40.0))]),
    (
        1,
        True,
        [
            (0, (2.0, 3.0, 4.0, 5.0)),
            (0, (10.0, 20.0, 30.0, 40.0)),
            (0, (0.5, 0.25, 2.0, -1.0)),
        ],
    ),
    (
        1,
        True,
        [
            (0, (-0.0, 0.0, -1.0, 1.0)),
            (0, (0.0, -0.0, 3.0, 7.0)),
            (0, (-2.0, 4.0, 0.5, 0.25)),
        ],
    ),
    (1, True, [(0, (1.5, 1.5, 1.5, 1.5)), (0x40000000, (2.0, 2.0, 2.0, 2.0))]),
    (1, True, [(0, (1.5, 1.5, 1.5, 1.5)), (0x100000000, (2.0, 2.0, 2.0, 2.0))]),
    (1, True, [(0, (3.0, 5.0, 7.0, 11.0)), (0x80000000, (0.5, 0.5, 0.5, 0.5))]),
    # only bit 0 subscribes: a byte of 2 is still the identity
    (2, True, [(0, (2.0, 3.0, 4.0, 5.0)), (0, (10.0, 20.0, 30.0, 40.0))]),
]


def _put_ptr(block: bytearray, slot: int, target: int, relocs: List[int]) -> None:
    block[slot : slot + 8] = target.to_bytes(8, "little")
    relocs.append(slot)


def make_args(i: int):
    object_enabled, holder_has_node, chain = CASES[i % len(CASES)]
    block = bytearray(SIZE)
    relocs: List[int] = []
    _put_ptr(block, ARG + 0x18, OBJECT, relocs)
    _put_ptr(block, ARG + 0xE0, HOLDER, relocs)
    block[OBJECT + OBJECT_ENABLED] = object_enabled
    if holder_has_node and chain:
        _put_ptr(block, HOLDER + LINK, NODES[0], relocs)
    for index, (flags, scale) in enumerate(chain):
        node = NODES[index]
        block[node + SCALE_FLAGS : node + SCALE_FLAGS + 8] = flags.to_bytes(8, "little")
        for lane, value in enumerate(scale):
            at = node + SCALE_VEC4 + lane * 4
            block[at : at + 4] = _f32(value)
        if index + 1 < len(chain):
            _put_ptr(block, node + LINK, NODES[index + 1], relocs)
    return [ArgSpec(kind="ptr", mem=bytes(block), relocs=tuple(relocs))]


def _f32(value: float) -> bytes:
    import struct

    return struct.pack("<f", value)
