"""Decode the image's XOR-obfuscated strings, and search them by regex.

    python dev/strscan.py                  # decode every string -> dev/data/strings.txt
    python dev/strscan.py EnableProxy      # print the strings a regex matches
    python dev/strscan.py '(?i)retarget'   # the regex is Python's `re`
    python dev/strscan.py --image <path>   # a different flat image

**Why this tool exists.** Every config-variable name, its description, and
every `AnimGameData …` error message in this image is stored **XOR-obfuscated**
and decoded in place on first use. A plain string search therefore returns
nothing for them - `python dev/fn.py find EnableProxyRetarget` says "no string
matching" even though the client registers exactly that variable. This is the
tool that closes that hole: it decodes the whole image in about four seconds
and 55,503 strings come out.

**The record** (also in [`docs/formats/values.md`](../docs/formats/values.md),
measured from `ValueToText` `0x14193f560` and confirmed on
`RegisterFirstPersonClipPlanes` `0x14096c290`):

```text
+0x00  8   key
+0x08  4   length in bits 0..23, the "already decoded" flag in bits 24..31
+0x0c  n   ciphertext,  plain[i] = cipher[i] ^ key[i & 7]
```

The key is **per string**, not global, so the blob cannot be found by its bytes
- only by its shape, which is what this scan does: a `0x01` flag byte, a length
that fits, and a plaintext that decodes to printable ASCII. A string the client
has already decoded in the file is plain text and needs no tool (`fn.py find`
finds those); this scan skips them because their flag byte is `0`.

**What to do with a hit.** The address printed is the **ciphertext**, which is
also the string the client passes to its registrar, so it is a stable citation:
`python dev/rip_refs.py <addr>` gives the registrar call site. The record's key
starts 12 bytes before it.

Read-only: it opens the flat image and writes its dump under the git-ignored
`dev/data/`.
"""

from __future__ import annotations

import pathlib
import re
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
IMAGE = ROOT / "dev" / "data" / "offline_recover" / "module_offline.bin"
DUMP = ROOT / "dev" / "data" / "strings.txt"
BASE = 0x140000000

# Shortest string worth reporting: the vocabulary includes "%d" and "0", so 4
# would lose real entries; 3 is the sweet spot between noise and coverage.
MIN_LEN = 3
MAX_LEN = 400
PRINTABLE = frozenset(range(0x20, 0x7F)) | {0x09, 0x0A}


def decode(img: bytes) -> list[tuple[int, str]]:
    """Every obfuscated record whose plaintext is printable ASCII."""
    found: list[tuple[int, str]] = []
    limit = len(img)
    for flag in range(11, limit):
        if img[flag] != 0x01:
            continue
        head = flag - 11
        length = img[head + 8] | (img[head + 9] << 8) | (img[head + 10] << 16)
        if not (MIN_LEN <= length <= MAX_LEN) or head + 12 + length > limit:
            continue
        key = img[head : head + 8]
        text = bytes(
            c ^ key[i & 7] for i, c in enumerate(img[head + 12 : head + 12 + length])
        )
        if any(b not in PRINTABLE for b in text):
            continue
        found.append((BASE + head + 12, text.decode("ascii")))
    return found


def main() -> int:
    args = sys.argv[1:]
    image = IMAGE
    if "--image" in args:
        at = args.index("--image")
        image = pathlib.Path(args[at + 1])
        del args[at : at + 2]

    if not image.is_file():
        print(f"no image at {image}", file=sys.stderr)
        return 2

    img = image.read_bytes()
    strings = decode(img)

    needle = re.compile(args[0]) if args else None
    if needle is None:
        DUMP.parent.mkdir(parents=True, exist_ok=True)
        with DUMP.open("w", encoding="utf-8") as out:
            for address, text in strings:
                out.write(f"0x{address:012x}\t{text}\n")
        print(f"{len(strings)} strings -> {DUMP.relative_to(ROOT)}")
        return 0

    hits = 0
    for address, text in strings:
        if needle.search(text):
            print(f"0x{address:012x}  {text}")
            hits += 1
    print(f"{hits} of {len(strings)} strings match {needle.pattern!r}", file=sys.stderr)
    return 0 if hits else 1


if __name__ == "__main__":
    raise SystemExit(main())
