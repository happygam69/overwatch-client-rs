"""Inputs for `fn/BoundedCopy` (`0x141bb83c0`).

The leaf takes a destination, a NUL-terminated source and a u32 bound. The
source must carry its terminator **inside** its pointee (a source with none makes
the client read past the buffer, which the harness rejects), and the bound has to
straddle it, so the cases put the NUL at the start, exactly at the bound, one
past it and beyond.

The destination starts as `0xAA` beyond the bound so the fill's exact extent is
visible, and the source is `0x55` after its terminator so a copy that ran past it
would show.
"""

from __future__ import annotations

from emu_oracle import ArgSpec

DST_LEN = 0x40
SRC_LEN = 0x40

# (source bytes, bound)
CASES = [
    (b"\x00", 0),
    (b"\x00", 8),
    (b"ab\x00", 8),
    (b"ab\x00", 2),
    (b"ab\x00", 3),
    (b"abcdefgh\x00", 4),
    (b"abcdefgh\x00", 8),
    (b"abcdefgh\x00", 9),
    (b"abcdefgh\x00", 0),
    (b"abcdefghijklmnopqrstuvwxyz\x00", 0x20),
    (b"x\x00", 1),
    (b"abcdefgh\x00", 1),
]


def make_args(i: int):
    text, bound = CASES[i % len(CASES)]
    dst = bytes(b"\xaa" * DST_LEN)
    src = text + b"\x55" * (SRC_LEN - len(text))
    return [
        ArgSpec(kind="ptr", mem=dst),
        ArgSpec(kind="ptr", mem=src),
        ArgSpec(kind="u64", bits=bound),
    ]
