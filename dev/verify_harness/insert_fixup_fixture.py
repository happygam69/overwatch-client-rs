"""Inputs for `fn/InsertFixup` (`0x142d167e0`).

Same pointee as `linkage_fixture`: a header whose `+0x20` is a reloc to the array
at `0x100`, then eight 24-byte records `(f4, f8, fc, flag)`.

The function takes three indices (`x`, `p`, `z`) and walks them, so a case is a
small tree. Every child link is a real index in every case: the leaves dereference
a `next` without testing it, so a `-1` there would read outside the pointee and
cannot be recorded. Only the *parent* links and the two uncle indices go null,
because the body tests those.

The cases are written as overrides on a default wheel - record `k` points at
`k + 1` and `k + 2` - so each case states only the fields the branch it targets
reads.
"""

from __future__ import annotations

from typing import Dict, List, Tuple

from emu_oracle import ArgSpec
from linkage_fixture import ARRAY, COUNT, F4, F8, FC, STRIDE

HEADER = 0x28
FLAG = 0x10
BLOCK = ARRAY + STRIDE * COUNT
N = -1

Record = Tuple[int, int, int, int]  # (f4, f8, fc, flag)


def _records(override: Dict[int, Record]) -> List[Record]:
    recs = [((N if k == 0 else k - 1), (k + 1) % COUNT, (k + 2) % COUNT, 0) for k in range(COUNT)]
    for k, rec in override.items():
        recs[k] = rec
    return recs


def _records(override: Dict[int, Record]) -> List[Record]:
    recs = [((N if k == 0 else k - 1), (k + 1) % COUNT, (k + 2) % COUNT, 0) for k in range(COUNT)]
    for k, rec in override.items():
        recs[k] = rec
    return recs


# The three branch decisions the body makes are the parents' and uncles' colours,
# so the corpus enumerates them rather than guessing: every combination of
# (p, z, a8, ac) colour, each with the two sides of the `rec[z].f8 == x` test, and
# each with and without a climb target. That is 16 * 2 * 2 = 64 cases.
#
# Fixed roles: x = 6, p = 1, z = 2, a8 = 3, ac = 4, the climb parent = 5.
def _case(flags: Tuple[int, int, int, int], f8_is_x: bool, climb: bool):
    pf, zf, a8f, acf = flags
    x = 6
    z8 = x if f8_is_x else 7
    zc = 7 if f8_is_x else x
    override = {
        1: (5, 3, 4, pf),
        2: (5 if climb else N, z8, zc, zf),
        3: (0, 6, 7, a8f),
        4: (0, 6, 7, acf),
        # the climb parent: its f8 picks which child becomes the next p
        5: (N, x if f8_is_x else (x + 1) % COUNT, 0, 0),
    }
    return (x, 1, 2, _records(override))


CASES = [
    _case(flags, f8_is_x, climb)
    for flags in __import__("itertools").product((0, 1), repeat=4)
    for f8_is_x in (True, False)
    for climb in (True, False)
]


# Hand-built cases for the edges the enumeration cannot reach: a non-zero parent
# colour *after* the pre-block (which only happens when the relink replaces `p`),
# a flag byte that is neither 0 nor 1, and the two null-uncle paths.
CASES += [
    # the pre-block runs, relink_fc replaces p with record 3, which is red, and z
    # stays red after being painted - so the rotation group is entered with a
    # coloured parent
    (6, 1, 2, _records({1: (5, 3, 4, 1), 2: (5, 6, 5, 0), 3: (N, 6, 7, 1), 5: (N, 3, 7, 0)})),
    # the parent is black and z's flag is 2, so neither colour arm matches
    (6, 1, 2, _records({1: (N, 3, 4, 0), 2: (N, 6, 7, 2), 3: (N, 6, 7, 0), 4: (N, 6, 7, 0)})),
    # the f8 uncle is null, the fc uncle is red: the fall-through with r11 = -1
    (6, 1, 2, _records({1: (N, N, 4, 0), 2: (N, 7, 5, 0), 4: (N, 6, 7, 1)})),
    # the fc uncle is null, the f8 uncle is red: the fall-through with r9 = -1,
    # and the final test takes the else side, so the r11 = -1 guard is skipped too
    (6, 1, 2, _records({1: (N, 3, N, 0), 2: (N, 7, 5, 0), 3: (N, 6, 7, 1)})),
    # both uncles null, so both guards are skipped and the climb still runs
    (6, 1, 2, _records({1: (N, N, N, 0), 2: (N, 7, 6, 0)})),
    # the parent's flag is 2: the pre-block is skipped (it tests == 1) and the
    # black arm still sees a coloured parent
    (6, 1, 2, _records({1: (N, 3, 4, 2), 2: (N, 7, 6, 0), 3: (N, 6, 7, 0), 4: (N, 6, 7, 0)})),
    # the climb reaches a parent whose f8 names the node just climbed from, so
    # the next p is taken from the fc side
    (6, 1, 2, _records({1: (N, 3, 4, 0), 2: (5, 7, 6, 0), 3: (N, 6, 7, 0), 4: (N, 6, 7, 0),
                        5: (N, 2, 7, 0)})),
    # the same, but the climb parent's f8 is another node, so the walk continues
    (6, 1, 2, _records({1: (N, 3, 4, 0), 2: (5, 7, 6, 0), 3: (N, 6, 7, 0), 4: (N, 6, 7, 0),
                        5: (N, 7, 2, 0)})),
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
    x, p, z, records = CASES[i % len(CASES)]
    block, relocs = _block(records)
    return [
        ArgSpec(kind="ptr", mem=block, relocs=relocs),
        ArgSpec(kind="u64", bits=x),
        ArgSpec(kind="u64", bits=p),
        ArgSpec(kind="u64", bits=z),
    ]
