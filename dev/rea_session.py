"""A persistent REA session, so a 65 MB image is analysed once, not per question.

    python dev/rea_session.py start                 # warm the session (background)
    python dev/rea_session.py status                # is it up, what is open
    python dev/rea_session.py call <tool> '<json>'   # one tool call against it
    python dev/rea_session.py stop

**Why this tool exists.** REA's own Ghidra provider launches a headless Ghidra,
imports the target and runs auto-analysis on **every** process. Measured
2026-11-15 on `dev/data/offline_recover/Overwatch_clean.exe`
(65,682,640 bytes, sha256 `e02f89fd...e5037`): one `rea analyze` took
**2,890,356 ms** (48 min). Its default startup deadline is 330 s, so every
short-lived invocation (`rea decompile`, the per-question MCP server) times out
before the analysis is even finished - which is why the project recorded REA as
"a dedicated job, not a per-question tool" (`docs/archive/hero-plan-2026-11-21.md` section 4).

The fix is not a bigger deadline on a one-shot process: it is to keep **one**
MCP server alive. This script speaks the Model Context Protocol stdio transport
(newline-delimited JSON-RPC 2.0) to `npx rea-agents mcp`, issues
`initialize` then `open_binary`, and then serves tool calls from a request
directory. The analysis cost is paid once; every later call is the cost of the
query.

**Protocol surface used** (nothing else): `initialize`,
`notifications/initialized`, `tools/call`, and `ping`. The server's own
`tools/list` is printed by `python dev/rea_session.py tools`.

Paths are under `dev/data/rea/session/` (git-ignored):

| file | what it is |
|---|---|
| `server.log` | the MCP server's stderr, appended |
| `state.json` | `{pid, phase, target, started, opened, error}` |
| `req/<id>.json` | a request: `{tool, arguments}` |
| `res/<id>.json` | the reply: `{ok, result}` or `{ok: false, error}` |

The tool is read-only against the game: it opens the analysis copy under
`dev/data/offline_recover/` and never writes to the install.
"""

from __future__ import annotations

import argparse
import json
import os
import pathlib
import subprocess
import sys
import threading
import time
import uuid

ROOT = pathlib.Path(__file__).resolve().parent.parent
SESSION = ROOT / "dev" / "data" / "rea" / "session"
REQ = SESSION / "req"
RES = SESSION / "res"
STATE = SESSION / "state.json"
LOG = SESSION / "server.log"
TARGET = ROOT / "dev" / "data" / "offline_recover" / "Overwatch_clean.exe"
SNAPSHOT = ROOT / "dev" / "data" / "rea" / "ow_clean.snapshot"

# Ghidra's own numbers for this image, as measured; the deadline is the knob
# that has to be raised because the client's analysis is 48 minutes.
SERVER_ENV = {
    "REA_GHIDRA_STARTUP_TIMEOUT_MS": "10800000",
    "GHIDRA_HEADLESS_MAXMEM": "12G",
    "REA_LOG_LEVEL": "info",
    "REA_GHIDRA_DISABLED_ANALYZERS": (
        "Function Start Search,Aggressive Instruction Finder,"
        "Call-Fixup Installer,Shared Return Calls,Subroutine References,"
        "Decompiler Parameter ID,Non-Returning Functions - Discovered,"
        "Non-Returning Functions - Known,PDB Universal,"
        "x86 Constant Reference Analyzer"
    ),
}
PROTOCOL_VERSION = "2024-11-05"


def state() -> dict:
    try:
        return json.loads(STATE.read_text(encoding="utf-8"))
    except (OSError, ValueError):
        return {}


def write_state(**fields) -> None:
    current = state()
    current.update(fields)
    SESSION.mkdir(parents=True, exist_ok=True)
    tmp = STATE.with_suffix(".tmp")
    tmp.write_text(json.dumps(current, indent=1), encoding="utf-8")
    os.replace(tmp, STATE)


def alive(pid: int | None) -> bool:
    """Whether a process id is still running. `os.kill(pid, 0)` is not a probe
    on Windows (it raises), so the platform gets its own check."""
    if not pid:
        return False
    pid = int(pid)
    if os.name == "nt":
        import ctypes

        query = 0x1000  # PROCESS_QUERY_LIMITED_INFORMATION
        handle = ctypes.windll.kernel32.OpenProcess(query, False, pid)
        if not handle:
            return False
        code = ctypes.c_ulong()
        ok = ctypes.windll.kernel32.GetExitCodeProcess(handle, ctypes.byref(code))
        ctypes.windll.kernel32.CloseHandle(handle)
        return bool(ok) and code.value == 259  # STILL_ACTIVE
    try:
        os.kill(pid, 0)
        return True
    except OSError:
        return False


