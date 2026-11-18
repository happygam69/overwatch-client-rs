"""Inputs for `fn/DescriptorVisitFields` (`0x1421cdfd0`).

One pointee holds everything: the descriptor (parent link at `+0x20`, table at
`+0x28`, count at `+0x98`), the `0x38`-byte field tables, one field type
object per entry, and the visit slot's vtable.

Its pointers are written **absolute** (`ARENA_BASE + offset`) rather than
declared as `relocs`, because `relocs` would also rebase the slots a shape
leaves at zero - and a parent that resolves to the block's own base is itself,
which recurses forever. The probe turns them back into indices with the base
it is given.

The visit slot `0x48` is the fixture's, not the client's: a one-instruction
stub in the image's own bytes, `mov [rdx], rcx; ret` (`0x142142cee`), which
writes the field type pointer at the field pointer. That makes every visit
visible in the pointee, so the walk's offsets, order and count are all compared.

Shapes, so every decision in the body is reached:

| # | shape | what it pins |
|---|---|---|
| 0 | one entry, offset `0x400` | the base case |
| 1 | three entries at `0x400`, `0x408`, `0x410` | the loop, in order |
| 2 | count `0` | the early exit |
| 3 | table pointer null | the other early exit |
| 4 | child count 2 and a parent count 1 | the parent is walked **first**, same base |
| 5 | a three-deep chain | the recursion's order |

**Every level of a chain must write a DIFFERENT field.** The visit stub writes
the field's type pointer at `object + offset`, so two levels that share an
offset and a type write the same byte twice and the outer level's visit
becomes invisible: the walk that skipped the chain entirely would produce the
same pointee, and the mutant that flips the parent test (`!=` to `==`) would
survive. Shapes 4 and 5 therefore give every level its own table, its own
offset and its own type object, so the parent's visit lands somewhere the
child's does not.
"""

from __future__ import annotations

from emu_oracle import ARENA_BASE, ArgSpec

# `mov qword ptr [rdx], rcx; ret` at `0x142142cee`, in the oracle's frame.
STUB = 0x7FF7C6E62CEE

DESC = 0x000  # the descriptor: 0x9c bytes
DESC2 = 0x0A0  # the parent, in the chained shapes
DESC3 = 0x140  # the grandparent
TABLE = 0x1E0  # three entries, 0xa8 bytes
TABLE2 = 0x290  # two entries, 0x70 bytes - the parent's own table
TABLE3 = 0x300  # one entry, 0x38 bytes - the grandparent's own table
TYPE = 0x340  # six type objects, 8 bytes each (just the vtable pointer)
VTABLE = 0x380  # one vtable, slot 0x48 set
OUT = 0x400  # the object base lands here; offsets are relative to it
BLOCK = 0x500

OFFSETS = (0x00, 0x08, 0x10)
# The chained shapes' offsets: one per level, so no two levels write the same
# byte of the pointee.
CHAIN_OFFSETS = (0x00, 0x10, 0x20)


def _block(i: int) -> bytes:
    buf = bytearray(BLOCK)

    def u64(at: int, v: int) -> None:
        buf[at : at + 8] = v.to_bytes(8, "little")

    def u32(at: int, v: int) -> None:
        buf[at : at + 4] = v.to_bytes(4, "little")

    # one vtable, usable by every type object
    u64(VTABLE + 0x48, STUB)

    def ptr(at: int, off: int) -> None:
        u64(at, ARENA_BASE + off)

    def descriptor(at: int, parent: int | None, table: int | None, count: int) -> None:
        if parent is not None:
            ptr(at + 0x20, parent)
        if table is not None:
            ptr(at + 0x28, table)
        u32(at + 0x98, count)

    def entry(table: int, j: int, offset: int, ty: int) -> None:
        e = table + j * 0x38
        u32(e + 0x08, offset)
        ptr(e + 0x10, ty)

    # six type objects, each pointing at the one vtable
    for j in range(6):
        ptr(TYPE + j * 8, VTABLE)

    match i:
        case 0:
            descriptor(DESC, None, TABLE, 1)
            entry(TABLE, 0, OFFSETS[0], TYPE)
        case 1:
            descriptor(DESC, None, TABLE, 3)
            for j, off in enumerate(OFFSETS):
                entry(TABLE, j, off, TYPE + j * 8)
        case 2:
            descriptor(DESC, None, TABLE, 0)
            entry(TABLE, 0, OUT, TYPE)
        case 3:
            descriptor(DESC, None, None, 3)
            for j, off in enumerate(OFFSETS):
                entry(TABLE, j, off, TYPE + j * 8)
        case 4:
            # The parent owns its own table, its own offset and its own type,
            # so the parent's visit is visible on its own.
            descriptor(DESC, DESC2, TABLE, 2)
            descriptor(DESC2, None, TABLE2, 1)
            entry(TABLE, 0, OFFSETS[0], TYPE)
            entry(TABLE, 1, OFFSETS[1], TYPE + 8)
            entry(TABLE2, 0, CHAIN_OFFSETS[1], TYPE + 16)
        case 5:
            # A three-deep chain: each level writes a different field.
            descriptor(DESC, DESC2, TABLE, 1)
            descriptor(DESC2, DESC3, TABLE2, 1)
            descriptor(DESC3, None, TABLE3, 1)
            entry(TABLE, 0, CHAIN_OFFSETS[0], TYPE)
            entry(TABLE2, 0, CHAIN_OFFSETS[1], TYPE + 16)
            entry(TABLE3, 0, CHAIN_OFFSETS[2], TYPE + 24)
        case _:
            raise IndexError(i)
    return bytes(buf)


CASES = 6


def make_args(i: int) -> list[ArgSpec]:
    """The block, the object base it points into, and the block's own base."""
    return [
        ArgSpec(kind="ptr", mem=_block(i % CASES)),
        ArgSpec(kind="u64", bits=ARENA_BASE + OUT),
        ArgSpec(kind="u64", bits=ARENA_BASE),
    ]
