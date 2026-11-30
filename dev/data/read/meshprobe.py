"""Trace the oracle's per-triangle calls for one mesh fixture case."""

import struct
import sys

sys.path.insert(0, r"E:\overwatch-client-rs\dev\verify_harness")

import unicorn
import unicorn.x86_const as x86
import mesh_fixture  # noqa: E402
from emu_oracle import EmuOracle  # noqa: E402

V2B = 0x7FF7C79CED30
TRI_V2B = 0x7FF7C79EE430
IMAGE = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"


def main(argv):
    index = int(argv[0]) if argv else 21
    oracle = EmuOracle(IMAGE)
    log = []
    uc = oracle.uc

    def on_code(uu, addr, size, ud):
        if addr != TRI_V2B:
            return
        rcx = uu.reg_read(x86.UC_X86_REG_RCX)
        rdx = uu.reg_read(x86.UC_X86_REG_RDX)
        r8 = uu.reg_read(x86.UC_X86_REG_R8)
        corners = [
            struct.unpack("<4f", uu.mem_read(rcx + 0x10 * k, 16)) for k in range(3)
        ]
        ids = struct.unpack("<2H", uu.mem_read(rcx + 0x80, 4))
        start = struct.unpack("<4f", uu.mem_read(r8, 16))
        end = struct.unpack("<4f", uu.mem_read(r8 + 0x10, 16))
        motion = struct.unpack("<4f", uu.mem_read(r8 + 0x20, 16))
        exp = struct.unpack("<4f", uu.mem_read(r8 + 0x50, 16))
        count = struct.unpack("<i", uu.mem_read(r8 + 0x38, 4))[0]
        log.append(
            (
                addr,
                rcx,
                ids,
                corners,
                start,
                end,
                motion,
                exp,
                count,
                uu.mem_read(rdx, 0x40),
            )
        )

    uc.hook_add(unicorn.UC_HOOK_CODE, on_code)
    got = oracle.call(V2B, mesh_fixture.make_args(index), ret_kind="void")
    print(f"case {index} ok={got.ok} fault={got.fault}")
    for i, (_a, rcx, ids, corners, start, end, motion, exp, count, out) in enumerate(log):
        print(f"call {i}: rcx={rcx:#x} ids=(0x0000,0x0000) count={count}")
        print(f"  corners={[tuple(round(v, 6) for v in c[:3]) for c in corners]}")
        print(f"  start={tuple(round(v, 6) for v in start[:3])} end={tuple(round(v, 6) for v in end[:3])}")
        print(f"  motion={tuple(round(v, 6) for v in motion[:3])} exp={tuple(round(v, 6) for v in exp[:3])}")
        tri, a, b = struct.unpack_from("<iHH", out, 0x30)
        pt = struct.unpack_from("<4f", out, 0)
        print(f"  out: tri={tri} ids=({a:#06x},{b:#06x}) point={tuple(round(v, 6) for v in pt[:3])}")


if __name__ == "__main__":
    main(sys.argv[1:])
