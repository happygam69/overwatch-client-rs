"""Inputs for `fn/NodeGate` (`0x14203e290`).

The leaf takes a gate node in `rcx` and a 32-bit argument in `edx`, then:
`+0x2e4` against the argument (unsigned, a limit), `+0x2f0` for zero (the
divisor's `-1`), descends `+0x298` while every node on the chain accepts, and
finally either reads the `+0x248` decided/accepted bits or divides
`(u32(+0x2f1) + arg) % (+0x2f0 + 1)`.

The chain is one pointee with relative `+0x298` links (relocs); node `i` sits at
`i * 0x400`, so no node's fields reach into the next one.

The cases pin every decision, in the order the body makes them:

| # | shape | why |
|---|---|---|
| 0 | limit 99, arg 100 | below the argument: descends |
| 1 | limit 100, arg 100 | the compare is `>=`: declines |
| 2 | limit 101, arg 100 | above the argument: declines |
| 3 | divisor 0 | declines before the link is read |
| 4 | decided + accepted | accepts without the division |
| 5 | decided alone | the `bt` falls through to the division |
| 6 | accepted alone, remainder 0 | accepted alone is not accepted: the division decides |
| 7 | `(2 + 3) % 5 == 0` | the remainder is the answer |
| 8 | `(10 + 3) % 5 != 0` | the other answer |
| 9 | `(0xff + 1) % 256 == 0` | the numerator wraps at 32 bits |
| 10 | limit `0x80000000`, arg 1 | unsigned `>=` declines; a signed compare would descend |
| 11 | child accepts, parent decided+accepted | a two-node accept |
| 12 | child declines | the child's `false` stops the parent |
| 13 | parent's limit declines | the child is never visited |
| 14 | three nodes, all accepting | the walk continues past two |
| 15 | decided alone, remainder 0 | decided is not accepted: the division still decides |
"""

from __future__ import annotations

import struct
from typing import List, Sequence

from emu_oracle import ArgSpec

STRIDE = 0x400
LINK = 0x298
LIMIT = 0x2E4
DIVISOR = 0x2F0
OFFSET = 0x2F1
FLAGS = 0x248
DECIDED = 0x4
ACCEPTED = 0x800

ACCEPT = 0x4 | 0x800

# (limit, divisor, offset, flags) per node, root first.
CASES = [
    ([(99, 3, 1, 0)], 100),
    ([(100, 3, 1, 0)], 100),
    ([(101, 3, 1, 0)], 100),
    ([(0, 0, 9, 0)], 1),
    ([(0, 3, 1, ACCEPT)], 1),
    ([(0, 3, 1, DECIDED)], 1),
    ([(0, 3, 3, ACCEPTED)], 1),
    ([(0, 4, 2, 0)], 3),
    ([(0, 4, 10, 0)], 3),
    ([(0, 255, 0xFF, 0)], 1),
    ([(0x8000_0000, 3, 1, 0)], 1),
    ([(0, 3, 1, ACCEPT), (0, 3, 4, 0)], 1),
    ([(0, 3, 1, ACCEPT), (100, 3, 4, 0)], 1),
    ([(5, 3, 1, ACCEPT), (0, 3, 4, 0)], 5),
    ([(0, 3, 1, ACCEPT), (0, 3, 1, ACCEPT), (0, 3, 1, ACCEPTED)], 1),
    ([(0, 3, 3, DECIDED)], 1),
]


def _chain(nodes: Sequence[Sequence[int]]) -> tuple:
    block = bytearray(STRIDE * len(nodes))
    relocs: List[int] = []
    for i, (limit, divisor, offset, flags) in enumerate(nodes):
        at = i * STRIDE
        struct.pack_into("<I", block, at + LIMIT, limit)
        block[at + DIVISOR] = divisor
        block[at + OFFSET] = offset
        struct.pack_into("<H", block, at + FLAGS, flags)
        if i + 1 < len(nodes):
            struct.pack_into("<Q", block, at + LINK, (i + 1) * STRIDE)
            relocs.append(at + LINK)
    return bytes(block), relocs


def make_args(i: int):
    nodes, arg = CASES[i % len(CASES)]
    chain, relocs = _chain(nodes)
    return [
        ArgSpec(kind="ptr", mem=chain, relocs=tuple(relocs)),
        ArgSpec(kind="u64", bits=arg),
    ]
