"""Entity status ledger joining inventory entities to repo evidence and verification records.

Builds, validates and updates `dev/entity_status.jsonl` from the flood entity
inventory, the Rust crates, the function-name table, the verification harness
and the unit-ledger CSVs. The inventory and verification files are read-only.
"""

from __future__ import annotations

import argparse
import csv
import json
import os
import re
import sys
from collections import defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "dev" / "entity_status.jsonl"
LEDGER = ROOT / "dev" / "verify_harness" / "ledger.json"
PROOFS = ROOT / "dev" / "verify_harness" / "proofs.json"
UNITS = ROOT / "dev" / "verify_harness" / "units"
FUNCTION_NAMES = ROOT / "docs" / "function-names.csv"
UNIT_LEDGERS = ("dev/data/casc_units.csv", "dev/data/render_units.csv")
DEFAULT_INVENTORY = r"E:\overwatch-research\work\flood\inventory.jsonl"

BASE = 0x140000000
END = 0x144838000
V2B_DELTA = 0x7FF7C4D20000 - BASE
MAX_OCC_SPAN = 0x40000
MAX_CROSS_CUTTING_OCC = 30

STATUSES = ("unmapped", "mapped", "in_progress", "ported", "verified", "blocked")
MANUAL_STATUSES = {"in_progress", "ported", "verified", "blocked"}
BUCKETS = (
    "implementation_refs",
    "integration_refs",
    "verification_refs",
    "visual_observations",
    "known_gaps",
    "blockers",
)
REF_BUCKETS = ("implementation_refs", "integration_refs", "verification_refs")
STATUS_BUCKETS = (
    "implementation_refs",
    "integration_refs",
    "verification_refs",
    "visual_observations",
)
ROW_KEYS = (
    "id",
    "name",
    "kind",
    "parent",
    "address_span",
    "status",
    "implementation_refs",
    "integration_refs",
    "verification_refs",
    "visual_observations",
    "known_gaps",
    "blockers",
)
KINDS = {"system", "subsystem", "component", "library", "implementation_family", "construct"}

ADDR_RE = re.compile(r"(?<![0-9A-Fa-f])0x([0-9A-Fa-f]{9})(?![0-9A-Fa-f])")
LABEL_RE = re.compile(
    r"(?<![A-Za-z0-9_])(?:PTR_FUN|PTR_DAT|THUNK|FUN|DAT|LAB|SUB|UNK|func|fun|dat)_"
    r"(?:0x)?([0-9A-Fa-f]{8,9})(?![0-9A-Fa-f])"
)
VA_RE = re.compile(r"^0x([0-9A-Fa-f]{9})$")
SPAN_RE = re.compile(
    r"^\s*(0x[0-9a-fA-FxX]+)(?:\s*[-\u2013\u2014]\s*(0x[0-9a-fA-FxX]+))?\s*$"
)
SPAN_SIDE_RE = re.compile(r"^0x([0-9a-fA-F]+)([xX]*)$")
IDENT_RE = re.compile(r"[A-Za-z_][A-Za-z0-9_]*")
TOKEN_RE = re.compile(r"[A-Z]+(?=[A-Z][a-z])|[A-Z]?[a-z]+|[A-Z]+|[0-9]+")

STOPWORDS = frozenset(
    """the and for with that this from into are was were not its but has have had
    then than when which where while will also only via over more some such other
    same using used use how per""".split()
)
SCORING_STOPWORDS = STOPWORDS | frozenset(
    """code file files data row rows tier family layer object model system engine
    runtime client type types build built record records anchor offset byte bytes
    addr address module class struct game function functions entry entries list
    lists value values state states name names version string array count index
    field fields method methods handle handles pointer pointers memory read reads
    write writes new get set add remove alloc free table tables item items line
    lines path paths thing things form forms part parts all every each used uses
    using call calls caller callers site sites constructor constructors vtable
    vtables layout layouts wrapper docs doc open producer stale body alternative
    document source sources note notes summary status check verified match
    mismatch ledger harness proof unit units test tests step steps zone zones plan
    pending unnamed pass registry world""".split()
)
ADDR_IN_TEXT_RE = re.compile(
    r"(?i)(?:0x[0-9a-f]+|(?:PTR_FUN|PTR_DAT|THUNK|FUN|DAT|LAB|SUB|UNK|func|fun|dat)_(?:0x)?[0-9a-f]+)(?![0-9a-f])"
)
GENERIC_NAMES = {"alloc", "memcpy", "memset", "strlen", "memcmp", "free", "malloc"}
IMPL_STRENGTH = {"address-mention": 3, "function-name": 2, "occurrence-span": 1}
IMPL_METHODS = {"address-mention", "function-name", "occurrence-span", "manual"}
IMPL_CONFIDENCES = {"exact", "corroborated", "manual"}
INT_METHODS = {"module-declaration", "manual"}
VERIFY_KINDS = {"ledger", "proof", "unit_ledger", "manual"}
LEDGER_STATUSES = {"verified", "inconclusive", "divergent", "invalid"}
PROOF_STATUSES = {"passed"}
UNIT_LEDGER_STATUSES = {"match", "harness", "mismatch", "unread", "no-claim", "done"}


def default_inventory() -> Path:
    return Path(os.environ.get("OW_FLOOD_INVENTORY") or DEFAULT_INVENTORY)


def resolve_inventory(arg: str | None) -> Path:
    return Path(arg) if arg else default_inventory()


def s(value: object) -> str:
    return "" if value is None else str(value)


def id_number(value: object) -> int | None:
    m = re.fullmatch(r"INV-(\d+)", s(value))
    return int(m.group(1)) if m else None


def addr_hex(addr: int) -> str:
    return f"0x{addr:x}"


def extract_addresses(text: str) -> set[int]:
    out: set[int] = set()
    for m in ADDR_RE.finditer(text):
        v = int(m.group(1), 16)
        if BASE <= v < END:
            out.add(v)
    for m in LABEL_RE.finditer(text):
        v = int(m.group(1), 16)
        if BASE <= v < END:
            out.add(v)
    return out


def span_side_bounds(token: str) -> tuple[int, int] | None:
    m = SPAN_SIDE_RE.match(token)
    if not m:
        return None
    digits, wild = m.groups()
    if wild:
        lo = int(digits + "0" * len(wild), 16)
        hi = int(digits + "f" * len(wild), 16)
    else:
        lo = hi = int(digits, 16)
    if not (BASE <= lo <= hi < END):
        return None
    return lo, hi


