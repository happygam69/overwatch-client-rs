"""Inputs for `fn/BitScan` (`0x141b621a0`).

The client takes an object and a flag and answers the index of the first bit
it finds in the object's bit array: the first **set** bit when the flag is
non-zero, the first **clear** bit when it is zero.

The object is 16 bytes: the word array's pointer at `+0x00`, the number of
valid bits at `+0x08` and the enabled flag at `+0x0c`. The array holds
`ceil(bits / 32)` words - and one word even when the count is zero, because
the client's tail reads `array[0]` whatever the count is.

The curated cases sit on the three rules the function is:

1. a disabled object answers `-1`;
2. the last word is masked to the count, so a bit past the count never
   answers, while the earlier words are not masked at all;
3. a count of zero still reads the first word, and answers a bit index from
   it - the client's own quirk.

The sweep after the specials varies the count, the words and the flag.
"""

from __future__ import annotations

import struct
from typing import List

from emu_oracle import ARENA_BASE, ArgSpec

WORDS_AT = 0x0000
OBJ_AT = 0x2000
OBJ_LEN = 0x10


def obj(bit_count: int, enabled: int) -> bytes:
    """The client's object: the array pointer, the bit count, the flag."""
    out = bytearray(OBJ_LEN)
    struct.pack_into("<Q", out, 0x00, ARENA_BASE + WORDS_AT)
    struct.pack_into("<I", out, 0x08, bit_count & 0xFFFF_FFFF)
    struct.pack_into("<I", out, 0x0C, enabled & 0xFFFF_FFFF)
    return bytes(out)


def words(values: List[int]) -> bytes:
    out = bytearray()
    for v in values:
        out.extend(struct.pack("<I", v & 0xFFFF_FFFF))
    return bytes(out)


def word_count(bit_count: int) -> int:
    """The words the client reads: `ceil(bits / 32)`, and one for a count of 0."""
    return max(1, (bit_count + 31) // 32)


# Two words of padding after the ones the client reads. The client reads
# exactly `ceil(bits / 32)` words and never looks further, so the padding
# changes nothing it answers - but a candidate that reads one word too far
# answers from it instead of faulting, which is what the mutation stage needs.
PAD_WORDS = 2


def _case(values: List[int], bit_count: int, enabled: int, want_set: int):
    """The three arguments: the object, the flag, the array the object names.

    The client takes **two** arguments: the object in `rcx` and the flag in
    `rdx` - and it reads the flag as `dl`, the low byte of `rdx`. The array is
    not an argument at all: the object points at it. The harness still needs
    the array's bytes on the candidate side, so it travels in the third
    register (`r8`), which the client never reads.
    """
    assert len(values) == word_count(bit_count), "the array must hold what the client reads"
    padded = values + [0] * PAD_WORDS
    return [
        ArgSpec(kind="ptr", mem=obj(bit_count, enabled), arena_offset=OBJ_AT),
        ArgSpec(kind="u64", bits=want_set),
        ArgSpec(kind="ptr", mem=words(padded), arena_offset=WORDS_AT),
    ]


CURATED = [
    # a disabled object answers -1 whatever the array holds
    ([0, 0], 64, 0, 1),
    # an enabled object with a non-zero flag value still scans
    ([0b1000], 32, 2, 1),
    # the first set bit, in the first word and in the second
    ([0b1000], 32, 1, 1),
    ([0, 0b100], 64, 1, 1),
    # the first clear bit: 0b1011 has bit 2 clear
    ([0b1011], 32, 1, 0),
    ([0xffff_ffff, 0], 64, 1, 0),
    # a word with no interesting bit moves the scan on
    ([0, 0b1], 64, 1, 1),
    # the last word is masked to the count: 33 bits leave only bit 32 valid
    ([0, 0xffff_ffff], 33, 1, 1),
    ([0, 0xffff_ffff], 33, 1, 0),
    # 32 bits: the whole first word is valid
    ([0xffff_ffff], 32, 1, 0),
    ([0xffff_ffff], 32, 1, 1),
    # a count of zero still reads the first word
    ([0], 0, 1, 1),
    ([1], 0, 1, 1),
    ([0], 0, 1, 0),
    # nothing to find at all
    ([0], 32, 1, 1),
    ([0xffff_ffff], 32, 1, 0),
    # the last valid bit of a 33-bit array
    ([0, 0b1], 33, 1, 1),
    # three words: the scan crosses two of them
    ([0, 0, 0b100], 96, 1, 1),
    ([0, 0xffff_ffff, 0], 96, 1, 0),
    # ...and answers from a word *inside the loop*, which is the only place the
    # loop's `word << 5` is observable: word 0 has to be uninteresting for the
    # scan to reach word 1, and every earlier case either answers from word 0 or
    # from the tail word (whose stride is a second instruction). Without these
    # two, a mutant that shifts the loop's word index by 4 or 6 survives.
    ([0, 0b100, 0], 96, 1, 1),
    ([0xffff_ffff, 0, 0], 96, 1, 0),
    ([0, 0xffff_ffff, 0], 96, 1, 1),
]


def _rng(seed: int):
    state = [seed]

    def next_u32() -> int:
        state[0] = (state[0] * 6364136223846793005 + 1442695040888963407) & 0xFFFF_FFFF
        return (state[0] >> 16) & 0xFFFF_FFFF

    return next_u32


def make_args(i: int):
    if i < len(CURATED):
        values, bit_count, enabled, want_set = CURATED[i]
        return _case(values, bit_count, enabled, want_set)
    next_u32 = _rng(0xB17_0000 + (i - len(CURATED)))
    bit_count = next_u32() % 97
    values = [next_u32() for _ in range(word_count(bit_count))]
    enabled = 1 if next_u32() % 4 else 0
    want_set = next_u32() % 2
    return _case(values, bit_count, enabled, want_set)
