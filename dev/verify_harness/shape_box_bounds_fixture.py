"""Inputs for the `fn/ShapeBoxBounds` unit (`0x142ccf460`).

The function transforms a box's two 4-wide corners by a matrix and writes the
componentwise low corner, then the high one. It branches on nothing, so the
cases aim at the *arithmetic*: the identity, a mirrored basis (the corners
cross, so the pick has to reorder them), a rotation with unequal column
lengths, a translation (added before the y and z terms), odd mantissas where
`(a + b) + c` and `a + (b + c)` disagree, a pair of corners that ties in a lane
(the instruction keeps the second operand - and `-0.0` ties with `+0.0`), and
`inf`, whose propagation is part of the contract.

The corners ride at `+0x10` and `+0x20` of the first argument, which is the
record layout the client reads; slots 0..4 are the record's header and the body
never touches them.

A NaN *input* is excluded on purpose: where two NaNs meet, the emulator clears
the sign of the one it returns while `minps`/`maxps` keep the destination's, so
the two sides are not comparable (`fn/SegmentAabbTransform` measured this).
"""

from __future__ import annotations

import struct
from typing import List

from emu_oracle import ArgSpec

ARENA_IN = 0x1000
ARENA_OUT = 0x2000
ARENA_MATRIX = 0x3000

IDENTITY = [
    1.0, 0.0, 0.0, 0.0,
    0.0, 1.0, 0.0, 0.0,
    0.0, 0.0, 1.0, 0.0,
    0.0, 0.0, 0.0, 1.0,
]
MIRRORED = [
    -1.0, 0.0, 0.0, 0.0,
    0.0, 1.0, 0.0, 0.0,
    0.0, 0.0, 1.0, 0.0,
    0.0, 0.0, 0.0, 1.0,
]
TRANSLATED = [
    1.0, 0.0, 0.0, 0.0,
    0.0, 1.0, 0.0, 0.0,
    0.0, 0.0, 1.0, 0.0,
    10.0, -20.0, 0.5, 1.0,
]
# Mixed signs and unequal column lengths, so every term of every lane
# contributes a distinguishable value and no lane can be confused with another.
ROTATED = [
    0.0, 1.0, 0.0, 0.0,
    -2.0, 0.0, 0.0, 0.0,
    0.0, 0.0, 0.5, 0.0,
    1.5, 2.5, -3.5, 1.0,
]
# Odd mantissas: `(a + b) + c` and `a + (b + c)` differ here, so an addps that
# is reordered between Rust and the body shows up.
ODD = [
    1.0000001, 1.0, 0.0, 0.0,
    0.0, 1.0000001, 0.0, 0.0,
    0.0, 0.0, 1.0000001, 0.0,
    1.0e-7, 1.0e-7, 1.0e-7, 1.0,
]
# Lane 3 of the rotation column is non-zero: the output's lane 3 (the `w`) is
# computed from it and is never masked off.
W_LANE = [
    1.0, 0.0, 0.0, 0.25,
    0.0, 1.0, 0.0, -0.5,
    0.0, 0.0, 1.0, 0.125,
    0.0, 0.0, 0.0, 1.0,
]
# The only matrix on which `minps`'s tie rule is observable in the *bits*: row 0
# is +0, rows 1 and 2 are -0, and the translation is -0.0, so a corner of +1
# ends at `(+0.0 + -0.0) + -0.0 = +0.0` while a corner of -1 ends at
# `(-0.0 + -0.0) + -0.0 = -0.0`. The two lanes tie numerically but not in their
# bytes, so `a < b` (keep b) and `a <= b` (keep a) differ - the comparison flips
# are killed here and nowhere else.
NEGZERO = [
    0.0, 0.0, 0.0, 0.0,
    -0.0, -0.0, -0.0, -0.0,
    -0.0, -0.0, -0.0, -0.0,
    -0.0, -0.0, -0.0, -0.0,
]

# Each record is 12 floats: a 4-float header the body ignores, then the two
# corners at `+0x10` and `+0x20`.
BOXES = [
    (0.0, 2.0, 4.0, 0.0, 0.0, 0.0, 0.0, 0.0),          # the plain box
    (0.0, -3.0, 5.0, 0.0, 0.0, 2.0, -4.0, 0.0),        # crossing in x and y
    (1.0, 2.0, 3.0, 1.0, 1.0, 2.0, 3.0, 1.0),          # one corner twice: a tie
    (-0.0, 1.0, 1.0, -0.0, 0.0, 1.0, 1.0, 0.0),        # -0.0 against +0.0
    (1.0e-30, 1.0e30, -1.0e-30, 0.0, -1.0e30, 1.0e-30, 1.0e30, 0.0),
    (float("inf"), 0.0, 0.0, 0.0, 1.0, 2.0, 3.0, 0.0),  # inf propagates, agreed
    (1.0, 1.0, 1.0, 0.0, -1.0, 1.0, 1.0, 0.0),         # +0.0 against -0.0 out
]

CASES = [
    (IDENTITY, BOXES[0]),
    (MIRRORED, BOXES[1]),
    (TRANSLATED, BOXES[0]),
    (ROTATED, BOXES[1]),
    (ODD, BOXES[2]),          # the tie case: both picks must pick the second
    (IDENTITY, BOXES[3]),
    (W_LANE, BOXES[0]),
    (IDENTITY, BOXES[4]),
    (ROTATED, BOXES[5]),
    (ODD, BOXES[4]),
    (NEGZERO, BOXES[6]),      # the tie that differs in the bytes: -0.0 vs +0.0
]


def _f32(value: float) -> bytes:
    return struct.pack("<f", value)


def _rng(seed: int) -> List[float]:
    """xorshift32, deterministic in the seed; finite floats across the range."""
    out: List[float] = []
    x = seed | 1
    for _ in range(28):
        x ^= (x << 13) & 0xFFFF_FFFF
        x ^= x >> 17
        x ^= (x << 5) & 0xFFFF_FFFF
        exponent = (x >> 23) % 0xFF
        bits = (x & 0x807F_FFFF) | (exponent << 23)
        out.append(struct.unpack("<f", struct.pack("<I", bits))[0])
    return out


def _record(box: tuple) -> bytes:
    """The 0x30-byte record: a zeroed header, then the two corners."""
    return b"\x00" * 0x10 + b"".join(_f32(v) for v in box)


def make_args(i: int) -> List[ArgSpec]:
    if i < len(CASES):
        matrix, box = CASES[i]
    else:
        values = _rng(i * 2654435761)
        matrix = values[:16]
        box = values[16:24]  # the two corners, 8 floats; the header stays zero
    return [
        ArgSpec(kind="ptr", mem=_record(box), arena_offset=ARENA_IN),
        ArgSpec(kind="ptr", mem=b"\x00" * 32, arena_offset=ARENA_OUT),
        ArgSpec(kind="ptr", mem=b"".join(_f32(v) for v in matrix),
                arena_offset=ARENA_MATRIX),
    ]