class Server:
    """One MCP server subprocess and its newline-delimited JSON-RPC stream."""

    def __init__(self) -> None:
        env = dict(os.environ)
        env.update(SERVER_ENV)
        SESSION.mkdir(parents=True, exist_ok=True)
        self.log = open(LOG, "a", encoding="utf-8", buffering=1)
        self.log.write(f"\n=== start {time.strftime('%Y-%m-%d %H:%M:%S')} ===\n")
        self.proc = subprocess.Popen(
            ["cmd.exe", "/d", "/c", "npx", "-y", "rea-agents@6.4.0", "mcp"],
            stdin=subprocess.PIPE,
            stdout=subprocess.PIPE,
            stderr=self.log,
            env=env,
            cwd=str(ROOT),
            bufsize=0,
        )
        self.next_id = 0
        self.pending: dict[int, dict] = {}
        self.lock = threading.Condition()
        threading.Thread(target=self._read, daemon=True).start()

    def _read(self) -> None:
        assert self.proc.stdout is not None
        for raw in self.proc.stdout:
            line = raw.decode("utf-8", "replace").strip()
            if not line:
                continue
            try:
                message = json.loads(line)
            except ValueError:
                self.log.write("unparsed: " + line + "\n")
                continue
            if "id" in message and message["id"] is not None:
                with self.lock:
                    self.pending[message["id"]] = message
                    self.lock.notify_all()
        with self.lock:
            self.pending[-1] = {"error": {"message": "server closed the stream"}}
            self.lock.notify_all()

    def _send(self, message: dict) -> None:
        assert self.proc.stdin is not None
        self.proc.stdin.write((json.dumps(message) + "\n").encode("utf-8"))
        self.proc.stdin.flush()

    def request(self, method: str, params: dict, timeout: float) -> dict:
        with self.lock:
            self.next_id += 1
            rid = self.next_id
        self._send({"jsonrpc": "2.0", "id": rid, "method": method, "params": params})
        with self.lock:
            self.lock.wait_for(lambda: rid in self.pending or -1 in self.pending, timeout)
            if rid in self.pending:
                return self.pending.pop(rid)
            return self.pending.get(-1, {"error": {"message": "timeout"}})

    def notify(self, method: str, params: dict) -> None:
        self._send({"jsonrpc": "2.0", "method": method, "params": params})


def open_target(server: Server) -> None:
    write_state(phase="initialize", target=str(TARGET))
    server.request(
        "initialize",
        {
            "protocolVersion": PROTOCOL_VERSION,
            "capabilities": {},
            "clientInfo": {"name": "ow-rea-session", "version": "1"},
        },
        timeout=120,
    )
    server.notify("notifications/initialized", {})
    write_state(phase="opening")
    args: dict = {"path": str(TARGET)}
    if SNAPSHOT.exists():
        args["snapshot_path"] = str(SNAPSHOT)
    reply = server.request(
        "tools/call", {"name": "open_binary", "arguments": args}, timeout=10800
    )
    if "error" in reply:
        write_state(phase="failed", error=reply["error"])
        print("open_binary failed:", json.dumps(reply["error"])[:400], flush=True)
        return
    write_state(phase="open", opened=time.strftime("%Y-%m-%d %H:%M:%S"))
    print("open_binary done", flush=True)


def serve() -> int:
    for folder in (REQ, RES):
        folder.mkdir(parents=True, exist_ok=True)
    server = Server()
    write_state(
        pid=server.proc.pid, phase="starting", started=time.strftime("%Y-%m-%d %H:%M:%S")
    )
    open_target(server)
    while True:
        for path in sorted(REQ.glob("*.json")):
            try:
                request = json.loads(path.read_text(encoding="utf-8"))
            except (OSError, ValueError):
                continue
            name = request.get("tool", "")
            args = request.get("arguments") or {}
            timeout = float(request.get("timeout", 600))
            if name == "__tools_list__":
                reply = server.request("tools/list", {}, timeout)
            else:
                reply = server.request("tools/call", {"name": name, "arguments": args}, timeout)
            out = RES / path.name
            if "error" in reply and "result" not in reply:
                out.write_text(
                    json.dumps({"ok": False, "error": reply["error"]}, indent=1),
                    encoding="utf-8",
                )
            else:
                result = reply.get("result") or {}
                out.write_text(
                    json.dumps({"ok": not result.get("isError"), "result": result}, indent=1),
                    encoding="utf-8",
                )
            path.unlink(missing_ok=True)
        if server.proc.poll() is not None:
            write_state(phase="exited", code=server.proc.returncode)
            return 0
        time.sleep(0.5)


