"""Byte-scan for `cmp r16, 0xff` forms, the 0xFF separator test in an index run.

Usage: python dev/data/read/scansep.py
"""

import struct

IMAGE = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
BASE = 0x140000000

PATTERNS = {
    "cmp ax, 0xff": bytes.fromhex("663dff00"),
    "cmp ax, 0xff (81)": bytes.fromhex("6681f8ff00"),
    "cmp ax, -1": bytes.fromhex("6683f8ff"),
    "cmp word [r], 0xff": bytes.fromhex("6681"),  # too broad, handled below
}


def main():
    with open(IMAGE, "rb") as handle:
        image = handle.read()
    for label, needle in PATTERNS.items():
        if label == "cmp word [r], 0xff":
            continue
        hits = []
        start = 0
        while True:
            i = image.find(needle, start)
            if i < 0:
                break
            hits.append(BASE + i)
            start = i + 1
        print(f"{label}: {len(hits)} site(s)")
        for site in hits[:40]:
            print(f"  {site:#x}")


if __name__ == "__main__":
    main()
