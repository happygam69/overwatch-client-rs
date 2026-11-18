"""Inputs for `fn/ReadComponentVec3` (`0x140cade80`).

Three pointees: the reader at `0x00` (word pointer at `+0x00` as a reloc to
`0x40`, the live window at `+0x08`, the total at `+0x18`, the position at
`+0x1c`), the 12-byte input vector, and the 12-byte out the client writes.

A case is `(pos, total, flags, has_group, input, seq)`, and `seq` spells the bit
stream the reader will consume from `pos` as `(value, width)` pairs, so the
fixture does not have to know which of the three components the flags select.

| # | pos/total | flags | group | what it pins |
|---|---|---|---|---|
| 0 | 0/128 | 0 | 0 | no group byte: three plain 8-bit components |
| 1 | 0/64 | 0 | 1 | group bit clear: the input comes back |
| 2 | 0/0 | 0 | 1 | `pos >= total` at the group bit: the input comes back |
| 3 | 0/128 | 0 | 1 | group bit set, no component bit: all three still decode |
| 4 | 0/64 | 0x10 | 1 | x only: y and z are zeroed with `0.0` |
| 5 | 0/64 | 0x30 | 1 | `0x10` is tested before `0x20`: still x only |
| 6 | 0/64 | 0x20 | 1 | y only |
| 7 | 0/64 | 0x60 | 1 | `0x20` is tested before `0x40`: still y only |
| 8 | 0/64 | 0x40 | 1 | z only |
| 9 | 0/64 | 0x70 | 1 | all three bits set: x wins |
| 10 | 0/64 | 0x50 | 1 | `0x10` and `0x40` without `0x20`: x |
| 11 | 0/64 | 0x10 | 1 | the second bit clear: the single form is not taken |
| 12 | 0/1 | 0x10 | 1 | the second gate `pos >= total`: all three, each answering its input |
| 13 | 63/200 | 0 | 1 | the group bit at 63: the inline read reloads word 1 |
| 14 | 63/64 | 0 | 1 | the same read with no second word: no reload |
| 15 | 62/200 | 0x10 | 1 | the second group bit at 63, reloading word 1 |
| 16 | 62/64 | 0x10 | 1 | the second group bit with no second word |
| 17 | 0/64 | 0x100 | 0x100 | only the low byte is tested, both times: no group bit, no component bit |
| 18 | 0/64 | 2 | 0 | `flags & 3` = 2: x takes the 7-bit table, y and z keep mask 0 |
| 19 | 0/128 | 1 | 1 | `flags & 3` = 1: the fine scale with the 8-bit table |
| 20 | 0/128 | 4 | 1 | `flags & 5` = 4 reaches y with bit 2 set: the 7-bit table |
| 21 | 0/128 | 0x48 | 1 | z only, and `flags & 9` = 8: the 7-bit table on bit 3 |
| 22 | 0/64 | 0x70 | 1 | x only, with a negative 8-bit field |
| 23 | 0/128 | 0 | 1 | group bit set, three fields that each answer their input |
| 24 | 0/256 | 4 | 1 | the 10- and 24-bit buckets beside a 7-bit y |
| 25 | 0/256 | 0 | 0 | a 32-bit fallback, then two more fields |
| 26 | 0/128 | 0x80 | 1 | bit 7 is outside `0x70`: still three components |
"""

from __future__ import annotations

import struct
from typing import List, Sequence, Tuple

from emu_oracle import ArgSpec

WORDS = 0x40
N_WORDS = 4
BLOCK = WORDS + 8 * N_WORDS

# One component stream: its own has-delta bit, the bucket bits, then the field.
def W8(value: int) -> List[Tuple[int, int]]:
    return [(1, 1), (1, 1), (value, 8)]


def W7(value: int) -> List[Tuple[int, int]]:
    return [(1, 1), (1, 1), (value, 7)]


def W10(value: int) -> List[Tuple[int, int]]:
    return [(1, 1), (0, 1), (1, 1), (value, 10)]


def W24(value: int) -> List[Tuple[int, int]]:
    return [(1, 1), (0, 1), (0, 1), (1, 1), (value, 24)]


def W32(value: int) -> List[Tuple[int, int]]:
    return [(1, 1), (0, 1), (0, 1), (0, 1), (value, 32)]


STILL = [(0, 1)]

