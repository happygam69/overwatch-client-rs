# Artifact facts (verified 2026-11-XX, this session)

Read this before analysing. Every number below was measured directly from the
two files, not copied from older reports.

## The file under analysis

`E:\overwatch-client-rs\dev\data\offline_recover\module_offline.bin`

| item | value |
|---|---|
| size | 75,726,848 bytes (0x4838000) |
| sha256 | `12acfd1126c2fe2464f5e29892523bd258412fac8b11449dc9bb3fed22eb6300` |
| md5 | `e40f46cdd8f9411923bebca506682d78` |
| format | PE32+ x86-64 GUI, image base `0x140000000`, preferred base == base (no relocation needed) |
| AddressOfEntryPoint | RVA `0x540fd0` |
| TimeDateStamp | `0x6ac6f464` |
| Checksum field | `0x3ead3e6` |
| FileAlignment / SectionAlignment | `0x200` / `0x1000` |

### CRITICAL layout fact: the file is RVA-FLAT

**file offset == RVA.** Section i's bytes begin at file offset == its
`VirtualAddress`, NOT at the `PointerToRawData` written in the section table.
The header block (file bytes 0..0x1000) is the *disk* PE header, so its
`PointerToRawData` fields are the original disk offsets and are all misleading.

Verified: `module_offline.bin[0x1000:0x1020]` is `.text` code
(`4053488b442440488bd94885c0745a4c...`), while `module_offline.bin[0x400]`
(the table's `.text` raw offset) is zeros.

To read a structure at RVA `r`: `data[r:r+n]`.
To name an absolute address: `0x140000000 + r`.

### Sections (RVA, virtual size) - the file offsets are the same as the RVAs

| section | RVA | VirtualSize | raw size (disk table) | entropy | zero % |
|---|---|---:|---:|---:|---:|
| `Headers` | `0x0` | `0x1000` | - | - | - |
| `.text` | `0x1000` | `0x02f2b3d3` | `0x02f2b400` | 6.654 | 8.8 |
| `.rdata` | `0x2f2d000` | `0x00918f58` | `0x00919000` | 6.307 | 25.9 |
| `.data` | `0x3846000` | `0x00cc43bc` | `0x00333600` | 1.404 | 88.4 |
| `.pdata` | `0x450b000` | `0x0024d968` | `0x0024da00` | 7.012 | 6.1 |
| `_RDATA` | `0x4759000` | `0x000202e0` | `0x00020400` | 6.015 | 34.2 |
| `.rodata` | `0x477a000` | `0x00001260` | `0x00001400` | 5.823 | 24.4 |
| `.rsrc` | `0x477c000` | `0x0000d0b0` | `0x0000d200` | 5.844 | 8.5 |
| `.reloc` | `0x478a000` | `0x000ad18c` | `0x000ad200` | 5.465 | 2.5 |

`.text` = 12,076 pages, all nonzero. `.pdata` = 590 pages, all nonzero.

### Optional-header data directories (RVA, size)

| idx | name | RVA | size |
|---|---|---|---:|---|
| 0 | Export | `0x3840330` | `0x1088` |
| 1 | Import | `0x38413b8` | `0x1e0` |
| 2 | Resource | `0x477c000` | `0xd0b0` |
| 3 | Exception (`.pdata`) | `0x450b000` | `0x24d968` |
| 4 | Certificate table | `0x3ea1400` | `0x28d0` |
| 5 | BaseReloc | `0x478a000` | `0xad18c` |
| 6 | Debug | `0x361942c` | `0x54` |
| 9 | TLS | `0x3619600` | `0x28` |
| 10 | LoadConfig | `0x3614c50` | `0x140` |
| 12 | IAT | `0x2f2d000` | `0x1548` |
| 13 | DelayImport | `0x3840180` | `0x40` |

### Cross-check: `Overwatch_clean.exe` in the same folder

`Overwatch_clean.exe` = 65,682,640 bytes, sha256
`e02f89fd1df5512b329498780db9f99164f6bb676ea9ecdf1feffa74d63e5037`, same PE
timestamp, same data directories, and the **normal disk layout** (sections at
`PointerToRawData`).

Mapping its sections into RVA space and comparing against `module_offline.bin`
gives **0 differing bytes in all 8 sections** (75,723,148 image bytes). The two
files are the same image in two layouts. `Overwatch_clean.exe`'s `.text` is
already plaintext code, so both files carry the decrypted image.

## Known defects / caveats of the image

1. **RVA-flat header mismatch (above).** A standard PE loader reads zeros or
   garbage; this is why a plain `analyzeHeadless -import` of
   `module_offline.bin` fails.
2. **16 unrecovered code bytes** at RVA `0x540ff0..0x540fff`
   (`a22bf9006176d43d5a9f884f677967c7`). Two warm process images differ from
   that value; nothing else on the page differs. Treat as unknown, not as data.
3. **BSS tail in `.data`**: `.data` declares VirtualSize `0xcc43bc` but only
   `0x333600` bytes exist on disk, so RVA `0x3b79600..0x450a3bc` is zero-filled
   memory the loader creates and the program fills at startup. A zero read
   there is not a value.
4. The certificate table (dir 4) is a *file offset* directory in normal PE
   semantics; in this flat file the bytes sit at RVA `0x3ea1400` but their
   internal offsets refer to the original file layout.

## Tooling on this machine

- `python` (3.12) with `capstone` installed; **no** `pefile`, **no** `lief`.
  Parse PE by hand with `struct` (as the scripts in this session do).
- `bash` is msys/git-bash on Windows. Drive letters work as `/e/...`.
- No Ghidra instance is running; do not start one (the lead agent owns the
  disassembler route).
- Do not modify anything outside
  `E:\overwatch-client-rs\dev\data\offline_recover\analysis\`.

## Report conventions

- State whether each claim is **observed** (read from bytes/instructions) or
  **inferred** (concluded from a pattern). Never blend them silently.
- Always give the RVA and/or absolute address of the anchor you measured.
- Counts must come from a script whose exact command you can restate.
- Write the full report to `analysis/<name>.md` and keep raw data files next to
  it; return a compact summary (<= 120 lines) in your final message.
