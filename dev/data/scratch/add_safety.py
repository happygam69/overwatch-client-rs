p = "crates/ow-casc/src/inflate.rs"
s = open(p, encoding="utf-8").read()

docs = {
"pub unsafe fn adler32(adler: u32, buf: *const u8, len: usize) -> u32 {":
"""/// # Safety
///
/// `buf` must be null or point at `len` readable bytes. The client's own
/// function reads exactly `len` bytes through the pointer.""",

"pub unsafe fn crc32(crc: u32, buf: *const u8, len: usize) -> u32 {":
"""/// # Safety
///
/// `buf` must be null or point at `len` readable bytes. The client's own
/// function reads exactly `len` bytes through the pointer.""",

"pub unsafe fn updatewindow(strm: *mut ZStream, end: *const u8, copy: u32) -> i32 {":
"""/// # Safety
///
/// `strm` must be null or point at a valid `ZStream` whose `state` points at a
/// valid `InflateState` with an allocated window of `1 << wbits` bytes. `end`
/// must point inside the stream's current input buffer.""",

"pub unsafe fn inflate_table(\n":
"""/// # Safety
///
/// `lens` must point at `codes` readable `u16` values. `table` and `bits` must
/// point at writable `u32`-sized slots in the caller's state (`table` receives
/// the advanced table base). `work` must point at 288 writable `u16` values.
/// The returned table is written through `table`.""",

"pub unsafe fn inflate_fast(strm: *mut ZStream, start: u32) {":
"""/// # Safety
///
/// `strm` must point at a valid `ZStream` in a state the client's `inflate`
/// would dispatch to `inflate_fast` from: `next_in` must have at least 262
/// readable bytes past `avail_in - 5` (the client's `if (in < last)` guard is
/// done by the caller), `next_out` must have at least `avail_out` writable
/// bytes, and `start` must be the `avail_out` the caller had on entry.""",

"pub unsafe fn inflate(strm: *mut ZStream, flush: i32) -> i32 {":
"""/// # Safety
///
/// `strm` must be null or point at a valid `ZStream` with a valid `state`, a
/// non-null `zalloc`/`zfree` sentinel pair, and input/output buffers large
/// enough for the operation the client performs: `avail_in` readable bytes at
/// `next_in` and `avail_out` writable bytes at `next_out`. The state's window
/// must be allocated when `wbits` is non-zero.""",

"pub unsafe fn inflate_init2(\n":
"""/// # Safety
///
/// `strm` must be null or point at a valid `ZStream`; `state` must be null or
/// point at a writable `inflate_state`-sized region. On success the function
/// installs `state` into `strm` and the caller must keep both alive and valid
/// for every later call through `strm`.""",

}

for anchor, doc in docs.items():
    i = s.index(anchor)
    # insert the doc block immediately before the anchor line
    s = s[:i] + doc + "\n" + s[i:]

open(p, "w", encoding="utf-8", newline="").write(s)
print("done")
