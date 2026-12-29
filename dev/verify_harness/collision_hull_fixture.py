"""Inputs for the `collision_hull` unit (`0x142cd3c80`, type 2).

One case is a type-2 hull element, a `0x44`-byte hit record, a `0x78` query
block and a `0x20` transform. The element arrives as the front of one arena
blob that also holds the hull's point cloud, its plane array and the query's
support points, and the element's two pointers (and the block's `+0x30`
support pointer, when the count is non-zero) are absolute `ARENA_BASE`
addresses into that blob — the same convention `collision_narrowphase_fixture`
uses, with the blob pinned at arena offset `0`.

The hull is a box `[-h, h]^3` handed over as its six outward planes
(`n.xyz, d` per plane, stride `0x10`), so the analytic walk's entering/exiting
arms, its per-plane guards and its all-lane reject can all be steered by the
plane order alone. The declared specials come first (the mutation corpus is
the first 48 cases) and pin:

  * the straight face crossing (a hit whose fraction is `dist / B`),
  * the `B == 0` with `dist < 0` immediate reject,
  * the all-lane reject after an exit that precedes the entry,
  * the inside path with the flag set, clear, and a zero-length segment,
  * `count1` of 0, -1, 1, 2 and 7 planes,
  * the entering and exiting guard equalities and the `tmin == tmax` corner
    graze (the after-plane reject is a strict `<`),
  * the one-live-lane hit (a motion quad whose lane 0 budget is already
    spent; the reject needs `tmin < tmax` on ALL four lanes),
  * a quarter-turned transform, so `S`/`E` are rotated separately and the
    winning normal comes back through the forward rotation,
  * the GJK path through a big expansion, through a support count, through a
    rotated support array, through a zero-distance overlap with the flag set,
    through a rejection, and with `count0 = 0` (the solver still reads the
    first point),
  * the expansion gate's inclusive `0.005` boundary, splat and per-lane.
"""

from __future__ import annotations

import random
import struct
from typing import List, Optional, Sequence, Tuple

from emu_oracle import ARENA_BASE, ArgSpec

BLOB_OFF = 0x0000
BLOB_LEN = 0x600
OUT_OFF = 0x4100
BLOCK_OFF = 0x4200
XFORM_OFF = 0x4300

POINTS_AT = 0x100
PLANES_AT = 0x300
SUPPORT_AT = 0x500

# The box's eight corners, `(1, 1, 1)` first so a `count0 = 0` GJK case reads
# a known first point through the element's pointer.
CORNERS = [
    (1.0, 1.0, 1.0),
    (1.0, 1.0, -1.0),
    (1.0, -1.0, 1.0),
    (1.0, -1.0, -1.0),
    (-1.0, 1.0, 1.0),
    (-1.0, 1.0, -1.0),
    (-1.0, -1.0, 1.0),
    (-1.0, -1.0, -1.0),
]

FACE_PX = (1.0, 0.0, 0.0)
FACE_PY = (0.0, 1.0, 0.0)
FACE_PZ = (0.0, 0.0, 1.0)

QUATS = [
    (0.0, 0.0, 0.0, 1.0),
    (0.0, 0.0, 0.70710678, 0.70710678),
    (0.70710678, 0.0, 0.0, 0.70710678),
    (0.0, 0.70710678, 0.0, 0.70710678),
    (0.5, -0.5, 0.5, 0.5),
]


def _fbits(value: float) -> int:
    return struct.unpack("<I", struct.pack("<f", value))[0]


def _quad(values) -> bytes:
    lanes = list(values)[:4] + [0.0] * (4 - len(list(values)[:4]))
    return b"".join(struct.pack("<f", v) for v in lanes)


def _at(offset: int) -> int:
    return ARENA_BASE + BLOB_OFF + offset


def _box_planes(half: float, order: Sequence[Tuple[str, str]] = ()) -> List[Tuple[float, ...]]:
    """The six outward planes of `[-half, half]^3`, scaled and optionally
    reordered. `order` names faces like `'+z'`/`'-x'`; unlisted faces follow
    the `+x, +y, +z, -x, -y, -z` order."""
    faces = {
        "+x": (half, 0.0, 0.0, half),
        "-x": (-half, 0.0, 0.0, half),
        "+y": (0.0, half, 0.0, half),
        "-y": (0.0, -half, 0.0, half),
        "+z": (0.0, 0.0, half, half),
        "-z": (0.0, 0.0, -half, half),
    }
    base = ["+x", "+y", "+z", "-x", "-y", "-z"]
    named = [faces[name] for name in order]
    rest = [faces[name] for name in base if name not in order]
    return named + rest


