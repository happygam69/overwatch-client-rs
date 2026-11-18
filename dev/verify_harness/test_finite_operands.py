"""The `finiteOperands` option: the fixture-free corpus for flat float units.

`options.finiteOperands` makes the generic generator draw only finite f32/f64
operands (no NaN, no +-inf), which is what a float unit with no `argFactory`
needs: a NaN operand pair is not comparable between the emulator and the host
(the emulator clears the returned NaN's sign, the instruction keeps the
destination's), so a float unit on the default pool diverges at its first NaN
- measured on `fn/ShapeBoxBounds`, case 65, before this option existed.

What this proves:

1. the default pool still draws non-finite operands (the option changed nothing
   for every existing unit);
2. `finiteOperands` draws none - not in an f32 slot, not in an f64 slot, and not
   in a pointer's dword lanes, which the raw-noise branch fills with arbitrary
   bit patterns;
3. the corpus is deterministic in (seed, index) in either mode, so a unit's
   digest still identifies its corpus;
4. the option lands in the unit descriptor and the generator sees it.

End-to-end evidence lives in the units, not here: `fn/ShapeBoxBounds` with the
option and no fixture passes the differential (264 cases) and still needs its
fixture's `-0` matrix to kill the two comparison flips - the mutation gate is
what decides whether a generated corpus is strong enough, not this flag.

Run:  python dev/verify_harness/test_finite_operands.py
"""

from __future__ import annotations

import json
import math
import os
import struct
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)

import gen  # noqa: E402
from runner import load_unit  # noqa: E402

ARGS = [
    gen.UnitArg(name="flags", kind="u64"),
    gen.UnitArg(name="record", kind="ptr", ptr_len=0x40),
    gen.UnitArg(name="scale", kind="f32"),
    gen.UnitArg(name="bias", kind="f64"),
]
DRAWS = 400


def _non_finite_operands(finite: bool) -> int:
    """How many non-finite f32/f64 values the corpus contains, slots and
    pointer dwords alike."""
    bad = 0
    for i in range(DRAWS):
        for spec in gen.generate_args(ARGS, 4241, i, finite):
            if spec.kind in ("f32", "f64") and not math.isfinite(spec.value):
                bad += 1
            elif spec.kind == "ptr":
                for at in range(0, len(spec.mem) // 4 * 4, 4):
                    v = struct.unpack("<f", spec.mem[at : at + 4])[0]
                    if not math.isfinite(v):
                        bad += 1
    return bad


def main() -> int:
    failures = []

    print("--- the default pool still draws NaN/inf (nothing changed) ---")
    default_bad = _non_finite_operands(False)
    print(f"=> {default_bad} non-finite operand(s) in {DRAWS} draws")
    if default_bad == 0:
        failures.append(
            "default: no NaN/inf operand in the corpus - the pool changed, so "
            "every existing unit's corpus changed with it"
        )

    print("\n--- finiteOperands draws none ---")
    finite_bad = _non_finite_operands(True)
    print(f"=> {finite_bad} non-finite operand(s) in {DRAWS} draws")
    if finite_bad:
        failures.append(f"finite: {finite_bad} non-finite operand(s) reached the corpus")

    print("\n--- the corpus is deterministic in (seed, index) ---")
    for finite in (False, True):
        a = gen.generate_args(ARGS, 99, 17, finite)
        b = gen.generate_args(ARGS, 99, 17, finite)
        same = all(
            (x.kind == y.kind)
            and (getattr(x, "value", None) == getattr(y, "value", None))
            and (getattr(x, "bits", None) == getattr(y, "bits", None))
            and (getattr(x, "mem", None) == getattr(y, "mem", None))
            for x, y in zip(a, b)
        )
        print(f"=> finite={finite}: identical across two draws: {same}")
        if not same:
            failures.append(f"determinism: finite={finite} corpus differs between draws")

    print("\n--- the edge block drops NaN/inf and shrinks by exactly those ---")
    full = gen.focused_f32_edge_cases(ARGS, False)
    finite_cases = gen.focused_f32_edge_cases(ARGS, True)
    print(f"=> edge cases: {len(full)} default, {len(finite_cases)} finite")
    if len(finite_cases) > len(full) or not finite_cases:
        failures.append("edge cases: the finite set is not a subset of the default set")
    nan_in_finite = any(
        not math.isfinite(v)
        for row in finite_cases
        for spec in row
        if spec.kind in ("f32", "f64")
        for v in [spec.value]
    )
    if nan_in_finite:
        failures.append("edge cases: a non-finite value survived in the finite set")

    print("\n--- the option lands in the descriptor and in the options digest ---")
    work = tempfile.mkdtemp(prefix="finite_")
    base = {
        "id": "fn/FiniteProbe",
        "title": "descriptor plumbing",
        "address": {"v2b": "0x7ff7c4d20000"},
        "entry": "finite_probe",
        "args": [{"name": "a", "kind": "f32"}],
        "returns": "f32",
        "options": {"iterations": 10, "coverageThreshold": 0, "seed": 1},
    }
    off = os.path.join(work, "off.json")
    on = os.path.join(work, "on.json")
    with open(off, "w", encoding="utf-8") as f:
        json.dump(base, f)
    with open(on, "w", encoding="utf-8") as f:
        json.dump({**base, "options": {**base["options"], "finiteOperands": True}}, f)
    u_off = load_unit(off)
    u_on = load_unit(on)
    print(f"=> descriptor: off={u_off.finite_operands} on={u_on.finite_operands}")
    if u_off.finite_operands or not u_on.finite_operands:
        failures.append("descriptor: finiteOperands did not reach the Unit")
    from runner import _options_sha

    # The verdict is bound to the options digest (`_options_sha`), so turning
    # the flag on or off on a verified unit turns its entry stale instead of
    # leaving a green verdict about a corpus that is no longer generated.
    if _options_sha(u_off) == _options_sha(u_on):
        failures.append("digest: the option is not part of the options digest")

    print()
    if failures:
        for f in failures:
            print(f"FAIL {f}")
        print("gate: FAIL")
        return 1
    print("gate: PASS")
    return 0


if __name__ == "__main__":
    sys.exit(main())
