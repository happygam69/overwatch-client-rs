"""Inputs for `fn/LayerMaskFold` (`0x141c69090`).

The leaf takes the tree in `rdx` (the client's `rcx` is threaded through the
recursion and never read) and returns the OR of `1 << node[+0x12f]` over the
node and its children, descending `node[+0xa8 + i*8]` for `i < node[+0x12e]`.
`node[+0x20]` is the memo: a non-zero value is returned at once and the node is
not descended into.

The tree is one pointee with relative child pointers (relocs); node `i` sits at
`i * 0x200` and carries at most four children, so no node's child array reaches
into the next one.

| # | shape | why |
|---|---|---|
| 0 | one node, no children | the leaf |
| 1 | one child | one step of the fold |
| 2 | three children, layers 1, 2, 3 | the OR accumulates |
| 3 | two levels deep | the walk is recursive |
| 4 | memo set on the root | returned at once, no child written |
| 5 | memo set on one child | that child is not descended into |
| 6 | layer 63 | the top bit |
| 7 | layer 64 | `shl rax, cl` masks the count to six bits |
| 8 | layer 0 | bit 0 |
| 9 | two children with the same layer | the OR is idempotent |
"""

from __future__ import annotations

import os
import struct
from typing import Dict, List, Sequence, Optional

from emu_oracle import ArgSpec

STRIDE = 0x200
MASK = 0x20
COUNT = 0x12E
BIT = 0x12F
CHILDREN = 0xA8

# (layer, [child indices], memo) per node index; node 0 is the root.
CASES: List[Sequence[tuple]] = [
    [(3, [], 0)],
    [(3, [1], 0), (5, [], 0)],
    [(3, [1, 2, 3], 0), (1, [], 0), (2, [], 0), (3, [], 0)],
    [(0, [1], 0), (1, [2], 0), (2, [], 0)],
    [(3, [1], 0x77), (5, [], 0)],
    [(3, [1, 2], 0), (5, [3], 0x11), (6, [], 0), (7, [], 0)],
    [(63, [], 0)],
    [(64, [], 0)],
    [(0, [], 0)],
    [(2, [1, 2], 0), (4, [], 0), (4, [], 0)],
]


def _tree(nodes: Sequence[tuple]) -> tuple:
    block = bytearray(STRIDE * len(nodes))
    relocs: List[int] = []
    for i, (layer, children, memo) in enumerate(nodes):
        at = i * STRIDE
        block[at + BIT] = layer
        block[at + COUNT] = len(children)
        if memo:
            struct.pack_into("<Q", block, at + MASK, memo)
        for slot, child in enumerate(children):
            off = at + CHILDREN + slot * 8
            struct.pack_into("<Q", block, off, child * STRIDE)
            relocs.append(off)
    return bytes(block), relocs


def make_args(i: int):
    tree, relocs = _tree(CASES[i % len(CASES)])
    # The client's `rcx` is threaded through the recursion and never read.
    return [
        ArgSpec(kind="u64", bits=0),
        ArgSpec(kind="ptr", mem=tree, relocs=tuple(relocs)),
    ]
