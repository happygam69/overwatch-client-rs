"""Deterministic input generation for one unit.

Same contract as the Sandustry harness's gen.js: a seeded PRNG, a declared
signature, and an adversarial edge pool that is always added on top of the
random draws. The same (seed, iteration) pair always produces the same input,
so both sides of the differential always see identical bytes.
"""

from __future__ import annotations

import math
import random
import struct
from dataclasses import dataclass
from typing import Iterator, List, Sequence

from emu_oracle import ArgSpec

# Values every f32 edge pool contains: sign zeros, the wrap-relevant
# magnitudes seen in the decompiles (0.004 settle threshold, 600 decay,
# 3.0/0.05 fov clamps), denormals, and the IEEE specials.
F32_EDGE_POOL = [
    0.0,
    -0.0,
    1.0,
    -1.0,
    0.5,
    -0.5,
    2.0,
    -2.0,
    3.0,
    0.05,
    0.004,
    -0.004,
    600.0,
    1e-6,
    -1e-6,
    1e-30,
    3.4028235e38,  # f32 max
    -3.4028235e38,
    1.4e-45,  # smallest positive normal
    float("nan"),
    float("inf"),
    float("-inf"),
]

# The same pools with NaN and +-inf removed, for `options.finiteOperands`.
# A NaN operand pair is not comparable between the emulator and the host, so a
# float unit that has no fixture needs a corpus without one; the declaration is
# per unit and is stated in its notes.
FINITE_F32_POOL = tuple(v for v in F32_EDGE_POOL if math.isfinite(v))

# Raw bit patterns worth probing: all-ones (negative NaN / -1), exp-only.
F32_EDGE_BITS = [0xFFFFFFFF, 0x7FFFFFFF, 0x7F800000, 0xFF800000, 0x00000001]

# f64 doubles live in a range f32 pools cannot reach: DBL_MAX, DBL_MIN,
# the double denormal, the 2^53 integrality boundary. The old generator
# drew f64 args from _draw_f32, so an f64 unit never saw any of these.
F64_EDGE_POOL = [
    0.0,
    -0.0,
    1.0,
    -1.0,
    0.5,
    2.0,
    3.0,
    0.05,
    600.0,
    4503599627370496.0,        # 2^53: last exactly-representable integer
    4503599627370497.0,        # 2^53+1: rounds back to 2^53
    2.2250738585072014e-308,   # DBL_MIN (smallest normal)
    5e-324,                    # smallest denormal
    1.7976931348623157e308,    # DBL_MAX
    -1.7976931348623157e308,
    1e-300,
    1e300,
    float("nan"),
    float("inf"),
    float("-inf"),
]

# The f64 pool's finite subset, for `options.finiteOperands`.
FINITE_F64_POOL = tuple(v for v in F64_EDGE_POOL if math.isfinite(v))

F64_EDGE_BITS = [
    0xFFFFFFFFFFFFFFFF,  # -NaN
    0x7FFFFFFFFFFFFFFF,  # +NaN
    0x7FF0000000000000,  # +inf
    0xFFF0000000000000,  # -inf
    0x0000000000000001,  # denormal
    0x8000000000000000,  # -0.0
]

# u64 draws were getrandbits(32): a 64-bit slot never saw a value with the
# high half set, nor the conventional handle/sentinel edges.
U64_EDGE_VALUES = [
    0,
    1,
    2,
    0x7FFFFFFF,
    0x80000000,
    0xFFFFFFFF,
    0x1_0000_0000,
    0xFFFF_FFFF_FFFF_FFFF,
    0x7FFF_FFFF_FFFF_FFFF,
    0x8000_0000_0000_0000,
    0xDEAD_BEEF_CAFE_F00D,
]

# Pair sweep pool: the old sweep took F32_EDGE_POOL[:8], which contains no
# NaN and no inf - for the two-f32 wrap shape, the (NaN, x) and (inf, x)
# pairs that killed the minss/maxss bug class were never generated.
F32_PAIR_POOL = [
    0.0,
    -0.0,
    1.0,
    -1.0,
    2.0,
    0.004,
    600.0,
    3.4028235e38,
    1.4e-45,
    float("nan"),
    float("inf"),
    float("-inf"),
]