# One case: (planes, count0, count1, start, end, motion, expansion, flag,
# support, rotation_b, position, quat). `motion`/`expansion` are scalars
# splatted across the four lanes or 4-tuples taken lane for lane; `support`
# is None when the block's count is zero, else a list of points; `count1`
# may differ from `len(planes)` for the degenerate counts.
Case = Tuple[
    List[Tuple[float, ...]],
    int,
    int,
    Tuple[float, float, float],
    Tuple[float, float, float],
    object,
    object,
    int,
    Optional[Sequence[Tuple[float, float, float]]],
    Tuple[float, float, float, float],
    Tuple[float, float, float],
    Tuple[float, float, float, float],
]


def _case(
    planes,
    start,
    end,
    motion=1.0,
    expansion=0.0,
    flag=0,
    count0=8,
    count1=None,
    support=None,
    rotation_b=(0.0, 0.0, 0.0, 1.0),
    position=(0.0, 0.0, 0.0),
    quat=(0.0, 0.0, 0.0, 1.0),
) -> Case:
    return (
        list(planes),
        count0,
        len(planes) if count1 is None else count1,
        tuple(start),
        tuple(end),
        motion,
        expansion,
        flag,
        support,
        tuple(rotation_b),
        tuple(position),
        tuple(quat),
    )


