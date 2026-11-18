"""Inputs for `fn/FillBytes` (`0x141c233c0`) and `fn/FillRaw` (`0x142efe940`).

One 24-byte buffer, a fill byte and a length. The lengths straddle the dword
split (`len & 3`) and the buffer's end, which is where the two-step shape shows.
"""

from __future__ import annotations

from emu_oracle import ArgSpec

BUF = bytes(range(0x20, 0x38))  # 24 distinct bytes

ENCODE = [
    # (byte, length)
    (0x00, 24),  # the whole buffer, dword-aligned
    (0xFF, 0),   # nothing
    (0x5A, 1),   # tail only
    (0xA5, 3),   # tail only, the maximum
    (0x7E, 4),   # one dword exactly
    (0x33, 7),   # one dword and a tail
    (0xC3, 23),  # a tail past the last dword
    (0x81, 17),  # odd length
    (0x00, 24),  # the whole buffer, zero
]


def make_args(i: int) -> list[ArgSpec]:
    byte, length = ENCODE[i % len(ENCODE)]
    return [
        ArgSpec(kind="ptr", mem=BUF),
        ArgSpec(kind="u64", bits=byte),
        ArgSpec(kind="u64", bits=length),
    ]
