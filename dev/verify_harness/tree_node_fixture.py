"""Inputs for `fn/TreeReset` (`0x141c2ff20`) and `fn/TreeStamp`
(`0x141c2ff80`).

Both leaves take one node in `rcx` and walk its children: the count is a u32 at
`+0x208`, the child pointers are at `+0x8 + i*8`, and each node carries a live
value at `+0x270`, a saved value at `+0x26c` and flags at `+0x278`.

`tree_reset` writes each **child's** saved value over its own live value and
clears its bit 0; `tree_stamp` writes the **root of the call's** live value onto
every unflagged descendant. So the two leaves write the same field from
different sources, which is why the fixture gives every node a distinct value
and a distinct source.

The tree is one pointee with relative child pointers (relocs); node `i` sits at
`i * 0x300`, and no node has more than three children, so a child array
(`+0x8 .. +0x8 + 3*8`) never reaches the fields at `+0x26c` and above.

| # | shape | why |
|---|---|---|
| 0 | one node, no children | the count-zero early exit |
| 1 | one child with flags `0xA` | `tree_reset` clears bit 0 only, so the other bits survive |
| 2 | three children | the whole child array |
| 3 | two levels (0 -> 1 -> 2), each node's source different | the walk is recursive and self-restoring |
| 4 | three levels, each with one child | a deeper walk |
| 5 | two levels, the middle child's flags are `0xB` | `tree_stamp` skips that subtree; `tree_reset` clears only bit 0 |
| 6 | two children, the second's flags are `0x7` | a skip in the middle of the array |
| 7 | one child, every field distinct | the two leaves write different fields |
| 8 | every value distinct from every source | a leaf that restored from the wrong node shows it |
| 9 | three levels, the top child's flags are `0x3` | a skipped subtree is not descended into |

Node 0's `+0x278` is never read by either leaf (only children's are), so the
root's flags are free to carry noise.
"""

from __future__ import annotations

import struct
from typing import List, Sequence

from emu_oracle import ArgSpec

STRIDE = 0x300
CHILDREN = 0x8
COUNT = 0x208
SOURCE = 0x26C
VALUE = 0x270
FLAGS = 0x278

# (value, source, children, flag bit 0) per node; node 0 is the root.
CASES: List[Sequence[tuple]] = [
    [(5, 42, [], 0)],
    [(5, 42, [1], 0), (7, 43, [], 0xA)],
    [(5, 42, [1, 2, 3], 0), (7, 43, [], 0), (8, 44, [], 0), (9, 45, [], 0)],
    [(5, 42, [1], 0), (6, 43, [2], 0), (7, 44, [], 0)],
    [(1, 11, [1], 0), (2, 12, [2], 0), (3, 13, [3], 0), (4, 14, [], 0)],
    [(5, 42, [1], 0), (6, 43, [2], 0xB), (7, 44, [], 0)],
    [(5, 42, [1, 2], 0), (6, 43, [], 0), (7, 44, [], 0x7)],
    [(5, 42, [1], 0), (6, 43, [], 0)],
    [(0x0102_0304, 0x0506_0708, [1, 2], 0), (0x1111_1111, 0x2222_2222, [], 0),
     (0x3333_3333, 0x4444_4444, [], 0)],
    [(5, 42, [1], 0), (6, 43, [2], 0x3), (7, 44, [], 0)],
]


def _tree(nodes: Sequence[tuple]) -> tuple:
    block = bytearray(STRIDE * len(nodes))
    relocs: List[int] = []
    for i, (value, source, children, flag) in enumerate(nodes):
        at = i * STRIDE
        struct.pack_into("<I", block, at + COUNT, len(children))
        struct.pack_into("<I", block, at + VALUE, value)
        struct.pack_into("<I", block, at + SOURCE, source)
        if flag:
            struct.pack_into("<I", block, at + FLAGS, flag)
        for slot, child in enumerate(children):
            off = at + CHILDREN + slot * 8
            struct.pack_into("<Q", block, off, child * STRIDE)
            relocs.append(off)
    return bytes(block), relocs


def make_args(i: int):
    tree, relocs = _tree(CASES[i % len(CASES)])
    return [ArgSpec(kind="ptr", mem=tree, relocs=tuple(relocs))]
