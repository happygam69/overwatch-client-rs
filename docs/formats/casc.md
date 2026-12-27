# The CASC container

How the install stores bytes, and how `ow-casc` gets them back. Every claim is checked against the retail install (`2.25.0.1.154504`) and, where marked, against the client's own functions in
`Overwatch.exe`.

## Layout

```text
<install>/.build.info
<install>/_retail_/.flavor.info
<install>/data/casc/config/<xx>/<yy>/<key>   build, CDN, patch and keyring configs
<install>/data/casc/data/<bucket:02x><segment:08x>.idx  bucket index (one segment per bucket)
<install>/data/casc/data/data.NNN             stored records
<install>/data/casc/indices/<hash>.index      CDN routes, not local locations
<install>/data/casc/ecache/*.idx              cached chunk manifests, not content
<install>/data/casc/pro/                      v8 `.idx` files; no data, not content
```

`config/` files are addressed by their own key, two levels deep: `config/<key[0..2]>/<key[2..4]>/<key>`. Current install: 93 `data.NNN` archives, 16 bucket index files, an encoding file of
109,882,544 stored / 111,058,223 decoded bytes.

**Only `data/` is local content.** `ecache/` records are a 30-byte header plus a BLTE frame header with no payload; `indices/` is the CDN's archive map (its ordinals are not local pack
numbers); `pro/` has no `data` archives. Reading any of them as content produces a plausible failure.

## `.build.info`

A header row names the columns, then one row per branch; column names carry a `!TYPE:WIDTH` suffix to strip (`Branch!STRING:0`, `Build Key!HEX:16`). Relevant columns: `Branch`, `Active`,
`Build Key`, `CDN Key`, `KeyRing`, `Version`, `Product`. Two directory shapes are supported: **install root** (`.build.info` and `data/casc` together) and **game folder** (`_retail_` with
`.flavor.info`; `.build.info` and `data/casc` one level up).

| function | address | read |
|---|---|---|
| `BuildInfoLoadFromInstall` | `0x14248f2a0` | builds `<install>/../.build.info` when `.flavor.info` exists |
| `BuildInfoSelectRow` | `0x1424aec30` | 347 B through the `ret` at `0x1424aed8a` (`.pdata` root only 0x3a): table in RCX (rows `+0x20`, count `u32` `+0x28`), flavor in RDX, 0xb0-byte rows, returns a row pointer or null. Picks the **first active row whose Product equals the flavor**. Zero count → null; null flavor (or a first byte of zero) takes the no-flavor path, which requires every row's Product (active or not) to equal the first row's and returns the last active row. Flavor compare is byte for byte, case-sensitive; Product is the qword at `+0`, not `Branch` at `+8`; active byte at `+0x10`; a null Product compares as the empty string (`0x142f7aa00` starts with a zero byte) |
| `ParseBoolString` | `0x1424d8800` | **prefix** match folding `A..=Z` only, against `1 on enable enabled yes y true t` (`0x143472f10`) and `0 off disable disabled no n false f` (`0x143472f50`). A match writes 1/0 to the caller's flag and returns 1; no match returns 0 and writes nothing. `"t"`, `"enab"`, `"on"` match; `"enablex"` does not; the empty text matches; nothing trims; `on` is tried before `off`, so `"o"` is true and `"of"` false. The `.build.info` reader trims the field first |

Units: `fn/BuildInfoSelectRow` (candidate-wired; `select_build_info_row` / `select_build_info_index` in `install.rs` is its byte view), `fn/ParseBoolString` (`install::parse_bool_string`).

## Config files

`key = value value ...` lines; `#` starts a comment; values are lists. Build config carries `root = <content key>`, `encoding = <content key> <encoding key>`, `encoding-size = <decoded>
<stored>`, `build-name`, `build-number`, `build-product`. Only the encoding key names a stored artifact: `BuildConfigParse` (`0x1424ccc00`) stores the two at build-config `+0x1a0` and
`+0x1b4`; `ow-casc` tries the encoding key first. CDN config carries `archives`, `file-index`, `archive-group` and the patch variants. There is no `key-layout-*`, so the bucket index is the
path.

### CDN index file

The footer is a fixed **20 bytes** at `len - 20`:

| footer byte | meaning |
|---|---|
| `0` | version, 0 or 1 |
| `1`, `2` | zero |
| `3` | page size in KiB (`pageSize = byte3 << 10`) |
| `4` | offset-field width |
| `5` | size-field width |
| `6` | key width (16) |
| `7` | checksum width, 0..16 |
| `8..12` | element count, `u32` little-endian |
| `12..20` | `MD5(footer[0..12] + 8 zero bytes)[..8]` |

`CdnIndexFooterParse` (`0x1424d9af0`) copies the footer, saves the hash, zeroes `out[0xc..0x14]`, hashes the 20 bytes and compares the first 8. On a match it restores the hash, accepts
version 0/1 and checksum width 0..16, then writes (all 32-bit arithmetic):

```text
out+0x14  pageSize        = footer[3] << 10
out+0x18  entrySize       = footer[4] + footer[5] + footer[6]
out+0x1c  entriesPerPage  = pageSize / entrySize
out+0x20  pageCount       = (elementCount - 1 + entriesPerPage) / entriesPerPage
out+0x24  lastKeyBytes    = pageCount * keyBytes
out+0x28  checksumBytes   = pageCount * checksumSize
```

It accepts only when the file length is exactly `checksumSize + 20 + (checksumSize + keyBytes + pageSize) * pageCount`, and returns 8 in `AL` for a reject (callers test `AL` only).

File layout: page bodies (page `p` at `p * pageSize`), then `pageCount * keyBytes` last keys, then `pageCount * checksumSize` per-page `MD5(page body)[..checksumSize]`, then a terminal
`MD5(last keys + checksums)[..checksumSize]`, then the footer.

`CdnIndexFileParse` (`0x1424d9c90`) checks the footer hash, derives the geometry, checks the exact total length, verifies the terminal checksum and `MD5(terminal + footer)` against the
index's own 16-byte key (the file name), then calls `CdnIndexPageChecksums` (`0x1424d9f20`): **3** when the declared length is shorter than `pageCount * pageSize`, **8** when any page's MD5
mismatches its stored checksum (a rejection, not ignored), **0** when every page matches. It reads the descriptor fields at `+0x07`, `+0x14`, `+0x20`, `+0x24` and starts the checksum array
at `lastKeyBytes + pageCount*pageSize`. Verified: `fn/CdnIndexPageChecksums`, `fn/CdnIndexFileParse`, `fn/CdnIndexFooterParse`, `fn/CdnIndexPageSelect`, `fn/CdnIndexPageSelectBatch`. The
shipped `parse_index_file` composes `parse_index_footer`, the terminal and key helpers and `verify_page_checksums`; `PageIndex::open_with_key` uses the same two helpers.

Records are `[key keyBytes][size sizeBytes BE][archive ordinal (offsetBytes - 4)][offset 4 BE]`; a loose index has `offsetBytes = 0` and stops after the size. The main group has `offsetBytes
= 6` (u16 ordinal), the patch group 5 (u8).

The install's four config-named indexes:

| index | file bytes | offB | stride | entries/page | pages | entries | last-page entries |
|---|---|---|---|---|---|---|---|
| `archive-group` | 260,173,908 | 6 | 26 | 157 | 63,149 | 9,914,328 | 92 |
| `patch-archive-group` | 48,616,028 | 5 | 25 | 163 | 11,800 | 1,923,358 | 121 |
| `file-index` | 576,828 | 0 | 20 | 204 | 140 | 28,374 | 18 |
| `patch-file-index` | 90,668 | 0 | 20 | 204 | 22 | 4,426 | 142 |

All four match the length formula exactly, the footer hash validates, the terminal hash matches, and every page MD5 matches (`crates/ow-casc/tests/cdn_index_real.rs`).

### Page selection and the per-page read

`CdnIndexPageSelect` (`0x1424da730`, 469 B) is a method of the index object whose footer fields sit at `index + 0x58`:

```text
keyBytes  = *(u8 *)(index+0x5e)      pageCount = *(i32 *)(index+0x78)
lo = 0; hi = pageCount; page = 0
while (lo != hi) {
  mid = (hi + lo) / 2
  cmp = memcmp(*(u64 *)(index+0x88) + mid*keyBytes, key, min(keyLen,keyBytes))
  if (cmp < 0) lo = mid + 1
  else { hi = mid; if (cmp == 0) { page = mid; break; } }
  page = lo
}
if (page == pageCount) return 6                  // also pageCount == 0
status = CdnIndexPageResident(index, page); if (status) return status
entriesPerPage = *(i32 *)(index+0x74)            elementCount = *(i32 *)(index+0x60)
count = min(entriesPerPage, elementCount - entriesPerPage*page)
for i in 0..count:
  rec = (*(u64 *)(index+0x98)) + entrySize*i
  if memcmp(rec, key, min(keyLen,keyBytes)) == 0 -> found
size   = BE(rec + keyBytes,  *(u8 *)(index+0x5d))   accumulated in 32 bits
offset = BE(after size,     *(u8 *)(index+0x5c))   accumulated in 64 bits
if (out_key16) copy min(keyBytes,16), zero-fill to 16
return 0
```

The return is `AL` only: 0 found, 6 not found, otherwise the page-resident status. The early equal exit can return a later page than a pure lower bound when adjacent last keys are equal; on
this install's two group indexes no adjacent last keys are equal (74,949 checked by a one-off scan, not a committed test). The first record whose `min(keyLen,keyBytes)` prefix matches wins;
there is no equal-range expansion.

`CdnIndexPageResident` (`0x1424da590`) makes one page current. In whole-file mode (`index+0x38 == 0`) the page pointer is `*(u64 *)(index+0x50) + page*pageSize`, with no MD5 check. In
footer-only/streamed mode it reads the page by HTTP range (`0x142522870` builds the request; the WinHTTP read is `0x142521d70`), requires the full `pageSize`, and rejects with status 8 when
`MD5(page)[..checksumSize]` differs from the stored checksum at `index+0x88 + lastKeyBytes + page*checksumSize`. `ow-casc` reads whole index files, so it takes the whole-file branch; the
streamed branch is read and documented, not implemented (blockers in the appendix).

`CdnResolveLocation` (`0x1424b0cc0`) is the caller: archive-group index at `client+0x48` (patch `+0x118`), 6-byte offset split into `ordinal = off >> (shift*8)` and `off & mask`, 16-byte
archive record copied from `client+0x108` (patch `+0x1d8`); a miss or non-load status falls back to the file index at `client+0x1e8` (patch `+0x290`).

`CdnIndexPageSelectBatch` (`0x1424da910`, 660 B) is **verified** (`fn/CdnIndexPageSelectBatch`). The read it proves: the page cursor advances monotonically across the sorted keys
(`memcmp(key, lastKeys + keyBytes*page, min(+0x5e, keyLen)) > 0`), the record cursor is *not* reset on a hit, a page with zero entries and a cursor past the last page both zero the remaining
keys, and the location is decoded big-endian from `entry + keyBytes + +0x5d` (size) and the next `+0x5c` bytes (offset), in 32-bit accumulated arithmetic. Coverage of the two tail layouts
forced an aliased fixture case: when the found array sits exactly on the location array the client takes its scalar zero loop, which is otherwise unreachable.

**Open:** which function writes the archive shift/mask/count/array (`client+0xf0..+0x110`, `+0x1c0..+0x1e0`) from the CDN config — next anchor `0x1424b0970`. The slot-to-config-key mapping
(`+0x48` archive group, `+0x118` patch group, `+0x1e8` file index, `+0x290` patch file index) is a structural inference. The batch wrappers `0x1424b0e50`/`0x1424b0ef0` are not Ghidra
functions (expression level only). The shipped CDN transport is a TACTLib port with no real endpoint test; its `Range: bytes=<start>-<end>` formatting is install-tested against the mock
server, not a port of `0x1424c1030`.