def parse_span(value: object) -> tuple[int, int] | None:
    if not isinstance(value, str):
        return None
    m = SPAN_RE.match(value)
    if not m:
        return None
    left = span_side_bounds(m.group(1))
    if left is None:
        return None
    if m.group(2):
        right = span_side_bounds(m.group(2))
        if right is None:
            return None
        lo, hi = left[0], right[1]
        if hi < lo:
            return None
        return lo, hi
    return left


def parse_va(value: object) -> int | None:
    if not isinstance(value, str):
        return None
    m = VA_RE.match(value.strip())
    if not m:
        return None
    v = int(m.group(1), 16)
    return v if BASE <= v < END else None


def entity_span_malformed(span: object) -> bool:
    if not isinstance(span, dict):
        return True
    start = parse_va(span.get("start"))
    end = parse_va(span.get("end"))
    return start is None or end is None or start > end


def tokens(text: str) -> set[str]:
    return {
        t.lower()
        for t in TOKEN_RE.findall(text)
        if len(t) >= 3 and t.lower() not in STOPWORDS
    }


def scoring_tokens(text: str) -> set[str]:
    return tokens(ADDR_IN_TEXT_RE.sub(" ", text)) - SCORING_STOPWORDS


def entity_scoring_text(entity: dict) -> str:
    # Name + aliases only: summaries and occurrence notes are broad prose that
    # match unrelated files; exact address mentions still use full text.
    parts = [s(entity.get("name"))]
    aliases = entity.get("aliases")
    if isinstance(aliases, list):
        parts.extend(s(a) for a in aliases)
    return "\n".join(parts)


def entity_text(entity: dict) -> str:
    parts = [s(entity.get("name")), s(entity.get("summary"))]
    aliases = entity.get("aliases")
    if isinstance(aliases, list):
        parts.extend(s(a) for a in aliases)
    for occ in entity.get("occurrences") or []:
        if isinstance(occ, dict):
            parts.append(s(occ.get("note")))
    return "\n".join(parts)


def load_json(path: Path) -> object:
    with open(path, "r", encoding="utf-8") as f:
        return json.load(f)


def read_jsonl(path: Path) -> list[dict]:
    rows: list[dict] = []
    with open(path, "r", encoding="utf-8") as f:
        for lineno, line in enumerate(f, 1):
            line = line.strip()
            if not line:
                continue
            try:
                obj = json.loads(line)
            except json.JSONDecodeError as exc:
                raise ValueError(f"{path}:{lineno}: invalid JSON: {exc}") from exc
            if not isinstance(obj, dict):
                raise ValueError(f"{path}:{lineno}: line is not a JSON object")
            rows.append(obj)
    return rows


def write_ledger(rows: list[dict], path: Path = OUT) -> None:
    tmp = path.with_name(path.name + ".tmp")
    try:
        with open(tmp, "wb") as f:
            for row in rows:
                f.write(json.dumps(row, ensure_ascii=False).encode("utf-8"))
                f.write(b"\n")
        os.replace(tmp, path)
    finally:
        if tmp.exists():
            try:
                tmp.unlink()
            except OSError:
                pass


def load_inventory(path: Path) -> list[dict]:
    if not path.exists():
        raise FileNotFoundError(f"inventory not found: {path}")
    rows = read_jsonl(path)
    rows.sort(key=lambda e: (id_number(e.get("id")) is None, id_number(e.get("id")) or 0))
    return rows


def load_function_names() -> tuple[dict[int, str], dict[str, list[int]]]:
    addr_to_name: dict[int, str] = {}
    name_to_addrs: dict[str, set[int]] = defaultdict(set)
    if not FUNCTION_NAMES.exists():
        return addr_to_name, {}
    with open(FUNCTION_NAMES, "r", encoding="utf-8", newline="") as f:
        reader = csv.reader(f)
        header = True
        for row in reader:
            if not row or not any(c.strip() for c in row):
                continue
            if header:
                header = False
                continue
            if len(row) < 4:
                continue
            addr_text = row[1].strip()
            name = row[3].strip()
            if not addr_text or not name:
                continue
            try:
                addr = int(addr_text, 16)
            except ValueError:
                continue
            addr_to_name.setdefault(addr, name)
            name_to_addrs[name].add(addr)
    return addr_to_name, {k: sorted(v) for k, v in name_to_addrs.items()}


class Linker:
    def __init__(self, entities: list[dict]):
        self.by_id = {e.get("id"): e for e in entities}
        self.mentions: dict[int, set[str]] = defaultdict(set)
        self.entity_tokens: dict[str, set[str]] = {}
        self.name_to_id: dict[str, str] = {}
        self.spans: list[tuple[int, int, str]] = []
        self._candidates: dict[int, list[str]] = {}
        self._ancestors: dict[str, set[str]] = {}

        for entity in entities:
            eid = s(entity.get("id"))
            text = entity_text(entity)
            for addr in extract_addresses(text):
                self.mentions[addr].add(eid)
            self.entity_tokens[eid] = scoring_tokens(entity_scoring_text(entity))
            name = entity.get("name")
            if isinstance(name, str):
                self.name_to_id[name] = eid
            occurrences = entity.get("occurrences")
            if not isinstance(occurrences, list):
                occurrences = []
            if len(occurrences) <= MAX_CROSS_CUTTING_OCC:
                for occ in occurrences:
                    if not isinstance(occ, dict):
                        continue
                    span = parse_span(occ.get("address_span"))
                    if span is None:
                        continue
                    if span[1] - span[0] > MAX_OCC_SPAN:
                        continue
                    self.spans.append((span[0], span[1], eid))

    def ancestors(self, eid: str) -> set[str]:
        if eid in self._ancestors:
            return self._ancestors[eid]
        out: set[str] = set()
        seen = {eid}
        cur = self.by_id.get(eid)
        while isinstance(cur, dict):
            parent_name = cur.get("parent")
            if not isinstance(parent_name, str):
                break
            pid = self.name_to_id.get(parent_name)
            if pid is None or pid in seen:
                break
            out.add(pid)
            seen.add(pid)
            cur = self.by_id.get(pid)
        self._ancestors[eid] = out
        return out

    def candidates_for(self, addr: int) -> list[str]:
        if addr in self._candidates:
            return self._candidates[addr]
        ids = sorted({eid for lo, hi, eid in self.spans if lo <= addr <= hi})
        self._candidates[addr] = ids
        return ids

    def link(self, addr: int, evidence_text: str) -> tuple[str, str, str] | None:
        mentions = self.mentions.get(addr)
        if mentions is not None and len(mentions) == 1:
            return next(iter(mentions)), "address-mention", "exact"

        candidates = self.candidates_for(addr)
        if not candidates:
            return None

        evidence_tokens = scoring_tokens(evidence_text)
        scored = [
            (len(evidence_tokens & self.entity_tokens.get(eid, set())), eid)
            for eid in candidates
        ]
        best = max(score for score, _ in scored)
        if best < 2:
            return None
        top = [eid for score, eid in scored if score == best]
        if len(top) == 1:
            return top[0], "occurrence-span", "corroborated"

        # Prefer a descendant when an ancestor and descendant tie at the top.
        top_set = set(top)
        filtered = [
            eid
            for eid in top
            if not any((eid in self.ancestors(other)) for other in top_set if other != eid)
        ]
        if len(filtered) == 1:
            return filtered[0], "occurrence-span", "corroborated"
        return None


