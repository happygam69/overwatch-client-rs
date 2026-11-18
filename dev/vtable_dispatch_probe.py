"""Can the oracle execute a virtual dispatch?

Builds a descriptor whose field type carries a vtable, points slot `0x48` at a
plain `ret` inside the image, and runs the walk at `0x1421cdfd0`. Counts the
loop head and the dispatch call: three entries must give three of each and no
fault.

    python dev/vtable_dispatch_probe.py

The result decides whether a vtable-blocked function is provable at all: a
slot holding a `0x140...` address (the file frame, as `.rdata` stores them)
faults in the v2b frame, while a slot holding a v2b address runs.
"""

import struct
import sys

sys.path.insert(0, "dev/verify_harness")
from emu_oracle import ArgSpec, EmuOracle  # noqa: E402

IMG = "dev/data/offline_recover/module_offline.bin"
FN = 0x7FF7C6EEDFD0  # 0x1421cdfd0
LOOP = 0x7FF7C6EEE020  # the visit loop head
CALL = 0x7FF7C6EEE02D  # call [rax+0x48]
RET = 0x7FF7C6EEE1CC  # xor eax,eax; ret

STATE = 0x00007FF7C8899598
desc_at, table_at, type_at, vt_at = 0x0, 0x100, 0x400, 0x440

s = bytearray(0x800)


def put(at, fmt, *v):
    struct.pack_into(fmt, s, at, *v)


put(desc_at + 0x20, "<Q", 0)
put(desc_at + 0x28, "<Q", STATE + table_at)
put(desc_at + 0x98, "<I", 3)
for i, off in enumerate((0x10, 0x20, 0x30)):
    e = table_at + i * 0x38
    put(e + 0x08, "<I", off)
    put(e + 0x10, "<Q", STATE + type_at)
put(type_at, "<Q", STATE + vt_at)
put(vt_at + 0x48, "<Q", RET)

o = EmuOracle(IMG)
o.set_state(STATE, bytes(s))
hits = {"loop": 0, "call": 0}


def hook(uc, addr, size, _):
    if addr == LOOP:
        hits["loop"] += 1
    elif addr == CALL:
        hits["call"] += 1


o.uc.hook_add(4, hook)  # UC_HOOK_CODE
r = o.call(
    FN,
    [
        ArgSpec(kind="ptr", guest=STATE + desc_at, mem=bytes(s[desc_at : desc_at + 0x9C])),
        ArgSpec(kind="u64", bits=0x1000),
    ],
    ret_kind="u8",
)
print("ok:", r.ok, "steps:", r.steps, "fault:", (r.fault or "")[:160])
print("loop head hits:", hits["loop"], " dispatch call hits:", hits["call"])
after = r.state_after or b""
print("state changed:", after != bytes(s))
