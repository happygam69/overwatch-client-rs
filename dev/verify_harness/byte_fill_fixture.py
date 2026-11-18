"""Inputs for `fn/ByteFill` (`0x141c233c0`).

The leaf takes a destination in `rcx`, a byte in `dl` and a length in `r8d`,
fills `len & ~3` bytes with the byte repeated as a dword and then the low two
bits from `dst + head`. The destination pointee is the channel and starts as an
index pattern, so the bytes past `len` must come back untouched.

| # | len | byte | what it pins |
|---|---|---|---|
| 0 | 0 | 0xff | neither step runs |
| 1 | 4 | 0xff | the head only |
| 2 | 3 | 0xff | the tail only, at `dst + 0` |
| 3 | 7 | 0x00 | both steps, tail at `dst + 4` |
| 4 | 1 | 0xa5 | one byte |
| 5 | 2 | 0x5a | two bytes |
| 6 | 5 | 0x7f | head plus one |
| 7 | 6 | 0x80 | head plus two |
| 8 | 8 | 0x01 | two dwords |
| 9 | 0x3f | 0xfe | one short of the buffer |
| 10 | 0x40 | 0xff | the whole buffer |
| 11 | 0x10 | 0x00 | a zero byte: the head must still write |
| 12 | 0x3c | 0x11 | a whole number of dwords |
"""

from __future__ import annotations

from typing import List

from emu_oracle import ArgSpec

BUF_LEN = 0x40
NOISE = bytes((i * 7 + 3) & 0xFF for i in range(BUF_LEN))

# (len, byte)
CASES = [
    (0, 0xFF),
    (4, 0xFF),
    (3, 0xFF),
    (7, 0x00),
    (1, 0xA5),
    (2, 0x5A),
    (5, 0x7F),
    (6, 0x80),
    (8, 0x01),
    (0x3F, 0xFE),
    (0x40, 0xFF),
    (0x10, 0x00),
    (0x3C, 0x11),
]


def make_args(i: int):
    length, byte = CASES[i % len(CASES)]
    return [
        ArgSpec(kind="ptr", mem=NOISE),
        ArgSpec(kind="u64", bits=byte),
        ArgSpec(kind="u64", bits=length),
    ]
