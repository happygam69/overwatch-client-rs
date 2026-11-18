"""Inputs for `fn/NodeTypeMarkVisited` (`0x141c57ba0`).

One pointee holds the node table: the `0x18`-byte records first, then the
byte blocks the records' data pointers name. The records' data pointers are
**absolute** (`ARENA_BASE + offset`), so the probe turns them back into
offsets with the base it is given - the translation the client's dereference
does one step later.

The visited array is a second pointee: one `u32` per 32 node types. Every word
is prefilled with `0x00ff0000`, so the bits the walk marks (and the bits it
does not) are both compared.

Shapes, so every decision in the body is reached:

| # | shape | what it pins |
|---|---|---|
| 0 | one node, no children | the mark and the empty loop |
| 1 | a node with two children | the loop, in order |
| 2 | a child that is already marked | the `already marked` early exit |
| 3 | a two-node cycle | the bit that stops the recursion |
| 4 | a chain of four | the recursion, nested |
| 5 | a node whose child is itself | the mark, then the early exit |
| 6 | a wide node, seven children | the loop's exit and the last child |
| 7 | a node at index 100 | the word the bit lands in |
"""

from __future__ import annotations

from typing import Dict, List, Tuple

from emu_oracle import ARENA_BASE, ArgSpec

NODE_STRIDE = 0x18
# The visited array: eight words, so 256 node types - the most the byte-sized
# child index can name.
BITS_LEN = 0x20
# The node table: the records first, then the child-index blocks.
TABLE_AT = 0x000
BLOCK_AT = 0x1000
BLOCK_STRIDE = 0x10
BLOB_LEN = 0x1800
# The pattern every visited word starts with. The low 16 bits are clear, so
# the nodes the cases use are unmarked.
BITS_PATTERN = 0x00FF0000

# (the node the walk starts at, {node: its child indices}).
CASES: List[Tuple[int, Dict[int, bytes]]] = [
    (0, {0: b""}),
    (0, {0: bytes([1, 2]), 1: b"", 2: b""}),
    (0, {0: bytes([1]), 1: b""}),
    (0, {0: bytes([1]), 1: bytes([0])}),
    (0, {0: bytes([1]), 1: bytes([2]), 2: bytes([3]), 3: bytes([4]), 4: b""}),
    (0, {0: bytes([0])}),
    (0, {0: bytes([1, 2, 3, 4, 5, 6, 7]), **{slot: b"" for slot in range(1, 8)}}),
    (100, {100: bytes([99]), 99: b""}),
]


def _blob(nodes: Dict[int, bytes]) -> bytes:
    """The node table: the records, then the child-index blocks."""
    blob = bytearray(BLOB_LEN)
    for index, children in nodes.items():
        record = bytearray(NODE_STRIDE)
        record[0x00:0x08] = (ARENA_BASE + BLOCK_AT + index * BLOCK_STRIDE).to_bytes(8, "little")
        record[0x08:0x0C] = len(children).to_bytes(4, "little")
        at = TABLE_AT + index * NODE_STRIDE
        blob[at : at + NODE_STRIDE] = record
        block = BLOCK_AT + index * BLOCK_STRIDE
        blob[block : block + len(children)] = children
    return bytes(blob)


def _case(i: int) -> Tuple[int, bytes, bytes]:
    """The start index, the visited array and the node table for one shape."""
    start, nodes = CASES[i]
    bits = bytearray(BITS_LEN)
    for word in range(BITS_LEN // 4):
        bits[word * 4 : word * 4 + 4] = BITS_PATTERN.to_bytes(4, "little")
    if i == 2:
        # Node 1 is marked before the walk starts, so the walk's own child
        # hits the `already marked` exit.
        bits[0:4] = (BITS_PATTERN | (1 << 1)).to_bytes(4, "little")
    return start, bytes(bits), _blob(nodes)


def make_args(i: int) -> List[ArgSpec]:
    start, bits, blob = _case(i % len(CASES))
    return [
        # The visited array sits away from the table: the table must start at
        # the arena's base, because the records' data pointers are absolute
        # addresses measured from it.
        ArgSpec(kind="ptr", mem=bits, arena_offset=0x2000),
        ArgSpec(kind="ptr", mem=blob, arena_offset=0),
        ArgSpec(kind="u64", bits=start),
        ArgSpec(kind="u64", bits=ARENA_BASE),
    ]
