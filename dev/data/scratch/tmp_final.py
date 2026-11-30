import json, sys

path = sys.argv[1]
n = int(sys.argv[2]) if len(sys.argv) > 2 else 1
msgs = []
for line in open(path, encoding="utf-8"):
    try:
        j = json.loads(line)
    except Exception:
        continue
    if j.get("type") == "message" and j.get("message", {}).get("role") == "assistant":
        for b in j["message"].get("content", []):
            if isinstance(b, dict) and b.get("type") == "text" and b.get("text", "").strip():
                msgs.append(b["text"])
for t in msgs[-n:]:
    print("=====")
    print(t)
