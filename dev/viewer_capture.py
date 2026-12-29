"""Check viewer captures for blank frames, or grab the desktop.

    python dev/viewer_capture.py check shot.png [more...]
    python dev/viewer_capture.py desktop out.png

`check` opens each image, prints its size, channel mean/std, distinct colour
count, and non-background fraction against the top-left pixel, converts a BMP
to a sibling `.png`, and exits nonzero when the frame is blank (fewer than 16
colours) or smaller than 64 px on a side.
"""

from __future__ import annotations

import math
import pathlib
import statistics
import sys

from PIL import Image, ImageGrab

SAMPLE_CAP = 100_000


def check(path: pathlib.Path) -> bool:
    img = Image.open(path).convert("RGB")
    w, h = img.size
    n = w * h
    step = max(1, math.ceil(n / SAMPLE_CAP))
    px = [img.getpixel((i % w, i // w)) for i in range(0, n, step)]
    bg = px[0]
    distinct = len(set(px))
    mean = [round(statistics.fmean(p[c] for p in px), 2) for c in range(3)]
    std = [round(statistics.pstdev(p[c] for p in px), 2) for c in range(3)]
    non_bg = sum(1 for p in px if p != bg) / len(px)
    ok = distinct >= 16 and w >= 64 and h >= 64
    print(
        f"{path}: {w}x{h} mean_rgb={mean} std={std} "
        f"distinct={distinct} non_bg={non_bg:.3%} {'ok' if ok else 'BLANK/SMALL'}"
    )
    if path.suffix.lower() == ".bmp":
        png = path.with_suffix(".png")
        img.save(png)
        print(f"  wrote {png}")
    return ok


def main(argv: list[str]) -> int:
    if len(argv) >= 2 and argv[0] == "check":
        return 0 if all([check(pathlib.Path(p)) for p in argv[1:]]) else 1
    if len(argv) == 2 and argv[0] == "desktop":
        out = pathlib.Path(argv[1])
        img = ImageGrab.grab()
        img.save(out)
        print(f"{out}: {img.width}x{img.height}")
        return 0
    print(__doc__, file=sys.stderr)
    return 2


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