def implementation_files() -> list[Path]:
    files: list[Path] = []
    crates = ROOT / "crates"
    if not crates.is_dir():
        return files
    for crate_dir in sorted(crates.iterdir()):
        src = crate_dir / "src"
        if not src.is_dir():
            continue
        for path in sorted(src.rglob("*.rs")):
            rel_parts = path.relative_to(src).parts
            if not rel_parts:
                continue
            if rel_parts[0] == "bin":
                continue
            if any(part in ("tests", "examples") for part in rel_parts[:-1]):
                continue
            files.append(path)
    return files


def file_evidence_stem(path: Path) -> str:
    rel = path.relative_to(ROOT).as_posix()
    parts = rel.split("/")
    crate = parts[1] if len(parts) > 2 else ""
    src_parts = path.relative_to(ROOT / "crates" / crate / "src").as_posix()
    stem = src_parts[:-3] if src_parts.endswith(".rs") else src_parts
    return f"{crate} {stem}".strip()


def citation_context(lines: list[str], indices: list[int], limit: int = 500) -> str:
    parts: list[str] = []
    for i in indices:
        if i > 0:
            prev = lines[i - 1].strip()
            if prev.startswith(("///", "//!", "//")):
                parts.append(prev)
        parts.append(lines[i].strip())
    return " ".join(parts)[:limit]


def dedup_impl(refs: list[dict]) -> list[dict]:
    best: dict[tuple, dict] = {}
    order: list[tuple] = []
    for ref in refs:
        key = (ref.get("path"), ref.get("address"), ref.get("symbol"))
        if key not in best:
            best[key] = ref
            order.append(key)
        elif IMPL_STRENGTH.get(s(ref.get("method")), 0) > IMPL_STRENGTH.get(
            s(best[key].get("method")), 0
        ):
            best[key] = ref
    return [best[k] for k in order]


def derive_implementation(
    linker: Linker,
    addr_to_name: dict[int, str],
    name_to_addrs: dict[str, list[int]],
) -> dict[str, list[dict]]:
    out: dict[str, list[dict]] = defaultdict(list)
    for path in implementation_files():
        rel = path.relative_to(ROOT).as_posix()
        try:
            text = path.read_text(encoding="utf-8", errors="replace")
        except OSError:
            continue
        base = file_evidence_stem(path)
        lines = text.splitlines()
        addr_lines: dict[int, list[int]] = defaultdict(list)
        ident_lines: dict[str, list[int]] = defaultdict(list)
        for i, line in enumerate(lines):
            for addr in extract_addresses(line):
                addr_lines[addr].append(i)
            for ident in set(IDENT_RE.findall(line)):
                ident_lines[ident].append(i)
        present_addrs: set[int] = set()

        for addr in sorted(addr_lines):
            evidence = f"{base} {citation_context(lines, addr_lines[addr])}".strip()[:500]
            linked = linker.link(addr, evidence)
            if linked is None:
                continue
            eid, method, confidence = linked
            ref: dict = {"path": rel}
            symbol = addr_to_name.get(addr)
            if symbol:
                ref["symbol"] = symbol
            ref["address"] = addr_hex(addr)
            ref["method"] = method
            ref["confidence"] = confidence
            out[eid].append(ref)
            present_addrs.add(addr)

        for name in sorted(name_to_addrs):
            if name not in ident_lines:
                continue
            if len(name) < 5 or name in GENERIC_NAMES:
                continue
            if not any(c.isupper() for c in name):
                continue
            evidence = f"{base} {name} {citation_context(lines, ident_lines[name])}".strip()[:500]
            for addr in name_to_addrs[name]:
                if addr in present_addrs:
                    continue
                linked = linker.link(addr, evidence)
                if linked is None:
                    continue
                eid, _method, confidence = linked
                ref = {
                    "path": rel,
                    "symbol": name,
                    "address": addr_hex(addr),
                    "method": "function-name",
                    "confidence": confidence,
                }
                out[eid].append(ref)
                present_addrs.add(addr)

    return {eid: dedup_impl(refs) for eid, refs in out.items()}


