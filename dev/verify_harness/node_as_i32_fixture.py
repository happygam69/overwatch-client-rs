"""Inputs for `fn/NodeAsI32` (`0x14193ef80`).

The cases live in `kind_value_fixture`; this module only fixes the argument
kinds. The leaf reads its default from `edx`, the second integer slot, so the
default is declared second as a `u64` and the body reads its low 32 bits.
"""

from __future__ import annotations

from emu_oracle import ArgSpec
from kind_value_fixture import build

DEFAULT: int = 0x1234


def make_args(i: int):
    block, relocs = build(i)
    return [
        ArgSpec(kind="ptr", mem=block, relocs=tuple(relocs)),
        ArgSpec(kind="u64", bits=DEFAULT),
    ]
