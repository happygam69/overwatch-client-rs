"""Inputs for `fn/RelinkFc` (`0x142d19910`) and `fn/RelinkF8` (`0x142d19990`).

One pointee: a 0x28-byte header whose `+0x20` is a reloc to the record array at
`0x100`, then eight 24-byte records. Each record is `(f4, f8, fc)` as `i32` with
`-1` as the null; `+0x00`, `+0x10` and `+0x14` carry a pattern so an untouched
word is visible in the compared bytes.

Every case names the seven link words each function will follow, so the two
units read the *same* block along *different* paths:

| field | who reads it |
|---|---|
| `rec[i].fc` | `relink_fc`: `next` |
| `rec[i].f8` | `relink_f8`: `next` |
| `rec[i].f4` | both: `carried` |
| `rec[next].f8` / `.fc` | `prev`, read before the overwrite |
| `rec[carried].f8` | the branch: equal to `i` picks the `f8` write, else `fc` |

`next` is always a real index: a `-1` there would make the client read `rec[-1]`,
which is outside the pointee and cannot be recorded. `prev` and `carried` are
`-1` in several cases because both leaves test them.

The cases sweep the three decisions in every combination - `prev == -1` and not,
`carried == -1` and not, the backing test matching and not - plus the aliases
that make the write order matter: `next == i`, `carried == i`,
`carried == next`, and `prev == next`.
"""

from __future__ import annotations

from typing import List, Tuple

from emu_oracle import ArgSpec

HEADER = 0x28
ARRAY = 0x100
STRIDE = 0x18
COUNT = 8
BLOCK = ARRAY + STRIDE * COUNT
F4, F8, FC = 0x04, 0x08, 0x0C

Record = Tuple[int, int, int]  # (f4, f8, fc)


def _recs(**kw) -> List[Record]:
    """Build eight records from the links a case names, null elsewhere.

    The writes land in a fixed order, so a case whose links alias (`next == i`,
    `carried == i`, `prev == next`) can contradict itself: the last write to a
    word wins, and a case that expected an earlier value would silently test
    something else. The check at the end turns that into a loud error instead.
    """
    i = kw["i"]
    next_a = kw["next_a"]
    next_b = kw["next_b"]
    carried = kw["carried"]
    recs: List[Record] = [(-1, -1, -1) for _ in range(COUNT)]
    recs[i] = (carried, next_b, next_a)
    if kw.get("prev_a") is not None:
        f4, _f8, fc = recs[next_a]
        recs[next_a] = (f4, kw["prev_a"], fc)
    if kw.get("prev_b") is not None:
        f4, f8, _fc = recs[next_b]
        recs[next_b] = (f4, f8, kw["prev_b"])
    if carried >= 0:
        # the backing test: does rec[carried].f8 name i?
        f4, _f8, fc = recs[carried]
        recs[carried] = (f4, i if kw.get("backing_hits", False) else (i + 1) % COUNT, fc)
    want = (carried, next_b, next_a)
    if recs[i] != want:
        raise ValueError(
            f"case contradicts itself at record {i}: wanted {want}, the aliasing "
            f"writes left {recs[i]}"
        )
    return recs


# (index, records) - one case per decision combination and alias.
CASES: List[Tuple[int, List[Record]]] = [
    # every null: the shortest path
    (0, _recs(i=0, next_a=1, next_b=2, carried=-1, prev_a=None, prev_b=None)),
    # a real prev on the fc path only
    (0, _recs(i=0, next_a=1, next_b=2, carried=-1, prev_a=3, prev_b=None)),
    # a real prev on both paths, different records
    (0, _recs(i=0, next_a=1, next_b=2, carried=-1, prev_a=3, prev_b=4)),
    # carried present, backing test hits on the fc path
    (0, _recs(i=0, next_a=1, next_b=2, carried=5, prev_a=None, prev_b=None,
              backing_hits=True)),
    # carried present, backing test misses
    (0, _recs(i=0, next_a=1, next_b=2, carried=5, prev_a=6, prev_b=7,
              backing_hits=False)),
    # next == i on the fc path: the writes land on the record being read, so the
    # f8 path's `next` is whatever prev_a wrote there
    (2, _recs(i=2, next_a=2, next_b=1, carried=4, prev_a=1, prev_b=6)),
    # next == i on both paths
    (4, _recs(i=4, next_a=4, next_b=4, carried=-1, prev_a=4, prev_b=4)),
    # carried == next on the fc path, so q is next itself
    (1, _recs(i=1, next_a=4, next_b=4, carried=4, prev_a=None, prev_b=1)),
    # carried == i
    (0, _recs(i=0, next_a=3, next_b=1, carried=0, prev_a=5, prev_b=4)),
    # prev == next
    (0, _recs(i=0, next_a=1, next_b=1, carried=2, prev_a=1, prev_b=1,
              backing_hits=True)),
    # the last record, wrapping to the first
    # carried == i on the last record: the backing write owns rec[i].f8
    (7, _recs(i=7, next_a=0, next_b=0, carried=7, prev_a=None, prev_b=None)),
    # everything set: prev, carried and a hit, on the f8 path
    (3, _recs(i=3, next_a=6, next_b=7, carried=5, prev_a=0, prev_b=2,
              backing_hits=True)),
]


def _block(recs: List[Record]) -> Tuple[bytes, Tuple[int, ...]]:
    block = bytearray(BLOCK)
    for k in range(COUNT):
        at = ARRAY + STRIDE * k
        for field, value in zip((F4, F8, FC), recs[k]):
            block[at + field : at + field + 4] = (value & 0xFFFFFFFF).to_bytes(4, "little")
        # never written by either leaf, so the compared bytes prove they stay put
        block[at] = 0xA5
        block[at + 0x10] = 0x5A
        block[at + 0x14] = 0x5A
    # the header's record-array pointer, rebased by the harness
    block[0x20:0x28] = ARRAY.to_bytes(8, "little")
    return bytes(block), (0x20,)


def make_args(i: int):
    index, recs = CASES[i % len(CASES)]
    block, relocs = _block(recs)
    return [
        ArgSpec(kind="ptr", mem=block, relocs=relocs),
        ArgSpec(kind="u64", bits=index),
    ]
