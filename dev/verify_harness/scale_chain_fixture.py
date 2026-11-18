"""Inputs for `fn/ScaleAccumulate` (`0x140eb05b0`) and `fn/ScaleProduct`
(`0x1405c2ea0`).

Both leaves take a node chain in `rcx` and a 16-byte destination in `rdx`, and
both walk `+0x298` links to the parent. The chain is **one pointee**: the links
are relative offsets (declared as relocs), so the oracle rebases them into its
arena and the probe reads them as offsets into the same buffer. Node `i` sits at
`i * 0x400`, so no node's fields can reach into the next one.

Each case is a chain of `+0xe0` vec4 scales, optionally with the stop bit set on
one node. The declared specials come first so the mutation corpus covers them:
a single node, a product of three, the stop bit on the middle and on the root,
a zero lane, `-0.0` in one lane (the multiply's sign rule), an infinity and a
NaN lane (the multiply propagates both, bit for bit), and a chain long enough
that the recursive walk is the only way to the answer.

The destination starts as noise, not zeros: every path of either leaf overwrites
all 16 bytes, and a leaf that instead *read* the destination would show it.
"""

from __future__ import annotations

import struct
from typing import List, Sequence, Optional

from emu_oracle import ArgSpec

STRIDE = 0x400
LINK = 0x298
FLAGS = 0x230
STOP = 0x1_8000_0000
VEC4 = 0xE0

_DEST = bytes(range(16))


def _chain(scales: Sequence[Sequence[float]], stop_at: Optional[int]) -> tuple:
    """The chain pointee and its reloc offsets, root at offset 0."""
    block = bytearray(STRIDE * len(scales))
    relocs: List[int] = []
    for i, scale in enumerate(scales):
        at = i * STRIDE
        lanes = list(scale) + [1.0] * (4 - len(scale))
        for lane, value in enumerate(lanes[:4]):
            struct.pack_into("<f", block, at + VEC4 + lane * 4, float(value))
        if i + 1 < len(scales):
            struct.pack_into("<Q", block, at + LINK, (i + 1) * STRIDE)
            relocs.append(at + LINK)
        if stop_at == i:
            struct.pack_into("<Q", block, at + FLAGS, STOP)
    return bytes(block), relocs


CASES = [
    ([[2.0, 3.0, 4.0, 1.0]], None),
    ([[2.0, 2.0, 2.0, 2.0], [3.0, 0.5, 1.0, 4.0], [0.5, 1.0, 2.0, 1.0]], None),
    ([[2.0, 2.0, 2.0, 2.0], [10.0, 10.0, 10.0, 10.0], [4.0, 4.0, 4.0, 4.0]], 1),
    ([[7.0, 7.0, 7.0, 7.0], [3.0, 3.0, 3.0, 3.0]], 0),
    ([[0.0, 1.0, 0.0, 1.0], [5.0, 5.0, 5.0, 5.0]], None),
    ([[-0.0, 1.0, -1.0, 1.0], [-2.0, 0.0, 2.0, 0.0]], None),
    ([[float("inf"), 1.0, 1.0, 1.0], [0.5, 1.0, 1.0, 1.0]], None),
    ([[float("nan"), 1.0, 1.0, 1.0], [2.0, 1.0, 1.0, 1.0]], None),
    ([[2.0, 1.0, 1.0, 1.0], [1.0, 2.0, 1.0, 1.0], [1.0, 1.0, 2.0, 1.0],
      [1.0, 1.0, 1.0, 2.0], [0.5, 0.5, 0.5, 0.5], [1.0, 1.0, 1.0, 1.0],
      [3.0, 3.0, 3.0, 3.0], [1.0, 1.0, 1.0, 1.0]], None),
]


def make_args(i: int):
    scales, stop_at = CASES[i % len(CASES)]
    chain, relocs = _chain(scales, stop_at)
    return [
        ArgSpec(kind="ptr", mem=chain, relocs=tuple(relocs)),
        ArgSpec(kind="ptr", mem=_DEST),
    ]
