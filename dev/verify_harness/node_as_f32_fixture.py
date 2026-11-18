"""Inputs for `fn/NodeAsF32` (`0x14193e940`).

The cases live in `kind_value_fixture`; this module only fixes the argument
kinds. The leaf reads its default from `xmm1`, which the ABI slot rule gives to
the **second** declared argument, so the default is declared second as an `f32`.
"""

from __future__ import annotations

from emu_oracle import ArgSpec
from kind_value_fixture import build

DEFAULT: float = 3.25


def make_args(i: int):
    block, relocs = build(i)
    return [
        ArgSpec(kind="ptr", mem=block, relocs=tuple(relocs)),
        ArgSpec(kind="f32", value=DEFAULT),
    ]