def _specials() -> List[Case]:
    return [
        # 0: the straight face crossing - a hit at dist / B.
        _case(_box_planes(1.0, ("+z", "-z")), (0.0, 0.0, 3.0), (0.0, 0.0, -3.0)),
        # 1: parallel to the +x face and outside it - the immediate reject.
        _case(_box_planes(1.0), (2.0, 0.5, 0.5), (2.0, 0.5, -3.0)),
        # 2: the exit (t = 0.5) precedes the entry (t = 0.8) - the all-lane
        # reject fires after the second plane.
        _case(_box_planes(1.0, ("+x", "+y")), (3.0, 0.0, 0.5), (0.5, 2.0, 0.5)),
        # 3: starting inside with the flag set - the inside path answers.
        _case(_box_planes(1.0), (0.0, 0.0, 0.0), (0.0, 0.0, 1.0), flag=1),
        # 4: the same start with the flag clear - a miss.
        _case(_box_planes(1.0), (0.0, 0.0, 0.0), (0.0, 0.0, 1.0), flag=0),
        # 5: a zero-length inside segment - the normal stays unnormalised.
        _case(_box_planes(1.0), (0.2, 0.3, 0.4), (0.2, 0.3, 0.4), flag=1),
        # 6: no planes at all (count1 == 0) - straight to the inside path.
        _case([], (0.0, 0.0, 5.0), (0.0, 0.0, 1.0), count1=0, flag=1),
        # 7: a negative count1 - the signed test lands in the inside path too.
        _case([], (0.0, 0.0, 5.0), (0.0, 0.0, 1.0), count1=-1, flag=0),
        # 8: a diagonal entry - the second entering plane's guard fails and
        # the first plane keeps the hit (a corner-edge crossing at t = 0.25).
        _case(_box_planes(1.0, ("+x", "+y")), (2.0, 2.0, 0.5), (-2.0, -2.0, 0.5)),
        # 9: one live lane. Entering at t = 1/3 with the motion quad
        # (0.2, 0.5, 1, 1): lane 0's budget is spent but the reject needs all
        # four lanes, so the hit still publishes tmax everywhere.
        _case(
            _box_planes(1.0, ("+z", "-z")),
            (0.0, 0.0, 3.0),
            (0.0, 0.0, -3.0),
            motion=(0.2, 0.5, 1.0, 1.0),
        ),
        # 10: a zero motion quad - the first entering plane rejects outright.
        _case(
            _box_planes(1.0, ("+z", "-z")),
            (0.0, 0.0, 3.0),
            (0.0, 0.0, -3.0),
            motion=(0.0, 0.0, 0.0, 0.0),
        ),
        # 11: a quarter turn about x - S and E are rotated separately and the
        # winning y-plane normal comes back through the forward rotation.
        _case(
            _box_planes(1.0),
            (1.0, 2.0, 6.0),
            (1.0, 2.0, 0.0),
            position=(1.0, 2.0, 3.0),
            quat=(0.70710678, 0.0, 0.0, 0.70710678),
        ),
        # 12: the same turn, sweeping parallel to and outside the face.
        _case(
            _box_planes(1.0),
            (4.0, 2.0, 3.0),
            (4.0, 2.0, -1.0),
            position=(1.0, 2.0, 3.0),
            quat=(0.70710678, 0.0, 0.0, 0.70710678),
        ),
        # 13: a single-plane hull - one entering plane, one hit.
        _case([(0.0, 0.0, 1.0, 1.0)], (0.0, 0.0, 3.0), (0.0, 0.0, -3.0)),
        # 14: the corner graze - entry and exit both at t = 0.5, so the
        # after-plane test sees tmin == tmax and must NOT reject.
        _case(_box_planes(1.0, ("+x", "+y")), (2.0, 0.0, 1.0), (0.0, 2.0, 1.0)),
        # 15: equal crossings - the second entering plane and both exiting
        # planes fail their guards on the exact boundary (dist == B*t).
        _case(_box_planes(1.0, ("+x", "+z")), (3.0, 0.5, 3.0), (-1.0, 0.5, -1.0)),
        # 16: start ON a parallel face - dist == 0 with B == 0 is inert, and
        # the sweep still hits through the z face.
        _case(_box_planes(1.0, ("+x", "+y", "+z")), (1.0, 0.5, 3.0), (1.0, 0.5, -3.0)),
        # 17: expansion 0.25 fails the gate - the solver takes a sweep aimed
        # at the corner the point cloud owns.
        _case(
            _box_planes(1.0),
            (1.0, 1.0, 4.0),
            (1.0, 1.0, -2.0),
            expansion=0.25,
        ),
        # 18: the same gate through a miss - the corner is out of radius.
        _case(
            _box_planes(1.0),
            (1.5, 1.5, 4.0),
            (1.5, 1.5, -2.0),
            expansion=0.25,
        ),
        # 19: a support count fails the gate with a zero expansion - the
        # support array is carried by the block's start.
        _case(
            _box_planes(1.0),
            (1.0, 1.0, 4.0),
            (1.0, 1.0, -2.0),
            support=[(0.0, 0.0, 0.0), (0.2, 0.0, 0.0)],
        ),
        # 20: the support array rotated by the query's own +0x40 quaternion -
        # (1, 0, 0) turns onto the corner's line.
        _case(
            _box_planes(1.0),
            (1.0, 0.0, 4.0),
            (1.0, 0.0, -2.0),
            support=[(1.0, 0.0, 0.0)],
            rotation_b=(0.0, 0.0, 0.70710678, 0.70710678),
        ),
        # 21: a zero-distance overlap with the flag set - the solver accepts
        # before the sweep has moved at all.
        _case(
            _box_planes(1.0),
            (1.0, 1.0, 1.0),
            (1.0, 1.0, 3.0),
            expansion=0.25,
            flag=1,
        ),
        # 22: the gate's inclusive boundary - expansion exactly 0.005 stays
        # analytic and answers the face crossing.
        _case(
            _box_planes(1.0, ("+z", "-z")),
            (0.0, 0.0, 3.0),
            (0.0, 0.0, -3.0),
            expansion=0.005,
        ),
        # 23: one lane above the boundary - the gate fails on a per-lane
        # compare and the solver takes a sweep it must refuse.
        _case(
            _box_planes(1.0, ("+z", "-z")),
            (0.0, 0.0, 3.0),
            (0.0, 0.0, -3.0),
            expansion=(0.005, 0.005, 0.005, 0.006),
        ),
        # 24: count0 = 0 - a degenerate hull whose first point the solver
        # still reads through the element's pointer.
        _case(
            _box_planes(1.0),
            (1.0, 1.0, 4.0),
            (1.0, 1.1, -2.0),
            expansion=0.25,
            count0=0,
        ),
        # 25: a two-plane slab - count1 = 2 with a straight hit.
        _case(
            [(0.0, 0.0, 1.0, 1.0), (0.0, 0.0, -1.0, 1.0)],
            (0.0, 0.0, 3.0),
            (0.0, 0.0, -3.0),
        ),
        # 26: a negative motion quad - every lane's budget is spent before
        # the entry, so the first entering plane rejects.
        _case(
            _box_planes(1.0, ("+z", "-z")),
            (0.0, 0.0, 3.0),
            (0.0, 0.0, -3.0),
            motion=-1.0,
        ),
        # 27: seven planes - the box plus a diagonal plane the sweep is
        # parallel to, exercising a count1 above the box's six.
        _case(
            _box_planes(1.0, ("+z", "-z")) + [(0.70710678, 0.70710678, 0.0, 2.0)],
            (0.0, 0.0, 3.0),
            (0.0, 0.0, -3.0),
        ),
    ]


