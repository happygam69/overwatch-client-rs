"""Inputs for `fn/CopyBytes` (`0x142efe2a0`).

One 32-byte buffer, a destination offset, a source offset and a count. The
forward walk is what makes the overlaps interesting: `dst > src` repeats the
first bytes, `dst < src` repeats the tail, and both differ from `memmove`.
"""

from __future__ import annotations

from emu_oracle import ARENA_BASE, ArgSpec

BUF = bytes(range(0x30, 0x50))  # 32 distinct bytes

# (dst offset, src offset, count)
CASES = (
    (0, 0, 32),   # the whole buffer onto itself
    (0, 0, 0),    # count zero
    (0, 8, 8),    # disjoint
    (0, 1, 15),   # overlap downwards: the tail repeats
    (0, 4, 20),   # overlap downwards, most of the buffer
    (0, 30, 2),   # the source ends at the last byte
)


def make_args(i: int) -> list[ArgSpec]:
    _dst, src, count = CASES[i % len(CASES)]
    # The ABI is rcx=dst, rdx=src, r8=count. The destination is the pointee, so
    # it sits at the arena's base and only the source offset varies; the client
    # takes absolute addresses and the probe turns them back.
    return [
        ArgSpec(kind="ptr", mem=BUF),
        ArgSpec(kind="u64", bits=ARENA_BASE + src),
        ArgSpec(kind="u64", bits=count),
    ]