## Keyring

```ini
key-1b3e4e1ecfb25877 = 3de60d37c664723595f27c5cdbf08bfa
```

The name's last 16 hex digits are the key id. `ParseHexKeyId` (`0x14248f040`) parses the id and `ParseHexKey` (`0x14248efd0`) the value; the BLTE E-block lookup reads the 8 id bytes as a
little-endian `u64`, so the byte swap is the address order, not a convention. Both zero the target, zero a flag byte, skip `0x20` and `0x09..=0x0d`, decode exactly 16 (or 8) bytes with the
hex-pair leaf `0x14269ab80` (two characters per byte; stops at a zero byte or a non-hex character; leaves its partial output in place) and return the characters consumed (`whitespace + 32`,
or `+ 16`) or 0. `ParseHexKey` has 17 call sites, all in the config/keyring readers. Ported as `install::parse_hex_key` / `install::parse_hex_key_id`, verified by `fn/ParseHexKey` and
`fn/ParseHexKeyId`.

The community "support" keyring uses `<id> <key> [1|0]`, space separated, id as written and no swap; a file is told apart by whether a line begins `key-`. A correct key registered under the
wrong byte order simply will not be found.

## Bucket index

Sixteen files named `<bucket:02x><segment:08x>.idx`; `0300000159.idx` is bucket 3, segment 0x159. Header:

| offset | field |
|---|---|
| `0x00` | `i32` unknown (16 in the reference files) |
| `0x04` | `i32` header hash |
| `0x08` | `u16` version, 7 or newer |
| `0x0A` | `u8` bucket number |
| `0x0B` | `u8` extra bytes, 0 |
| `0x0C` | `u8` size field width, 4 |
| `0x0D` | `u8` offset field width, 5 |
| `0x0E` | `u8` key width, 9 |
| `0x0F` | `u8` file-offset bits, 30 |
| `0x10` | `u64` maximum addressable size |
| `0x18` | 8 bytes padding |

`DynamicIndexSegmentParse` (`0x14250fcf0`, 1240 B, signature `(segment*, file*, mode u32, bucket u32) -> u32`) rejects `version < 7` and widths other than 4/5/9; it does not read the
extra-bytes or offset-bits bytes. A v8 file with the same widths reads identically. It is reached only from `DynamicIndexSegmentLoad` (`0x14250fc60`), which has two I/O paths selected by the
container mode `DynamicContainerOpenIndex` (`0x142503000`) passes from `DynamicIndexOpen` (`0x14250e100`): **mode 2** (read-only) opens `GENERIC_READ`/`OPEN_EXISTING`, share 7,
`FILE_ATTRIBUTE_NORMAL`, queries the size, allocates and does one synchronous `ReadFile` at 0 — no `FILE_FLAG_OVERLAPPED`, no completion port; **every other mode** opens read-write and maps
a read-only view. Both join the same parse body, so `ow-casc`'s `fs::read` is the mode-2 path: same bytes, same parse, only buffer ownership differs. There is no async API to add.

Validation order, with the client's status:

1. file size `< 8` -> 9;
2. file size `< section size + 8` (64-bit add) -> 9;
3. `DynamicIndexHash(buffer + 8, section size)` word 0 differs from the dword at
   `+4` -> 9;
4. section size `< 0x10` -> 5;
5. header bucket byte at `+0x0A` differs from the expected bucket -> 9;
6. version `< 7`, or widths at `+0x0C`/`+0x0D`/`+0x0E` not 4/5/9 -> 5;
7. store the `u64` at `+0x10` as the maximum addressable size (not checked);
8. entry header `(section size + 0x17) & ~0xf` at or past the file size -> 9;
9. remaining `= file size - entry header` `< 8` -> 9;
10. entry block size (the `u32` at the entry header) `+ 8` exceeds the remaining
    bytes -> 9;
11. entry count `= block size / 0x12` (floor, **no remainder check**); rolling
    `DynamicIndexHash` over that many 18-byte entries, word 0 differs from the
    dword at `entry header + 4` -> 9;
12. page-table offset `= (block size + entry header + 0x1007) & ~0xfff` at or past
    the file size -> 9;
13. remaining `= file size - offset` `< 0x7800` -> 9;
14. page count `= remaining >> 9`; for each page and each of its 21 records a zero
    stored hash stops the scan successfully, otherwise
    `DynamicIndexKeyHash(record + 4, 0x13, 0) | 0x80000000` must equal the stored
    hash or -> 9;
15. status 0 keeps the parsed fields; a non-zero status frees/unmaps the buffer and
    zeroes them.

`ow-casc` returns one `Malformed` error rather than the client's 5/9 status word; callers branch only on success. For a static file inside the client's 4 GiB bound acceptance is the same,
including the entry-count floor: a declared block size that is not a multiple of 18 is accepted and its trailing partial entry is never hashed or decoded.

**No five-stage unit for `DynamicIndexSegmentParse`** (open): the prefix that must run to reach the pure validation core at `0x14250ff6a` is file/allocator/IAT state with no plain-buffer
oracle signature, so a unit could not declare those branches dead (addresses in the appendix). The core is mirrored operation-for-operation by `index::parse_bucket_file` / `PageTable::parse`
and install-tested on all sixteen files. Not modelled: the writable path creates an empty segment when the file size is 0 (mode 2 with size 0 returns 9); a size above `0xffffffff` takes the
cleanup at `0x142510163` before parsing. `fs::read` returns all bytes or an error, so the client's short-read continuation cannot occur; a read failure is `Io`, where the client maps the OS
status (5 -> `0x14`, `0x70` -> 8, otherwise 7).

The section header's second word is a 32-bit hash of the section body; the entry block's second word is a rolling hash over the 18-byte entries. The client verifies both (`DynamicIndexHash`,
`0x142512c60`); `ow-casc` implements the same hash (`fn/DynamicIndexHash`); a one-off scan of the sixteen `.idx` files matched, and the in-crate test pins one real header and two rolling
states.

### Key to bucket

`DynamicKeyStateLookup` (`0x142501b40`, 318 B, signature `(manager, key[9], salt u8, request {u64 start, u32 len}, unused, out_range, out_entry) -> u32`) XORs the nine key bytes into one
byte `b`, computes `((b ^ (b >> 4)) + salt) & 0xf`, locks the per-bucket lock at `manager + 0xa58 + bucket * 8`, and looks the key up in that bucket's key state. Its three callers —
`DynamicContainerRead` (`0x1424f48d0`), `FUN_1424f2900`, `FUN_1424f4b30` — all pass salt 0 and, in `R9`, the request `{location + 0x1e, size}`. The bucket fold is 1:1 and is
`index::bucket_of`: the XOR visits key bytes 7,8,6,5,4,3,2,1,0 (unobservable for XOR), then `b ^ (b >> 4)`, a 32-bit add of the zero-extended salt byte and `& 0xf`. The shipped `u8` wrapping
add is observably the same under the mask.

**No five-stage unit**: the mutex calls at `0x142501bd4`/`0x142501c59` run on every path; the segment-open branch ends in the declared-open `DynamicIndexSegmentOpen`/`Load`; and the resolve
chain (`0x142511540` -> `DynamicIndexResolveRange` `0x1425115d0` -> `DynamicIndexFindEntry` `0x1425111a0`) is manager/segment state outside the plain-buffer surface. `bucket_of` is the fold
only; the lookup/resolve behaviour lives in `SegmentEntries::key_state`/`resolve_range` (install- and synthetic-tested, not a port), and the outputs are pinned by
`fn/DynamicIndexDecodeEntries` and `fn/DynamicIndexEntrySink`.

### Bucket to segment

There is **no container-header field** naming the segment. On open, `DynamicIndexOpen` (`0x14250e100`) first tries the sixteen cached segment numbers at index-manager `+0x68`, table
`+0x110`. A cold cache sends it to `DynamicIndexScanSegments` (`0x14250e720`), which enumerates the data directory and accepts exactly ten hex digits, a dot and `idx` (case-insensitive),
optionally with the `._idx` temporary marker. The first two digits are the bucket (the parsed byte must be below 16, so the first digit is `0`), the last eight the segment. The scan keeps
the **highest** segment per bucket; a read-write store deletes a lower or temporary file, a read-only store ignores it. `DynamicIndexSegmentOpen` (`0x14250e400`, 396 B) opens
`<base>/<bucket:02x><segment:08x>.idx`; the parser rejects a header bucket at `+0x0A` that disagrees with the bucket the name selected, so a renamed file cannot silently load. `+0x110` is a
runtime cache of the open segment number per bucket, not a header field. The open returns 0 when the segment is already open, 1 when the cached number is greater, otherwise opens and calls
`DynamicIndexSegmentLoad`, discarding its return and returning 0. All 21 callers pass `table[bucket]`. The container open loads all sixteen selected segments; a key lookup lazily opens its
own bucket's segment. The client never opens two segments for one bucket and never merges entries across files.

