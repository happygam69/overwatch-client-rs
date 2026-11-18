"""Inputs for the `fn/ShapeCapsuleBounds` unit (`0x142ccd380`).

The function transforms a capsule's two 4-wide endpoints by a matrix, takes the
componentwise low and high corner of the pair, then moves the low corner down
by the radius (at `+0x20`) and the high corner up by it. It branches on
nothing, so the cases aim at the *arithmetic*: the identity, a mirrored basis
(the endpoints cross, so the pick has to reorder them), a rotation with unequal
column lengths, a translation, odd mantissas where an addps reorder shows, a
zero radius, a **negative** radius (which swaps the corners, because the growth
is a straight `subps`/`addps`), endpoints that tie in a lane (the instruction
keeps the second operand), and `inf`, whose propagation is agreed.

A NaN *input* is excluded: where two NaNs meet, the emulator clears the sign of
the one it returns while `minps`/`maxps` keep the destination's, so the two
sides are not comparable (`fn/SegmentAabbTransform` measured this).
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
ROTATED = [
    0.0, 1.0, 0.0, 0.0,
    -2.0, 0.0, 0.0, 0.0,
    0.0, 0.0, 0.5, 0.0,
    1.5, 2.5, -3.5, 1.0,
]
ODD = [
    1.0000001, 1.0, 0.0, 0.0,
    0.0, 1.0000001, 0.0, 0.0,
    0.0, 0.0, 1.0000001, 0.0,
    1.0e-7, 1.0e-7, 1.0e-7, 1.0,
]
W_LANE = [
    1.0, 0.0, 0.0, 0.25,
    0.0, 1.0, 0.0, -0.5,
    0.0, 0.0, 1.0, 0.125,
    0.0, 0.0, 0.0, 1.0,
]
# See `shape_box_bounds_fixture.NEGZERO`: row 0 is +0, rows 1 and 2 are -0 and
# the translation is -0.0, so an endpoint of +1 ends at +0.0 and one of -1 at
# -0.0. The pair ties numerically but not in its bytes, which is the only input
# on which `minps`/`maxps` keeping the second operand is observable.
NEGZERO = [
    0.0, 0.0, 0.0, 0.0,
    -0.0, -0.0, -0.0, -0.0,
    -0.0, -0.0, -0.0, -0.0,
    -0.0, -0.0, -0.0, -0.0,
]

# Each capsule is 9 floats: endpoint 0, endpoint 1, then the radius.
CAPSULES = [
    (0.0, 0.0, 0.0, 0.0, 2.0, 4.0, 6.0, 0.0, 0.5),        # a plain capsule
    (3.0, -4.0, 5.0, 0.0, -3.0, 4.0, -5.0, 0.0, 1.5),     # crossing in every axis
    (1.0, 2.0, 3.0, 1.0, 1.0, 2.0, 3.0, 1.0, 2.0),        # one endpoint twice
    (-0.0, 1.0, 1.0, -0.0, 0.0, 1.0, 1.0, 0.0, 0.0),      # -0.0 against +0.0
    (0.0, 0.0, 0.0, 0.0, 2.0, 4.0, 6.0, 0.0, 0.0),        # radius zero
    (0.0, 0.0, 0.0, 0.0, 2.0, 4.0, 6.0, 0.0, -1.0),       # a negative radius
    (1.0e-30, 1.0e30, -1.0e-30, 0.0, -1.0e30, 1.0e-30, 1.0e30, 0.0, 1.0e-30),
    (float("inf"), 0.0, 0.0, 0.0, 1.0, 2.0, 3.0, 0.0, 0.5),
    (1.0, 1.0, 1.0, 0.0, -1.0, 1.0, 1.0, 0.0, 0.0),     # +0.0 against -0.0
    # The same tie with a radius of -0.0: the *low* side's `- s` cannot tell
    # +0.0 from -0.0 once `s` is +0.0, but the *high* side's `+ s` keeps the
    # sign only when `s` is -0.0, which is the one input on which `maxps`'s
    # keep-the-second rule is observable in the output bytes.
    (1.0, 1.0, 1.0, 0.0, -1.0, 1.0, 1.0, 0.0, -0.0),
]

CASES = [
    (IDENTITY, CAPSULES[0]),
    (MIRRORED, CAPSULES[1]),
    (TRANSLATED, CAPSULES[0]),
    (ROTATED, CAPSULES[1]),
    (ODD, CAPSULES[2]),
    (IDENTITY, CAPSULES[3]),
    (W_LANE, CAPSULES[0]),
    (IDENTITY, CAPSULES[4]),
    (ROTATED, CAPSULES[5]),
    (IDENTITY, CAPSULES[6]),
    (ROTATED, CAPSULES[7]),
    (ODD, CAPSULES[5]),
    (NEGZERO, CAPSULES[8]),   # the tie that differs in the bytes: -0.0 vs +0.0
    (NEGZERO, CAPSULES[9]),   # the same tie with a -0.0 radius: the high side
]


def _f32(value: float) -> bytes:
    return struct.pack("<f", value)


def _rng(seed: int) -> List[float]:
    """xorshift32, deterministic in the seed; finite floats across the range."""
    out: List[float] = []
    x = seed | 1
    for _ in range(25):
        x ^= (x << 13) & 0xFFFF_FFFF
        x ^= x >> 17
        x ^= (x << 5) & 0xFFFF_FFFF
        exponent = (x >> 23) % 0xFF
        bits = (x & 0x807F_FFFF) | (exponent << 23)
        out.append(struct.unpack("<f", struct.pack("<I", bits))[0])
    return out


def make_args(i: int) -> List[ArgSpec]:
    if i < len(CASES):
        matrix, capsule = CASES[i]
    else:
        values = _rng(i * 2246822519)
        matrix = values[:16]
        capsule = values[16:]
    return [
        ArgSpec(kind="ptr", mem=b"".join(_f32(v) for v in capsule),
                arena_offset=ARENA_IN),
        ArgSpec(kind="ptr", mem=b"\x00" * 32, arena_offset=ARENA_OUT),
        ArgSpec(kind="ptr", mem=b"".join(_f32(v) for v in matrix),
                arena_offset=ARENA_MATRIX),
    ]
