"""Dump a Ghidra function's decompiled code to dev/data/read/out/.

Usage: python dev/data/read/dump.py 0x141ff54e0 [more addresses]
Writes dev/data/read/out/<addr>.c. Never tracked (dev/*/ is gitignored).
"""

import json
import os
import subprocess
import sys

BASE = "http://127.0.0.1:8089"
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "out")


def call(path, body):
    out = subprocess.run(
        ["curl", "-s", "--max-time", "300", "-X", "POST",
         "-H", "Content-Type: application/json",
         "--data-binary", json.dumps(body), BASE + path],
        capture_output=True, text=True,
    )
    return json.loads(out.stdout)


def main(argv):
    os.makedirs(OUT, exist_ok=True)
    for arg in argv:
        res = call("/get_functions", {
            "functions": arg,
            "fields": "decompiled_code,signature,callers,callees",
            "program": "Overwatch.exe",
        })
        fn = res.get("functions", {}).get(arg)
        if fn is None:
            print(f"{arg}: {json.dumps(res)[:600]}")
            continue
        path = os.path.join(OUT, f"{arg}.c")
        with open(path, "w", encoding="utf-8") as handle:
            handle.write(f"// {fn.get('name')} {fn.get('signature')}\n")
            handle.write(f"// size {fn.get('size')}\n")
            handle.write("// callers: " + json.dumps(fn.get("callers")) + "\n")
            handle.write("// callees: " + json.dumps(fn.get("callees")) + "\n\n")
            handle.write(fn.get("decompiled_code") or "")
        print(f"{arg}: {path} ({len(fn.get('decompiled_code') or '')} bytes)")


if __name__ == "__main__":
    main(sys.argv[1:])
