"""Inputs for `fn/ZeroFill` (`0x141c23430`).

The leaf takes a destination in `rcx` and a length in `edx` (the low 32 bits of
the declared u64), zeroes `len & ~3` bytes and then `len & 3`, and returns the
destination. The destination pointee is the channel, so it starts as noise: the
bytes past `len` must come back untouched, and a leaf that wrote `len + 1` or
`len - 1` bytes shows it.

The cases pin the two steps: a length of zero (neither step), a multiple of four
(head only), a low-two length (tail only, and the tail's `dst + head`), a mixed
length (both steps), and every length from 0 to 8 so no boundary is guessed. The
buffer is 0x40 bytes, so the `len = 0x40` case writes the whole pointee.
"""

from __future__ import annotations

from typing import List

from emu_oracle import ArgSpec

BUF_LEN = 0x40
# Every byte is its own index, so a write anywhere is visible.
NOISE = bytes(i & 0xFF for i in range(BUF_LEN))

CASES = [0, 4, 3, 7, 1, 2, 5, 6, 8, 0x3F, 0x40, 0x10, 0x3C]


def make_args(i: int):
    return [
        ArgSpec(kind="ptr", mem=NOISE),
        ArgSpec(kind="u64", bits=CASES[i % len(CASES)]),
    ]