class IntegrationResolver:
    def __init__(self) -> None:
        self.cache: dict[str, list[dict]] = {}

    def refs_for(self, rel: str) -> list[dict]:
        if rel not in self.cache:
            self.cache[rel] = self._resolve(rel)
        return self.cache[rel]

    def _resolve(self, rel: str) -> list[dict]:
        parts = rel.split("/")
        if len(parts) < 4 or parts[0] != "crates" or parts[2] != "src":
            return []
        if not rel.endswith(".rs"):
            return []
        crate = parts[1]
        inner = parts[3:]
        filename = inner[-1]
        if filename in ("lib.rs", "main.rs"):
            return []
        if filename == "mod.rs":
            if len(inner) < 2:
                return []
            module_name = inner[-2]
            parent_parts = inner[:-2]
        else:
            module_name = filename[:-3]
            parent_parts = inner[:-1]
        if not module_name:
            return []
        if parent_parts:
            base = "/".join(parent_parts)
            candidates = [
                f"crates/{crate}/src/{base}.rs",
                f"crates/{crate}/src/{base}/mod.rs",
            ]
        else:
            candidates = [
                f"crates/{crate}/src/lib.rs",
                f"crates/{crate}/src/main.rs",
            ]
        decl_re = re.compile(
            r"^\s*(?:pub(?:\s*\([^)]*\))?\s+)?mod\s+"
            + re.escape(module_name)
            + r"\s*;"
        )
        for candidate in candidates:
            candidate_path = ROOT / candidate
            if not candidate_path.is_file():
                continue
            try:
                text = candidate_path.read_text(encoding="utf-8", errors="replace")
            except OSError:
                continue
            for line in text.splitlines():
                if decl_re.match(line):
                    return [
                        {
                            "path": candidate,
                            "symbol": line.strip(),
                            "wires": rel,
                            "method": "module-declaration",
                            "confidence": "exact",
                        }
                    ]
        return []


def client_va_from_unit(unit: dict) -> int | None:
    addr = unit.get("address")
    if not isinstance(addr, dict):
        return None
    if "v2b" in addr:
        try:
            return int(s(addr["v2b"]), 16) - V2B_DELTA
        except ValueError:
            return None
    if "exe" in addr:
        try:
            return int(s(addr["exe"]), 16)
        except ValueError:
            return None
    return None


def derive_verification(
    linker: Linker, addr_to_name: dict[int, str]
) -> dict[str, list[dict]]:
    refs: dict[str, list[dict]] = defaultdict(list)
    seen: set[tuple] = set()

    def add(eid: str, ref: dict) -> None:
        key = (eid, ref.get("kind"), ref.get("id"), ref.get("address"), ref.get("source"))
        if key in seen:
            return
        seen.add(key)
        refs[eid].append(ref)

    ledger_entries: dict[str, dict] = {}
    if LEDGER.is_file():
        try:
            data = load_json(LEDGER)
            if isinstance(data, dict) and isinstance(data.get("entries"), list):
                for entry in data["entries"]:
                    if isinstance(entry, dict) and isinstance(entry.get("unit_id"), str):
                        ledger_entries[entry["unit_id"]] = entry
        except (OSError, ValueError):
            pass

    if UNITS.is_dir():
        for unit_path in sorted(UNITS.glob("fn-*.json")):
            try:
                unit = load_json(unit_path)
            except (OSError, ValueError):
                continue
            if not isinstance(unit, dict):
                continue
            uid = unit.get("id")
            if not isinstance(uid, str) or uid not in ledger_entries:
                continue
            addr = client_va_from_unit(unit)
            if addr is None:
                continue
            evidence = " ".join(
                part
                for part in (
                    uid,
                    addr_to_name.get(addr, ""),
                    s(unit.get("entry")),
                    s(unit.get("candidateCrate")),
                    s(unit.get("candidateProbe")),
                    s(unit.get("title")),
                )
                if part
            )
            linked = linker.link(addr, evidence)
            if linked is None:
                continue
            eid, method, confidence = linked
            add(
                eid,
                {
                    "kind": "ledger",
                    "id": uid,
                    "status": s(ledger_entries[uid].get("status")),
                    "source": "dev/verify_harness/ledger.json",
                    "method": method,
                    "confidence": confidence,
                    "address": addr_hex(addr),
                },
            )

    proofs: dict[str, dict] = {}
    if PROOFS.is_file():
        try:
            pdata = load_json(PROOFS)
            if isinstance(pdata, dict) and isinstance(pdata.get("proofs"), dict):
                proofs = {
                    k: v for k, v in pdata["proofs"].items() if isinstance(v, dict)
                }
        except (OSError, ValueError):
            pass

    for key in sorted(proofs):
        crate, sep, tag = key.partition("/")
        if not sep or not crate or not tag:
            continue
        test_path = ROOT / "crates" / crate / "tests" / f"{tag}.rs"
        if not test_path.is_file():
            continue
        try:
            text = test_path.read_text(encoding="utf-8", errors="replace")
        except OSError:
            continue
        cover_text = "\n".join(
            line for line in text.splitlines() if "proof-covers:" in line
        )
        addresses = extract_addresses(cover_text) if cover_text else set()
        if not addresses:
            continue
        evidence = f"{key} {crate} {tag}"
        chosen: dict[str, tuple[tuple[int, int], int, dict]] = {}
        for addr in sorted(addresses):
            linked = linker.link(addr, evidence)
            if linked is None:
                continue
            eid, method, confidence = linked
            rank = (2 if method == "address-mention" else 1, -addr)
            previous = chosen.get(eid)
            if previous is None or rank > previous[0]:
                chosen[eid] = (
                    rank,
                    addr,
                    {
                        "kind": "proof",
                        "id": key,
                        "status": s(proofs[key].get("status")),
                        "source": "dev/verify_harness/proofs.json",
                        "method": method,
                        "confidence": confidence,
                        "address": addr_hex(addr),
                    },
                )
        for eid, (_rank, _addr, ref) in chosen.items():
            add(eid, ref)

    for csv_rel in UNIT_LEDGERS:
        csv_path = ROOT / csv_rel
        if not csv_path.is_file():
            continue
        try:
            with open(csv_path, "r", encoding="utf-8", errors="replace", newline="") as f:
                rows = list(csv.reader(f))
        except OSError:
            continue
        for index, row in enumerate(rows):
            if not row or len(row) < 4:
                continue
            module = row[0].strip()
            unit = row[1].strip()
            addr_field = row[2].strip()
            row_status = row[3].strip()
            if index == 0 and module.lower() == "module":
                continue
            if not module and not unit:
                continue
            m = ADDR_RE.search(addr_field)
            if not m:
                continue
            addr = int(m.group(1), 16)
            if not (BASE <= addr < END):
                continue
            linked = linker.link(addr, f"{module} {unit}".strip())
            if linked is None:
                continue
            eid, method, confidence = linked
            add(
                eid,
                {
                    "kind": "unit_ledger",
                    "id": f"{module}/{unit}",
                    "status": row_status,
                    "source": csv_rel,
                    "method": method,
                    "confidence": confidence,
                    "address": addr_hex(addr),
                },
            )

    return {eid: refs_list for eid, refs_list in refs.items()}


