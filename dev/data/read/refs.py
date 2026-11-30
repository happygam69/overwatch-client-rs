"""Find every way an address is referenced in the flat image.

Usage: python dev/data/read/refs.py 0x142cdf9f2 [more]

Reports, per address:
  * plain 8-byte pointers,
  * 4-byte RVAs (32-bit absolute-in-image addresses),
  * the obfuscated form used by this image's pointer tables
    (add key, ror 0x22, xor key, ror 0x2b -- the idiom seen at the head of
    `0x1420c63b0`), both as a qword and as a dword.

The point is reachability: a function with no `E8` caller can still be reached
through a table, and a table entry may be encoded.
"""
from __future__ import annotations

import struct
import sys

IMAGE = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
BASE = 0x140000000
M = 1 << 64


def rol(v: int, n: int) -> int:
    return ((v << n) | (v >> (64 - n))) & (M - 1)


def ror(v: int, n: int) -> int:
    return ((v >> n) | (v << (64 - n))) & (M - 1)


def decode(e: int) -> int:
    v = (e + 0x1E2421A4798A328) & (M - 1)
    v = ror(v, 0x22)
    v ^= 0xE1379E3CB308170D
    return ror(v, 0x2B)


def encode(p: int) -> int:
    v = rol(p, 0x2B)
    v ^= 0xE1379E3CB308170D
    v = rol(v, 0x22)
    return (v - 0x1E2421A4798A328) & (M - 1)


def hits(data: bytes, pat: bytes) -> list[int]:
    out = []
    i = 0
    while True:
        i = data.find(pat, i)
        if i < 0:
            return out
        out.append(BASE + i)
        i += 1


def main(argv: list[str]) -> int:
    data = open(IMAGE, "rb").read()
    for arg in argv:
        target = int(arg, 0)
        print(f"\n=== {target:#x} (encoded form {encode(target):#018x})")
        for name, pat in (
            ("qword abs", struct.pack("<Q", target)),
            ("dword rva", struct.pack("<I", target - BASE)),
            ("qword rva", struct.pack("<Q", target - BASE)),
            ("qword encoded", struct.pack("<Q", encode(target))),
            ("dword enc.lo", struct.pack("<I", encode(target) & 0xFFFFFFFF)),
        ):
            found = hits(data, pat)
            print(f"  {name:14} {len(found):3}  {[hex(h) for h in found[:8]]}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
