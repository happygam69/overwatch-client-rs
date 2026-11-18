"""Inputs for `fn/ReadBits` (`0x1406232f0`).

One pointee: the reader at `0x00` (word pointer at `+0x00` as a reloc to `0x40`,
the live window at `+0x08`, the total at `+0x18`, the position at `+0x1c`), then
four words at `0x40`.

| # | position / count / total | what it holds |
|---|---|---|
| 0 | 0 / 0 / 64 | a zero count answers 0 and does not advance |
| 1 | 64 / 4 / 64 | `pos == total`: spent, answers 0 |
| 2 | 65 / 4 / 64 | `pos > total`: the unsigned compare is the same test |
| 3 | 0 / 1 / 64 | the smallest read |
| 4 | 0 / 8 / 64 | inside the first word |
| 5 | 32 / 8 / 256 | inside a word, mid-way |
| 6 | 56 / 8 / 256 | across the first boundary |
| 7 | 63 / 1 / 256 | the last bit of a word, no reload possible |
| 8 | 63 / 2 / 256 | one bit here, one there |
| 9 | 0 / 64 / 256 | a whole word |
| 10 | 4 / 64 / 256 | a whole word from an offset |
| 11 | 60 / 64 / 256 | 4 + 60 across the boundary |
| 12 | 0 / 128 / 256 | wider than a word: the shift count wraps |
| 13 | 0 / 96 / 256 | 64 + 32 |
| 14 | 60 / 8 / 64 | the second index is out of range: zero-filled half |
| 15 | 60 / 8 / 128 | the same, with a real second word |
| 16 | 0 / 64 / 64 | ends past the last word, so the window is left stale |
| 17 | 1 / 70 / 512 | a big request from a bit offset |
| 18 | 100 / 40 / 200 | a request that runs past the total: still answers what it can see |
| 19 | 0 / 0xFFFF_FFFF / 256 | an absurd count: the shifts wrap hard |

The window the fixture stores is the word the position sits in, which is the
state a reader that has just been positioned would hold.
"""

from __future__ import annotations

from typing import List, Tuple

from emu_oracle import ArgSpec

WORDS = 0x40
BLOCK = 0x60
PATTERN = [0xDEAD_BEEF_1234_5678, 0x0123_4567_89AB_CDEF, 0xF0F0_0F0F_AAAA_5555, 0x8000_0000_0000_0001]

# (position, count, total, words)
CASES: List[Tuple[int, int, int, List[int]]] = [
    (0, 0, 64, PATTERN[:1]),
    (64, 4, 64, PATTERN[:1]),
    (65, 4, 64, PATTERN[:1]),
    (0, 1, 64, PATTERN[:1]),
    (0, 8, 64, PATTERN[:1]),
    (32, 8, 256, PATTERN[:1]),
    (56, 8, 256, PATTERN[:2]),
    (63, 1, 256, PATTERN[:2]),
    (63, 2, 256, PATTERN[:2]),
    (0, 64, 256, PATTERN[:1]),
    (4, 64, 256, PATTERN[:2]),
    (60, 64, 256, PATTERN[:2]),
    (0, 128, 256, PATTERN[:2]),
    (0, 96, 256, PATTERN[:2]),
    (60, 8, 64, PATTERN[:2]),
    (60, 8, 128, PATTERN[:2]),
    (0, 64, 64, PATTERN[:2]),
    (1, 70, 512, PATTERN[:4]),
    (100, 40, 200, PATTERN[:4]),
    (0, 0xFFFFFFFF, 256, PATTERN[:2]),
    # a total that is not a multiple of 64: ceil(total/64) is where the rounding
    # shows, and a second word is present so a wrong bound reads a real value
    (60, 8, 65, PATTERN[:2]),
    # index == ceil(total/64) exactly: the `>=` and the `>` differ only here
    (128, 70, 130, PATTERN[:4]),
    (0, 70, 129, PATTERN[:4]),
    (192, 70, 193, PATTERN[:4]),
    # total exactly two words and a read that ends on the second: ceil(total/64)
    # has to be 2 here, which is what the three rounding mutants get wrong
    (0, 64, 128, PATTERN[:2]),
    # total 129 is the residue where the rounding really rounds: a read from word
    # 1 ending on word 2 must still load it
    (64, 64, 129, PATTERN[:4]),
]


def make_args(i: int):
    pos, count, total, words = CASES[i % len(CASES)]
    block = bytearray(BLOCK + 8 * len(words))
    block[0x00:0x08] = WORDS.to_bytes(8, "little")
    live = words[pos >> 6] if (pos >> 6) < len(words) else 0
    block[0x08:0x10] = live.to_bytes(8, "little")
    block[0x18:0x1C] = total.to_bytes(4, "little")
    block[0x1C:0x20] = pos.to_bytes(4, "little")
    for k, w in enumerate(words):
        block[WORDS + 8 * k : WORDS + 8 * k + 8] = w.to_bytes(8, "little")
    return [
        ArgSpec(kind="ptr", mem=bytes(block), relocs=(0x00,)),
        ArgSpec(kind="u64", bits=count),
    ]