def old_list(old: dict, key: str) -> list:
    value = old.get(key) if isinstance(old, dict) else None
    return value if isinstance(value, list) else []


def manual_refs(old: dict, key: str) -> list[dict]:
    return [
        item
        for item in old_list(old, key)
        if isinstance(item, dict) and item.get("method") == "manual"
    ]


def sort_impl(refs: list[dict]) -> list[dict]:
    return sorted(
        refs,
        key=lambda r: (
            s(r.get("path")),
            s(r.get("address")),
            s(r.get("symbol")),
            s(r.get("method")),
        ),
    )


def sort_integration(refs: list[dict]) -> list[dict]:
    return sorted(
        refs,
        key=lambda r: (
            s(r.get("path")),
            s(r.get("symbol")),
            s(r.get("wires")),
            s(r.get("method")),
        ),
    )


def sort_verification(refs: list[dict]) -> list[dict]:
    return sorted(
        refs,
        key=lambda r: (
            s(r.get("source")),
            s(r.get("id")),
            s(r.get("address")),
            s(r.get("kind")),
            s(r.get("method")),
        ),
    )


def build_rows(inventory_path: Path, existing_rows: list[dict]) -> list[dict]:
    entities = load_inventory(inventory_path)
    addr_to_name, name_to_addrs = load_function_names()
    linker = Linker(entities)
    impl_by_entity = derive_implementation(linker, addr_to_name, name_to_addrs)
    verif_by_entity = derive_verification(linker, addr_to_name)
    existing = {
        r.get("id"): r for r in existing_rows if isinstance(r, dict) and isinstance(r.get("id"), str)
    }
    resolver = IntegrationResolver()
    rows: list[dict] = []

    for entity in entities:
        eid = s(entity.get("id"))
        old = existing.get(eid, {})
        old_dict = old if isinstance(old, dict) else {}

        auto_impl = list(impl_by_entity.get(eid, []))
        kept_impl = manual_refs(old_dict, "implementation_refs")
        impl_refs = sort_impl(auto_impl + kept_impl)

        linked_paths = {
            r.get("path")
            for r in impl_refs
            if isinstance(r.get("path"), str) and r.get("path")
        }
        auto_int_map: dict[tuple, dict] = {}
        for path in sorted(linked_paths):
            for ref in resolver.refs_for(path):
                key = (
                    ref.get("path"),
                    ref.get("symbol"),
                    ref.get("wires"),
                    ref.get("method"),
                    ref.get("confidence"),
                )
                auto_int_map[key] = ref
        kept_int = manual_refs(old_dict, "integration_refs")
        integration_refs = sort_integration(list(auto_int_map.values()) + kept_int)

        auto_verif = list(verif_by_entity.get(eid, []))
        kept_verif = manual_refs(old_dict, "verification_refs")
        verification_refs = sort_verification(auto_verif + kept_verif)

        visual = old_list(old_dict, "visual_observations")
        blockers = old_list(old_dict, "blockers")

        gaps_by_key: dict[tuple[str, str], dict] = {}
        for gap in old_list(old_dict, "known_gaps"):
            if isinstance(gap, dict):
                gaps_by_key[(s(gap.get("source")), s(gap.get("summary")))] = gap
        inference_gap = (
            "inventory",
            "inventory confidence is inference (record-labelled)",
        )
        malformed_gap = (
            "inventory",
            "entity address_span is malformed; span-based joins disabled",
        )
        if entity.get("confidence") != "inference":
            gaps_by_key.pop(inference_gap, None)
        if not entity_span_malformed(entity.get("address_span")):
            gaps_by_key.pop(malformed_gap, None)
        if entity.get("confidence") == "inference":
            gaps_by_key[inference_gap] = {
                "source": inference_gap[0],
                "summary": inference_gap[1],
            }
        if entity_span_malformed(entity.get("address_span")):
            gaps_by_key[malformed_gap] = {
                "source": malformed_gap[0],
                "summary": malformed_gap[1],
            }
        known_gaps = [gaps_by_key[k] for k in sorted(gaps_by_key)]

        old_status = old_dict.get("status")
        if old_status in MANUAL_STATUSES:
            status = old_status
        else:
            has_refs = any(
                isinstance(bucket, list) and bucket
                for bucket in (impl_refs, integration_refs, verification_refs, visual)
            )
            status = "mapped" if has_refs else "unmapped"

        span = entity.get("address_span") if isinstance(entity.get("address_span"), dict) else {}
        address_span = {"start": s(span.get("start")), "end": s(span.get("end"))}
        rows.append(
            {
                "id": eid,
                "name": entity.get("name"),
                "kind": entity.get("kind"),
                "parent": entity.get("parent"),
                "address_span": address_span,
                "status": status,
                "implementation_refs": impl_refs,
                "integration_refs": integration_refs,
                "verification_refs": verification_refs,
                "visual_observations": visual,
                "known_gaps": known_gaps,
                "blockers": blockers,
            }
        )

    rows.sort(key=lambda r: id_number(r.get("id")) or 0)
    return rows


def summarize(rows: list[dict]) -> None:
    status_counts = {status: 0 for status in STATUSES}
    for row in rows:
        status = row.get("status") if isinstance(row, dict) else None
        if status in status_counts:
            status_counts[status] += 1
        else:
            status_counts[s(status)] = status_counts.get(s(status), 0) + 1
    bucket_counts = {b: 0 for b in BUCKETS}
    total_refs = 0
    for row in rows:
        if not isinstance(row, dict):
            continue
        for bucket in BUCKETS:
            value = row.get(bucket)
            if isinstance(value, list):
                if value:
                    bucket_counts[bucket] += 1
                total_refs += len(value)
    print(f"total entities: {len(rows)}")
    print("status: " + " ".join(f"{k}={v}" for k, v in status_counts.items()))
    print(
        "bucket non-empty entities: "
        + " ".join(f"{b}={bucket_counts[b]}" for b in BUCKETS)
    )
    print(f"total refs: {total_refs}")


def read_ledger_or_fail() -> list[dict]:
    if not OUT.is_file():
        print(f"error: ledger not found: {OUT}; run --write first", file=sys.stderr)
        raise SystemExit(2)
    try:
        return read_jsonl(OUT)
    except (OSError, ValueError) as exc:
        print(f"error: {exc}", file=sys.stderr)
        raise SystemExit(2)