def cmd_start(args) -> int:
    current = state()
    if alive(current.get("pid")) and current.get("phase") in {"starting", "opening", "open"}:
        print(f"already running: pid {current['pid']}, phase {current.get('phase')}")
        return 0
    for folder in (REQ, RES):
        folder.mkdir(parents=True, exist_ok=True)
        for stale in folder.glob("*.json"):
            stale.unlink()
    log = open(SESSION / "session.log", "a", encoding="utf-8", buffering=1)
    log.write(f"\n=== session {time.strftime('%Y-%m-%d %H:%M:%S')} ===\n")
    proc = subprocess.Popen(
        [sys.executable, str(pathlib.Path(__file__).resolve()), "serve"],
        stdout=log,
        stderr=log,
        cwd=str(ROOT),
        creationflags=getattr(subprocess, "DETACHED_PROCESS", 0),
    )
    write_state(pid=None, phase="launching", supervisor=proc.pid)
    for _ in range(120):
        time.sleep(0.5)
        current = state()
        if current.get("pid"):
            break
    print(
        "started; the Ghidra analysis runs in the background for ~48 min. "
        f"watch with: python dev/{pathlib.Path(__file__).name} status"
    )
    return 0


def cmd_status(args) -> int:
    current = state()
    running = alive(current.get("pid"))
    print(f"phase:      {current.get('phase')}")
    print(f"pid:        {current.get('pid')} ({'alive' if running else 'gone'})")
    print(f"target:     {current.get('target')}")
    print(f"started:    {current.get('started')}")
    print(f"opened:     {current.get('opened')}")
    if current.get("error"):
        print("error:      " + json.dumps(current["error"])[:600])
    pending = len(list(REQ.glob("*.json"))) if REQ.exists() else 0
    done = len(list(RES.glob("*.json"))) if RES.exists() else 0
    print(f"requests:   {pending} waiting, {done} answered")
    return 0


def cmd_call(args) -> int:
    current = state()
    if not alive(current.get("pid")):
        print("no session; run: python dev/rea_session.py start", file=sys.stderr)
        return 2
    arguments = json.loads(args.arguments) if args.arguments else {}
    rid = f"{int(time.time() * 1000)}-{uuid.uuid4().hex[:6]}"
    REQ.mkdir(parents=True, exist_ok=True)
    (REQ / f"{rid}.json").write_text(
        json.dumps(
            {"tool": args.tool, "arguments": arguments, "timeout": args.timeout},
            indent=1,
        ),
        encoding="utf-8",
    )
    out = RES / f"{rid}.json"
    if args.no_wait:
        print(str(out))
        return 0
    deadline = time.time() + args.timeout + 60
    while time.time() < deadline:
        if out.exists():
            print(out.read_text(encoding="utf-8"))
            return 0
        time.sleep(0.25)
    print(f"no reply after {args.timeout:.0f}s", file=sys.stderr)
    return 1


def cmd_tools(args) -> int:
    current = state()
    if not alive(current.get("pid")):
        print("no session; run: python dev/rea_session.py start", file=sys.stderr)
        return 2
    rid = f"tools-{uuid.uuid4().hex[:6]}"
    REQ.mkdir(parents=True, exist_ok=True)
    (REQ / f"{rid}.json").write_text(
        json.dumps({"tool": "__tools_list__", "arguments": {}, "timeout": 120}),
        encoding="utf-8",
    )
    out = RES / f"{rid}.json"
    for _ in range(240):
        if out.exists():
            print(out.read_text(encoding="utf-8"))
            return 0
        time.sleep(0.25)
    return 1


def cmd_stop(args) -> int:
    current = state()
    pid = current.get("pid")
    supervisor = current.get("supervisor")
    for target in (pid, supervisor):
        if alive(target):
            try:
                subprocess.run(
                    ["taskkill", "/F", "/T", "/PID", str(int(target))],
                    capture_output=True,
                    timeout=30,
                )
            except (OSError, subprocess.SubprocessError):
                pass
    write_state(phase="stopped")
    print("stopped")
    return 0


def main(argv: list[str]) -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("start").set_defaults(func=cmd_start)
    sub.add_parser("serve").set_defaults(func=lambda a: serve())
    sub.add_parser("status").set_defaults(func=cmd_status)
    sub.add_parser("stop").set_defaults(func=cmd_stop)
    sub.add_parser("tools").set_defaults(func=cmd_tools)
    call = sub.add_parser("call")
    call.add_argument("tool")
    call.add_argument("arguments", nargs="?", default="")
    call.add_argument("--timeout", type=float, default=600)
    call.add_argument(
        "--no-wait",
        action="store_true",
        help="queue the request and return; read the answer from res/<id>.json",
    )
    call.set_defaults(func=cmd_call)
    args = parser.parse_args(argv)
    return args.func(args)


if __name__ == "__main__":
    raise SystemExit(main(sys.argv[1:]))
