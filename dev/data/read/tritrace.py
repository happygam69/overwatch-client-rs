"""Dump the oracle's executed instruction addresses for a triangle case."""

import sys

sys.path.insert(0, r"E:\overwatch-client-rs\dev\verify_harness")

import unicorn  # noqa: E402

import triangle_fixture  # noqa: E402
from emu_oracle import EmuOracle  # noqa: E402

V2B = 0x7FF7C79F56E0
IMAGE = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"


def main(argv):
    case = int(argv[0]) if argv else 0
    oracle = EmuOracle(IMAGE)
    uc = oracle.uc
    seen = []

    def on_code(uu, addr, size, ud):
        if V2B <= addr < V2B + 0x300:
            if not seen or seen[-1] != addr:
                seen.append(addr)

    uc.hook_add(unicorn.UC_HOOK_CODE, on_code)
    got = oracle.call(V2B, triangle_fixture.make_args(case), ret_kind="u64")
    print(f"case {case} ok={got.ok} fault={got.fault} ret={got.ret_bits:#x}")
    for addr in seen:
        print(f"  +0x{addr - V2B:03x}")


if __name__ == "__main__":
    main(sys.argv[1:])
