"""Dump the client's BVH builder output for one fixture case."""

import struct
import sys

sys.path.insert(0, r"E:\overwatch-client-rs\dev\verify_harness")

import bvh_fixture  # noqa: E402
from emu_oracle import EmuOracle  # noqa: E402
from runner import load_unit  # noqa: E402

IMAGE = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
UNIT = r"E:\overwatch-client-rs\dev\verify_harness\units\fn-BuildBvh.json"
BASE = 0x2_0000_0000


def main(argv):
    index = int(argv[0]) if argv else 0
    unit = load_unit(UNIT)
    oracle = EmuOracle(IMAGE)
    args = bvh_fixture.make_args(index)
    got = oracle.call(unit.address_v2b, args, ret_kind="u64")
    count = args[2].bits
    print(f"case {index} faces={count} ok={got.ok} ret={got.ret_bits:#x}")
    # the node array is the last ptr arg's pointee
    nodes = None
    for a in args:
        if a.kind == "ptr" and len(a.mem) == (2 * count - 1) * 0x50:
            nodes = a
    assert nodes is not None
    raw = bytes(oracle.uc.mem_read(BASE + nodes.arena_offset, len(nodes.mem)))
    state = bytes(oracle.uc.mem_read(BASE + bvh_fixture.STATE_AT, 0x40))
    used = struct.unpack_from("<i", state, 0x38)[0]
    print(f"used={used}")
    faces_at = bvh_fixture.FACES_AT
    for slot in range(count):
        at = faces_at + slot * 0x60
        ident = struct.unpack_from("<H", raw_face := bytes(oracle.uc.mem_read(BASE + at, 0x60)), 0x54)[0]
        bucket = struct.unpack_from("<i", raw_face, 0x30)[0]
        low = struct.unpack_from("<f", raw_face, 0x00)[0]
        high = struct.unpack_from("<f", raw_face, 0x10)[0]
        print(f"face {slot:2d}: id={ident:#06x} bucket={bucket:3d} x=[{low:.4f},{high:.4f}]")
    for slot in range(used):
        at = slot * 0x50
        f = lambda o: struct.unpack_from("<f", raw, at + o)[0]
        i = lambda o: struct.unpack_from("<i", raw, at + o)[0]
        q = lambda o: struct.unpack_from("<4f", raw, at + o)
        print(
            f"node {slot:2d}: axis={i(0x30):2d} count={i(0x3c):2d} "
            f"first={i(0x34):3d} second={i(0x38):3d} height={i(0x40)} "
            f"face_ptr={struct.unpack_from('<Q', raw, at + 0x28)[0] - BASE: #x} "
            f"ids={struct.unpack_from('<H', raw, at + 0x44)[0]:#06x}"
        )
        print(f"           min={tuple(round(v,4) for v in q(0x00))} max={tuple(round(v,4) for v in q(0x10))}")


if __name__ == "__main__":
    main(sys.argv[1:])