@dataclass
class UnitArg:
    name: str
    kind: str  # f32 | f64 | u64 | ptr | ptr:f32x4 | ptr:f32xN
    ptr_len: int = 0  # for ptr: pointee length in bytes


def _draw_f32(rng: random.Random, finite: bool = False) -> float:
    pick = rng.randrange(6)
    if pick == 0:
        pool = FINITE_F32_POOL if finite else F32_EDGE_POOL
        return rng.choice(pool)
    if pick == 1:
        v = struct.unpack("<f", struct.pack("<I", rng.choice(F32_EDGE_BITS)))[0]
    elif pick == 2:
        v = rng.uniform(-10.0, 10.0)
    elif pick == 3:
        v = rng.uniform(-1e3, 1e3)
    elif pick == 4:
        v = float(rng.randint(-8, 8))
    else:
        v = struct.unpack("<f", struct.pack("<I", rng.getrandbits(32)))[0]
    # A raw 32-bit draw, or the NaN/inf edge bits, is not comparable across
    # the two engines; substitute a finite edge value instead of skipping the
    # draw, so the stream stays deterministic for either mode.
    if finite and not math.isfinite(v):
        return rng.choice(FINITE_F32_POOL)
    return v


def _draw_f64(rng: random.Random, finite: bool = False) -> float:
    pick = rng.randrange(5)
    if pick == 0:
        pool = FINITE_F64_POOL if finite else F64_EDGE_POOL
        return rng.choice(pool)
    if pick == 1:
        v = struct.unpack("<d", struct.pack("<Q", rng.choice(F64_EDGE_BITS)))[0]
    elif pick == 2:
        v = rng.uniform(-1e6, 1e6)
    elif pick == 3:
        # Log-uniform magnitude sweep: hits denormal..huge more usefully
        # than a linear uniform over a human-scale window.
        v = math.copysign(10.0 ** rng.uniform(-38, 308), rng.uniform(-1, 1))
    else:
        v = struct.unpack("<d", struct.pack("<Q", rng.getrandbits(64)))[0]
    if finite and not math.isfinite(v):
        return rng.choice(FINITE_F64_POOL)
    return v


def _draw_u64(rng: random.Random) -> int:
    pick = rng.randrange(4)
    if pick == 0:
        return rng.choice(U64_EDGE_VALUES)
    if pick == 1:
        return rng.getrandbits(64)
    if pick == 2:
        return rng.getrandbits(32)
    return rng.randint(0, 64)


def _draw_ptr_mem(rng: random.Random, length: int, finite: bool = False) -> bytes:
    """Pointee bytes. Half structured (flag-bit sweeps, monotone ramps),
    half raw noise - random coordinates over structured state is the single
    largest source of blind spots, per the Sandustry fixture rules.

    With `finite` the dword lanes are read as f32 and any non-finite lane is
    replaced by a finite edge value: the raw-noise and flag-sweep branches
    both write arbitrary bit patterns, which are NaNs a third of the time in
    the exponent byte.
    """
    mode = rng.randrange(4)
    n4 = length // 4
    pool = FINITE_F32_POOL if finite else F32_EDGE_POOL

    def word(w: int) -> int:
        return _finite_word(w, rng) if finite else w & 0xFFFF_FFFF

    if mode == 0:
        if not finite:
            return bytes(rng.getrandbits(8) for _ in range(length))
        out = b"".join(struct.pack("<I", word(rng.getrandbits(32))) for _ in range(n4))
        return out + bytes(rng.getrandbits(8) for _ in range(length - n4 * 4))
    if mode == 1:
        # Sweep the dword flag field (last dword) through single bits.
        words = [word(rng.getrandbits(32)) for _ in range(n4)]
        if n4 >= 1:
            words[-1] = word(rng.choice([0, 1, 2, 4, 8, 0x80000000, rng.getrandbits(32)]))
        return b"".join(struct.pack("<I", w & 0xFFFF_FFFF) for w in words)
    if mode == 2:
        # Monotone ramp of small floats - the shape wrap/clamp code expects.
        base = rng.uniform(-4.0, 4.0)
        step = rng.uniform(-1.0, 1.0)
        words = [struct.unpack("<I", struct.pack("<f", base + step * i))[0] for i in range(n4)]
        return b"".join(struct.pack("<I", w) for w in words)
    # Structured edge pool per lane.
    out = b""
    for _ in range(n4):
        v = rng.choice(pool)
        out += struct.pack("<f", v)
    return out


