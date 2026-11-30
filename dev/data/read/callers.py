"""Find direct callers of an image address by scanning for `E8 rel32` bytes.

Usage: python dev/data/read/callers.py 0x142cf23c0 [more...]
"""

import csv
import struct
import sys

IMAGE = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
NAMES = r"E:\overwatch-client-rs\docs\function-names.csv"
BASE = 0x140000000


def load() -> bytes:
    with open(IMAGE, "rb") as handle:
        return handle.read()


def names() -> dict:
    table = {}
    try:
        with open(NAMES, newline="", encoding="utf-8") as handle:
            for row in csv.DictReader(handle):
                key = row.get("address") or ""
                name = row.get("name") or ""
                try:
                    table[int(key, 0)] = name
                except ValueError:
                    continue
    except FileNotFoundError:
        pass
    return table


def callers(image: bytes, target: int) -> list:
    out = []
    needle = b"\xe8"
    start = 0
    while True:
        i = image.find(needle, start)
        if i < 0:
            break
        start = i + 1
        if i + 5 > len(image):
            break
        rel = struct.unpack_from("<i", image, i + 1)[0]
        site = BASE + i
        if site + 5 + rel == target:
            out.append(site)
    return out


def main(argv):
    image = load()
    table = names()
    for arg in argv:
        target = int(arg, 0)
        label = table.get(target, "")
        hits = callers(image, target)
        print(f"{target:#x} {label}: {len(hits)} caller(s)")
        for site in hits:
            print(f"  call at {site:#x}")


if __name__ == "__main__":
    main(sys.argv[1:])
