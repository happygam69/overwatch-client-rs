"""Bridge query via curl: g.py <path> <json-body> [out-file] [field]"""
import json
import subprocess
import sys

BASE = "http://127.0.0.1:8089"


def call(path, body, tries=5):
    out = None
    for _ in range(tries):
        out = _post(path, body)
        if out.stdout.strip():
            break
        import time

        time.sleep(1.5)
    try:
        return json.loads(out.stdout)
    except ValueError:
        return {"raw": out.stdout[:2000], "stderr": out.stderr[:400], "rc": out.returncode}


def _post(path, body):
    return subprocess.run(
        ["curl", "-s", "--max-time", "600", "-X", "POST",
         "-H", "Content-Type: application/json",
         "--data-binary", json.dumps(body), BASE + path],
        capture_output=True, text=True,
    )


def main(argv):
    # git-bash rewrites a leading "/word" argument into a Windows path, so the
    # endpoint is accepted with or without its slash.
    path = argv[0]
    if not path.startswith("/"):
        path = "/" + path.split("/")[-1].split("\\")[-1]
    doc = call(path, json.loads(argv[1]))
    if len(argv) > 2:
        field = argv[3] if len(argv) > 3 else None
        if field:
            doc = doc.get(field, doc)
        text = doc if isinstance(doc, str) else json.dumps(doc, indent=1)
        open(argv[2], "w", encoding="utf-8").write(text)
        print(f"wrote {argv[2]} {len(text)} bytes")
    else:
        print(json.dumps(doc, indent=1)[:6000])


if __name__ == "__main__":
    main(sys.argv[1:])