**`DynamicIndexSegmentOpen` has no harness unit**: the open path is file/CRT/IAT state (name formatting, IAT open, error mapping) and its final callee is itself declared open (addresses in
the appendix). The shipped `index::segment_name` matches the client's name for `bucket < 16` (all real callers) but is only the formatter: no cache check, no 0/1 status, and for `bucket >=
16` it writes two hex digits where the client writes `'0'` plus a NUL.

A read-only open requires all sixteen buckets. A missing file makes `DynamicIndexOpen` return 9 (0x12 if all sixteen are missing); a lazy open for a missing file returns 8 and the key lookup
fails. No fallback to another file.

### Entry to archive

Each entry is `key[9] | location[5, big-endian] | size u32 LE`; the location is `(archive << 30) | offset`. `DynamicContainerRead` adds the 30-byte data header (`0x1e`);
`DynamicContainerReadPage` (`0x1424fcd20`) shifts right by 30 to select the archive and masks with `2^30 - 1`. `DynamicContainerOpenArchive` (`0x14250c8f0`) opens `<base>/data.%03d` through
an archive-number cache and returns the file; a missing archive is an error, with no fallback. The shift and mask are set by the container constructor (`0x1424f3ee0` passes `0x1e`), not read
from the index header's offset-bits byte; `index::Location::data_archive` mirrors the addition. `DynamicContainerReadPage` rejects a range whose first and last byte are not in the same
archive with status 10, and `Store::read_payload` implements that rejection without splitting the range. No entry in this install crosses a `2^30` boundary, so `(packed + 0x1e) >> 30 ==
packed >> 30` for every key.

**Read, no unit**: `DynamicContainerOpenArchive` (`0x14250c8f0`, 484 B), `DynamicContainerReadPage` (`0x1424fcd20`, 374 B), `DynamicContainerRead` (`0x1424f48d0`, 608 B), `ArchiveRead`
(`0x1424f9fe0`, 280 B), the page-cache logger `0x1424f8440`, the shared vector grow `0x142388210`, `ContainerReaderInit` (`0x1424fbf00`, 410 B), `DatabaseOpenApplyParams` (`0x1424a6df0`, 894
B) and `DatabaseOpenConfigureCache` (`0x1424a7d70`, 427 B) — the blockers are all IAT/vtable/mutex state; each shipped equivalent is install-tested, not a port (extents and call sites in the
appendix).

### Archive page cache

`DynamicContainerReadPage` hands the archive-relative range to the reader object at `container+0xb38`, built by `ContainerReaderInit` (`0x1424fbf00`); its page cache is at `reader+8`, built by `PageCacheInit` (`0x1424f8790`).

**Geometry.** The cache does not read its geometry from the index header. The `.cmf` database open params carry the slot count at `+0x78` and the page size at `+0x7c` (`DatabaseOpenApplyParams` copies the 0x1a0-byte params to `reader+0x58`); the open path at `0x141fd20f0` sets `+0x78 = 0x10` and `+0x7c = 0`, and `DatabaseOpenConfigureCache` substitutes `0x10000` for a zero page size. This install runs **16 slots of 0x10000 bytes** (1 MiB). `PageCacheInit` allocates one page buffer per slot; the slot record is `0x70` bytes and the page table is a separate `0x38`-byte object holding the lock, the last-use clock at `+0x20`, the slot array at `+0x28` and the closed flag at `+0x30`.

**Key.** A page is keyed by `(archive number, page-aligned archive offset)`: the archive number is the qword at `handle+0x18` that `DynamicContainerOpenArchive` stores when it opens `data.NNN` (the archive ordinal, not a per-open id), and the offset is `absolute & reader+0x1c8` (`2^30 - 1`, from `1 << shift` with shift `0x1e` at `reader+0x1d0`) rounded down to the `0x10000` page. The slot also stores the bytes actually read.

**Read plan.** `PageReadPlan` (`0x1424faa20`) splits the range into a head fragment (offset to its page end), a run of whole pages and a tail fragment; its 0xb0-byte output has the head at `+0x30` (dest, page, len, slot, in-page, flag), the whole-page run at `+0x58` (flag, page `+0x60`, dest `+0x68`, len `+0x70`) and the tail at `+0x78` (dest, page `+0x80`, len `+0x88`, slot, in-page `+0x98`, flag). `PageCacheRead` (`0x1424fb1c0`) then looks the head page up (`PageSlotFind`, `0x1424fa440`, at `0x1424fb301`) and copies the fragment on a hit; looks the tail page up the same way (at `0x1424fb355`) and copies it on a hit — **both lookups run under the table lock, before any load**; on a head miss loads the whole page (`PageLoad`, `0x1424fa540`, at `0x1424fb3a4`); reads the whole-page run with **one direct read**, because the cache's non-blocking flag (`cache+0x10`, set by the open path) is set; and loads the tail page the same way (at `0x1424fb594`), only when the tail was not served and the whole-page run was read completely.

The two lookups are not free: `PageSlotFind` bumps `page_table+0x20` and the chosen slot's stamp on **every** call, hit or victim (`0x1424fa4ff..0x1424fa50a`), so a cold head read costs two passes and the slot the lookup touched is the freshest; `PageLoad`'s pass therefore skips it. After 17 distinct pages only slots 1,3,5,7,9,11,13,15 are resident, holding pages 16,9,10,11,12,13,14,15.

The completion (`PageLoadComplete`, `0x1424fadf0`, and `PageSlotPublish`, `0x1424f9bf0`) copies the full fragment from `page + in_page` and reports `stored - in_page` when that 32-bit wrapping difference is unsigned-below the fragment length, the full length otherwise, zero-filling past the served count. When `stored >= in_page` that is `min(fragment_len, stored - in_page)`; when `stored < in_page` the whole fragment is served from whatever the page buffer holds there. A range whose offset and length are both page-aligned never enters the cache (`ArchiveRead` sends it straight to the archive handle), a zero length returns 0 before any I/O, and the middle is direct, not page-by-page, on this install.

**Hit and eviction.** `PageSlotFind` scans the fixed table. A usable slot whose key matches *and* whose stored length covers `in_page + len` is a hit and takes the incremented table clock as its stamp. A miss — including a key match whose stored length is too short, e.g. the last page of a file — takes the usable slot with the smallest stamp (the largest `clock - stamp`, ties to the lowest index), bumps its stamp and reloads it. Slots marked busy/failed (`+0x2e != 0`) are never evicted. There is no free list and no general "LRU". The client also keeps a per-table lock and a per-slot event and can wait for another thread's in-flight page; a single-threaded reader cannot observe those states, and `ow-casc` keeps the surviving state (key, buffer, stored length, stamp) synchronously.

**Maintenance.** `PageCacheClose` (`0x1424f9eb0`) sets the closed flag and invalidates every populated slot; `PageCacheReopen` (`0x1424f9f90`) clears it; `PageCacheInvalidateAll` (`0x1424fab50`) and `PageCacheInvalidateRange` (`0x1424fabd0`) do the same without the flag. The read path calls `0x1424fff70` only when the container mode is not 2, so this install's read-only mode 2 never closes or flushes the cache during a read; the archive-number filter (`0x1424fcc80`) is skipped in mode 2 as well.

**`PageSlotPublish` (`0x1424f9bf0`, 591 B) — read, no unit.** The table supplies a bucket array at `+0x48`, a 16-byte entry array at `+0x50`, a next-index array at `+0x58` and a bucket count at `+0x68`; the slot supplies a waiting-key array at `+0x40`, its count at `+0x5c`, the page buffer at `+0x18`, the stored count, and the flag/invalid/busy bytes at `+0x2c..+0x2e`. Each waiting key is folded through the splitmix-style hash (shift 33, xor, `*0xff51afd7ed558ccd`, shift 33, xor, `*0xc4ceb9fe1a85ec53`), masked with `bucket_count - 1`, and walked through the bucket chain (`-1` ends) comparing the 16-byte entries' key word. On a match the entry's second word is the read plan; the head fragment is published when the plan's slot word at `+0x48` equals the slot, the tail when `+0x90` does. Publishing clears the slot word, copies the full fragment length from `slot + 0x18 + in_page`, stores the served count at `+0x44` (head) or `+0x8c` (tail), zero-fills past it when short, stores the `R9B` flag at `+0x54` or `+0x9c`, then stores `stored` at slot `+0x28`, fills the u32 array at `+0x38` with `0xff` for `*(slot+0x58)` entries, zeroes the waiting count, clears the busy byte, stores the last published plan pointer (or zero) at `+0x30`, and when the invalid byte at `+0x2d` or the flag is non-zero also zeroes the word at `+0x2c`, the key words at `+0x08`/`+0x10` and the stored count. It ends in a tail-jump through `0x14269eae0` on `slot + 0x68`, which jumps through the IAT slot at `0x142f2d5f8` — a lock/event release on every path, and the reason no unit exists: that offline qword is `0x3843c96`, not a mapped address; the hash table, waiting-key array and plan structs with absolute destinations also have no plain-buffer shape. The shipped `pagecache::copy_fragment` was corrected to this function's fragment copy (full-length copy, wrapping served count, then zero-fill); the hash/waiting-key publish, the slot post-writes and the tail release are not operation-for-operation in the shipped `PageCache`.

**`PageReadPlan` has a built unit but no five-stage word**: it publishes the refcounted archive handle, and with a null handle (the only kind the oracle can construct) the three refcount-block branches never execute, so coverage is 3/6 reachable branches and a branch that never ran cannot be declared unreachable. The plan is pinned by the Rust unit test that parses the same `plan_read_into` bytes.

**The archive-number set.** `ArchiveSetContains` (`0x1424fcc80`, 150 B, `0x1424fcc80..0x1424fcd16`, no `.pdata` entry) is verified by `fn/ArchiveSetContains`. The set is the 0x28-byte object at `reader+0x238`: heads at `+0`, keys at `+8`, next at `+0x10`, `bucket_count` u32 at `+0x20`. The reader zero-extends the archive number (`mov r9, rdx` at `0x1424fcc87`), applies the splitmix64 finalizer, takes the bucket `((h>>33) ^ (u32)h) & (bucket_count - 1)` and walks the chain comparing the 8-byte key; a null set or heads, a head of `-1`, or a chain ending at `-1` returns 0. The two surviving mutants are the first hash shift's ±1 boundaries, equivalent because the input is a zero-extended u32. The set's construction and the mode-2 skip are the declared gap.

**There is no read-size threshold.** A one-byte unaligned read loads its whole 0x10000-byte page and copies one byte; a multi-megabyte unaligned read is one head page load, one direct whole-page run and one tail page load; a page-aligned, page-multiple read of any size is one direct read and never touches the cache.

**Statuses.** A page or direct read reports 0 with the bytes actually read, and a short read at the archive's end is not an error; a read failure is status 8 at `DynamicContainerReadPage` and the slot returns to the empty usable state. `DynamicContainerReadPage` returns 10 for an archive above `0x3fe` or a range whose first and last byte are not in the same archive — it does **not** split at a 2^30 boundary. `DynamicContainerRead` returns the lookup status (0/2/3/4/...) or the page status; on 0 with a short count it logs `dynamic_container.read_truncated.count` and records the short range. No entry in this install takes that path.

**Install proof.** `crates/ow-casc/tests/page_cache_real.rs` opens the real store, resolves a small and a large record and compares `Store::read_payload` with a direct archive read: small record 33,885 B stored / 33,855 B payload, first read exactly one whole-page read at the page-aligned offset and second read no archive I/O; large record 248,182 / 248,152, exactly three reads (head page, one direct whole-page run, tail page) in that order; after 17 distinct pages the 16-slot table still holds 16, the first page is gone, and re-reading it is a miss that loads the page again. The synthetic tests in `pagecache.rs` pin every branch: an unaligned read and a hit, an aligned bypass, a head/middle/tail range, 17-page eviction and reuse, a short page that is not a hit and is zero-filled, a zero-length read, an I/O error that resets the slot, a closed table, and the plan fields at every boundary.
### Proof on this install

One pass over all 1,148,620 entries of the sixteen files:

| class | entries | rule |
|---|---:|---|
| real keys | 1,147,132 | `bucket_of(key, 0)` equals the file's header bucket |
| archive-header placeholders | 1,488 | `bucket_of(key, 1)` equals the file's header bucket |
| unmatched | 0 | — |

The 1,488 placeholders are 93 archives × 16 slots: a 30-byte record at `offset = 30 * bucket`, `key[2..4] == 00 28`, and one fixed five-byte suffix. They sit in the first sixteen 30-byte
slots of each archive, not at hash-selected buckets, and match the formula with salt 1. The read path's salt is 0, so it never looks them up. Separately, 806 keys appear twice in one bucket
— one entry at the 30-byte header, one at the payload (`offset + 30`, `size - 30`). The client chooses the first (header) entry; `SegmentEntries` keeps the file order and returns it.

The bucket hash and the segment/archive selection are inline and stateful (a typed manager plus a directory scan), so they have no five-stage differential unit. The proof is
`crates/ow-casc/tests/bucket_hash_real.rs` (all keys, all archive numbers, selected segment numbers) and the synthetic tests in `index.rs` and `container.rs` (the fold, the filename parser,
the highest-segment scan, two-segment selection, no cross-bucket merge, a missing bucket).

The entry search is also stateful: `DynamicIndexFindEntry` builds a decode context with an allocator, reads an optional page table and calls `DynamicIndexDecodeEntries`.
`crates/ow-casc/tests/index_find_real.rs` walks every entry in the selected segments: `find_range` equals each key's contiguous equal group, all 1,147,132 salt-0 entries resolve to the first
entry of their group, the 1,488 salt-1 placeholders resolve to nothing, and each of the 806 duplicate pairs resolves to the header entry whose stored record is the 30-byte header followed by
BLTE. The same pass asks `Store::resolve_range` for every key's client request `(0x1e, size - 0x1e)`: all 1,147,132 salt-0 keys return status 0 with the absolute range `(packed + 0x1e, size
- 0x1e)`, all 1,488 salt-1 placeholders return status 2, and each duplicate request starts at the second entry's packed location and ends at the header entry's end. It also parses all
sixteen page tables: 2,560 pages, 53,760 record slots, 0 non-zero stored hashes, first zero at page 0 record 0, and no page-table key resolves. `Store::entry_count` is 1,148,620;
`Store::key_count` is 1,147,814 because 806 keys are listed twice. The pure search is checked against a linear first/last scan in `find_range_agrees_with_a_linear_scan`; the page-table
parser and lookup by `page_table_parses_and_selects_in_page_order`, `a_zero_page_hash_stops_the_scan`, `a_page_record_hash_must_match_its_payload`, `a_short_page_table_is_rejected`,
`page_collision_uses_decode_order`, `page_counts_one_and_many_share_the_lookup_order`.

### Entry search and duplicates

`DynamicIndexFindEntry` (`0x1425111a0`, 921 B through the `ret` at `0x142511538`; signature `(segment, key[9], key_state, out_page, out_record)`) lower-bound searches the segment's 18-byte entries in non-decreasing 9-byte key order: entries at `+0x58`, count at `+0x60`, page-table base at `+0x68`, page count at `+0x70`. `lo = 0`, `hi = count`; each step `mid = (lo + hi) >> 1` (32-bit, at `0x142511221`) and `memcmp(key, entry + mid * 18, 9)` through `0x142efecf0`; a smaller key moves `hi` to `mid`, a greater one moves `lo` to `mid + 1`, and equality records `mid`, expands backward then forward over the equal keys (first eight bytes then the ninth) and stops. The `cmp ebx, r15d; je` at `0x142511265` can never be taken. It then decodes `[first, one-past-last)`; an absent key yields an empty range at its insertion point. The key state is the caller-built one from `DynamicIndexFindContextInit` (`0x142520520`: found `+0x10`, chosen `+0x18`, interval buffer `+0x28`/base `+0x128`, count `+0x130`, capacity 16 at `+0x134`) — this function does not call that init, `DynamicIndexResolveRange` does. The page scan (`0x142511318`) is skipped for a zero page count and returns `(0, 0)` then, `(page_count, 21)` for a full table, and the first zero's `(page, record)` otherwise. The shipped `index::find_entry` is that byte view operation for operation, and `SegmentEntries::key_state` builds its state through it. Two grow paths are declared gaps: the pointer array past 32 matches (`0x1425113b2`) and the interval grow inside the decode (`0x14252073a`); the fixture pins matches <= 32 and decode appends <= 8 against the fresh capacity of 16. `DynamicIndexResolveRange`'s two output words are the page and record index, both 0 when the scan stops at the first record.

`DynamicIndexDecodeEntries` (`0x1425209a0`, 693 B, whole `.pdata` root) clears the interval count, decodes the sorted equal range, then the matching page records in page/record order, and calls `DynamicIndexNormalizeIntervals` (`0x1425208d0`) once at the end. One equal entry is sink type 1 (found, chosen, clear intervals, append its resident interval); two or more are type 2 for the first (found, chosen, clear intervals) and type 6 for each later entry (append resident), so the chosen entry is the first equal entry and on a duplicate pair the only interval comes from the second. Seven arguments: the key state, the entry range begin/end, the pointer-array begin/end and the contiguous record range begin/end. The entry count is `(end - begin) / 18` (the signed magic division at `0x1425209d6`); the pointer array holds pointers to 19-byte payload records, the contiguous range holds those records back to back, each decoded with its own type byte at `+0x12`. A null or empty range of any source is skipped, and the found flag/chosen entry are preserved until a sink changes them — only the count is cleared up front. Unit `fn/DynamicIndexDecodeEntries`; declared gaps are the capacity-grow path through the sink, equal interval starts (the unstable sort's tail), and a live logger for the sink's type 4/5 log call at `0x1424f8440`.

`DynamicIndexEntrySink` (`0x142520590`, 308 B, the code `..0x1425206a8` then the 7-dword jump table at `0x1425206a8`) dispatches one record by its type byte in `DL`: `movzx eax, dl; dec eax; cmp eax, 6; ja` sends 0 and anything above 7 to the default `ret` at `0x1425206a2`. Type 1 (`0x1425205bf`) sets the found flag at `+0x10`, copies all 16 bytes of the entry to the chosen record at `+0x18` (`movups` at `0x1425205c5`, so the trailing dword at `+0x24` comes with it), clears the count at `+0x130` and appends the entry resident. Type 2 (`0x1425205e6`) is the same without the append. Type 3 (`0x142520600`) clears the found flag, the chosen location and size, and the count, but writes nothing to the trailing dword. Type 4 (`0x142520619`) logs through `0x1424f8440` with `[obj+0x08]` (a float at `0x142f7aae4` is loaded for it), then clears the count and appends the *current* chosen entry resident; type 5 (`0x14252065b`) logs and clears the count only. Type 6 jumps to `0x1425205d3` inside the type-1 block and shares its resident-append tail with no found/copy/clear prefix. Type 7 (`0x14252068f`) clears `r8d`, so its append is non-resident and normalizes immediately. Unit `fn/DynamicIndexEntrySink` pins every type against `KeyState::sink`; the read needed one shipped-code correction — `ChosenEntry` now carries the trailing dword, so the 16-byte copy on types 1/2 and its preservation on type 3 are exact. Gaps as for the decode; on types 4/5 the unit allows the float constant and the stack-cookie global `0x143ac5f40`.

`DynamicIndexAppendInterval` (`0x142520700`, `..0x1425208c1`) writes two 16-byte `{u64 start, i32 delta}` events: `(start, +1)` and `(start + (u32)len, -1)` resident, or `(start, -0x40000000)` and `(start + (u32)len, +0x40000000)` non-resident. Only the non-resident append normalizes immediately; the decode pass normalizes once at the end. The end is a 64-bit add of the 32-bit length. The count at `+0x130` is incremented once per event, only the start and delta words of each record are written, and the base at `+0x128` and capacity at `+0x134` are untouched on the no-grow path. The grow path (`count + 1 >= capacity`, `jb` at `0x14252073a`) logs, doubles the capacity, allocates through the allocator vtable at `[obj]` (`+0x18` alloc, `+0x30` free), copies and frees the old buffer unless it is the inline one at `obj+0x28`: read, not ported, and the unit's declared gap. Unit `fn/DynamicIndexAppendInterval` pins `capacity > count + 1`. Harness surface: 3-arg ABI (RCX obj, RDX entry, R8B resident), the event buffer embedded in the obj pointee (0x2000-byte blob, header + events at 0x1000, reloc at `+0x128`).

`DynamicIndexNormalizeIntervals` sorts the events by start (the client's unstable 16-byte sort), sums each equal-start group with 32-bit wrap, and keeps only coverage crossings: `(start, +1)` when coverage goes from `<= 0` to `> 0` and `(start, -1)` when from `> 0` to `<= 0`. The group's start is the first event's start; non-crossing groups disappear. The buffer is a count at `+0x130` over a fixed array: the compaction leaves the sorted records past the new count in place, and a count clear leaves every slot, so `IntervalSet` models the count separately from the slots it has written. Unit `fn/DynamicIndexNormalizeIntervals`.

`DynamicIndexRangeIsResident` (`0x142520c60`) walks the normalized events while `event.start <= request.start`, adding deltas with 32-bit wrap. If the buffer ends there it answers `!resident` (an empty tail is outside every interval); otherwise it accepts only when the coverage matches the flag (`> 0` resident, `<= 0` non-resident) and `request.start + len <= next_event.start`, the end comparison being inclusive. The client's flag-mismatch return is non-zero with a zero low byte and every caller tests only the low byte, so `ow-casc` models the answer as a bool.

`DynamicIndexResolveRange` (`0x1425115d0`) first requires a chosen entry (status 2 otherwise). It rejects `start > size` (status 4); a length of `0xffffffff` becomes `size - start`; it rejects `start + len > size` (status 4). The output range is the absolute `packed + start` with that length, written before the resident check. A non-zero length is then checked with resident flag 1 — failure is status 3 and leaves the entry unwritten — and a zero length skips the check and succeeds. `DynamicIndexResolveKeyRange` (`0x142511540`) is the wrapper `DynamicKeyStateLookup` calls: 0 success, 2 no entry matches, 3 not resident, 4 past the entry.

`DynamicContainerRead` asks for `(caller_offset + 0x1e, caller_len)`. `Store::read_payload` is that request for a full record: it resolves `(0x1e, size - 0x1e)`, reads exactly that payload range through the archive page cache and returns the bytes without the data header. `Store::read_stored` is the full-record compatibility wrapper used by the tests (`blte::decode` accepts either form): it calls `read_payload` and prepends the 30-byte data header with one un-cached read, which the client's read path never performs. Status 2 is `KeyNotFound`; 3/4 is a parse error. The install's 806 duplicate keys only read because the second entry's type-6 interval is exactly that payload range. The short-record and status-3/4 error paths of `read_payload` are not exercised: every install record carries the 30-byte header and every payload request is resident; a short read is tested with a synthetic archive.

The interval arithmetic is synthetic-tested (merge, adjacency, overlap, gap, i32 wrap, non-resident holes, all four statuses, `0xffffffff`, every sink type, duplicate decode order, type-7 split). The install sweep exercises the type-1 and type-2+6 paths on every key. Page types 3/4/5/7 are synthetic only: this install's page tables have no records. Units `fn/DynamicIndexFindEntry`, `fn/DynamicIndexResolveRange`, `fn/ArenaAppendKind1`, `fn/ArenaAppendKind2`, `fn/ArenaAppendKind4`, `fn/ArenaAppendKind5`.
### Page-table writer (read, not ported)

`DynamicIndexPageInsert` (`0x142511d20`) is the only writer; the wrapper at `0x142511c90` forwards its five arguments, returns the insert's status and then calls `0x142520f50` with zero and the context's word at `+8` (a no-op: the logger acts only on 1 or 2). Arguments are the find context, the 9-byte key, the record type, an optional range `{u64 start, u32 len}` and an optional 16-byte out-entry; with a type other than 3 the range is required, and a null range with any other type returns `0xa` before any state is touched. The function runs the same `DynamicIndexFindEntry` walk into a fresh context, and the record index it returns is the first zero stored hash in page/record order, or 21 when no slot is free — there is no free list and no per-page header, so records fill sequentially. Table full (record index 21, the find function's `0x15` sentinel) frees the context and returns `0xf` with the out-entry unwritten; otherwise the chosen entry's 16 bytes go to the out-entry first, before the range check and even when the insert later fails (a null out-entry is allowed).

A record sits at `page * 0x200 + record * 0x18`: the stored hash (u32 LE), the 9-byte key, the 5-byte big-endian absolute location (`chosen.location + range.start`), the 4-byte LE size (the length truncated to 32 bits), the type byte and one pad byte. The payload is stored first, then exactly those 19 bytes are hashed with `DynamicIndexKeyHash(record + 4, 0x13, 0)`, bit 31 is set, a full fence runs and the hash is stored last; the pad byte at `record + 23` is neither written nor hashed.

`0x142520cc0` is the insert gate: the find context, the type, the absolute range and a one-byte no-write flag that starts clear. It applies the read path's chosen-entry and interval state but answers with a status instead of appending intervals — type 1/2 returns `0xc` when the key is already chosen; type 3 returns 2 when it is not chosen; types 6/7 return 2 when it is not chosen, 4 when the range leaves the chosen entry, and set the no-write flag when the range is already fully resident (6) or non-resident (7); any other type returns 1. A non-zero status is returned unchanged; a set no-write flag returns 0 without a record.

Status word: 0 written or already in the requested state; 1 unknown type; 2 no chosen entry for type 3/6/7; 4 range outside the chosen entry; `0xa` invalid arguments; `0xc` a type-1/2 key already present; `0xf` table full. Every insert appends, so an older record with the same key stays put, page-record order is append order, and an equal entry-block range still wins the read path's choice. The record-type write wrapper is `0x1425033e0` (types 6 and 7).

After a successful write, a record index of 20 (last slot of a page) with `page & 7 == 7` flushes the preceding eight pages through `0x1426a8ce0`: the mapped-view record at context `+0x18`, a zero flag, the byte offset `table_base + (page - 7) * 0x200 - segment_base` and length `0x1000`. The callee rejects a null view, a short view or an offset past `size - length` with `0x57` (`ERROR_INVALID_PARAMETER`), else flushes the 4 KiB span through one indirect slot and, when the caller's flag is zero, the view's file handle through a second; a non-zero result is formatted by `0x142511f10` into a discarded stack buffer. The two import names are not readable (the on-disk name table is zeroed), so the call shapes identify a mapped-view flush and a file-handle flush, not their exact APIs.

`DynamicIndexKeyInsert` (`0x1425032d0`) is the layer above: it calls the wrapper, and on `0xf` asks `0x14250dc30` for the bucket's next segment, stores the new number at `(manager[0x68] + 0x110 + bucket * 4)` and retries once; a retry that still fails non-type-3 goes to `0x14250d170`, which formats the key at `0x14269acd0`. Twelve functions call it, fourteen call sites; the read path never does.

`ow-casc` does not implement the writer: it is allocator and I/O state rather than a pure function, and all five type-3 call sites pass a null range (for example `0x142500430` at `0x142500541`), so the location and size written into those records come from uninitialised stack slots — the type-3 sink ignores both, so the calls are functionally deletes, but the record bytes are not a function of the arguments and no bit-exact golden vector can exist. The install has no positive page record either: all 2,560 pages are zero.
## Encoding file

`EncodingHeaderParse` (`0x142498920`) reads the 22-byte header. It accepts only when the bytes are `'EN'`, version 1, byte 17 zero, both key widths 1..16, and both page sizes, both page
counts and the espec block are non-zero. It writes the client's 40-byte output struct **before** the value checks run: ckey width at `0x11`, ekey width at `0x12`, ckey->ekey page count at
`0x14`, ckey->ekey page bytes at `0x18`, ekey->espec page count at `0x1c`, ekey->espec page bytes at `0x20`, espec block size at `0x24`. A header with a zero page count therefore still has
every field written when the parser returns 8. `ow-casc` keeps that order in `encoding::write_header_fields`; `EncodingHeader::from_bytes` is the safe wrapper. Unit `fn/EncodingHeaderParse`.
The file's integers are big-endian; the client assembles each with a shift-and-or sequence, stores it host-order, and shifts a page size left by ten to turn its KiB count into bytes. The
seven value checks (ckey 1..16, ekey 1..16 via `(u8)(ekey - 1) <= 15`, both page sizes, both page counts, the espec block non-zero) run after the writes, so a value failure still leaves
every field written. Not tested: a null `data` pointer. The 16/16 limit is the page reader's, not the parser's: widths 1..16 are pinned as accepted.

The installed header is 16/16 keys, 4 KiB pages, 16025 + 10519 pages and a 1,484,507-byte espec block. The section reader uses the client's `width + 0x10` index stride, and the pure `find_*`
helpers take the widths from the info struct. The public `EncodingFile` wrapper still refuses a header that is not 16/16 (`Error::UnsupportedKeyWidth`) because the install's file is 16/16;
that limit belongs to the wrapper, not the client or the lookup.

`EncodingSectionsRead` (`0x1424d1c60`) is the section reader, called from the encoding state machine `0x1424d16c0` (state 3); it takes the read object in RCX and a one-byte "started"
out-parameter in RDX. The parsed header lives in the 0x50-byte info struct at `reader+0x88`: the client's 40-byte header at `+0x00..+0x27` and five section pointers at `+0x28` (espec),
`+0x30` (ckey index), `+0x38` (ckey bodies), `+0x40` (ekey index), `+0x48` (ekey bodies). The stream descriptor at `reader+0x48` carries the stream's `u32` length at `+0x10`. Every offset
and size is computed in a 32-bit signed register and handed to the range reader as a `u32`:

| section | offset | size |
|---|---|---|
| espec | `0x16` | header `+0x24` |
| ckey->ekey page index | `0x16 + espec` | `(ckey_width + 0x10) * ck_count` |
| ckey->ekey page bodies | previous + previous size | `ck_page_bytes * ck_count` |
| ekey->espec page index | previous + previous size | `(ekey_width + 0x10) * ek_count` |
| ekey->espec page bodies | previous + previous size | `ek_page_bytes * ek_count` |

Each allocation passes alignment `0x10`. The index entry is `first key[width]` plus a 16-byte page hash; the section size arithmetic is why a header with a different key width moves every
later section. Because the arithmetic is 32-bit, a product or offset sum that overflows wraps before the range check. The client allocates five buffers and reads into them; `ow-casc` slices
the already-decoded stream instead — same bytes, and the client's allocation-failure path has no Rust equivalent.

The five reads go through the generic range reader (`0x1424d14c0` builds a request, `0x142495ee0` reaches `0x142494d10`, which copies the stream descriptor and queues it). The function then
takes the container's lock at `container+0x498`, drains the reader's pending list at `reader+0xb8` until the head points to itself (`0x142496bd0` per request), releases the lock and returns
0. It sets `reader+0x40` to 4 and the out-parameter to 1. The completion callback `0x1424d1a60` decrements `reader+0xc8` and merges each read's status into `reader+0x168`; at zero it moves
the state machine to 5, or 6 on error.

The range rule is `offset > stream_len || (offset == stream_len && size != 0)` for a rejection; otherwise a request crossing the end is clamped to `stream_len - offset` and flagged short.
The read completion `0x142495470` turns the short flag into status 14. `EncodingHeaderRead` (`0x1424d1b40`) gives status 14 to a header read that is not exactly 22 bytes and also remaps a
header-parser reject (the parser's 8) to 14; its only path to 8 is a redundant check of the two page-byte fields, which cannot fire after an accepted header.

**`EncodingHeaderRead` has no unit** (`0x1424d1b40..0x1424d1c59`, 281 B): the body is a refcounted state-machine step whose callees are allocator, stream, vtable and lock state — no
plain-buffer signature (addresses in the appendix). The shipped `encoding.rs` needs no change: it already models the remap (`Error::open_status`) and the verified callee. The one pure
callee, the status merge at `0x14249f7a0`, is read but has no unit.

The client issues all five reads and merges statuses in completion order; `ow-casc` reads synchronously and reports the first failing section in layout order, so a file with two different
failures could report a different one.

`EncodingEspecStringIndex` (`0x142498a70`, 217 B, `0x142498a70..0x142498b49`) is the post-read step that builds the espec string index. Its only caller is the open step `0x1424d16c0` (call at `0x1424d1728`, on the
sub-object at `[rbx+0x88]`); on a zero return the caller writes 1 at `[sub-object+0x10]`. It takes one pointer to a struct with the block size as a u32 at `+0x24`, the block pointer at
`+0x28`, and a pointer vector at `+0x50` (allocator `+0x50`, buffer `+0x58`, size `+0x60`, capacity `+0x64`). In order it reads `block[count - 1]` (offset a zero-extended 32-bit `count - 1`,
so an empty block reads `base + 0xFFFFFFFF`, in the oracle arena the `0xC3`-filled sentinel page) and returns 8 unless that is zero; counts NUL bytes into a 32-bit counter; reserves the
vector through the shared vector grow `0x142388210` (a no-op when the count fits); returns 0 for an empty block (unreachable, since the empty block already returned 8); and otherwise walks
the block once: at every NUL it calls `0x1426cce30` on the current string start, returns 8 when that length is zero, and appends the string start at `buffer[size * 8]`. The grow path
(through the allocator vtable at the vector's `+0x50`) is the unit's declared gap; a fresh object's empty vector always takes the no-grow route. `EncodingFile::parse` uses the shipped
`espec_string_index` for the tail check and entry count, storing the client pointers as offsets; unit `fn/EncodingEspecStringIndex`.

The installed decoded stream is 111,058,223 bytes; the five sections end at 111,058,161, and the last 62 bytes are the builder's debug string
`b:{22=n,1484507=z,512800=n,65638400=n,336608=n,43085824=n,*=z}`, whose five numbers are exactly the section sizes and are never read by the client. Sections: espec 22 + 1,484,507, ck index
1,484,529 + 512,800, ck bodies 1,997,329 + 65,638,400, ek index 67,635,729 + 336,608, ek bodies 67,972,337 + 43,085,824. Walking all 16,025 ckey pages gives 1,714,571 entries and 1,714,573
ekeys; the two physically full pages (7664 and 13330, both stopping at 4,082) carry the only two double-ekey entries; their `u32` decoded sizes sum to 193,863,820,123 bytes. Walking all
10,519 ekey pages gives 1,714,573 entries, only the last page has an `0xFFFFFFFF` terminator, and the espec index range is 0..=29,693; their `u40` stored sizes sum to 99,356,850,082 bytes,
every fifth byte is zero, so the client's 32-bit read of the tail is the same value as the full 40-bit value here. The espec block has 29,694 NUL bytes and every index is used. All 26,544
page hashes equal MD5 of their page body. The first ckey page starts at `000029571a8ec20b5b56ba7719fbeb6f` (page hash `eb565d89ce6518e251036b616aa007f4`); the first ekey page starts at
`000000c38d1651fc6b938f1310dedbd1`. Measured by `crates/ow-casc/tests/encoding_real.rs` (about 3 s in a debug build).

### Page lookup

`EncodingPageIndexSearch` (`0x142498880`) is the page-index binary search: the index base, page count, key width, key and key length. An entry is `first key[width]` plus the page's 16-byte
MD5, so the stride is `width + 0x10`. `mid = ((hi - lo) >> 1) + lo` in 32-bit unsigned arithmetic, `memcmp(key, entry, key_len)`, return `mid` on equality, raise the low bound to `mid + 1`
when positive, lower the high bound to `mid` when negative, loop while `lo < hi`. The miss is `lo - 1` with 32-bit wrap (`0xFFFFFFFF` when the key is below page 0). The chosen page is
therefore the one whose first key is the greatest `<= key`, **not** the first page whose first key is `>= key`. The caller compares the return with `-1`. Verified by
`fn/EncodingPageIndexSearch`. The entry offset is a 32-bit product, so a page count high enough to wrap it is outside what the arena can represent and is declared open.

`EncodingFindCKey` (`0x142498540`) uses that search with `min(key_len, ckey_width)`, then starts the page body at `page * ck_page_bytes` (`IMUL`, 32-bit) and walks to `start +
ck_page_bytes`. A ckey record is `u16` count, a big-endian `u32` decoded size, `ckey[ckey_width]`, then `count * ekey_width` bytes of ekeys. **Only the low byte of the count is read**: a
zero low byte ends the page, a nonzero high byte is ignored. A hit writes the record's address to the out slot and returns 0; a miss returns 6 and leaves the out slot zero.
`EncodingFindEKey` (`0x142498610`) is the ekey equivalent; its page search uses the caller's **full** key length, its record scan `min(key_len, ekey_width)`. An ekey record is
`ekey[ekey_width]`, a big-endian `u32` espec index and a big-endian `u40` stored size; an espec index of `0xFFFFFFFF` ends the page. Both scans advance with 32-bit arithmetic. Units
`fn/EncodingFindCKey`, `fn/EncodingFindEKey`.

`EncodingResolve` (`0x142498700`) is the caller-level resolve: returns 1 when the info struct's `+0x10` ready byte is zero, copies the ckey, gets the ckey record's `u32` decoded size for
`+0x10`, copies the first ekey to `+0x14` when the info struct's `+8` is zero, or - when `+8` selects the multi-ekey path - runs `0x142498b50`'s **last-to-first walk**: it starts at one past the
record's last ekey (`count*ekey_width + ckey_width + 6`), steps back one width at a time, memcpys each candidate into `+0x14` and asks the `+8` object (vtable slot `+0x28`) to accept it;
the first accepted candidate ends with status 0, and only a walk that retreats past the first ekey ends with status 7 - the slot then holds the *first* ekey's bytes (the walk's next-to-last
memcpy), so "the last ekey and 7" was the wrong reading; a zero-count record returns 7 before any memcpy. The multi path is not reached on this install, whose two double-ekey records never
see a non-null `+8`. The resolve writes the ekey width at
`+0x30`, looks the ekey up, reads the **low four bytes** of the ekey's `u40` into `+0x24` (the fifth byte at `+4` is never read), and resolves the espec index to a string pointer through the
table at `info+0x58`. The first sampled install record proves both sizes: the ckey's `u32` is 524,304 and equals `Store::open_ekey`'s decoded length, while the ekey's tail is 3,530. The
resolve's ekey is the MD5 of the stored bytes (`0x14248e250` hashes the read buffer of `+0x24` bytes and compares with the ekey at `+0x14`), which is why the two sizes differ. No standalone
unit: it composes the two finds and the espec table; the walk itself is `ow_casc::encoding::resolve_ekey`. Next anchor for the full proof `crates/ow-casc/tests/encoding_real.rs`
(cross-check every ckey's resolved ekey decoded size against the CDN index entry's encoded size).

**The read-path lookup never checks the page hash.** `EncodingPageIndexSearch` uses the 16 hash bytes only as part of the `width + 0x10` stride; `EncodingFindCKey`, `EncodingFindEKey` and
`EncodingResolve` never read them and contain no MD5 call. The measured relation (page hash == MD5(page body) on all 26,544 pages) is a format fact, not a read-path check; whether a repair
or write path verifies it is not claimed.

The lookup's boundary rule is checked on every install page: all 16,025 ckey first keys and all 10,519 ekey first keys resolve to their own page; all 16,024 and 10,518 keys strictly between
consecutive first keys resolve to the earlier page; a key above the last first key resolves to the last page. The synthetic tests cover the empty index, the exact/between/below/above cases,
a zero low count byte after a record, a nonzero high count byte, a record after the ekey terminator, duplicate keys, compare lengths 0/1/2 and widths 1/2/4/8/16.

## BLTE

`BlteFrameHeaderParse` (`0x1424a90e0`) is implemented operation for operation but has **no unit**: after the validation prefix it builds the chunk table with three calls through the IAT (`0x1424a92a4`, `0x1424a9301`, `0x1424a936c`, all through the import slot at `0x143aafdc9`, and the type-`0x10` extras through `0x143aafdd0`), i.e. a heap allocation of `count*0x18 + 8` and of `count*0x10`, plus the parsed digest and count into the caller's out struct; the oracle maps the image and an arena, not the process heap. It first requires at least `0x24` bytes, then checks the `BLTE` magic, a non-zero big-endian header size at `+4`, a frame type at `+8` of `0x0F` (24-byte records) or `0x10` (40-byte records), and a non-zero big-endian `u24` count at `+9`. The header size must equal `12 + record_size*count` and the buffer must contain that many bytes. It computes MD5 over exactly `header_size` bytes; the caller's optional digest is compared only when the check flag is non-zero. Status 7 is need-more (`0x24` or the declared size), 8 invalid. `BlteFrameHeaderOpen` (`0x1424a9590`) and `BlteFrameHeaderOpenEx` (`0x1424a9670`) are the wrappers. Each record is `stored u32 BE`, `decoded u32 BE`, `md5[16]`; type `0x10` adds `extra[16]` in a parallel array whose contents no reader consumes (only an existence check in `0x1424a9a20`). The read path parses with the check flag clear and never compares the per-chunk MD5s. Chunk 0 starts at `header_size`; no hash sits between the table and the first chunk.

Block modes: `N` stored (`BlteBlockReadStored`, `0x1424d7850`), `Z` zlib (`BlteBlockReadZlib`, `0x1424d7ca0`), `E` Salsa20 (`BlteChunkDecrypt`, `0x1424d68a0`, key from the caller's keyring), `4` LZ4 (`BlteBlockReadLz4`, `0x1424d6e50`); anything else is status 8. `BlteBlockRead` (`0x1424d61b0`) accepts an `E` IV of 0..8 bytes and reaches the stored reader through the object vtable slot `[rax+8]` at `0x1424d668a`. `0x1424eb510`, the top-level direct reader, has the same four modes and returns status 5 for `F`/`O`; there is no `A` case in either function, so `A` and `F` are not block modes of this build.

`BlteBlockReadStored` is verified by `fn/BlteBlockReadStored` (merged extent `0x1424d7850..0x1424d792b`, 220 B; `.pdata` root only `..0x1424d78cc`): a streaming copy with a one-byte state flag that zeroes both out counters, returns 3 for a null `dst`/`src`, consumes the mode byte when the state flag at `+0x10` is non-zero (status 0 for `src_len < 1`, 8 for a mode other than `N`), returns 0 for a zero `dst_len` or an exhausted `src`, and otherwise copies `min(end - src, dst_len)` through the CRT `memcpy` (`0x142efe2b0`), adding the length to both counters and to the state dword at `+0xc`. The two null tests are declared unreachable (the harness gives every pointer a non-null arena address).

The other three are read, no unit. `BlteBlockReadZlib` (`0x1424d7ca0`) calls the client's own inflate (`0x1425233d0`, 6,460 bytes, a pure image body: callees only `0x142528250`/`0x142527e70`/`0x142525030`/`0x142528700`/`0x142528cc0` and the CRT `memcpy`), which is unit-able, but the shipped `decode` uses `flate2`, so a unit would only prove the two agree on valid streams. `crates/ow-casc/src/inflate.rs` is a from-scratch port of that body (the client's zlib 1.3, `inflate 1.3 Copyright 1995-2023` at image `0x143477751`) with the client's `z_stream` layout (`state` at `+0x28`, `zalloc`/`zfree` at `+0x30`/`+0x38`, skip-checksum bit at `+0x50`) and the `0x1bf0`-byte `inflate_state` (`+0x90 lens[320]`, `+0x310 work[288]`, `+0x550 codes[1444]`); callees identified as `0x142528250` crc32, `0x142527e70` adler32, `0x142525030` updatewindow, `0x142528700` inflate_table, `0x142528cc0` inflate_fast. Two bugs were found and fixed (the `CODELENS` pass did not drop the code's bits; the Huffman lookup did not re-read the entry after pulling bytes). It still fails on a repetitive payload (two zero bytes at record 686 of `"000000\n000001\n..."`, 20 000 records, and wrong bytes there at levels 6 and 9) and on the install suite (`blte_real`, `inflate: -5`). **The `Z` path therefore stays on `flate2`** until the port is correct and has a unit (`fn/Inflate`); nothing is claimed as 1:1. `BlteChunkDecrypt` (`0x1424d68a0`) calls the caller's keyring through `call r9` at `0x1424d6911` and `call r10` at `0x1424d69e7` — a runtime object the oracle cannot construct. `BlteBlockReadLz4` (`0x1424d6e50`) allocates through the IAT slot reached by `call [rip + 0x15d8dd1]` at `0x1424d6ff1`, then calls `Lz4Decompress` (`0x1426207f0`).

`E` chunks carry a one-byte key-name length (must be 8), the 8-byte key id, a one-byte IV length (0..8), the IV and the cipher byte `S`. A keyring miss is status 13. Salsa20 starts at counter 0, the IV is zero-extended to 8 bytes, and the chunk ordinal is XORed into its low four bytes. The plaintext's first byte is the real block mode.

`BlteBlockReadLz4` reads an 11-byte block header: `4`, version `0x01`, a big-endian `u64` declared size (checked only against `0xffffffff`), and a block-size exponent in `5..=16`. The block size is `1 << exponent`; each slice is fed to the stateless `Lz4DecompressSafe` (`0x1426201d0`) with a compressed bound of `block_size + 0x10 + block_size/0xff`. `Lz4Decompress` (`0x1426207f0`) is called with a zeroed 32-byte context from `Lz4ContextCreate` (`0x1426201c0`), so it always takes the stateless path. A decode of zero or more than `block_size` is status 8. A compressed slice shorter than the bound returns 0 without consuming input; `decode_lz4_chunk` treats that as an error because it already holds the whole chunk.

MD5 is standard and the client stages it: `Md5Init` (`0x1426a5100`), `Md5Update` (`0x1426a4f40`), `Md5Final` (`0x1426a5010`), `Md5Transform` (`0x1426ab530`, 64 rounds; its Ghidra listing stops after the first 64 bytes and the rest of the straight-line body belongs to no function, continuing at instruction boundaries to the return `0x1426ab530..0x1426abca9`, 1913 bytes, no conditional branch). The shared context is `0x58` bytes: byte count at `+0x00` (written as one `mov qword ptr [rcx], 0`; `Md5Update` adds the length and takes `(count as u32) & 0x3f` from the **pre-add** value), the four chaining words at `+0x08`, the 64-byte input buffer at `+0x18` whose last eight bytes (`+0x50`) hold `count << 3` while `Md5Final` pads. `Md5Update` completes a partial buffer with a `memcpy` and transforms it, then transforms every whole block straight from the caller's pointer, then buffers the remainder; `Md5Final` picks one or two transforms by `fill + 1` against `0x38` and `0x40`. All four are verified (`fn/Md5Init`, `fn/Md5Update`, `fn/Md5Final`, `fn/Md5Transform`), so `ow_casc::blte::md5()` is the client's own composition.

Salsa20 is the standard 20-round cipher. `Salsa20Xor` is `(u32 state[16], void *data, u32 len)` and XORs in place with a 64-bit counter advancing by `ceil(len / 64)`; `Salsa20StateInit` builds the state from a 16-byte key, an 8-byte nonce and a 64-bit counter using the `expand 16-byte k` constants, storing the 16 words in diagonal order: 0..3 the constants, key words at 5, 4, 9 and 12, nonce words at 6 and 11, counter at 8 (low) and 13 (high). `Salsa20Xor` dispatches to `Salsa20XorBlocks256` (`0x1424e3370`) for 256 bytes or more and `Salsa20XorBlocks64` (`0x1424e3e20`) for the remaining whole blocks; a partial tail is copied through a full 64-byte block and so consumes one counter increment. Units `fn/Salsa20StateInit`, `fn/Salsa20Xor`, both verified bit-for-bit. Not tested: a counter whose high word carries.

A 30-byte record is a header-only empty file: `DynamicContainerRead` adds `0x1e` and returns a zero-length range. A full one-off scan of all 1,146,326 unique salt-0 keys found 1,146,325 type-`0x0F` containers, no direct (zero header-size) container, no type `0x10`, no outer `4` block, and one known orphan payload that is not BLTE. The 1,714,597 chunks split `N`/`Z`/`E` = 284,878/1,386,658/43,061. The install's 63-key keyring does not contain the keys used by the 43,061 `E` chunks (the 32nd-key sample saw six distinct ids) and no support keyring is present, so their inner modes are not measurable here; an inner `4` cannot be ruled out. The committed install test samples every 32nd unique salt-0 key (35,822 containers, 54,490 chunks) and decodes 34 records in full. Type `0x10` and LZ4 therefore have synthetic coverage only.

The byte census (`cargo run --release -p ow-casc --bin census`, full stride-1 scan, read-only): of the 1,146,326 records' index sizes (84,463,293,804 bytes), 84,373,987,087 are chunk bytes; the remaining 89,306,717 (0.11%) are the 30-byte data headers, the BLTE frame headers and the one non-BLTE record. Modes split `N`/`Z`/`E` = 8,858,748,676/72,530,821,791/2,984,416,620 stored bytes (10.50%/85.96%/3.54%), declared decoded sizes 8,858,463,798/163,035,566,718/6,079,055,245. The 43,061 `E` chunks (2.51% of chunks, 3.54% of chunk bytes, 3.42% of decoded bytes) carry 11 distinct key ids, none in the keyring, so 22,506 records (1.96%) cannot be decoded at all until a key is supplied. `--stride N` reproduces a sample; `cargo test --release -p ow-casc --test blte_real` asserts that the bytes classified across modes equal the frame headers' declared total.
## Manifest

A `.cmf` is the asset registry: GUID → content key. The first 48 bytes are clear even when the body is encrypted:

| offset | field |
|---|---|
| `0x00` | `u32` build version |
| `0x1c` | `i32` data patch record count |
| `0x20` | `i32` data record count |
| `0x24` | `i32` entry patch record count |
| `0x28` | `i32` entry count |
| `0x2c` | `u32` magic |

The magic's bits 8..31 carry `cmf`; the top byte is the format version. Body: `entry_count * 20` bytes, then `data_count * 29` bytes (`u64 guid`, `u32 size`, `u8 unknown`, 16-byte content
key). The record list is **GUID-sorted**; that is the validity check.

### What the record's `unknown` byte means

The byte at `+12` is not padding. Bit 7 says the payload is **not** in the encoded store: it is an entry of a type-`0x09C` bundle. The low seven bits are a class byte the client carries
through to its loader; `0x141fda1f0` switches on it and picks a streaming priority (`0..3` → 0, `4..6` → 1 or 2 by the manifest-kind bit), and this install only uses `0..6`.

The bit's journey, which is why a bundle-hosted asset is never opened through its content key:

1. `0x141feff80` copies the byte into the low byte of the in-memory record's flags
   dword (`+0xc`) and moves bit 7 to **bit 16** (`(byte[12] & 0x80) << 9`).
2. `0x141fef610` answers a GUID query with `{size, class, flags, content key,
   manifest}` and puts in-memory bit 16 at **result bit 9** (`0x200`).
3. `0x141fd4a50` sends a result with bit 9 clear to the encoded store
   (`Store::open_ckey`) and one with bit 9 set to the bundle directory. There is no
   store fallback for the flagged case even when the content key does have an
   encoding entry — the map asset `0x0800000000000688` is exactly that case.

`ow-tank`'s `bundle::RECORD_IN_BUNDLE` is this bit, and `GameData::open_asset` is the two-way open. The bundle entry table's payload layout (`i32 count`, `u8 width` of 1/2/4, then `count`
entries of `u64 GUID` + `width`-byte offset, offset 0 = "not here", no length) is read by `0x141fd5820` and verified by `fn/BundleLookup`; `docs/formats/maps.md` has the full account and the
install counts.

The key/IV derivation is per build and uses a 512-byte table. The implemented CMF derivations are builds `150851`, `154088` and `154504`: AES-256, CBC, no padding. Only `154504` has
differential units; `154088` is a TACTLib port and `150851` has no test. A wrong key/IV yields an unsorted record list; `Registry::open` enforces that check, which is how AES-128 was ruled
out.

### Build 154504: the table and the derivation

The current image's 512-byte table is a plain global at `0x1436100c0` (RVA `0x36100c0`, in `.rdata`), ending at `0x1436102c0` where a separate string begins. The installed `Overwatch.exe`
maps `.rdata` at VA `0x2f2d000` from file offset `0x2f2b800`, so the table's file offset is `0x360e8c0`; `ow-tank` reads exactly those bytes from the operator's executable at runtime. The
table is not vendored.

- `CmfKey154504` (`0x142e48a20`) returns the 32-byte key. The seed is
  `table[0x120]`; each byte is `table[SignedMod(cursor, 512)]` and the cursor
  advances by 3. The key reads no header field and no file name, so it is the same
  for every manifest of this build.
- `CmfIv154504` (`0x142e48700`) returns the 16-byte IV. The digest is SHA-1 of the
  ASCII manifest file name. The cursor starts at `16 * header.buildVersion`; each
  byte is `table[SignedMod(cursor, 512)]`, then the cursor advances by
  `digest[header.dataCount % 20] + dataCount` and the byte is XORed with
  `digest[(build + i) % 20]`. The client holds `154504` as the digest-index constant
  and reads the header for the cursor seed.

`CmfCryptoInit` (`0x141feee80`) is the caller: reads the 48-byte clear header, accepts the version-27 `cmf` magic, calls the two routines (call sites `0x141fef04c`, `0x141fef061`) and sets
up AES-256-CBC with no padding.

Install measurement: the three encrypted regional content manifests and the enUS text manifest decrypt to GUID-sorted records with this derivation: 1,301,598 (`Win_SPWin_RDEV_EExt.cmf`),
1,306,039 (`Win_SPWin_RCN_EExt.cmf`), 1,301,855 (`Win_SPWin_RKR_EExt.cmf`) and 124,196 (`Win_SPWin_RDEV_LenUS_text_EExt.cmf`). The 154088 formula on this table, the table based at
`0x1436101c0`, the 154088 table with this formula, and wrong seeds or steps each produce hundreds of thousands of out-of-order adjacent pairs. The install test opens
`Win_SPWin_RDEV_EExt.cmf` and its enUS text manifest; the RCN and RKR counts are measured, not test-pinned.

Proof (not a five-stage verdict): `fn/CmfKey154504` and `fn/CmfIv154504` pass the differential stage, every channel — all 32 key bytes and all 16 IV bytes, table bytes `0x00`/`0xFF`, build
`0` and `0xFFFF_FFFF`, data counts `0`, `19`, `20`, `21` and the 32-bit extremes, digest bytes `0x00`/`0xFF` at every digest index `0..19`, the 32-bit cursor wrap below `2^32` and the
negative-`i32` modulo edge. The coverage stage cannot measure either real body: the linear sweep desynchronises at the overlapping-instruction opaque-predicate prologue and reports the
padding stubs. Both units carry that as an acknowledged gap with the coverage gate at `0`. The units use synthetic 512-byte tables, headers, names and digests; neither the installed table
nor any manifest bytes are in the repository.

### The content key is the MD5 of the decoded file

Measured on 300 small records that resolve locally: `md5(decoded) == content key` for 300/300, and the decoded length equals the record's declared `size` for 300/300. The same keys do
**not** hash the stored record (`0/300`), the BLTE body without its 30-byte data header (`0/300`) or the data header's first 16 bytes (`0/300`).

### Type-0x079 is not `STUMapHeader`

The 25 records on the `0x01e00000...` prefix are tool type `0x079` (`VoiceCategory`). The client's `STUMapHeader` is class `0x02514B6A` and tool type `0x09F`; see `formats/maps.md`. The 25
records are not in the map chain.

Asset type: a 12-bit field at bits 48..59, stored bit-reversed: `type = reverse_12_bits((guid >> 48) & 0x0FFF) + 1`, `index = guid & 0xFFFFFFFF`. This reproduces the published `types.txt`
table and lands on known landmarks (132 type-`0x075` heroes on the `0x02E00000` prefix).

## Oracle and units

The CASC units run under `dev/verify_harness/` (`cli.py casc`). The oracle is the current build's code: the installed `Overwatch.exe` PE with its `.text` decrypted by `dev/offline_page_recover.py` into `module_offline.bin` (same PE headers and timestamp; `.rdata`, `.data`, `.pdata`, `.rsrc` and `.reloc` are byte-identical to the installed file; no process capture). The unit descriptors carry that recovery image's `v2b` frame; the runner maps it to `0x140000000 + RVA`. The candidate is the matching shipped function, built by `crates/ow-casc/src/bin/casc_probe.rs`. `python dev/verify_harness/cli.py casc` runs exactly these units and exits non-zero if any is not verified. `dev/verify_harness/units/` is the record of cases, coverage and mutants; only the readings that change an implementation appear here.

| client function | address | shipped candidate | unit |
|---|---|---|---|
| `Salsa20StateInit` | `0x1424e3230` | `ow_casc::blte::salsa20_state_init` | `fn/Salsa20StateInit` |
| `Salsa20Xor` | `0x1424e32c0` | `ow_casc::blte::salsa20` | `fn/Salsa20Xor` |
| `DynamicIndexHash` | `0x142512c60` | `ow_casc::index::hash_index` | `fn/DynamicIndexHash` |
| `DynamicIndexKeyHash` | `0x142513230` | `ow_casc::index::key_hash` | `fn/DynamicIndexKeyHash` |
| `EncodingHeaderParse` | `0x142498920` | `ow_casc::encoding::write_header_fields` | `fn/EncodingHeaderParse` |
| `EncodingFindCKey` | `0x142498540` | `ow_casc::encoding::find_ckey_record` | `fn/EncodingFindCKey` |
| `EncodingFindEKey` | `0x142498610` | `ow_casc::encoding::find_ekey_record` | `fn/EncodingFindEKey` |
| `CdnIndexFooterParse` | `0x1424d9af0` | `ow_casc::container::parse_index_footer` | `fn/CdnIndexFooterParse` |
| `EncodingPageIndexSearch` | `0x142498880` | `ow_casc::encoding::page_index_search` | `fn/EncodingPageIndexSearch` |
| `Md5Transform` | `0x1426ab530` | `ow_casc::blte::md5_transform` | `fn/Md5Transform` |
| `Md5Init` | `0x1426a5100` | `ow_casc::blte::md5_init` | `fn/Md5Init` |
| `Md5Update` | `0x1426a4f40` | `ow_casc::blte::md5_update` | `fn/Md5Update` |
| `Md5Final` | `0x1426a5010` | `ow_casc::blte::md5_final` | `fn/Md5Final` |
| `CdnIndexPageChecksums` | `0x1424d9f20` | `ow_casc::container::verify_page_checksums` | `fn/CdnIndexPageChecksums` |
| `CdnIndexPageSelect` | `0x1424da730` | `ow_casc::container::select_page` + `decode_page_record` | `fn/CdnIndexPageSelect` |
| `EncodingResolve` | `0x142498700` | `ow_casc::encoding::EncodingFile` (sizes + `ekeys_for_ckey`) | no standalone unit: it composes the two finds and the espec table |

`DynamicIndexHash`: `(const u8 *data, size_t len, u32 *state0, u32 *state1)`, both state words in and out. The same function checks the file-header hash and the rolling entry-block hash. The block loop runs `floor((len - 1) / 12)` blocks: the last 1..=12 bytes are added, not mixed; a trailing whole twelve-byte group is a tail; a zero-length input stores the two running words before the final mix. The reference `.idx` files only hash 16- and 18-byte spans, so those shapes are pinned by the oracle (empty, 12, 24 bytes). Three loop paths are selected by the data pointer's low two bits and the fixture pins the alignment so all three run. `unreachableBranches`: the compiler's post-loop `remaining > 12` tests, whose jump edge is dead because the loop leaves a remainder of 1..=12.

`DynamicIndexKeyHash`: `(const void *key, size_t len, u32 initval)` returning `u32` in EAX; seeds three running words with `0xdeadbeef + (u32)len + initval` and runs lookup3 `hashlittle` — twelve-byte groups mixed, the 1..=12 byte tail added, the final mix returns `c`. A zero-length key is `case 0` and returns `c` before the final mix. `initval` is read through `R8D`, so only its low 32 bits reach `c`. `DynamicIndexSegmentParse` calls it once per 24-byte page record as `key_hash(record + 4, 0x13, 0)` and compares `hash | 0x80000000` with the record's first dword; the page writer `DynamicIndexPageInsert` computes the same value. Other direct callers: `0x142504d20`, `0x142504e90`, `0x14251dcb0`, `0x14251f720`. Three load paths (dword, word, byte) assemble the same twelve bytes; the fixture pins arena offsets 0..3. **Not tested:** every `.idx` page table on this install is zero-filled, so no stored page-record hash exists to agree with.
## Gaps

- **The CDN index page selection is read.** `CdnIndexPageSelect` walks the
  `pageCount * keyBytes` last-key array and `CdnIndexPageResident` is the per-page
  read. Why an earlier search missed it: it reads the footer fields at
  `index+0x6c/0x70/0x74/0x78/0x7c` (base `+0x58`), not at `0x14/0x1c/0x20/0x24`;
  its `memcmp` length is a register; the stride is a runtime `IMUL`; and one caller
  lives in code Ghidra did not promote to a function. Still open: the batch wrappers
  `0x1424b0e50`/`0x1424b0ef0` (expression level only) and the config-to-slot wiring
  (an inference).
- The CDN HTTP transport is still a TACTLib port with no real endpoint test, but the
  page request shape is read.
- All 305 type-`0x09F` map headers open: 42 from the encoded store, 263 from
  bundles. See `formats/maps.md`.
- The record byte's low seven bits are read as a class, not as a meaning.
- The streamed resident path (`index+0x38 != 0`), the page-cache writer, the `.idx`
  writer and the inflate port stay open as documented above.

## What the port refuses that the client would fault on

Four input checks exist because the client has none and would read past the end of its own buffers, which in Rust is either a panic or an allocation sized by a file. Each is a documented
divergence, the same kind as `parse_index_footer` returning 8 where the client has no divide-by-zero guard after its entry-size step.

| input | client | port |
|---|---|---|
| `.idx` entry geometry: key width 16, size width 4, offset width 0/4/5/6 | the footer check only requires a non-zero entry size; the decoder then reads `entry[20..24]` on a 21..23-byte stride | `PageIndex::open_with_key` and `IndexFooter::entries_in_page` return `unsupported index entry geometry` |
| `.idx` tail longer than the file, or a `tail_len` that wrapped in 32 bits | allocates `tail_len`, seeks past the end | `open_with_key` refuses before the allocation (the tail is `checksum + last keys + checksums`) |
| encoding page count whose `(width + 16) * pages` product wrapped to zero | accepts the header, then reads past an empty page index on the first lookup | `EncodingFile::parse` returns `Error::SectionCountMismatch` |
| a record size in a bucket entry larger than its archive | allocates the size, reads, then reports a short read | `Store::data` sizes the archive first |

None can fire on a well-formed install: the section sizes the real headers carry are the products' low 32 bits, so the checks are inert unless the product wrapped. `cargo test --release -p
ow-casc` covers the geometry and wrapped-count cases.

## Verification

```text
cargo test --release -p ow-casc
cargo test --release -p ow-casc --test cdn_index_real -- --nocapture
cargo test --release -p ow-tank
cargo test --release -p ow-tank --test manifest_154504_real -- --nocapture
```

## Addresses from the older derivation

Extents, `.pdata` roots and internal call sites dropped from the walkthroughs above; each belongs to the function named on its line, and none of them changes a conclusion.

- `DynamicContainerRead` (`0x1424f48d0`): extent to `0x1424f4b30` (608 B), root only to `0x1424f491f` (0x4f B); key lookup `0x1424f4993`, page read `0x1424f4a4b`, cache maintenance `0x1424fff70`/`0x1424f9eb0`/`0x1424fab50`/`0x1424f9f90`, logger `0x1424f8440` at `0x1424f4ab5`.
- `ArchiveRead` (`0x1424f9fe0`, 280 B): `ret` at `0x1424fa0f7`, extent to `0x1424fa0f8`; IAT read `0x14269e470` at `0x1424fa088` (with `0x1424fbec0`); `PageCacheRead` (`0x1424fb1c0`) at `0x1424fa05c`; refcount release `0x1424fa0b9`/`0x1424fa0de`.
- `DynamicContainerReadPage` (`0x1424fcd20`, 374 B): `ret` at `0x1424fce95`, extent to `0x1424fce96`; archive filter `0x1424fcc80`, open via `0x1424fcdf2` (mutex `0x14250c960`), `ArchiveRead` at `0x1424fce43`.
- `DynamicContainerOpenArchive` (`0x14250c8f0`, 484 B): `ret` at `0x14250cad3`, extent to `0x14250cad4`; mutex `container+0x58` through IAT `0x142694c20` at `0x14250c960` (unlock `0x142694c50` at `0x14250caa8`); lookup `0x14251cc30`, name format `0x141ce29a0`, file open `0x14251c6a0`, refcount release `[rax+8]` at `0x14250ca04`/`0x14250ca75`/`0x14250ca90`.
- `ContainerReaderInit` (`0x1424fbf00`, 410 B, `ret` at `0x1424fc099`, extent to `0x1424fc09a`): shift/mask store at `reader+0x1c8`/`+0x1d0`, self-list at `+0x248`, archive-handle-map init `0x14250c7b0` (`0x14251c5e0`, unlock `0x142694c30`), caller stores it at `container+0xb38` from `0x1424f4294`.
- `DatabaseOpenApplyParams` (`0x1424a6df0`, 894 B, tail-jump `0x1424a7169`, extents `..0x1424a716e`, root `..0x1424a6dfc`): three `movups` copies, `0x142697790` for `reader+0x1f8`/`+0x218`/`+0x3a8`, `0x1424a7350`/`0x1424a7170`, `0x1426978a0`, allocator vtable `0x1424a739a`/`0x1424a71ba`, tail-jump target `0x1424c4480` (`jmp [rax+8]` at `0x1424c44ab`).
- `DatabaseOpenConfigureCache` (`0x1424a7d70`, 427 B, `ret` at `0x1424a7f1a`, extent to `0x1424a7f1b`, root `..0x1424a7da3`): `0x1426cce30` strlen, `0x142697790`, container constructor `0x1424f3ee0` called at `0x1424a7ea4`, allocator vtable `0x1424f4085`/`0x1424f4352`, mutex `0x142694c30` at `0x1424f4149`, `0x1424a8e50`, `0x1424d4ee0`.
- `DynamicKeyStateLookup` (`0x142501b40`): `ret` at `0x142501c7d`, extent to `0x142501c7e`; cookie `0x1426c3d40`, global `0x143ac5f40`.
- `DynamicIndexSegmentParse` (`0x14250fcf0`, extent to `0x1425101c8`): `ret` at `0x1425101c7`, core `0x14250ff6a`, cleanup `0x142510163`; `DynamicIndexHash` plus `0x142520fa0`/`0x14269dff0`/`0x142521030` on the writable zero-size path; allocator vtable `[rax+0x18]`/`[rax+0x30]`, `0x1426a8c40`, `0x1426a8d70`, `0x14269e180`/`0x14269e191`, `0x14269e470`, frees `0x142511f10`/`0x142509420`.
- `DynamicIndexSegmentOpen` (`0x14250e400`, 396 B, extent `0x14250e400..0x14250e58c`, `ret` at `0x14250e58b`): hex table `0x14346b2c8`, `0x14269acd0`, `.idx` dword `0x143474c98`, path join `0x1426a1bb0`, handle init `0x142521c60`, IAT open `0x14269e1c0`, error mapping `0x1424fbe70`, `0x142509420`, handle transfer `0x14269dd30`.
- `PageSlotPublish` (`0x1424f9bf0`, 591 B, root `..0x1424f9bfe`, `int3` at `0x1424f9e3f`, next function `0x1424f9e40`): fragment copy `0x142efe2b0`, zero-fill `0x142efe950`, tail-jump `0x14269eae0` at `0x1424f9d54`, IAT `0x142f2d5f8`.
- Page-cache logger `0x1424f8440` (302 B, `0x1424f8440..0x1424f856e`): image constants at `rip+0xf7c4d8`/`0xf7c4c8`/`0xf7c4c6`, `0x142efe950`, sinks `0x14250c6f0`/`0x14250c6d0`/`0x14250c6b0`/`0x14250c650`, indirect `call rax` at `0x1424f8549`. Shared vector grow `0x142388210` (135 B, `..0x142388297`): allocator `[rax+0x10]` at `0x142388251`, copy `0x142efe2b0`, free `call r8` at `0x142388279`.
- CDN streamed path: range-read start `0x142522870` (`0x142522870..0x142522a01`), IAT slot `0x14252289c`, allocator vtable `[rax+0x18]` at `0x1425228d1`, mutex `0x142694c20` at `0x14252292d`, helpers `0x142523310`/`0x142522050`/`0x142522170`, unlock `0x142694c50` at `0x1425229bc`, WinHTTP read `0x142521d70` at `0x1425229cd`; the wait `0x142522380` (`0x142522380..0x142522594`) locks at `0x1425223a0`, calls IAT slots `0x142522465`/`0x142522479`/`0x142522567`, helpers `0x142523220`/`0x142521b30`, vtable `[rax+0x30]` at `0x142522576`; the range builder `0x1424c1030` (864 B, `0x1424c1030..0x1424c1390`, root ends `0x1424c1063`) allocates through `0x142c10da0` at `0x1424c104e`, logs through `0x142c10df0` at `0x1424c1073`, assigns the URL through `0x142697790` at `0x1424c118d`, formats the range with `0x14237f410`, calls `0x142c110c0` at `0x1424c10bb` (IAT at `0x142c110d0`); `0x142c10da0` calls `0x142c18c60` (IAT at `0x142c18c7d`), `0x142c10df0` -> `0x142c18f20` (IAT at `0x142c1999c`); the IAT is `call [rip + 0xa0afde]` at `0x14252289c`. Next anchor for the config wiring: `0x1424b0970`.
- `EncodingHeaderRead` (`0x1424d1b40`): `ret` at `0x1424d1c58`; thunk `0x14248cac0` -> `0x1424904c0` (stream size `0x142490a60`, vtable `[rax+0x18]`, then `0x142490610`), reference `0x14248c9d0` (`0x14269d770`), status merge `0x14249f7a0`, `0x1424d1690`, `0x142490190`.
- Encoding sections: request builder `0x1424d14c0`, `0x142495ee0`, `0x142494d10`, per-request `0x142496bd0`, completion `0x1424d1a60`, short flag `0x142495470`, `0x14248e250` for the MD5 compare.
- `memcmp` (`0x142efecf0`, unit `fn/Memcmp`): branches at `0x142efed40`, `0x142efed49`, `0x142efed54`, `0x142efed5f`, then single qwords at `0x142efed98`/`0x142efed9c`/`0x142efeda0`.
- Extents dropped from the per-function walkthroughs, each the end of a `.pdata` root or a `ret`: `BuildInfoSelectRow` to `0x1424aed8b` (347 B, `ret` at `0x1424aed8a`); `DynamicIndexFindEntry` to `0x142511539` (921 B, `ret` at `0x142511538`, root to `0x1425111c4`); `DynamicIndexDecodeEntries` to `0x142520c55` (693 B); `DynamicIndexEntrySink` to `0x1425206c4` (308 B).