def command_summary() -> int:
    rows = read_ledger_or_fail()
    summarize(rows)
    return 0


def command_write(inventory_arg: str | None) -> int:
    inventory_path = resolve_inventory(inventory_arg)
    if not inventory_path.exists():
        print(f"error: inventory not found: {inventory_path}", file=sys.stderr)
        return 2
    existing: list[dict] = []
    if OUT.is_file():
        try:
            existing = read_jsonl(OUT)
        except (OSError, ValueError) as exc:
            print(f"error: existing ledger unreadable: {exc}", file=sys.stderr)
            return 2
    try:
        rows = build_rows(inventory_path, existing)
    except (OSError, ValueError) as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 2
    write_ledger(rows)
    summarize(rows)
    return 0


def validate_ledger(
    rows: list[dict], inventory_path: Path
) -> list[str]:
    errors: list[str] = []
    prev_num: int | None = None
    seen_ids: set[str] = set()

    ledger_status: dict[str, str] = {}
    ledgers_ok = False
    if LEDGER.is_file():
        try:
            data = load_json(LEDGER)
            if isinstance(data, dict) and isinstance(data.get("entries"), list):
                ledger_status = {
                    entry["unit_id"]: s(entry.get("status"))
                    for entry in data["entries"]
                    if isinstance(entry, dict) and isinstance(entry.get("unit_id"), str)
                }
                ledgers_ok = True
            else:
                errors.append(f"{LEDGER.relative_to(ROOT)}: malformed ledger")
        except (OSError, ValueError) as exc:
            errors.append(f"{LEDGER.relative_to(ROOT)}: {exc}")

    proof_status: dict[str, str] = {}
    proofs_ok = False
    if PROOFS.is_file():
        try:
            data = load_json(PROOFS)
            if isinstance(data, dict) and isinstance(data.get("proofs"), dict):
                proof_status = {
                    key: s(value.get("status"))
                    for key, value in data["proofs"].items()
                    if isinstance(value, dict)
                }
                proofs_ok = True
            else:
                errors.append(f"{PROOFS.relative_to(ROOT)}: malformed proofs file")
        except (OSError, ValueError) as exc:
            errors.append(f"{PROOFS.relative_to(ROOT)}: {exc}")

    for idx, row in enumerate(rows, 1):
        if not isinstance(row, dict):
            errors.append(f"line {idx}: row is not an object")
            continue
        rid = s(row.get("id")) or f"line {idx}"
        if list(row.keys()) != list(ROW_KEYS):
            errors.append(f"{rid}: top-level key order/keys differ from schema")
        rid_value = row.get("id")
        num = id_number(rid_value) if isinstance(rid_value, str) else None
        if not isinstance(rid_value, str) or num is None:
            errors.append(f"line {idx}: malformed id {rid_value!r}")
        else:
            if rid_value in seen_ids:
                errors.append(f"{rid_value}: duplicate id")
            seen_ids.add(rid_value)
            if prev_num is not None and num <= prev_num:
                errors.append(f"{rid_value}: ids are not strictly numerically ordered")
            prev_num = num if prev_num is None else max(prev_num, num)

        if not isinstance(row.get("name"), str) or not row.get("name"):
            errors.append(f"{rid}: name must be a non-empty string")
        kind = row.get("kind")
        if not isinstance(kind, str) or kind not in KINDS:
            errors.append(f"{rid}: invalid kind {kind!r}")
        parent = row.get("parent")
        if parent is not None and not isinstance(parent, str):
            errors.append(f"{rid}: parent must be string or null")
        span = row.get("address_span")
        if (
            not isinstance(span, dict)
            or set(span.keys()) != {"start", "end"}
            or not isinstance(span.get("start"), str)
            or not isinstance(span.get("end"), str)
        ):
            errors.append(f"{rid}: address_span must be {{start, end}} strings")
        status = row.get("status")
        if status not in STATUSES:
            errors.append(f"{rid}: invalid status {status!r}")

        for bucket in BUCKETS:
            items = row.get(bucket)
            if not isinstance(items, list):
                errors.append(f"{rid}: {bucket} must be an array")
                continue
            seen_items: set[str] = set()
            for item in items:
                key = json.dumps(item, sort_keys=True, ensure_ascii=False)
                if key in seen_items:
                    errors.append(f"{rid}: duplicate item in {bucket}")
                seen_items.add(key)

        impl_refs = row.get("implementation_refs")
        if isinstance(impl_refs, list):
            for ref in impl_refs:
                if not isinstance(ref, dict):
                    errors.append(f"{rid}: implementation_refs item is not an object")
                    continue
                path = ref.get("path")
                if not isinstance(path, str) or not path:
                    errors.append(f"{rid}: implementation ref missing path")
                elif not (path.startswith("crates/") and "/src/" in path and path.endswith(".rs")):
                    errors.append(f"{rid}: implementation path is not a crate src file: {path}")
                elif not (ROOT / path).is_file():
                    errors.append(f"{rid}: implementation path missing: {path}")
                method = ref.get("method")
                confidence = ref.get("confidence")
                if method not in IMPL_METHODS:
                    errors.append(f"{rid}: invalid implementation method {method!r}")
                if confidence not in IMPL_CONFIDENCES:
                    errors.append(
                        f"{rid}: invalid implementation confidence {confidence!r}"
                    )
                if (method == "manual") != (confidence == "manual"):
                    errors.append(f"{rid}: implementation method/confidence mismatch")
                if method == "occurrence-span" and confidence != "corroborated":
                    errors.append(f"{rid}: occurrence-span must be corroborated")
                if "symbol" in ref and not isinstance(ref.get("symbol"), str):
                    errors.append(f"{rid}: implementation symbol must be a string")
                if "address" in ref and not isinstance(ref.get("address"), str):
                    errors.append(f"{rid}: implementation address must be a string")

        int_refs = row.get("integration_refs")
        if isinstance(int_refs, list):
            for ref in int_refs:
                if not isinstance(ref, dict):
                    errors.append(f"{rid}: integration_refs item is not an object")
                    continue
                path = ref.get("path")
                if not isinstance(path, str) or not path:
                    errors.append(f"{rid}: integration ref missing path")
                elif not (ROOT / path).is_file():
                    errors.append(f"{rid}: integration path missing: {path}")
                if not isinstance(ref.get("symbol"), str):
                    errors.append(f"{rid}: integration symbol must be a string")
                imethod = ref.get("method")
                iconfidence = ref.get("confidence")
                if imethod not in INT_METHODS:
                    errors.append(f"{rid}: invalid integration method {imethod!r}")
                if iconfidence not in IMPL_CONFIDENCES:
                    errors.append(
                        f"{rid}: invalid integration confidence {iconfidence!r}"
                    )
                if (imethod == "manual") != (iconfidence == "manual"):
                    errors.append(f"{rid}: integration method/confidence mismatch")
                if imethod == "module-declaration" and iconfidence != "exact":
                    errors.append(f"{rid}: module-declaration must be exact")
                if "wires" in ref:
                    wires = ref.get("wires")
                    if not isinstance(wires, str) or not wires:
                        errors.append(f"{rid}: integration wires must be a string")
                    elif not (ROOT / wires).is_file():
                        errors.append(f"{rid}: integration wires path missing: {wires}")

        verif_refs = row.get("verification_refs")
        if isinstance(verif_refs, list):
            for ref in verif_refs:
                if not isinstance(ref, dict):
                    errors.append(f"{rid}: verification_refs item is not an object")
                    continue
                kind = ref.get("kind")
                if kind not in VERIFY_KINDS:
                    errors.append(f"{rid}: invalid verification kind {kind!r}")
                for field in ("id", "status", "source", "method", "confidence"):
                    if not isinstance(ref.get(field), str) or not ref.get(field):
                        errors.append(f"{rid}: verification ref missing string {field}")
                source = ref.get("source")
                if isinstance(source, str) and source and not (ROOT / source).exists():
                    errors.append(f"{rid}: verification source missing: {source}")
                if "address" in ref and not isinstance(ref.get("address"), str):
                    errors.append(f"{rid}: verification address must be a string")
                ref_id = ref.get("id")
                ref_status = ref.get("status")
                if kind == "ledger":
                    if source != "dev/verify_harness/ledger.json":
                        errors.append(f"{rid}: ledger source must be dev/verify_harness/ledger.json")
                    if ref_status not in LEDGER_STATUSES:
                        errors.append(f"{rid}: invalid ledger status {ref_status!r}")
                    if ledgers_ok and isinstance(ref_id, str):
                        if ref_id not in ledger_status:
                            errors.append(f"{rid}: ledger id does not resolve: {ref_id}")
                        elif ledger_status[ref_id] != ref_status:
                            errors.append(
                                f"{rid}: ledger status {ref_status!r} != {ledger_status[ref_id]!r} for {ref_id}"
                            )
                if kind == "proof":
                    if source != "dev/verify_harness/proofs.json":
                        errors.append(f"{rid}: proof source must be dev/verify_harness/proofs.json")
                    if ref_status not in PROOF_STATUSES:
                        errors.append(f"{rid}: invalid proof status {ref_status!r}")
                    if proofs_ok and isinstance(ref_id, str):
                        if ref_id not in proof_status:
                            errors.append(f"{rid}: proof id does not resolve: {ref_id}")
                        elif proof_status[ref_id] != ref_status:
                            errors.append(
                                f"{rid}: proof status {ref_status!r} != {proof_status[ref_id]!r} for {ref_id}"
                            )
                        else:
                            crate, sep, tag = ref_id.partition("/")
                            test_file = ROOT / "crates" / crate / "tests" / f"{tag}.rs"
                            if sep and not test_file.is_file():
                                errors.append(f"{rid}: proof test file missing: {test_file}")
                if kind == "unit_ledger":
                    if source not in UNIT_LEDGERS:
                        errors.append(f"{rid}: unit_ledger source must be a unit-ledger CSV")
                    if ref_status not in UNIT_LEDGER_STATUSES:
                        errors.append(f"{rid}: invalid unit_ledger status {ref_status!r}")

        visual_obs = row.get("visual_observations")
        if isinstance(visual_obs, list):
            for obs in visual_obs:
                if not isinstance(obs, dict):
                    errors.append(f"{rid}: visual_observations item is not an object")
                    continue
                artifact = obs.get("artifact")
                if not isinstance(artifact, str) or not artifact:
                    errors.append(f"{rid}: visual observation missing artifact")
                elif not (ROOT / artifact).exists():
                    errors.append(f"{rid}: visual artifact missing: {artifact}")
                for field in ("scope", "shows"):
                    value = obs.get(field)
                    if not isinstance(value, str) or not value:
                        errors.append(f"{rid}: visual observation missing {field}")
                for field in ("producer", "command"):
                    if field in obs and not isinstance(obs.get(field), str):
                        errors.append(f"{rid}: visual observation {field} must be a string")

        for bucket in ("known_gaps", "blockers"):
            items = row.get(bucket)
            if isinstance(items, list):
                for item in items:
                    if not isinstance(item, dict):
                        errors.append(f"{rid}: {bucket} item is not an object")
                        continue
                    if not isinstance(item.get("source"), str):
                        errors.append(f"{rid}: {bucket} item missing string source")
                    if not isinstance(item.get("summary"), str):
                        errors.append(f"{rid}: {bucket} item missing string summary")

        has_refs = any(
            isinstance(row.get(b), list) and row.get(b) for b in STATUS_BUCKETS
        )
        if status == "unmapped" and has_refs:
            errors.append(f"{rid}: unmapped row has non-gap refs")
        if status == "mapped" and not has_refs:
            errors.append(f"{rid}: mapped row has no refs")
        required_bucket = {
            "ported": "implementation_refs",
            "verified": "verification_refs",
            "blocked": "blockers",
        }.get(status)
        if required_bucket is not None:
            required = row.get(required_bucket)
            if not isinstance(required, list) or not required:
                errors.append(
                    f"{rid}: {status} requires at least one {required_bucket} entry"
                )

    if inventory_path.exists():
        try:
            inv_rows = load_inventory(inventory_path)
        except (OSError, ValueError) as exc:
            errors.append(f"inventory unreadable: {exc}")
            inv_rows = []
        if inv_rows:
            inv_by_id = {e.get("id"): e for e in inv_rows}
            inv_ids = set(inv_by_id)
            row_ids = {r.get("id") for r in rows if isinstance(r, dict)}
            missing = sorted(inv_ids - row_ids, key=lambda x: id_number(x) or 0)
            extra = sorted(row_ids - inv_ids, key=lambda x: id_number(x) or 0)
            if missing:
                errors.append(f"missing inventory ids: {', '.join(map(str, missing[:10]))}")
            if extra:
                errors.append(f"extra ids not in inventory: {', '.join(map(str, extra[:10]))}")
            for row in rows:
                if not isinstance(row, dict):
                    continue
                rid = row.get("id")
                inv = inv_by_id.get(rid)
                if inv is None:
                    continue
                for field in ("name", "kind"):
                    if row.get(field) != inv.get(field):
                        errors.append(f"{rid}: mirrored {field} differs from inventory")
                if row.get("parent") != inv.get("parent"):
                    errors.append(f"{rid}: mirrored parent differs from inventory")
                inv_span = inv.get("address_span") if isinstance(inv.get("address_span"), dict) else {}
                expected_span = {
                    "start": s(inv_span.get("start")),
                    "end": s(inv_span.get("end")),
                }
                if row.get("address_span") != expected_span:
                    errors.append(f"{rid}: mirrored address_span differs from inventory")

    return errors