def _finite_word(w: int, rng: random.Random) -> int:
    """`w` as a dword of finite f32 lanes: a non-finite f32 is replaced by a
    finite edge value, so a fixture-free float unit's pointer data is usable."""
    v = struct.unpack("<f", struct.pack("<I", w & 0xFFFF_FFFF))[0]
    if math.isfinite(v):
        return w & 0xFFFF_FFFF
    return struct.unpack("<I", struct.pack("<f", rng.choice(FINITE_F32_POOL)))[0]


def generate_args(
    specs: Sequence[UnitArg], seed: int, i: int, finite: bool = False
) -> List[ArgSpec]:
    """Produce the i-th input for a unit. Deterministic in (seed, i).

    `finite` draws only finite f32/f64 operands (see `Unit.finite_operands`);
    the stream is the same shape either way, so a unit's corpus is one seed.
    """
    rng = random.Random((seed << 20) ^ i)
    out: List[ArgSpec] = []
    for s in specs:
        if s.kind == "f32":
            out.append(ArgSpec(kind="f32", value=_draw_f32(rng, finite)))
        elif s.kind == "f64":
            out.append(ArgSpec(kind="f64", value=_draw_f64(rng, finite)))
        elif s.kind == "u64":
            out.append(ArgSpec(kind="u64", bits=_draw_u64(rng)))
        elif s.kind.startswith("ptr"):
            out.append(ArgSpec(kind="ptr", mem=_draw_ptr_mem(rng, s.ptr_len, finite)))
        else:
            raise ValueError(f"unknown kind {s.kind!r}")
    return out


def corpus(
    specs: Sequence[UnitArg], seed: int, n: int, finite: bool = False
) -> Iterator[List[ArgSpec]]:
    for i in range(n):
        yield generate_args(specs, seed, i, finite)


def focused_f32_edge_cases(
    specs: Sequence[UnitArg], finite: bool = False
) -> List[List[ArgSpec]]:
    """A small deterministic set that pins every f32 arg to each edge value
    in isolation (other args at 0.0). Always runs before the random corpus.

    `finite` drops NaN and +-inf from both pools, for a unit whose float
    arithmetic the two engines cannot agree on when a NaN operand appears.
    """
    edge_pool = FINITE_F32_POOL if finite else F32_EDGE_POOL
    pair_pool = (
        tuple(v for v in F32_PAIR_POOL if math.isfinite(v))
        if finite
        else F32_PAIR_POOL
    )
    cases: List[List[ArgSpec]] = []
    for idx, s in enumerate(specs):
        if s.kind != "f32":
            continue
        for v in edge_pool:
            row: List[ArgSpec] = []
            for j, t in enumerate(specs):
                if t.kind == "f32":
                    row.append(ArgSpec(kind="f32", value=v if j == idx else 0.0))
                elif t.kind == "f64":
                    row.append(ArgSpec(kind="f64", value=0.0))
                elif t.kind == "u64":
                    row.append(ArgSpec(kind="u64", bits=0))
                else:
                    row.append(ArgSpec(kind="ptr", mem=b"\x00" * t.ptr_len))
            cases.append(row)
    # And one all-edge-pairs sweep for two-f32 signatures (the wrap shape).
    # The pool includes NaN/inf: the minss/maxss bug class only shows up on
    # (NaN, x) and (inf, x) pairs, which F32_EDGE_POOL[:8] never produced.
    f32_idx = [j for j, t in enumerate(specs) if t.kind == "f32"]
    if len(f32_idx) == 2:
        for a in pair_pool:
            for b in pair_pool:
                row = []
                for j, t in enumerate(specs):
                    if t.kind == "f32":
                        val = a if j == f32_idx[0] else b
                        row.append(ArgSpec(kind="f32", value=val))
                    elif t.kind == "f64":
                        row.append(ArgSpec(kind="f64", value=0.0))
                    elif t.kind == "u64":
                        row.append(ArgSpec(kind="u64", bits=0))
                    else:
                        row.append(ArgSpec(kind="ptr", mem=b"\x00" * t.ptr_len))
                cases.append(row)
    return cases
