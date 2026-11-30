"""Compare the mesh walk case by case: the oracle at 0x142caed30 against the
verify_probe `mesh_sweep` entry. Prints the published out block of each side.

Run from the repo root: `python dev/data/read/meshdebug.py [case...]`.
"""

import struct
import subprocess
import sys

sys.path.insert(0, r"E:\overwatch-client-rs\dev\verify_harness")

import mesh_fixture  # noqa: E402
from emu_oracle import EmuOracle  # noqa: E402

V2B = 0x7FF7C79CED30
IMAGE = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
PROBE = r"E:\overwatch-client-rs\target\verify_probe\ow-sim\release\verify_probe.exe"

OUT_LEN = 68


def quad(values):
    return " ".join(f"{struct.unpack('<I', struct.pack('<f', v))[0]:08x}" for v in values)


def decode(blob):
    if blob is None or len(blob) < OUT_LEN:
        return "<none>"
    point = struct.unpack("<4f", blob[0:16])
    normal = struct.unpack("<4f", blob[16:32])
    fraction = struct.unpack("<4f", blob[32:48])
    tri = struct.unpack("<i", blob[48:52])[0]
    ids = struct.unpack("<HH", blob[52:56])
    mark = struct.unpack("<H", blob[56:58])[0]
    internals, leaves = struct.unpack("<ii", blob[60:68])
    return (
        f"tri={tri:3d} ids=({ids[0]:#06x},{ids[1]:#06x}) mark={mark:#06x}\n"
        f"      point=({point[0]:.6f},{point[1]:.6f},{point[2]:.6f},{point[3]:.6f})\n"
        f"      normal=({normal[0]:.6f},{normal[1]:.6f},{normal[2]:.6f}) "
        f"fraction=({fraction[0]:.6f},{fraction[1]:.6f},{fraction[2]:.6f},{fraction[3]:.6f})\n"
        f"      internals={internals} leaves={leaves}"
    )


def main(argv):
    oracle = EmuOracle(IMAGE)
    probe = subprocess.Popen(
        [PROBE], stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=None, text=True
    )
    want = {int(a) for a in argv} if argv else None
    total = len(mesh_fixture._cases())
    bad = 0
    for index in range(total):
        if want is not None and index not in want:
            continue
        args = mesh_fixture.make_args(index)
        got = oracle.call(V2B, args, ret_kind="void")
        if not got.ok:
            print(f"case {index}: oracle fault {got.fault}")
            bad += 1
            continue
        o_out = got.pointee_after[592 : 592 + OUT_LEN]

        parts = ["call", "mesh_sweep", str(len(args))]
        for a in args:
            relocs = ",".join(str(o) for o in a.relocs) if a.relocs else "-"
            guest = f"{a.guest:x}" if getattr(a, "guest", None) is not None else "-"
            parts += ["ptr", a.mem.hex() if a.mem else "-", relocs, guest]
        probe.stdin.write(" ".join(parts) + "\n")
        probe.stdin.flush()
        toks = probe.stdout.readline().strip().split(" ")
        if toks[0] != "ok":
            print(f"case {index}: probe fault {toks[1:]}")
            bad += 1
            continue
        c_out = None
        oi = 2
        for a in args:
            if a.kind != "ptr":
                continue
            blob = b"" if toks[oi] == "-" else bytes.fromhex(toks[oi])
            if a.mem and a.mem is args[1].mem:
                c_out = blob
            oi += 1
        if o_out is None or c_out is None:
            print(f"case {index}: missing out pointee")
            bad += 1
            continue
        same = o_out[:OUT_LEN] == c_out[:OUT_LEN]
        bad += 0 if same else 1
        print(f"case {index}: {'MATCH' if same else 'DIFFER'}")
        print(f"  oracle:\n      {decode(o_out)}")
        if not same:
            print(f"  candidate:\n      {decode(c_out)}")
    probe.stdin.close()
    probe.wait()
    print(f"\n{bad} differing of {total} cases")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