def command_check(inventory_arg: str | None) -> int:
    if not OUT.is_file():
        print(f"error: ledger not found: {OUT}", file=sys.stderr)
        return 2
    try:
        rows = read_jsonl(OUT)
    except (OSError, ValueError) as exc:
        print(f"error: {exc}", file=sys.stderr)
        return 1
    inventory_path = resolve_inventory(inventory_arg)
    if not inventory_path.exists():
        print(f"inventory not found ({inventory_path}); mirror check skipped")
    errors = validate_ledger(rows, inventory_path)
    for error in errors:
        print(f"ERROR: {error}", file=sys.stderr)
    summarize(rows)
    if errors:
        print(f"check failed: {len(errors)} error(s)", file=sys.stderr)
        return 1
    print("check passed")
    return 0


def command_show(entity_id: str) -> int:
    rows = read_ledger_or_fail()
    for row in rows:
        if isinstance(row, dict) and row.get("id") == entity_id:
            print(json.dumps(row, indent=2, ensure_ascii=False))
            return 0
    print(f"error: entity not found: {entity_id}", file=sys.stderr)
    return 1


def command_find(pattern: str) -> int:
    try:
        regex = re.compile(pattern, re.IGNORECASE)
    except re.error as exc:
        print(f"error: invalid regex: {exc}", file=sys.stderr)
        return 2
    rows = read_ledger_or_fail()
    for row in rows:
        if not isinstance(row, dict):
            continue
        rid = s(row.get("id"))
        name = s(row.get("name"))
        if regex.search(rid) or regex.search(name):
            print(f"{rid}\t{s(row.get('status'))}\t{name}")
    return 0


