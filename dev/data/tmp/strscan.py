"""Throwaway: dump every printable run (>=5 chars) of the flat module image
with its virtual address. offset == VA - 0x140000000."""
import re
import sys

IMAGE = "dev/data/offline_recover/module_offline.bin"
BASE = 0x140000000

pat = re.compile(sys.argv[1].encode() if len(sys.argv) > 1 else b".", re.I)
data = open(IMAGE, "rb").read()
run = re.compile(rb"[\x20-\x7e]{5,}")
n = 0
for m in run.finditer(data):
    if pat.search(m.group()):
        print(f"0x{BASE + m.start():x}\t{m.group().decode('ascii', 'replace')}")
        n += 1
        if n > 4000:
            print("... truncated")
            break
print(f"# {n} runs", file=sys.stderr)
