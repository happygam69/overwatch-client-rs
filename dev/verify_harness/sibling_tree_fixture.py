"""Inputs for `fn/SetDepth` (`0x142005ec0`) and `fn/IsDescendant` (`0x141ffa420`).

Both leaves walk the same record: `+0x2a8` is the first child, `+0x2a0` is the
next sibling, and `+0x2e8` is a `u16` depth that `set_depth` stamps. The tree is
one pointee with relative links (relocs); node `i` sits at `i * 0x300`.

`set_depth` takes `(node, depth)`; `is_descendant` takes `(node, target, base)`,
where `base` is the tree's own guest address (the client's `r8`, which it never
reads) so the probe can turn an absolute target into an offset.

The trees, chosen so every shape decision is reached:

| # | shape | why |
|---|---|---|
| 0 | one node | no children at all |
| 1 | 0 -> 1 | one child |
| 2 | 0 -> {1, 2, 3} | the whole sibling chain |
| 3 | 0 -> {1, 2}, 1 -> 3 | a child before and after a subtree |
| 4 | 0 -> 1 -> 2 -> 3 | a three-level chain |
| 5 | 0 -> {1, 2}, 2 -> 3 | the match is only reachable past a subtree |
| 6 | 0 -> {1, 2, 3}, 1 -> 4, 3 -> 5 | siblings and grandchildren mixed |

The target for `is_descendant` is a node of the same tree: case `i` targets node
`(i // len(CASES)) % node_count`, so the corpus sweeps every target of every
tree - the root, each child, each grandchild and a few nodes that are not below
the root at all.
"""

from __future__ import annotations

import struct
from typing import List, Sequence

from emu_oracle import ARENA_BASE, ArgSpec

STRIDE = 0x300
SIBLING = 0x2A0
FIRST_CHILD = 0x2A8
DEPTH = 0x2E8

# Every node is its own entry, so a child index always names a real node.
TREES: List[Sequence[Sequence[int]]] = [
    [[]],
    [[1], []],
    [[1, 2, 3], [], [], []],
    [[1, 2], [3], [], []],
    [[1], [2], [3], []],
    [[1, 2], [], [3], []],
    [[1, 2, 3], [4], [], [5], [], []],
]

DEPTHS = [0, 1, 7, 0xFFFF, 0x1_0007, 0x8000_0000, u32_max := 0xFFFFFFFF, 0x100]


def _tree(children: Sequence[Sequence[int]]) -> tuple:
    block = bytearray(STRIDE * len(children))
    relocs: List[int] = []
    for i, kids in enumerate(children):
        at = i * STRIDE
        if kids:
            struct.pack_into("<Q", block, at + FIRST_CHILD, kids[0] * STRIDE)
            relocs.append(at + FIRST_CHILD)
        for a, b in zip(kids, kids[1:]):
            off = a * STRIDE + SIBLING
            struct.pack_into("<Q", block, off, b * STRIDE)
            relocs.append(off)
    return bytes(block), relocs


def _case(i: int):
    children = TREES[i % len(TREES)]
    block, relocs = _tree(children)
    return children, block, relocs


def make_depth_args(i: int):
    _, block, relocs = _case(i)
    return [
        ArgSpec(kind="ptr", mem=block, relocs=tuple(relocs)),
        ArgSpec(kind="u64", bits=DEPTHS[(i // len(TREES)) % len(DEPTHS)]),
    ]


def make_target_args(i: int):
    children, block, relocs = _case(i)
    count = len(children)
    target = (i // len(TREES)) % max(count, 1)
    return [
        ArgSpec(kind="ptr", mem=block, relocs=tuple(relocs), arena_offset=0),
        ArgSpec(kind="u64", bits=ARENA_BASE + target * STRIDE),
        ArgSpec(kind="u64", bits=ARENA_BASE),
    ]