CASES: List[Tuple[int, int, int, int, Tuple[float, float, float], List[Tuple[int, int]]]] = [
    # flags 0: every component gets mask 0 -> the 8-bit table, the 1/256 scale
    (0, 128, 0, 0, (0.0, 0.0, 0.0), W8(5) + W8(6) + W8(7)),
    (0, 64, 0, 1, (1.5, -2.5, 3.25), [(0, 1)]),
    (0, 0, 0, 1, (1.5, -2.5, 3.25), [(0, 1)]),
    (0, 128, 0, 1, (0.0, 0.0, 0.0), [(1, 1)] + W8(5) + W8(0x80) + W8(0xFF)),
    # the single-component form: 0x10, then 0x20, then 0x40
    (0, 64, 0x10, 1, (0.0, 0.0, 0.0), [(1, 1), (1, 1)] + W8(0x80)),
    (0, 64, 0x30, 1, (0.0, 0.0, 0.0), [(1, 1), (1, 1)] + W8(5)),
    (0, 64, 0x20, 1, (0.0, 0.0, 0.0), [(1, 1), (1, 1)] + W8(0x40)),
    (0, 64, 0x60, 1, (0.0, 0.0, 0.0), [(1, 1), (1, 1)] + W8(6)),
    (0, 64, 0x40, 1, (0.0, 0.0, 0.0), [(1, 1), (1, 1)] + W8(9)),
    (0, 64, 0x70, 1, (0.0, 0.0, 0.0), [(1, 1), (1, 1)] + W8(3)),
    (0, 64, 0x50, 1, (0.0, 0.0, 0.0), [(1, 1), (1, 1)] + W8(4)),
    # the two ways the single form is not taken
    (0, 128, 0x10, 1, (0.0, 0.0, 0.0), [(1, 1), (0, 1)] + W8(5) + W8(6) + W8(7)),
    (0, 1, 0x10, 1, (7.0, 8.0, 9.0), [(1, 1)]),
    # the group read and the second group read, at a word boundary
    (63, 200, 0, 1, (0.0, 0.0, 0.0), [(1, 1)] + W8(5) + W8(6) + W8(7)),
    (63, 64, 0, 1, (0.0, 0.0, 0.0), [(1, 1)]),
    (62, 200, 0x10, 1, (0.0, 0.0, 0.0), [(1, 1), (1, 1)] + W8(0x80)),
    (62, 64, 0x10, 1, (0.0, 0.0, 0.0), [(1, 1)]),
    # only the low byte is tested, twice: 0x100 has no bit at all
    (0, 64, 0x100, 0x100, (2.0, 3.0, 4.0), [(0, 1)] + W8(1) + W8(2) + W8(3)),
    # the per-component masks: 3 keeps bit 0, 5 keeps bits 0 and 2, 9 bits 0 and 3
    (0, 64, 2, 0, (0.0, 0.0, 0.0), W7(0x40) + W8(1) + W8(2)),
    (0, 128, 1, 1, (0.0, 0.0, 0.0), [(1, 1)] + W8(3) + W8(4) + W8(5)),
    (0, 128, 4, 1, (0.0, 0.0, 0.0), [(1, 1)] + W8(3) + W7(0x40) + W8(5)),
    (0, 128, 0x48, 1, (0.0, 0.0, 0.0), [(1, 1), (1, 1)] + W7(0x7F)),
    (0, 64, 0x70, 1, (0.0, 0.0, 0.0), [(1, 1), (1, 1)] + W8(0xC0)),
    (0, 128, 0, 1, (3.0, 4.0, 5.0), [(1, 1)] + STILL + STILL + STILL),
    # the wide buckets, reached with flags 4 (component 0 keeps mask 0)
    (0, 256, 4, 1, (0.0, 0.0, 0.0), [(1, 1)] + W10(0x1FF) + W7(0x40) + W24(0x007FFFFF)),
    (0, 256, 0, 0, (0.0, 0.0, 0.0), W32(0x12345678) + W8(0) + W10(0x200)),
    # bit 7 is outside `flags & 0x70`, so it must not open the single form
    (0, 128, 0x80, 1, (0.0, 0.0, 0.0), [(1, 1)] + W8(5) + W8(6) + W8(7)),
]

def _bits_to_words(bits: List[int]) -> List[int]:
    words = [0] * N_WORDS
    for index, bit in enumerate(bits):
        if bit:
            words[index // 64] |= 1 << (index % 64)
    return words


def make_args(i: int):
    pos, total, flags, has_group, input, seq = CASES[i % len(CASES)]
    bits = [0] * max(pos + sum(width for _, width in seq), 1)
    at = pos
    for value, width in seq:
        for k in range(width):
            bits[at + k] = (value >> k) & 1
        at += width
    words = _bits_to_words(bits)

    block = bytearray(BLOCK)
    block[0x00:0x08] = WORDS.to_bytes(8, "little")
    live = words[pos // 64] if (pos // 64) < N_WORDS else 0
    block[0x08:0x10] = live.to_bytes(8, "little")
    block[0x18:0x1C] = total.to_bytes(4, "little")
    block[0x1C:0x20] = pos.to_bytes(4, "little")
    for k, w in enumerate(words):
        block[WORDS + 8 * k : WORDS + 8 * k + 8] = w.to_bytes(8, "little")

    packed = bytearray(12)
    for lane, value in enumerate(input):
        packed[lane * 4 : lane * 4 + 4] = struct.pack("<f", value)
    return [
        ArgSpec(kind="ptr", mem=bytes(block), relocs=(0x00,)),
        ArgSpec(kind="ptr", mem=bytes(packed)),
        ArgSpec(kind="ptr", mem=bytes(12)),
        ArgSpec(kind="u64", bits=flags),
        ArgSpec(kind="u64", bits=has_group),
    ]