def _random_cases(seed: int, count: int) -> List[Case]:
    rng = random.Random(seed)
    out: List[Case] = []
    for i in range(count):
        half = rng.choice([0.5, 1.0, 1.5, 2.0])
        planes = _box_planes(half)
        rng.shuffle(planes)
        if rng.random() < 0.2:
            planes = planes + [
                (0.70710678, 0.70710678, 0.0, 2.0 * half)
            ]
        quat = QUATS[i % len(QUATS)]
        position = (
            rng.uniform(-1.0, 1.0),
            rng.uniform(-1.0, 1.0),
            rng.uniform(-1.0, 1.0),
        )
        flag = 1 if i % 3 == 0 else 0
        motion = 1.0
        if i % 7 == 3:
            motion = (rng.uniform(0.1, 1.0), rng.uniform(0.1, 1.0), 1.0, 1.0)
        expansion = [0.0, 0.0, 0.004, 0.005, 0.006][i % 5]

        mode = i % 4
        if mode == 0:
            # Aimed through a corner: enter the hull and keep going.
            corner = CORNERS[i % len(CORNERS)]
            corner = tuple(half * c for c in corner)
            away = rng.uniform(1.5, 4.0)
            direction = _normalize(
                (
                    corner[0] - position[0],
                    corner[1] - position[1],
                    corner[2] - position[2],
                )
            )
            start = (
                position[0] + direction[0] * (away + half * 2.0),
                position[1] + direction[1] * (away + half * 2.0),
                position[2] + direction[2] * (away + half * 2.0),
            )
            end = (
                position[0] - direction[0] * (away + half),
                position[1] - direction[1] * (away + half),
                position[2] - direction[2] * (away + half),
            )
        elif mode == 1:
            # Beside the hull: a near miss that still crosses plane lines.
            start = (
                position[0] + rng.uniform(2.0, 4.0) * half,
                position[1] + rng.uniform(-2.0, 2.0) * half,
                position[2] + rng.uniform(-2.0, 2.0) * half,
            )
            end = (
                position[0] - rng.uniform(2.0, 4.0) * half,
                position[1] + rng.uniform(-2.0, 2.0) * half,
                position[2] + rng.uniform(-2.0, 2.0) * half,
            )
        elif mode == 2:
            # Starting inside the hull.
            start = (
                position[0] + rng.uniform(-0.4, 0.4) * half,
                position[1] + rng.uniform(-0.4, 0.4) * half,
                position[2] + rng.uniform(-0.4, 0.4) * half,
            )
            end = (
                start[0] + rng.uniform(-2.0, 2.0) * half,
                start[1] + rng.uniform(-2.0, 2.0) * half,
                start[2] + rng.uniform(-2.0, 2.0) * half,
            )
        else:
            # A support-point GJK case: the array rides the block's start and
            # the swept point is aimed straight at a corner of the hull.
            corner = CORNERS[(i * 3) % len(CORNERS)]
            corner = tuple(half * c for c in corner)
            away = rng.uniform(2.0, 4.0)
            direction = _normalize(
                (
                    corner[0] - position[0] + rng.uniform(-0.3, 0.3),
                    corner[1] - position[1] + rng.uniform(-0.3, 0.3),
                    corner[2] - position[2] + rng.uniform(-0.3, 0.3),
                )
            )
            start = (
                position[0] + direction[0] * away,
                position[1] + direction[1] * away,
                position[2] + direction[2] * away,
            )
            end = (
                position[0] - direction[0] * away,
                position[1] - direction[1] * away,
                position[2] - direction[2] * away,
            )
            support = [
                (0.0, 0.0, 0.0),
                (rng.uniform(-0.2, 0.2), 0.0, 0.0),
            ]
            rotation_b = QUATS[(i // 4) % len(QUATS)]
            out.append(
                _case(
                    planes,
                    start,
                    end,
                    motion=motion,
                    expansion=0.0,
                    flag=flag,
                    support=support,
                    rotation_b=rotation_b,
                    position=position,
                    quat=quat,
                )
            )
            continue

        count = 0
        support = None
        if expansion <= 0.005 and i % 8 == 5:
            # Force the solver through the count even when the expansion
            # would keep the analytic gate.
            count = 2
            support = [(0.0, 0.0, 0.0), (0.0, 0.0, 0.0)]
        out.append(
            _case(
                planes,
                start,
                end,
                motion=motion,
                expansion=expansion,
                flag=flag,
                support=support,
                position=position,
                quat=quat,
            )
        )
    return out


def _normalize(v):
    length = (v[0] * v[0] + v[1] * v[1] + v[2] * v[2]) ** 0.5
    if length == 0.0:
        return (0.0, 0.0, 1.0)
    return (v[0] / length, v[1] / length, v[2] / length)


CASES = _specials() + _random_cases(0x1423_3C80, 96)


def _lanes(value, default: float = 0.0) -> Tuple[float, float, float, float]:
    if isinstance(value, tuple):
        return tuple(float(v) for v in value)[:4]  # type: ignore[return-value]
    return (float(value),) * 4  # type: ignore[return-value]


def _element(case: Case) -> bytes:
    planes, count0, count1 = case[0], case[1], case[2]
    blob = bytearray(BLOB_LEN)
    # The centre quad the filler writes and the primitive never reads.
    blob[0x00:0x10] = _quad((1.5, -0.5, 0.25, 0.0))
    for index, corner in enumerate(CORNERS):
        at = POINTS_AT + index * 0x10
        blob[at : at + 0x10] = _quad(corner)
    for index, plane in enumerate(planes[:16]):
        at = PLANES_AT + index * 0x10
        blob[at : at + 0x10] = _quad(plane)
    struct.pack_into("<Q", blob, 0x10, _at(POINTS_AT))
    struct.pack_into("<Q", blob, 0x18, _at(PLANES_AT))
    # The two id pointers and count2: copied by the filler, never read here.
    struct.pack_into("<Q", blob, 0x20, _at(0x580))
    struct.pack_into("<Q", blob, 0x28, 0)
    struct.pack_into("<i", blob, 0x30, count0)
    struct.pack_into("<i", blob, 0x34, count1)
    struct.pack_into("<i", blob, 0x38, 0)
    # Volume, area, equal-volume radius, free-chain link: also never read.
    struct.pack_into("<f", blob, 0x3C, 8.0)
    struct.pack_into("<f", blob, 0x40, 24.0)
    struct.pack_into("<f", blob, 0x44, 1.24)
    struct.pack_into("<i", blob, 0x4C, -1)
    return bytes(blob)


def _block(case: Case) -> bytes:
    start, end = case[3], case[4]
    motion, expansion, flag = case[5], case[6], case[7]
    support = case[8]
    block = bytearray(0x78)
    block[0x00:0x10] = _quad(start)
    block[0x10:0x20] = _quad(end)
    block[0x20:0x30] = _quad(_lanes(motion))
    if support is not None:
        # The support pointer is absolute; the points live in the element's
        # own blob at SUPPORT_AT.
        struct.pack_into("<Q", block, 0x30, _at(SUPPORT_AT))
        struct.pack_into("<i", block, 0x38, len(support))
    else:
        struct.pack_into("<i", block, 0x38, 0)
    block[0x40:0x50] = _quad(case[9])
    block[0x50:0x60] = _quad(_lanes(expansion))
    struct.pack_into("<H", block, 0x70, 0x0001)
    block[0x72] = flag
    return bytes(block)


def _support_bytes(case: Case) -> bytes:
    support = case[8]
    if not support:
        return b""
    out = bytearray()
    for point in support:
        out += _quad(point)
    return bytes(out)


def make_args(i: int) -> List[ArgSpec]:
    case = CASES[i % len(CASES)]
    blob = bytearray(_element(case))
    support = _support_bytes(case)
    blob[SUPPORT_AT : SUPPORT_AT + len(support)] = support
    return [
        ArgSpec(kind="ptr", mem=bytes(blob), arena_offset=BLOB_OFF),
        ArgSpec(kind="ptr", mem=bytes(0x48), arena_offset=OUT_OFF),
        ArgSpec(kind="ptr", mem=_block(case), arena_offset=BLOCK_OFF),
        ArgSpec(kind="ptr", mem=_quad(case[10]) + _quad(case[11]), arena_offset=XFORM_OFF),
    ]
