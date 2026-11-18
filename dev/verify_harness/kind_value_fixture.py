"""Inputs for `fn/NodeAsF32` (`0x14193e940`) and `fn/NodeAsI32` (`0x14193ef80`).

Both leaves read a kind at `node[+0x0c]` and answer a value. The kinds are
`1` (a byte flag), `2` (an i32), `3` (an f32), `12` (a middle record that points
at another value node) and `255` (always zero); anything else answers the
caller's default without reading `node[0]` at all.

The node is one pointee with relative pointers (relocs), laid out so every hop
of the kind-12 walk is inside it:

| offset | what |
|---|---|
| `0x000` | the value node: kind at `+0x0c`, payload or reloc at `+0` |
| `0x100` | the middle record: reloc at `+0`, element count at `+8` |
| `0x200` | the record the middle one points at; its node begins at `+0x10` |
| `0x300` | a second middle record, for the two-level chain |
| `0x400` | that one's record; its node begins at `+0x10` |

The two leaves share these cases through two thin fixtures - `node_as_f32_fixture`
and `node_as_i32_fixture` - because their second argument is declared in a
different register class (`f32` in `xmm1` against `u64` in `rdx`). The corpus
itself is the same for both, and the cases that distinguish them (the float
rounding ones) simply answer differently, which is the point.

| # | node | why |
|---|---|---|
| 0 | kind 1, byte 0 | the flag is clear |
| 1 | kind 1, byte 7 | the flag is set |
| 2 | kind 2, -7 | the integer path |
| 3 | kind 2, `0x7fffffff` | the largest integer |
| 4 | kind 3, 2.5 | `f32`; the int leaf rounds away from zero |
| 5 | kind 3, -2.5 | the negative half |
| 6 | kind 3, 2.4 | below the half |
| 7 | kind 3, -0.4 | a negative that rounds to zero |
| 8 | kind 3, NaN | `cvttss2si` answers `0x80000000` |
| 9 | kind 3, +inf | the same out-of-range answer |
| 10 | kind 3, -1e30 | out of range, negative |
| 11 | kind 255 | zero |
| 12 | kind 7 | unknown: the default, and `node[0]` is not read |
| 13 | kind 12, count 1 | one hop |
| 14 | kind 12, count 0 | the default |
| 15 | kind 12, count -3 | the default |
| 16 | kind 12 twice | a two-level chain |

The payload at `node[0]` for the kinds that are not kind 12 is written as a raw
float/word, so the same case is meaningful for both leaves.
"""

from __future__ import annotations

import struct
from typing import List, Tuple

NODE = 0x000
MID1 = 0x100
VAL1 = 0x200
MID2 = 0x300
VAL2 = 0x400
KIND = 0x0C
VALUE_OFFSET = 0x10
LEN = 0x500

# (kind, payload word, middle count, second kind) - a second kind of 0 means no
# second hop.
CASES: List[Tuple[int, int, int, int]] = [
    (1, 0, 0, 0),
    (1, 7, 0, 0),
    (2, (-7) & 0xFFFFFFFF, 0, 0),
    (2, 0x7FFFFFFF, 0, 0),
    (3, struct.unpack("<I", struct.pack("<f", 2.5))[0], 0, 0),
    (3, struct.unpack("<I", struct.pack("<f", -2.5))[0], 0, 0),
    (3, struct.unpack("<I", struct.pack("<f", 2.4))[0], 0, 0),
    (3, struct.unpack("<I", struct.pack("<f", -0.4))[0], 0, 0),
    (3, 0x7FC00000, 0, 0),
    (3, 0x7F800000, 0, 0),
    (3, struct.unpack("<I", struct.pack("<f", -1e30))[0], 0, 0),
    (255, 0x12345678, 0, 0),
    (7, 0x12345678, 0, 0),
    (12, 0, 1, 2),
    (12, 0, 0, 2),
    (12, 0, -3, 2),
    (12, 0, 1, 12),
]


def build(i: int):
    """The node pointee and its relocs for case `i`."""
    kind, payload, count, second = CASES[i % len(CASES)]
    block = bytearray(LEN)
    relocs: List[int] = []

    def node(at: int, kind: int, payload: int) -> None:
        struct.pack_into("<I", block, at + KIND, kind)
        struct.pack_into("<I", block, at, payload)

    node(NODE, kind, payload)
    if kind == 12:
        struct.pack_into("<Q", block, NODE, MID1)
        relocs.append(NODE)
        struct.pack_into("<Q", block, MID1, VAL1)
        relocs.append(MID1)
        struct.pack_into("<i", block, MID1 + 8, count)
        inner = VAL1 + VALUE_OFFSET
        node(inner, second if second else 1, 9 if second != 12 else 0)
        if second == 12:
            struct.pack_into("<Q", block, inner, MID2)
            relocs.append(inner)
            struct.pack_into("<Q", block, MID2, VAL2)
            relocs.append(MID2)
            struct.pack_into("<i", block, MID2 + 8, 1)
            deepest = VAL2 + VALUE_OFFSET
            node(deepest, 2, 42)

    return bytes(block), relocs
