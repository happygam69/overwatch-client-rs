"""Report the mesh sweep's uncovered conditional branches for the fixture cases."""

import sys

sys.path.insert(0, r"E:\overwatch-client-rs\dev\verify_harness")

import capstone  # noqa: E402

import coverage  # noqa: E402
import mesh_fixture  # noqa: E402
from emu_oracle import EmuOracle  # noqa: E402

V2B = 0x7FF7C79CED30
IMAGE = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
WINDOW = 0x977


def main():
    oracle = EmuOracle(IMAGE)
    tracker = coverage.BranchTracker(oracle, V2B, window=WINDOW)
    try:
        for index in range(len(mesh_fixture.CASES)):
            tracker.begin_call()
            oracle.call(V2B, mesh_fixture.make_args(index), ret_kind="void")
        result = tracker.result(unreachable=[])
    finally:
        tracker.close()
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_64)
    off = V2B - oracle.base
    code = bytes(oracle.image[off : off + WINDOW])
    print(f"coverage {result.coverage:.1f}%  hit {result.hit}/{result.total}")
    for site in sorted(result.missed):
        seen = tracker.edges.get(site, set())
        text = []
        for insn in md.disasm(code[site - V2B : site - V2B + 16], site):
            text.append(f"{insn.mnemonic} {insn.op_str}")
        print(f"  {site:#x} edges={[hex(a) for a in seen]}  {text[0] if text else '?'}")


if __name__ == "__main__":
    main()
