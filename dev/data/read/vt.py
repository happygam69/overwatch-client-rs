"""Dump a vtable/qword table from the offline image.

Usage: python dev/data/read/vt.py 0x1433632e0 32
"""
import struct
import sys

IMAGE = r"E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin"
BASE = 0x140000000
data = open(IMAGE, "rb").read()
start = int(sys.argv[1], 0)
count = int(sys.argv[2], 0) if len(sys.argv) > 2 else 16
for i in range(count):
    at = start - BASE + i * 8
    v = struct.unpack_from("<Q", data, at)[0]
    print(f"+{i*8:#04x}  {v:#018x}")