def find_row(rows: list[dict], entity_id: str) -> dict | None:
    for row in rows:
        if isinstance(row, dict) and row.get("id") == entity_id:
            return row
    return None


def command_set_status(entity_id: str, status: str) -> int:
    if status not in MANUAL_STATUSES:
        print(
            f"error: invalid manual status {status!r} (use in_progress, ported, verified or blocked)",
            file=sys.stderr,
        )
        return 2
    rows = read_ledger_or_fail()
    row = find_row(rows, entity_id)
    if row is None:
        print(f"error: entity not found: {entity_id}", file=sys.stderr)
        return 1
    old = row.get("status")
    row["status"] = status
    write_ledger(rows)
    print(f"{entity_id}: {old} -> {status}")
    return 0


def command_add_ref(entity_id: str, bucket: str, payload: str) -> int:
    if bucket not in BUCKETS:
        print(f"error: invalid bucket {bucket!r}", file=sys.stderr)
        return 2
    try:
        item = json.loads(payload)
    except json.JSONDecodeError as exc:
        print(f"error: invalid JSON: {exc}", file=sys.stderr)
        return 2
    if not isinstance(item, dict):
        print("error: JSON payload must be an object", file=sys.stderr)
        return 2
    rows = read_ledger_or_fail()
    row = find_row(rows, entity_id)
    if row is None:
        print(f"error: entity not found: {entity_id}", file=sys.stderr)
        return 1
    bucket_list = row.get(bucket)
    if not isinstance(bucket_list, list):
        print(f"error: {entity_id}: {bucket} is not an array", file=sys.stderr)
        return 1
    if bucket in REF_BUCKETS:
        item["method"] = "manual"
        item["confidence"] = "manual"
    added = item not in bucket_list
    if added:
        bucket_list.append(item)
    if row.get("status") == "unmapped" and bucket in STATUS_BUCKETS:
        row["status"] = "mapped"
    write_ledger(rows)
    state = "added" if added else "already present"
    print(f"{entity_id}: {bucket} {state}; status {row.get('status')}")
    return 0


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--write", action="store_true", help="rebuild and write the ledger")
    group.add_argument("--check", action="store_true", help="validate the ledger")
    group.add_argument("--show", metavar="ID", help="pretty-print one entity")
    group.add_argument("--find", metavar="REGEX", help="find rows by id/name regex")
    group.add_argument(
        "--set-status",
        nargs=2,
        metavar=("ID", "STATUS"),
        help="set a manual entity status (in_progress|ported|verified|blocked)",
    )
    group.add_argument(
        "--add-ref",
        nargs=3,
        metavar=("ID", "BUCKET", "JSON"),
        help="append a manual object to a bucket",
    )
    parser.add_argument(
        "--inventory", metavar="PATH", help="inventory JSONL path (default: env or flood path)"
    )
    return parser


def main(argv: list[str] | None = None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    if args.write:
        return command_write(args.inventory)
    if args.check:
        return command_check(args.inventory)
    if args.show is not None:
        return command_show(args.show)
    if args.find is not None:
        return command_find(args.find)
    if args.set_status:
        return command_set_status(args.set_status[0], args.set_status[1])
    if args.add_ref:
        return command_add_ref(args.add_ref[0], args.add_ref[1], args.add_ref[2])
    return command_summary()


if __name__ == "__main__":
    raise SystemExit(main())
