//! The replay's stack state cache `sc` and the deferred-bind machinery (R3).
//!
//! The replay `FUN_14266c690` (`0x14266c690`) builds one state cache per
//! replay (`FUN_142661c40`, `0x142661c40`, called at `0x14266c70a`; `sc` is
//! `rbp+0xe0`) and keeps every "last applied" value, every deferred bind row
//! and every mask there. This module is that cache as pure logic over a
//! [`CacheSink`]: no D3D11 type appears here, the sink receives one method
//! call per `ID3D11DeviceContext` call the client makes, in the client's
//! order.
//!
//! **Layout of `sc`** (every offset below is cited in the field docs):
//!
//! | offset | content |
//! |---|---|
//! | `+0x00` | `ID3D11DeviceContext*` (the sink's own context) |
//! | `+0x08..0x74` | the last-applied IL/VS/PS/DS/HS/GS/DSS/blend/rasterizer handles, topology, stencil ref, blend factor, blend-kind byte ([`LastApplied`]) |
//! | `+0x74`, `+0x238..0x2c8` | the RTV count, the 8 RTV descriptors and the DSV descriptor ([`ReplayState::rtvs`], [`ReplayState::dsv`]) |
//! | `+0x2c8` `+0x518` `+0x768` `+0x9b8` `+0xc08` `+0xe58` | the six constant-buffer caches, 0x250 B each ([`CbCache`]) |
//! | `+0x10a8` `+0x30d8` `+0x5108` `+0x7138` `+0x9168` `+0xb198` | the six SRV caches, 0x2030 B each ([`SrvCache`]) |
//! | `+0xd1c8` / `+0xe1f8` | the OM / CS UAV caches, 0x1030 B each ([`UavCache`]) |
//! | `+0xf228..0xf280` | the 0x58-byte pipeline-mask block copied by `0x0f` from `S+0x60` |
//! | `+0xf280..0xf298` | the 0x18 bytes copied by `0x2f` from `C+0x10` (never read by the replay) |
//! | `+0xf298..0xf2f0` | the 0x58-byte re-queue-mask block copied by `0x0e` from `X+0x28` |
//! | `+0xf2f0..0xf308` | the 0x18-byte compute-mask block copied by `0x2e` from `X+0x80` |
//!
//! The graphics caches are stored in memory order **VS, PS, HS, DS, GS**
//! ([`GRAPHICS_ORDER`]); the opcodes `0x10..0x1b` address them in the API
//! order VS, HS, DS, GS, PS, CS.
//!
//! **The deferred binds.** `0x10..0x15`, `0x16..0x1b`, `0x1e` and `0x1f`
//! only *enqueue* rows (`FUN_142676130`, `0x142676130`, for constant
//! buffers; the byte-identical `0x16` handler `0x14266eb30` for views). The
//! rows are bound by the per-draw flush `FUN_142674980` (`0x142674980`,
//! vtable slot `+0x18` of the replay object, called by `0x25`/`0x26` at
//! `0x1426701e9`/`0x14267027e` and by `0x27`/`0x28` at
//! `0x1426703bb`/`0x1426704a4`): the constant buffers through
//! `FUN_14265fc90` (`0x14265fc90`), the SRVs through the five bank commits
//! (`FUN_1426723c0` `0x1426723c0` VS, `FUN_1426721e0` PS, `FUN_142671c40`
//! HS, `FUN_142671e20` DS, `FUN_1426725a0` GS), the OM UAVs through
//! `FUN_142672970` (`0x142672970`). The end record `0x00` (`0x14267102d`)
//! is the opposite: a 14-helper unbind pass that nulls every touched slot.
//!
//! **Open.** The `[device+0xa0]` blend call of `0x0f` step 9 is reported to
//! the sink as [`CacheSink::open_pm_blend`] and never executed here. The
//! hazard-trace walk of `FUN_142674980` (step 7, `0x14267547a..`) is a log
//! path gated by `[device+0x20]+0x34` and is not modelled. The six qwords of
//! the `0x0e` block that no replay code reads are copied and never used.

use std::fmt;

use crate::pm::{BindDescriptor, ComputeState, Handle, PipelineState, RenderState};

/// The six shader stages, with the client's stage ids (`cache+0x01`, written
/// by `FUN_142661c40`).
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord, Hash)]
pub enum Stage {
    Vs = 0,
    Hs = 1,
    Ds = 2,
    Gs = 3,
    Ps = 6,
    Cs = 7,
}

impl Stage {
    /// The API order of `0x10..0x15` and `0x16..0x1b` (VS, HS, DS, GS, PS, CS).
    pub const ALL: [Stage; 6] = [
        Stage::Vs,
        Stage::Hs,
        Stage::Ds,
        Stage::Gs,
        Stage::Ps,
        Stage::Cs,
    ];

    /// The client's stage byte.
    pub const fn id(self) -> u8 {
        self as u8
    }

    /// The stage for a stage id; `4` and `5` are not stages.
    pub const fn from_id(id: u8) -> Option<Self> {
        match id {
            0 => Some(Self::Vs),
            1 => Some(Self::Hs),
            2 => Some(Self::Ds),
            3 => Some(Self::Gs),
            6 => Some(Self::Ps),
            7 => Some(Self::Cs),
            _ => None,
        }
    }

    /// The source name used in tests and logs.
    pub const fn name(self) -> &'static str {
        match self {
            Self::Vs => "VS",
            Self::Hs => "HS",
            Self::Ds => "DS",
            Self::Gs => "GS",
            Self::Ps => "PS",
            Self::Cs => "CS",
        }
    }

    /// The index of the stage's cache in [`MEMORY_ORDER`], the order the
    /// caches sit in `sc` (VS `+0x2c8`, PS `+0x518`, HS `+0x768`, DS
    /// `+0x9b8`, GS `+0xc08`, CS `+0xe58`).
    pub const fn memory_index(self) -> usize {
        match self {
            Self::Vs => 0,
            Self::Ps => 1,
            Self::Hs => 2,
            Self::Ds => 3,
            Self::Gs => 4,
            Self::Cs => 5,
        }
    }

    /// The index of a graphics stage in [`GRAPHICS_ORDER`]; `None` for CS.
    pub const fn graphics_index(self) -> Option<usize> {
        match self {
            Self::Vs => Some(0),
            Self::Ps => Some(1),
            Self::Hs => Some(2),
            Self::Ds => Some(3),
            Self::Gs => Some(4),
            Self::Cs => None,
        }
    }
}

impl fmt::Display for Stage {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.write_str(self.name())
    }
}

/// The memory order of the six per-stage caches in `sc`. `0x0c`, the
/// per-draw flush and the end record walk the banks in this order; it is
/// **not** the opcode order `0x10..0x1b`.
pub const MEMORY_ORDER: [Stage; 6] = [
    Stage::Vs,
    Stage::Ps,
    Stage::Hs,
    Stage::Ds,
    Stage::Gs,
    Stage::Cs,
];

/// The five graphics stages used by the `0x0c` alias loop and the per-draw
/// flush, in the order the client walks them.
pub const GRAPHICS_ORDER: [Stage; 5] = [Stage::Vs, Stage::Ps, Stage::Hs, Stage::Ds, Stage::Gs];

/// The two UAV caches.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum UavKind {
    /// Output-merger UAVs (`sc+0xd1c8`).
    Om,
    /// Compute-shader UAVs (`sc+0xe1f8`).
    Cs,
}

/// One view descriptor: the 16 bytes the client stores per shadow slot —
/// view pointer, key, range. For a constant buffer the same 16 bytes read
/// `{handle, first, num}` ([`CbDesc`]).
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct ViewDesc {
    /// The view handle; the alias test needs it non-zero.
    pub view: Handle,
    /// Compared for equality by `TestViewAlias`; the producer is open.
    pub key: u32,
    /// `mipFirst:4 | mipLast:4 << 4 | arrayFirst:11 << 8 | arrayLast:11 << 19`.
    pub range: u32,
}

impl ViewDesc {
    /// The first mip in the range.
    pub const fn mip_first(self) -> u32 {
        self.range & 0xf
    }

    /// The last mip in the range.
    pub const fn mip_last(self) -> u32 {
        (self.range >> 4) & 0xf
    }

    /// The first array slice.
    pub const fn array_first(self) -> u32 {
        (self.range >> 8) & 0x7ff
    }

    /// The last array slice.
    pub const fn array_last(self) -> u32 {
        (self.range >> 19) & 0x7ff
    }

    /// Build a descriptor from the four range fields. Values are masked to
    /// their client widths.
    pub const fn from_ranges(
        mip_first: u32,
        mip_last: u32,
        array_first: u32,
        array_last: u32,
    ) -> Self {
        Self {
            view: 0,
            key: 0,
            range: (mip_first & 0xf)
                | ((mip_last & 0xf) << 4)
                | ((array_first & 0x7ff) << 8)
                | ((array_last & 0x7ff) << 19),
        }
    }

    /// The first 16 bytes of a bind descriptor as the SRV/UAV rows read
    /// them (`0x14266ec00`, `0x14266f400`): `{view, key = first, range = num}`.
    pub const fn from_bind(descriptor: BindDescriptor) -> Self {
        Self {
            view: descriptor.view,
            key: descriptor.first,
            range: descriptor.num,
        }
    }
}

/// The D3D side of the alias test: `ID3D11View::GetResource` (vtable `+0x38`
/// inside `FUN_14265fb90`).
pub trait ViewTable {
    /// Return the underlying resource for a view handle, or 0.
    fn get_resource(&self, view: Handle) -> Handle;
}

/// `TestViewAlias` (`FUN_14265fb90`, `0x14265fb90`): both views non-null,
/// equal key (`(int)a.key == (int)b.key`), overlapping mip and array ranges,
/// and the same underlying resource.
pub fn test_view_alias(a: &ViewDesc, b: &ViewDesc, table: &dyn ViewTable) -> bool {
    if a.view == 0 || b.view == 0 || a.key != b.key {
        return false;
    }
    if a.mip_first() > b.mip_last() || b.mip_first() > a.mip_last() {
        return false;
    }
    if a.array_first() > b.array_last() || b.array_first() > a.array_last() {
        return false;
    }
    table.get_resource(a.view) == table.get_resource(b.view)
}

/// One queued row: the 16-byte descriptor plus its slot (`0x18` bytes at
/// `cache+0x1800`).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct QueueEntry {
    pub desc: ViewDesc,
    pub slot: u32,
}

/// The number of SRV shadow slots (`cache+0x1818`, 128 × 16 B).
pub const SRV_SLOTS: usize = 128;

/// The number of UAV shadow slots (`cache+0xc18`, 64 × 16 B).
pub const UAV_SLOTS: usize = 64;

/// The usage tag every constant-buffer sync passes (`FUN_1426781b0(device,
/// handle, 4, 0, ctx)` at `0x142676130`, `0x14265fc90`, `0x142660620`).
pub const CB_SYNC_USAGE: u32 = 4;

/// Drop the queued rows whose slot lies in `[start, start + count)`: the
/// client walks the array from the last row and copies the last row into
/// every hole (`0x14266eb70..0x14266ebb6`, `0x142676130`). The client's test
/// is `start <= slot && slot <= (start - 1) + count` in wrapping `u32`.
pub fn drop_queued_range(queue: &mut Vec<QueueEntry>, start: u32, count: u32) {
    let mut index = queue.len();
    while index > 0 {
        index -= 1;
        let slot = queue[index].slot;
        if start <= slot && slot.wrapping_sub(start) < count {
            queue.swap_remove(index);
        }
    }
}

/// A per-stage SRV or UAV cache. The queue is double-buffered: `+0x1800` /
/// `+0x1808` are two inline row arrays (`+0xc00` / `+0xc08` for a UAV cache)
/// that every commit swaps.
pub struct ViewCache<const SLOTS: usize> {
    /// `+0x1800` / `+0x1810`: the queued rows and their count.
    pub queue: Vec<QueueEntry>,
    /// `+0x1808` / `+0x1814`: the spare array, the second buffer.
    pub spare: Vec<QueueEntry>,
    /// `+0x1818` / `+0xc18`: the shadow slots.
    pub slots: [ViewDesc; SLOTS],
    /// `+0x2018` / `+0x1018`: live bitmap. Bit `slot & 63`.
    pub live: u64,
    /// `+0x2020` / `+0x1020`: lowest live slot.
    pub start: u32,
    /// `+0x2024` / `+0x1024`: highest live slot minus start, plus one.
    pub count: u32,
    /// `+0x2028` / `+0x1028`: the device pointer.
    pub device: Handle,
}

/// A per-stage SRV cache (128 shadow slots, a 64-bit live bitmap: the
/// client's `BTR`/`BTS` use the index modulo 64).
pub type SrvCache = ViewCache<SRV_SLOTS>;

/// A per-stage UAV cache (64 slots).
pub type UavCache = ViewCache<UAV_SLOTS>;

impl<const SLOTS: usize> ViewCache<SLOTS> {
    /// An empty cache.
    pub fn new(device: Handle) -> Self {
        Self {
            queue: Vec::new(),
            spare: Vec::new(),
            slots: [ViewDesc::default(); SLOTS],
            live: 0,
            start: 0,
            count: 0,
            device,
        }
    }

    /// `FUN_142674080` (`0x142674080`): the slot is already queued or spared.
    pub fn contains(&self, slot: u32) -> bool {
        self.queue.iter().any(|entry| entry.slot == slot)
            || self.spare.iter().any(|entry| entry.slot == slot)
    }

    /// Append a descriptor unless its slot is already queued or spared
    /// (`0x14266d82a..0x14266d8b0`, the inline `FUN_142674080` test). The
    /// client compares the slot, not the whole row.
    pub fn push_if_absent(&mut self, desc: ViewDesc, slot: u32) {
        if self.contains(slot) {
            return;
        }
        self.queue.push(QueueEntry { desc, slot });
    }

    /// The retire upsert of the per-draw flush (`0x142674a74`,
    /// `0x142675256..0x1426752a3`): a spared row with the same slot is
    /// overwritten (the spare is scanned from its last row), else the row is
    /// appended.
    fn upsert_spare(&mut self, entry: QueueEntry) {
        if let Some(row) = self
            .spare
            .iter_mut()
            .rev()
            .find(|row| row.slot == entry.slot)
        {
            *row = entry;
        } else {
            self.spare.push(entry);
        }
    }

    /// Move every queued row aliasing `target` to the spare (`0x1426749be..`
    /// for the VS bank, `0x1426630c0..` inside `FUN_142662aa0`): the queue is
    /// walked from its last row, an aliasing row is upserted into the spare
    /// and removed by copying the last row into its place.
    pub fn retire_queued(&mut self, target: &ViewDesc, table: &dyn ViewTable) {
        let mut index = self.queue.len();
        while index > 0 {
            index -= 1;
            if test_view_alias(&self.queue[index].desc, target, table) {
                let entry = self.queue[index];
                self.upsert_spare(entry);
                self.queue.swap_remove(index);
            }
        }
    }

    /// The `0x16..0x1b` / `0x1e` / `0x1f` enqueue (`0x14266eb30` and the
    /// byte-identical twins, diffed): (1) drop the queued rows in
    /// `[start, start + count)`; (2) `if count == 0` stop; else per
    /// descriptor `SyncBufferForUsage(device, d.resource, d.usage_tag, uav,
    /// ctx)` — the fourth argument is `0` for an SRV row (`0x14266ebe8`) and
    /// `1` for a UAV row (`0x14266f3e8`, `0x14266f528`) — and the row
    /// `{d[0..16), slot}` is queued when `shadow[slot].view != d.view`. No
    /// D3D11 call, no shadow write.
    pub fn enqueue_views<S: CacheSink>(
        &mut self,
        start: u32,
        descriptors: &[BindDescriptor],
        uav: bool,
        sink: &mut S,
    ) {
        drop_queued_range(&mut self.queue, start, descriptors.len() as u32);
        for (index, descriptor) in descriptors.iter().enumerate() {
            sink.sync_buffer_for_usage(descriptor.resource, descriptor.usage, uav);
            let slot = start + index as u32;
            let Some(shadow) = self.slots.get(slot as usize) else {
                continue;
            };
            if shadow.view != descriptor.view {
                self.queue.push(QueueEntry {
                    desc: ViewDesc::from_bind(*descriptor),
                    slot,
                });
            }
        }
    }

    /// Recompute `start`/`count` from the live bitmap (the tail of every
    /// flush and commit, e.g. `0x142672aed..0x142672b1b`): the qword at
    /// `+0x2020` is zeroed, then `start = bsf(live)` and
    /// `count = bsr(live) - bsf(live) + 1` when any bit is live.
    pub fn recompute(&mut self) {
        if self.live == 0 {
            self.start = 0;
            self.count = 0;
            return;
        }
        let low = self.live.trailing_zeros();
        let high = 63 - self.live.leading_zeros();
        self.start = low;
        self.count = high - low + 1;
    }

    /// The live-range walk shared by the flush helpers (`0x142678c40..`
    /// `0x142678d20`): a slot whose view is non-null is re-queued unless its
    /// slot is already queued or spared, then its view pointer is zeroed —
    /// only the 8 bytes at `+0x1818 + slot * 0x10`, the key and range stay —
    /// and its live bit is cleared.
    fn retire_live_range(&mut self) {
        for offset in 0..self.count {
            let slot = self.start + offset;
            let Some(desc) = self.slots.get(slot as usize).copied() else {
                break;
            };
            if desc.view != 0 {
                self.push_if_absent(desc, slot);
                if let Some(shadow) = self.slots.get_mut(slot as usize) {
                    shadow.view = 0;
                }
                self.live &= !(1u64 << (slot & 63));
            }
        }
    }

    /// The run walk of the commits (`FUN_1426723c0`, `0x1426723c0`;
    /// `FUN_142672970`, `0x142672970`): per row the shadow slot is written
    /// and the live bit set to `view != 0`; consecutive slots
    /// (`next.slot == slot + 1`) form one run. Returns `(first slot, views)`
    /// per run.
    fn commit_runs(&mut self) -> Vec<(u32, Vec<Handle>)> {
        let mut runs = Vec::new();
        let mut index = 0;
        while index < self.queue.len() {
            let mut first: Option<u32> = None;
            let mut views = Vec::new();
            loop {
                let row = self.queue[index];
                if let Some(shadow) = self.slots.get_mut(row.slot as usize) {
                    *shadow = row.desc;
                    let bit = 1u64 << (row.slot & 63);
                    self.live = (self.live & !bit) | if row.desc.view != 0 { bit } else { 0 };
                    if first.is_none() {
                        first = Some(row.slot);
                    }
                    views.push(row.desc.view);
                }
                index += 1;
                let next = self.queue.get(index);
                if next.is_none_or(|next| next.slot != row.slot + 1) {
                    break;
                }
            }
            if let Some(first) = first {
                runs.push((first, views));
            }
        }
        runs
    }

    /// The double-buffer swap at the tail of every commit
    /// (`0x142672b1b..0x142672b30`): `queue ptr = spare ptr`,
    /// `queue count = spare count`, `spare count = 0`, `spare ptr = old queue`.
    fn swap_buffers(&mut self) {
        std::mem::swap(&mut self.queue, &mut self.spare);
        self.spare.clear();
    }
}

impl ViewCache<SRV_SLOTS> {
    /// An SRV bank commit: `FUN_1426723c0` (VS, `0x1426723c0`) and its twins
    /// `FUN_1426721e0` (PS), `FUN_142671c40` (HS), `FUN_142671e20` (DS),
    /// `FUN_1426725a0` (GS). Per run `xxSetShaderResources(ctx, first, n,
    /// views)` (emitters `0x142663820` VS → vt `+0xc8`, `0x141f83b10` PS →
    /// `+0x40`, `0x14266378c` HS → `+0x1d8`, `0x1426637b0` DS → `+0x1f8`,
    /// `0x14263dbdc` GS → `+0xf8`), then the live range is recomputed and
    /// the queue and spare arrays are swapped.
    pub fn commit<S: CacheSink>(&mut self, sink: &mut S, stage: Stage) {
        for (first, views) in self.commit_runs() {
            sink.set_shader_resources(stage, first, &views);
        }
        self.recompute();
        self.swap_buffers();
    }

    /// The full-range SRV unbind of the end record and `0x0c`:
    /// `FUN_142678bf0` (VS, `0x142678bf0`) and the twins `FUN_142678a50`
    /// (PS), `FUN_142678570` (HS), `FUN_142678710` (DS), `FUN_142678d90`
    /// (GS), `FUN_1426788b0` (CS, emitter `0x1426637d4` → vt `+0x218`). With
    /// `count == 0` nothing happens; else every live slot is re-queued,
    /// zeroed and cleared, then one
    /// `xxSetShaderResources(ctx, start, count, NULL[128])` and
    /// `start = count = 0`. A second call issues nothing.
    pub fn flush<S: CacheSink>(&mut self, sink: &mut S, stage: Stage) {
        if self.count == 0 {
            return;
        }
        let start = self.start;
        let count = self.count;
        self.retire_live_range();
        let nulls = vec![0; count as usize];
        sink.set_shader_resources(stage, start, &nulls);
        self.start = 0;
        self.count = 0;
    }

    /// The alias walk of `0x0c` (`0x14266d7f0..0x14266d8e0` for the VS bank)
    /// and of `FUN_142662aa0` (`0x142662aa0`): for each live slot that
    /// aliases `target`, the row is queued when the stage's re-queue mask
    /// bit is set (`bt slot, mask`, `0x14266d820`) and the slot is not
    /// already queued or spared; the view pointer is zeroed, the live bit
    /// cleared and one `xxSetShaderResources(ctx, slot, 1, &shadow[slot])`
    /// with the zeroed slot is issued — the setter runs even when the mask
    /// bit is clear. The live range is recomputed afterwards.
    pub fn unbind_alias<S: CacheSink>(
        &mut self,
        target: &ViewDesc,
        mask: u64,
        table: &dyn ViewTable,
        sink: &mut S,
        stage: Stage,
    ) {
        for offset in 0..self.count {
            let slot = self.start + offset;
            let Some(desc) = self.slots.get(slot as usize).copied() else {
                break;
            };
            if !test_view_alias(&desc, target, table) {
                continue;
            }
            if (mask >> (slot & 63)) & 1 != 0 {
                self.push_if_absent(desc, slot);
            }
            self.slots[slot as usize].view = 0;
            self.live &= !(1u64 << (slot & 63));
            sink.set_shader_resources(stage, slot, &[0]);
        }
        self.recompute();
    }
}

impl ViewCache<UAV_SLOTS> {
    /// The full-range UAV unbind: `FUN_1426790e0` (`0x1426790e0`, OM, called
    /// by `0x0e` and `0x00`) and `FUN_142678f30` (`0x142678f30`, CS, called
    /// by `0x2e`, `0x00` and `0x0c`). Same re-queue/zero/clear walk over the
    /// live range, then one null setter over `[start, start + count)` and
    /// `start = count = 0`. OM uses
    /// `OMSetRenderTargetsAndUnorderedAccessViews(ctx, 0xffffffff, NULL,
    /// NULL, start, count, NULL[64], NULL)` (vt `+0x110`, the call at
    /// `0x142679271`); CS uses `CSSetUnorderedAccessViews(ctx, start, count,
    /// NULL[64], NULL)` (vt `+0x220`, the call at `0x1426790a5`).
    pub fn flush<S: CacheSink>(&mut self, sink: &mut S, kind: UavKind) {
        if self.count == 0 {
            return;
        }
        let start = self.start;
        let count = self.count;
        self.retire_live_range();
        let nulls = vec![0; count as usize];
        match kind {
            UavKind::Om => sink.om_set_render_targets_and_uavs(start, &nulls),
            UavKind::Cs => sink.cs_set_unordered_access_views(start, &nulls),
        }
        self.start = 0;
        self.count = 0;
    }

    /// The OM UAV run bind `FUN_142672970` (`0x142672970`): per run
    /// `OMSetRenderTargetsAndUnorderedAccessViews(ctx, 0xffffffff, NULL,
    /// NULL, UAVStartSlot = first, NumUAVs = n, ppUAVs = views,
    /// pUAVInitialCounts = NULL)` (the call at `0x142672ac4`), then the
    /// same live-range recompute and buffer swap as the SRV commits.
    pub fn commit<S: CacheSink>(&mut self, sink: &mut S) {
        for (first, views) in self.commit_runs() {
            sink.om_set_render_targets_and_uavs(first, &views);
        }
        self.recompute();
        self.swap_buffers();
    }

    /// `FUN_142679440` (`0x142679440`), the stale OM-UAV unbind: for every
    /// live slot whose bit is set in `!keep` (`mask = ~keep & live`, the
    /// `and` at `0x142679459`): re-queue the slot unless it is already queued or
    /// spared, zero the view pointer, clear the live bit and issue
    /// `OMSetRenderTargetsAndUnorderedAccessViews(ctx, 0xffffffff, NULL,
    /// NULL, slot, 1, &shadow[slot], NULL)` (`0x14267958a`). The live range
    /// is recomputed only when at least one slot matched.
    pub fn unbind_outside_keep<S: CacheSink>(&mut self, keep: u64, sink: &mut S) {
        let mask = !keep & self.live;
        if mask == 0 {
            return;
        }
        for offset in 0..self.count {
            let slot = self.start + offset;
            if (mask >> (slot & 63)) & 1 == 0 {
                continue;
            }
            let Some(desc) = self.slots.get(slot as usize).copied() else {
                continue;
            };
            self.push_if_absent(desc, slot);
            self.slots[slot as usize].view = 0;
            self.live &= !(1u64 << (slot & 63));
            sink.om_set_render_targets_and_uavs(slot, &[0]);
        }
        self.recompute();
    }

    /// The OM-UAV queue prune of `FUN_142679440`'s caller
    /// (`0x142675217..0x1426752d7`): every queued row whose slot lies outside
    /// the keep mask (`bt slot, ~keep`) is upserted into the spare and
    /// removed from the queue. Rows inside the mask stay queued.
    pub fn prune_outside_keep(&mut self, keep: u64) {
        let mut index = self.queue.len();
        while index > 0 {
            index -= 1;
            if (keep >> (self.queue[index].slot & 63)) & 1 == 0 {
                let entry = self.queue[index];
                self.upsert_spare(entry);
                self.queue.swap_remove(index);
            }
        }
    }
}

/// The 16 bytes of a constant-buffer shadow slot (`cache+0x160`, 14 rows):
/// `{u64 handle, u32 first, u32 num}` — the first 16 bytes of a
/// [`BindDescriptor`], compared as a whole by `FUN_142676130`
/// (`0x1426761a6`).
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct CbDesc {
    pub handle: Handle,
    pub first: u32,
    pub num: u32,
}

impl CbDesc {
    /// The first 16 bytes of a bind descriptor.
    pub const fn from_bind(descriptor: BindDescriptor) -> Self {
        Self {
            handle: descriptor.view,
            first: descriptor.first,
            num: descriptor.num,
        }
    }
}

/// One pending constant-buffer row (`cache+0x08`, 14 × 0x18 B).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct CbRow {
    pub desc: CbDesc,
    pub slot: u32,
}

/// The number of constant-buffer slots (14 rows at `+0x08`, 14 shadow
/// slots at `+0x160`).
pub const CB_SLOTS: usize = 14;

/// A per-stage constant-buffer cache (0x250 B).
pub struct CbCache {
    /// `+0x00`: non-zero selects the `xxSetConstantBuffers1` path. Written by
    /// the ctor as `([device+0x390] >> 0x1d) & 1` (`0x142661de9..0x142661dfd`).
    pub tracked: bool,
    /// `+0x01`: the stage id (0 VS, 1 HS, 2 DS, 3 GS, 6 PS, 7 CS).
    pub stage: Stage,
    /// `+0x08`: the pending rows; the count is `+0x158`.
    pub pending: Vec<CbRow>,
    /// `+0x160`: the 14 shadow slots.
    pub shadow: [CbDesc; CB_SLOTS],
    /// `+0x240`: dirty mask, bit = slot bound this replay.
    pub dirty: u64,
    /// `+0x248`: the device pointer.
    pub device: Handle,
}

impl CbCache {
    /// An empty cache for `stage`.
    pub fn new(stage: Stage, tracked: bool, device: Handle) -> Self {
        Self {
            tracked,
            stage,
            pending: Vec::new(),
            shadow: [CbDesc::default(); CB_SLOTS],
            dirty: 0,
            device,
        }
    }

    /// `FUN_142676130` (`0x142676130`), reached from `0x10..0x15`
    /// (`0x14266e9da`..`0x14266eaf7`): (1) drop every pending row whose slot
    /// is in `[start, start + count)` (swap with the last row); (2) per
    /// descriptor `SyncBufferForUsage(device, d.handle, 4, 0, ctx)`, and if
    /// the 16 bytes of `shadow[start + i]` differ from `d[0..16)` append
    /// `{d[0..16), start + i}`. No D3D11 call, no shadow write, no dirty bit.
    pub fn enqueue<S: CacheSink>(
        &mut self,
        start: u32,
        descriptors: &[BindDescriptor],
        sink: &mut S,
    ) {
        let count = descriptors.len() as u32;
        let mut index = self.pending.len();
        while index > 0 {
            index -= 1;
            let slot = self.pending[index].slot;
            if start <= slot && slot.wrapping_sub(start) < count {
                self.pending.swap_remove(index);
            }
        }
        for (offset, descriptor) in descriptors.iter().enumerate() {
            sink.sync_buffer_for_usage(descriptor.view, CB_SYNC_USAGE, false);
            let slot = start + offset as u32;
            let desc = CbDesc::from_bind(*descriptor);
            if let Some(shadow) = self.shadow.get(slot as usize) {
                if *shadow != desc {
                    self.pending.push(CbRow { desc, slot });
                }
            }
        }
    }

    /// `FUN_14265fc90` (`0x14265fc90`), the per-draw constant-buffer binder,
    /// with `mask` the stage's apply mask. The pending rows are walked in
    /// order; a row whose slot bit is clear in `mask` is skipped and ends the
    /// current run. For an applied row the shadow slot is written and the
    /// dirty bit set to `handle != 0` (`(handle != 0) << (slot & 0x1f) |
    /// dirty & ~(1 << (slot & 0x3f))`, `0x14265fd31..0x14265fd44`). Per
    /// contiguous run `[first, first + n)`: untracked → per slot
    /// `bufs[i] = handle ? UploadConstants(this, handle, (stage << 20) |
    /// (slot << 16) | (num & 0xfffffff), first << 4, num << 4) : NULL`
    /// (`0x14265fdfa`), then `xxSetConstantBuffers(ctx, first, n, bufs)`
    /// (table `0x143496bf0`, `0x14265fe40`); tracked → per slot
    /// `bufs[i] = SyncBufferForUsage(device, handle, 4, 0, ctx)`
    /// (`0x14265fe7a`), `firsts[i] = shadow.first`, `nums[i] = shadow.num`,
    /// then `xxSetConstantBuffers1(ctx1, first, n, bufs, firsts, nums)`
    /// (table `0x143496c30`, vt `+0x3b8..+0x3e0`, `0x14265fee4`). The
    /// pending count is 0 at the end.
    pub fn bind<S: CacheSink>(&mut self, mask: u64, sink: &mut S) {
        let mut index = 0;
        while index < self.pending.len() {
            let mut run: Option<(u32, u32)> = None;
            loop {
                let row = self.pending[index];
                if mask & (1u64 << (row.slot & 63)) != 0 {
                    if let Some(shadow) = self.shadow.get_mut(row.slot as usize) {
                        *shadow = row.desc;
                        let bit = 1u64 << (row.slot & 63);
                        let set = ((row.desc.handle != 0) as u64) << (row.slot & 0x1f);
                        self.dirty = set | (self.dirty & !bit);
                    }
                    run = Some(match run {
                        Some((first, length)) => (first, length + 1),
                        None => (row.slot, 1),
                    });
                } else if run.is_some() {
                    index += 1;
                    break;
                }
                index += 1;
                let next = self.pending.get(index);
                if next.is_none_or(|next| next.slot != row.slot + 1) {
                    break;
                }
            }
            if let Some((first, length)) = run {
                self.emit(first, length, sink);
            }
        }
        self.pending.clear();
    }

    /// The per-run setter calls of `FUN_14265fc90` (`0x14265fd8a..`).
    fn emit<S: CacheSink>(&mut self, first: u32, length: u32, sink: &mut S) {
        let shadow = self
            .shadow
            .iter()
            .skip(first as usize)
            .take(length as usize);
        if !self.tracked {
            let mut buffers = Vec::with_capacity(length as usize);
            for (offset, desc) in shadow.enumerate() {
                let buffer = if desc.handle != 0 {
                    let key = ((self.stage.id() as u32) << 20)
                        | ((first + offset as u32) << 16)
                        | (desc.num & 0xfffffff);
                    sink.upload_constants(desc.handle, key, desc.first << 4, desc.num << 4)
                } else {
                    0
                };
                buffers.push(buffer);
            }
            sink.set_constant_buffers(self.stage, first, &buffers);
        } else {
            let mut buffers = Vec::with_capacity(length as usize);
            let mut firsts = Vec::with_capacity(length as usize);
            let mut nums = Vec::with_capacity(length as usize);
            for desc in shadow {
                buffers.push(sink.sync_buffer_for_usage(desc.handle, CB_SYNC_USAGE, false));
                firsts.push(desc.first);
                nums.push(desc.num);
            }
            sink.set_constant_buffers1(self.stage, first, &buffers, &firsts, &nums);
        }
    }

    /// `FUN_142660620` (`0x142660620`), the end-record constant-buffer
    /// unbind. With a zero dirty mask nothing happens (the mask is already
    /// 0). Per run of set dirty bits, lowest first: the shadow slots of the
    /// run are zeroed (`0x1426606d0`); untracked → `xxSetConstantBuffers(ctx,
    /// first, n, NULL[n])` — the shadow is zeroed first, so the
    /// `UploadConstants` branch of the loop is never taken; tracked →
    /// `SyncBufferForUsage(device, NULL, 4, 0, ctx)` per slot (the callee
    /// returns without a call for a null buffer) then
    /// `xxSetConstantBuffers1(ctx1, first, n, [0; n], [0; n], [0; n])`. The
    /// dirty mask is 0 at the end.
    pub fn unbind<S: CacheSink>(&mut self, sink: &mut S) {
        let mut mask = self.dirty;
        while mask != 0 {
            let first = mask.trailing_zeros();
            let length = (!self.dirty >> (first & 63)).trailing_zeros();
            for shadow in self
                .shadow
                .iter_mut()
                .skip(first as usize)
                .take(length as usize)
            {
                *shadow = CbDesc::default();
            }
            if !self.tracked {
                sink.set_constant_buffers(self.stage, first, &vec![0; length as usize]);
            } else {
                let buffers: Vec<Handle> = (0..length)
                    .map(|_| sink.sync_buffer_for_usage(0, CB_SYNC_USAGE, false))
                    .collect();
                let zeros = vec![0u32; length as usize];
                sink.set_constant_buffers1(self.stage, first, &buffers, &zeros, &zeros);
            }
            mask &= !(u64::MAX >> (64 - length)) << first;
        }
        self.dirty = 0;
    }
}

/// The sink for the state model's exact `ID3D11DeviceContext` calls and the
/// two pm calls the replay resolves into buffers. The D3D11 sink implements
/// it over the immediate context; the recording sink in the tests is the
/// oracle. Every method is one distinct client call with its argument list.
pub trait CacheSink {
    /// `OMSetRenderTargets(ppRTVs, pDepthStencilView)` (vt `+0x108`).
    fn set_render_targets(&mut self, views: &[Handle], depth: Option<Handle>);

    /// `OMSetRenderTargetsAndUnorderedAccessViews(0xffffffff, NULL, NULL,
    /// first, views.len(), views, NULL)` (vt `+0x110`): the OM UAV idiom of
    /// `FUN_142672970`, `FUN_142679440`, `FUN_1426790e0`.
    fn om_set_render_targets_and_uavs(&mut self, first: u32, views: &[Handle]);

    /// `OMSetDepthStencilState(state, stencil_ref)` (vt `+0x120`).
    fn om_set_depth_stencil_state(&mut self, state: Handle, stencil_ref: u32);

    /// `OMSetBlendState(state, blend_factor, sample_mask)` (vt `+0x118`).
    fn om_set_blend_state(&mut self, state: Handle, factor: [f32; 4], sample_mask: u32);

    /// `RSSetState(state)` (vt `+0x158`).
    fn rs_set_state(&mut self, state: Handle);

    /// `IASetInputLayout(layout)` (vt `+0x88`).
    fn ia_set_input_layout(&mut self, layout: Handle);

    /// `IASetPrimitiveTopology(topology)` (vt `+0xc0`); the u32 is passed
    /// through, no table.
    fn ia_set_primitive_topology(&mut self, topology: u32);

    /// `VSSetShader(shader, NULL, 0)` (vt `+0x58`).
    fn vs_set_shader(&mut self, shader: Handle);

    /// `HSSetShader(shader, NULL, 0)` (vt `+0x1e0`).
    fn hs_set_shader(&mut self, shader: Handle);

    /// `DSSetShader(shader, NULL, 0)` (vt `+0x200`).
    fn ds_set_shader(&mut self, shader: Handle);

    /// `GSSetShader(shader, NULL, 0)` (vt `+0xb8`).
    fn gs_set_shader(&mut self, shader: Handle);

    /// `PSSetShader(shader, NULL, 0)` (vt `+0x48`).
    fn ps_set_shader(&mut self, shader: Handle);

    /// `CSSetShader(shader, NULL, 0)` (vt `+0x228`).
    fn cs_set_shader(&mut self, shader: Handle);

    /// `xxSetConstantBuffers(start, n, buffers)` on the context (table
    /// `0x143496bf0`, stage-indexed).
    fn set_constant_buffers(&mut self, stage: Stage, start: u32, buffers: &[Handle]);

    /// `xxSetConstantBuffers1(start, n, buffers, firsts, nums)` on the
    /// context1 (table `0x143496c30`, vt `+0x3b8..+0x3e0`).
    fn set_constant_buffers1(
        &mut self,
        stage: Stage,
        start: u32,
        buffers: &[Handle],
        firsts: &[u32],
        nums: &[u32],
    );

    /// `xxSetShaderResources(start, n, views)` (emitters per stage, see
    /// [`SrvCache::commit`]).
    fn set_shader_resources(&mut self, stage: Stage, start: u32, views: &[Handle]);

    /// `CSSetUnorderedAccessViews(start, n, views, NULL)` (vt `+0x220`).
    fn cs_set_unordered_access_views(&mut self, start: u32, views: &[Handle]);

    /// `xxSetSamplers(start, n, samplers)` (table `0x143496b90`).
    fn set_samplers(&mut self, stage: Stage, start: u32, samplers: &[Handle]);

    /// `SyncBufferForUsage(device, buffer, usage, bump, ctx)`
    /// (`FUN_1426781b0`, `0x1426781b0`): the `ID3D11Buffer*` of the first
    /// row whose usage mask matches; `buffer == 0` returns 0 without a call.
    /// `write` is the callee's `bump` argument (1 for UAV rows).
    fn sync_buffer_for_usage(&mut self, resource: Handle, usage: u32, write: bool) -> Handle;

    /// `UploadConstants(this, buffer, key, offset, size)`
    /// (`FUN_1426798c0`, `0x1426798c0`; the body is open in R3) returning
    /// the `ID3D11Buffer*` to bind.
    fn upload_constants(&mut self, buffer: Handle, key: u32, offset: u32, size: u32) -> Handle;

    /// The unresolved pm blend call of `0x0f` step 9 (`0x14266e91f`):
    /// `[device+0xa0]->vtbl[0x48](obj, kind, xmm2 = [sc+0x68], xmm3 =
    /// [sc+0x6c])`. The sink logs it as open; it is never a D3D11 call here.
    fn open_pm_blend(&mut self, kind: u8, arg_68: f32, arg_6c: f32);
}

/// A sink that can also execute the `0x0c` clears and the `0x0d` resolve.
pub trait TargetSink: CacheSink {
    /// `ClearRenderTargetView(view, colour)` (vt `+0x190`).
    fn clear_render_target_view(&mut self, view: Handle, colour: [f32; 4]);

    /// The release of an RTV/DSV entry with action `0`:
    /// `[this+0x10]->vtbl[0x3b0]([this+0x10], view)` (`0x14266d400`,
    /// `0x14266d49d`) — `ID3D11DeviceContext1::DiscardView` under R3's
    /// reading of `[this+0x10]` as the context1.
    fn release_render_target_view(&mut self, view: Handle);

    /// `ClearDepthStencilView(view, flags, depth, stencil)` (vt `+0x1a8`).
    fn clear_depth_stencil_view(&mut self, view: Handle, flags: u32, depth: f32, stencil: u8);

    /// `ResolveSubresource(destination, source view, format)`.
    fn resolve_subresource(
        &mut self,
        destination: Handle,
        source_view: Handle,
        source_subresource: u32,
    );
}

/// The `0x0d` resolve fields of one entry.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub struct ResolveInfo {
    /// `+0x11`: `0` release-only, `1` no-op, `2` resolve and release,
    /// `3` resolve-only.
    pub action: u8,
    /// `+0x18`: handle of the destination resource record.
    pub destination: Handle,
    /// `+0x34` on the source view: the source subresource.
    pub source_subresource: u32,
}

/// One resolved `0x0c` render-target entry.
#[derive(Clone, Copy, Debug, Default, PartialEq)]
pub struct RenderTargetEntry {
    /// The view and its alias-test fields.
    pub desc: ViewDesc,
    /// `+0x10`: `0` release, `1` no-op, `2` clear.
    pub action: u8,
    /// `+0x20`: the clear colour.
    pub colour: [f32; 4],
    /// `+0x11`/`+0x18`/`+0x34`: the `0x0d` resolve fields.
    pub resolve: Option<ResolveInfo>,
}

fn row_view(bytes: &[u8]) -> ViewDesc {
    let dword = |at: usize| u32::from_le_bytes(bytes[at..at + 4].try_into().expect("a dword"));
    ViewDesc {
        view: u64::from_le_bytes(bytes[..8].try_into().expect("a qword")),
        key: dword(8),
        range: dword(0xc),
    }
}

fn row_resolve(bytes: &[u8]) -> Option<ResolveInfo> {
    // `+0x11` is the `0x0d` action (`0x14266e588`); zero means no resolve.
    let action = bytes[0x11];
    (action != 0).then(|| ResolveInfo {
        action,
        destination: u64::from_le_bytes(bytes[0x18..0x20].try_into().expect("a qword")),
        source_subresource: 0,
    })
}

impl RenderTargetEntry {
    /// Decode one 0x30-byte row of a `0x0c` side array as the handler reads
    /// it (`0x14266d3c0..0x14266d429`): `+0x00` the view, `+0x08`/`+0x0c`
    /// the alias-test words, `+0x10` the action, `+0x20` the clear colour;
    /// `+0x11` non-zero is a `0x0d` resolve whose destination record is
    /// `+0x18` (`0x14266e588..0x14266e5d2`). The resolve's source
    /// subresource is `[view+0x34]`, which the row does not carry: it is
    /// left `0` here and the D3D11 sink sets it from the view record.
    pub fn from_row(row: &[u8; 0x30]) -> Self {
        let mut colour = [0f32; 4];
        for (out, at) in colour.iter_mut().zip((0x20..0x30).step_by(4)) {
            *out = f32::from_le_bytes(row[at..at + 4].try_into().expect("a float"));
        }
        Self {
            desc: row_view(row),
            action: row[0x10],
            colour,
            resolve: row_resolve(row),
        }
    }
}

/// One resolved `0x0c` depth-stencil entry.
#[derive(Clone, Copy, Debug, Default, PartialEq)]
pub struct DepthStencilEntry {
    /// The view and its alias-test fields.
    pub desc: ViewDesc,
    /// `+0x10`: `2` clears depth.
    pub depth_action: u8,
    /// `+0x20`: the depth clear value.
    pub depth: f32,
    /// `+0x28`: `2` clears stencil.
    pub stencil_action: u8,
    /// `+0x38`: the stencil clear value.
    pub stencil: u8,
    /// `+0x29`: the second release action.
    pub release_action: u8,
    /// `+0x11`/`+0x18`/`+0x34`: the `0x0d` resolve fields.
    pub resolve: Option<ResolveInfo>,
}

impl DepthStencilEntry {
    /// Decode the 0x40-byte depth-stencil block of a `0x0c` side array as
    /// the handler reads it (`0x14266d443..0x14266d4f0`): `+0x00` the view,
    /// `+0x08`/`+0x0c` the alias-test words, `+0x10` the depth action,
    /// `+0x20` the depth clear value, `+0x28` the stencil action, `+0x38`
    /// the stencil clear value; the `0x0d` fields are `+0x11` the action,
    /// `+0x18` the destination record and `+0x29` the release action
    /// (`0x14266e61e..0x14266e6a5`). The resolve's source subresource is
    /// left `0` as in [`RenderTargetEntry::from_row`].
    pub fn from_block(block: &[u8; 0x40]) -> Self {
        Self {
            desc: row_view(block),
            depth_action: block[0x10],
            depth: f32::from_le_bytes(block[0x20..0x24].try_into().expect("a float")),
            stencil_action: block[0x28],
            stencil: block[0x38],
            release_action: block[0x29],
            resolve: row_resolve(block),
        }
    }

    /// The `ClearDepthStencilView` flags (`0x14266d4a8..0x14266d4c0`):
    /// `(depth_action == 2 ? 1 : 0) | (stencil_action == 2 ? 2 : 0)`.
    pub const fn flags(&self) -> u32 {
        let depth = if self.depth_action == 2 { 1 } else { 0 };
        let stencil = if self.stencil_action == 2 { 2 } else { 0 };
        depth | stencil
    }
}

/// The last-applied values `sc+0x08..0x74`.
#[derive(Clone, Copy, Debug, Default, PartialEq)]
pub struct LastApplied {
    /// `+0x08`: the input layout.
    pub input_layout: Handle,
    /// `+0x10`: the vertex shader.
    pub vertex_shader: Handle,
    /// `+0x18`: the pixel shader.
    pub pixel_shader: Handle,
    /// `+0x20`: the domain shader.
    pub domain_shader: Handle,
    /// `+0x28`: the hull shader.
    pub hull_shader: Handle,
    /// `+0x30`: the geometry shader.
    pub geometry_shader: Handle,
    /// `+0x38`: the depth-stencil state.
    pub depth_stencil_state: Handle,
    /// `+0x40`: the blend state.
    pub blend_state: Handle,
    /// `+0x48`: the rasterizer state.
    pub rasterizer_state: Handle,
    /// `+0x50`: the primitive topology u32.
    pub topology: u32,
    /// `+0x54`: the stencil reference.
    pub stencil_ref: u32,
    /// `+0x58`: the blend factor, `float[4]`.
    pub blend_factor: [f32; 4],
    /// `+0x68`: the second blend argument as stored (written by `0x2d`,
    /// `0x14267065a`), loaded as a float for the pm blend call.
    pub blend_arg_68: u32,
    /// `+0x6c`: the third blend argument as stored.
    pub blend_arg_6c: u32,
    /// `+0x70`: the blend-kind byte.
    pub blend_kind: u8,
}

/// The number of render-target descriptor slots (`sc+0x238`, 8 × 16 B).
pub const RTV_SLOTS: usize = 8;

/// The index of the OM UAV keep mask in the pipeline-mask block
/// (`sc+0xf240`, read at `0x1426751fe`).
pub const OM_UAV_KEEP_MASK: usize = 3;

/// The index of each graphics stage's constant-buffer apply mask in the
/// pipeline-mask block (`sc+0xf228 + index * 8`), in [`GRAPHICS_ORDER`]: VS
/// `0xf230`, PS `0xf248`, HS `0xf258`, DS `0xf268`, GS `0xf278` (read at
/// `0x1426753b5..0x14267541c`). The OM keep mask sits between the PS trace
/// flag (2) and the PS mask (4).
pub const CB_MASK_INDEX: [usize; 5] = [1, 4, 6, 8, 10];

/// The indices of the graphics stages' re-queue masks inside the 0x58-byte
/// block of `0x0e` (`X+0x28 + index * 8` → `sc+0xf298 + index * 8`): VS
/// `+0x28`, PS `+0x38`, HS `+0x50`, DS `+0x60`, GS `+0x70`.
pub const REQUEUE_MASK_INDEX: [usize; 5] = [0, 2, 4, 5, 6];

/// The replay's stack state cache `sc`.
pub struct ReplayState {
    /// `+0x08..0x74`: the last-applied values.
    pub last: LastApplied,
    /// `+0x74`: the RTV count.
    pub rtv_count: u32,
    /// `+0x238`: the 8 RTV descriptors.
    pub rtvs: [ViewDesc; RTV_SLOTS],
    /// `+0x2b8`: the DSV descriptor (`+0x2c4`, its range word, `< 0` as a
    /// signed dword enables the DSV retire walk of the per-draw flush).
    pub dsv: ViewDesc,
    /// The constant-buffer caches in [`MEMORY_ORDER`].
    pub cb: [CbCache; 6],
    /// The SRV caches in [`MEMORY_ORDER`].
    pub srv: [SrvCache; 6],
    /// `+0xd1c8`: the OM UAV cache.
    pub om_uav: UavCache,
    /// `+0xe1f8`: the CS UAV cache.
    pub cs_uav: UavCache,
    /// `+0xf228`: the 0x58-byte pipeline-mask block `0x0f` copies from
    /// `S+0x60` (`sc+0xf228 + i * 8`: `i = 0` VS SRV trace flag, `1` VS CB
    /// apply mask, `2` PS SRV flag, `3` OM UAV keep mask, `4` PS CB mask,
    /// `5` HS SRV flag, `6` HS CB mask, `7` DS SRV flag, `8` DS CB mask,
    /// `9` GS SRV flag, `10` GS CB mask).
    pub pipeline_masks: [u64; 11],
    /// `+0xf298`: the 0x58-byte block `0x0e` copies from `X+0x28`; the
    /// graphics re-queue masks sit at [`REQUEUE_MASK_INDEX`], the six other
    /// qwords are copied and never read.
    pub requeue_masks: [u64; 11],
    /// `+0xf2f0`: the 0x18 bytes `0x2e` copies from `X+0x80` (compute masks,
    /// never read by the replay).
    pub compute_masks: [u64; 3],
    /// `+0xf280`: the 0x18 bytes `0x2f` copies from `C+0x10` (never read by
    /// the replay).
    pub compute_copied: [u8; 0x18],
}

impl ReplayState {
    /// `FUN_142661c40` (`0x142661c40`). `tracked_constant_buffers` is
    /// `([device+0x390] >> 0x1d) & 1`, the byte every constant-buffer cache
    /// stores at `+0x00` (`0x142661dfd`, `0x142661e3c`, ...); the producer of
    /// the device dword is open.
    pub fn new(tracked_constant_buffers: bool) -> Self {
        Self {
            last: LastApplied::default(),
            rtv_count: 0,
            rtvs: [ViewDesc::default(); RTV_SLOTS],
            dsv: ViewDesc::default(),
            cb: std::array::from_fn(|index| {
                CbCache::new(MEMORY_ORDER[index], tracked_constant_buffers, 0)
            }),
            srv: std::array::from_fn(|_| SrvCache::new(0)),
            om_uav: UavCache::new(0),
            cs_uav: UavCache::new(0),
            pipeline_masks: [0; 11],
            requeue_masks: [0; 11],
            compute_masks: [0; 3],
            compute_copied: [0; 0x18],
        }
    }

    /// The constant-buffer cache of a stage.
    pub fn cb(&self, stage: Stage) -> &CbCache {
        &self.cb[stage.memory_index()]
    }

    /// The constant-buffer cache of a stage.
    pub fn cb_mut(&mut self, stage: Stage) -> &mut CbCache {
        &mut self.cb[stage.memory_index()]
    }

    /// The SRV cache of a stage.
    pub fn srv(&self, stage: Stage) -> &SrvCache {
        &self.srv[stage.memory_index()]
    }

    /// The SRV cache of a stage.
    pub fn srv_mut(&mut self, stage: Stage) -> &mut SrvCache {
        &mut self.srv[stage.memory_index()]
    }

    /// A UAV cache.
    pub fn uav(&self, kind: UavKind) -> &UavCache {
        match kind {
            UavKind::Om => &self.om_uav,
            UavKind::Cs => &self.cs_uav,
        }
    }

    /// A UAV cache.
    pub fn uav_mut(&mut self, kind: UavKind) -> &mut UavCache {
        match kind {
            UavKind::Om => &mut self.om_uav,
            UavKind::Cs => &mut self.cs_uav,
        }
    }

    /// The stage's constant-buffer apply mask from the pipeline-mask block
    /// ([`CB_MASK_INDEX`]: VS `sc+0xf230`, PS `+0xf248`, HS `+0xf258`, DS
    /// `+0xf268`, GS `+0xf278`); `0` for CS, which the block does not
    /// address.
    pub fn cb_apply_mask(&self, stage: Stage) -> u64 {
        match stage.graphics_index() {
            Some(index) => self.pipeline_masks[CB_MASK_INDEX[index]],
            None => 0,
        }
    }

    /// The OM UAV keep mask, `sc+0xf240`.
    pub fn om_uav_keep_mask(&self) -> u64 {
        self.pipeline_masks[OM_UAV_KEEP_MASK]
    }

    /// The stage's SRV re-queue mask from the `0x0e` block (`bt slot, mask`
    /// at `0x14266d820` VS, `0x14266d970` PS, `0x14266dac0` HS, `0x14266dc10`
    /// DS, `0x14266dd60` GS; `0` for CS, which the block does not address).
    pub fn requeue_mask(&self, stage: Stage) -> u64 {
        match stage.graphics_index() {
            Some(index) => self.requeue_masks[REQUEUE_MASK_INDEX[index]],
            None => 0,
        }
    }

    /// `0x0e` graphics reset (`0x14266e6d3`), `X = [P+0x18]`:
    /// `FUN_1426790e0(sc+0xd1c8, ctx)` first, then the pending counts of the
    /// five graphics constant-buffer caches (`sc+0x420`, `+0x670`, `+0x8c0`,
    /// `+0xb10`, `+0xd60`), the queue and spare counts of the OM UAV cache
    /// (`sc+0xddd8`, qword) and of the five SRV caches (`+0x28b8`, `+0x48e8`,
    /// `+0x6918`, `+0x8948`, `+0xa978`, qwords) are zeroed, then the 0x58
    /// bytes `X+0x28..0x80` are copied to `sc+0xf298`. The CS counters are
    /// not touched.
    pub fn op_0e_graphics_reset<S: CacheSink>(&mut self, pipeline: &PipelineState, sink: &mut S) {
        self.om_uav.flush(sink, UavKind::Om);
        for stage in GRAPHICS_ORDER {
            self.cb_mut(stage).pending.clear();
        }
        self.om_uav.queue.clear();
        self.om_uav.spare.clear();
        for stage in GRAPHICS_ORDER {
            let srv = self.srv_mut(stage);
            srv.queue.clear();
            srv.spare.clear();
        }
        self.requeue_masks = pipeline.requeue_masks;
    }

    /// `0x2e` compute reset (`0x14267067b`), `X = [P+0x18]`:
    /// `FUN_142678f30(sc+0xe1f8, ctx)` (`0x142670691`), the CS
    /// constant-buffer pending count (`sc+0xfb0`, `0x14267068b`), the CS SRV
    /// counts (`sc+0xc9a8`, `0x1426706ad`) and the CS UAV counts
    /// (`sc+0xee08`, `0x1426706a2`) are zeroed, then `X+0x80..0x98` is
    /// copied to `sc+0xf2f0` (`0x1426706c2`).
    pub fn op_2e_compute_reset<S: CacheSink>(&mut self, pipeline: &PipelineState, sink: &mut S) {
        self.cs_uav.flush(sink, UavKind::Cs);
        self.cb_mut(Stage::Cs).pending.clear();
        let cs_srv = self.srv_mut(Stage::Cs);
        cs_srv.queue.clear();
        cs_srv.spare.clear();
        self.cs_uav.queue.clear();
        self.cs_uav.spare.clear();
        self.compute_masks = pipeline.compute_masks;
    }

    /// `0x0f` state apply (`0x14266e7a7`), `S` the render-state object.
    /// Twelve steps, each setter guarded by "only if different from the
    /// shadow"; the shadow is written before the call.
    pub fn op_0f_apply_state<S: CacheSink>(&mut self, state: &RenderState, sink: &mut S) {
        // 1. S+0x08 vs sc+0x08 → IASetInputLayout (vt +0x88, 0x14266e7d1).
        if self.last.input_layout != state.input_layout {
            self.last.input_layout = state.input_layout;
            sink.ia_set_input_layout(state.input_layout);
        }
        // 2. S+0x58 vs sc+0x50 → IASetPrimitiveTopology (vt +0xc0, 0x14266e7f2).
        if self.last.topology != state.topology {
            self.last.topology = state.topology;
            sink.ia_set_primitive_topology(state.topology);
        }
        // 3. S+0x10 vs sc+0x10 → VSSetShader (vt +0x58, 0x14266e81a).
        if self.last.vertex_shader != state.vertex_shader {
            self.last.vertex_shader = state.vertex_shader;
            sink.vs_set_shader(state.vertex_shader);
        }
        // 4. S+0x18 vs sc+0x18 → PSSetShader (vt +0x48, 0x14266e842).
        if self.last.pixel_shader != state.pixel_shader {
            self.last.pixel_shader = state.pixel_shader;
            sink.ps_set_shader(state.pixel_shader);
        }
        // 5. S+0x20 vs sc+0x20 → DSSetShader (vt +0x200, 0x14266e86d).
        if self.last.domain_shader != state.domain_shader {
            self.last.domain_shader = state.domain_shader;
            sink.ds_set_shader(state.domain_shader);
        }
        // 6. S+0x28 vs sc+0x28 → HSSetShader (vt +0x1e0, 0x14266e898).
        if self.last.hull_shader != state.hull_shader {
            self.last.hull_shader = state.hull_shader;
            sink.hs_set_shader(state.hull_shader);
        }
        // 7. S+0x30 vs sc+0x30 → GSSetShader (vt +0xb8, 0x14266e8c3).
        if self.last.geometry_shader != state.geometry_shader {
            self.last.geometry_shader = state.geometry_shader;
            sink.gs_set_shader(state.geometry_shader);
        }
        // 8. S+0x38 vs sc+0x38 → OMSetDepthStencilState(dss, [sc+0x54])
        //    (vt +0x120, 0x14266e8ef).
        if self.last.depth_stencil_state != state.depth_stencil_state {
            self.last.depth_stencil_state = state.depth_stencil_state;
            sink.om_set_depth_stencil_state(state.depth_stencil_state, self.last.stencil_ref);
        }
        // 9. S+0x40 byte vs sc+0x70 → the pm blend call (0x14266e91f).
        if self.last.blend_kind != state.blend_kind {
            self.last.blend_kind = state.blend_kind;
            sink.open_pm_blend(
                state.blend_kind,
                f32::from_bits(self.last.blend_arg_68),
                f32::from_bits(self.last.blend_arg_6c),
            );
        }
        // 10. S+0x48 vs sc+0x40 → OMSetBlendState(bs, sc+0x58, 0xffffffff)
        //     (vt +0x118, 0x14266e94e).
        if self.last.blend_state != state.blend_state {
            self.last.blend_state = state.blend_state;
            sink.om_set_blend_state(state.blend_state, self.last.blend_factor, 0xffff_ffff);
        }
        // 11. S+0x50 vs sc+0x48 → RSSetState (vt +0x158, 0x14266e973).
        if self.last.rasterizer_state != state.rasterizer_state {
            self.last.rasterizer_state = state.rasterizer_state;
            sink.rs_set_state(state.rasterizer_state);
        }
        // 12. S+0x60..0xb8 → sc+0xf228, unconditional (0x14266e979).
        self.pipeline_masks = state.masks;
    }

    /// `0x10..0x15` constant buffers (`0x14266e9da`..`0x14266eaf7`): record
    /// `start = u32 P+0x1c`, `count = u32 P+0x20`, descriptors at `P+0x28`;
    /// `FUN_142676130(cache, start, count, descs, ctx)` with the stage's
    /// cache (VS `+0x2c8`, HS `+0x768`, DS `+0x9b8`, GS `+0xc08`, PS
    /// `+0x518`, CS `+0xe58`).
    pub fn op_10_constant_buffers<S: CacheSink>(
        &mut self,
        stage: Stage,
        start: u32,
        descriptors: &[BindDescriptor],
        sink: &mut S,
    ) {
        self.cb_mut(stage).enqueue(start, descriptors, sink);
    }

    /// `0x16..0x1b` shader resources (`0x14266eb30` and the byte-identical
    /// twins), same record shape as [`Self::op_10_constant_buffers`]; the
    /// sync's fourth argument is `0`.
    pub fn op_16_shader_resources<S: CacheSink>(
        &mut self,
        stage: Stage,
        start: u32,
        descriptors: &[BindDescriptor],
        sink: &mut S,
    ) {
        self.srv_mut(stage)
            .enqueue_views(start, descriptors, false, sink);
    }

    /// `0x1e` OM UAV (`0x14266f323`) and `0x1f` CS UAV (`0x14266f466`): the
    /// same enqueue on the UAV cache with the sync's fourth argument `1`.
    pub fn op_1e_unordered_access_views<S: CacheSink>(
        &mut self,
        kind: UavKind,
        start: u32,
        descriptors: &[BindDescriptor],
        sink: &mut S,
    ) {
        self.uav_mut(kind)
            .enqueue_views(start, descriptors, true, sink);
    }

    /// `0x1c` sampler bind (`0x14266f2a6`): `n = u32 P+0x20`, the sampler
    /// handles are the first qwords of the 0x20-byte entries at `P+0x28`,
    /// and the call is `[0x143496b90 + index * 8](ctx, start = u32 P+0x1c,
    /// n, args)` with `index = byte P+0x18`. The table has entries for the
    /// stage ids 0 (VS, vt `+0xd0`), 1 (HS, `+0x1e8`), 2 (DS, `+0x208`), 3
    /// (GS, `+0x100`), 6 (PS, `+0x50`) and 7 (CS, `+0x230`); the rows 4 and 5
    /// are null, so no call is made for them.
    pub fn op_1c_samplers<S: CacheSink>(
        &mut self,
        stage_index: u8,
        start: u32,
        samplers: &[Handle],
        sink: &mut S,
    ) {
        let Some(stage) = Stage::from_id(stage_index) else {
            return;
        };
        sink.set_samplers(stage, start, samplers);
    }

    /// `0x2b` cached depth-stencil rebind (`0x1426705a8`): the stencil
    /// reference becomes the zero-extended byte `P+0x18` (`sc+0x54`) and
    /// `OMSetDepthStencilState([sc+0x38], [sc+0x54])` is issued
    /// unconditionally.
    pub fn op_2b_set_stencil_ref<S: CacheSink>(&mut self, stencil_ref: u8, sink: &mut S) {
        self.last.stencil_ref = stencil_ref as u32;
        sink.om_set_depth_stencil_state(self.last.depth_stencil_state, self.last.stencil_ref);
    }

    /// `0x2c` cached blend rebind (`0x1426705dc`): the 16 bytes at `P+0x10`
    /// become the blend factor (`sc+0x58`) and
    /// `OMSetBlendState([sc+0x40], sc+0x58, 0xffffffff)` is issued
    /// unconditionally.
    pub fn op_2c_set_blend_factor<S: CacheSink>(&mut self, factor: [f32; 4], sink: &mut S) {
        self.last.blend_factor = factor;
        sink.om_set_blend_state(self.last.blend_state, factor, 0xffff_ffff);
    }

    /// `0x2f` compute shader (`0x1426706e5`): `CSSetShader([C+8], NULL, 0)`
    /// (vt `+0x228`), then `C+0x10..0x28` is copied to `sc+0xf280`.
    pub fn op_2f_compute_shader<S: CacheSink>(&mut self, state: &ComputeState, sink: &mut S) {
        sink.cs_set_shader(state.compute_shader);
        self.compute_copied = state.copied;
    }

    /// The shadow part of `0x0c` (`0x14266d388..0x14266d4f0`): the RTV count
    /// (`sc+0x74`), the first `count` RTV descriptors (`sc+0x238`, the view
    /// record's `+0x10`) and the DSV descriptor (`sc+0x2b8`, the view
    /// record's `+0x20`; without a DSV entry only its view pointer is
    /// cleared).
    pub fn set_target_shadows(
        &mut self,
        targets: &[RenderTargetEntry],
        depth: Option<DepthStencilEntry>,
    ) {
        self.rtv_count = targets.len() as u32;
        for (slot, target) in self.rtvs.iter_mut().zip(targets) {
            *slot = target.desc;
        }
        match depth {
            Some(depth) => self.dsv = depth.desc,
            None => self.dsv.view = 0,
        }
    }

    /// Apply one resolved `0x0c` target set through this state (see
    /// [`apply_render_targets`]).
    pub fn apply_targets<S: TargetSink>(
        &mut self,
        targets: &[RenderTargetEntry],
        depth: Option<DepthStencilEntry>,
        table: &dyn ViewTable,
        sink: &mut S,
    ) {
        apply_render_targets(self, targets, depth, table, sink);
    }

    /// The per-draw flush `FUN_142674980` (`0x142674980`), in its step
    /// order:
    ///
    /// 1. SRV retire walk (`0x1426749be..0x1426751fe`): for every RTV
    ///    descriptor below `[sc+0x74]`, then for the DSV when its view is
    ///    non-null and its range word is negative as a signed dword
    ///    (`0x142674df2..0x142674e02`), each of the five SRV banks moves its
    ///    queued rows aliasing the target to the spare.
    /// 2. `FUN_142679440(sc+0xd1c8, ctx, ~[sc+0xf240])`: every live OM UAV
    ///    slot outside the keep mask is unbound.
    /// 3. OM-UAV queue prune (`0x142675217..0x1426752d7`): queued rows
    ///    outside the keep mask move to the spare; the remaining rows with a
    ///    non-null view, and every live shadow slot not covered by them, go
    ///    through the retire master `FUN_142662aa0` (`0x14267530e`,
    ///    `0x142675398`), which unbinds and retires every graphics SRV
    ///    aliasing them.
    /// 4. `FUN_14265fc90` for VS (`[sc+0xf230]`), PS (`+0xf248`), HS
    ///    (`+0xf258`), DS (`+0xf268`), GS (`+0xf278`)
    ///    (`0x1426753c0..0x14267541c`).
    /// 5. `FUN_142672970(sc+0xd1c8, ctx)` (`0x14267542b`).
    /// 6. `FUN_1426723c0` (VS), `FUN_1426721e0` (PS), `FUN_142671c40` (HS),
    ///    `FUN_142671e20` (DS), `FUN_1426725a0` (GS)
    ///    (`0x14267543a..0x142675476`).
    ///
    /// Step 7, the optional "RW hazard detection" trace walk
    /// (`0x14267547a..`), is a log path and is not modelled.
    pub fn flush_before_draw<S: CacheSink>(&mut self, table: &dyn ViewTable, sink: &mut S) {
        let live = self.rtv_count.min(RTV_SLOTS as u32) as usize;
        let mut targets: Vec<ViewDesc> = self.rtvs[..live].to_vec();
        if self.dsv.view != 0 && (self.dsv.range as i32) < 0 {
            targets.push(self.dsv);
        }
        for target in &targets {
            for stage in GRAPHICS_ORDER {
                self.srv_mut(stage).retire_queued(target, table);
            }
        }

        let keep = self.om_uav_keep_mask();
        self.om_uav.unbind_outside_keep(keep, sink);

        self.om_uav.prune_outside_keep(keep);
        let queued: Vec<QueueEntry> = self
            .om_uav
            .queue
            .iter()
            .copied()
            .filter(|entry| entry.desc.view != 0)
            .collect();
        let mut covered = 0u64;
        for entry in &queued {
            self.retire_aliases(&entry.desc, table, sink);
            covered |= 1u64 << (entry.slot & 63);
        }
        let live: Vec<ViewDesc> = (0..self.om_uav.count)
            .filter_map(|offset| {
                let slot = self.om_uav.start + offset;
                let desc = *self.om_uav.slots.get(slot as usize)?;
                let uncovered = (covered >> (slot & 63)) & 1 == 0;
                (desc.view != 0 && uncovered).then_some(desc)
            })
            .collect();
        for desc in &live {
            self.retire_aliases(desc, table, sink);
        }

        for stage in GRAPHICS_ORDER {
            let mask = self.cb_apply_mask(stage);
            self.cb_mut(stage).bind(mask, sink);
        }
        self.om_uav.commit(sink);
        for stage in GRAPHICS_ORDER {
            self.srv_mut(stage).commit(sink, stage);
        }
    }

    /// The retire master `FUN_142662aa0` (`0x142662aa0`) over the five
    /// graphics banks: the alias walk of every live shadow slot (the
    /// `0x0c` walk with the stage's re-queue mask), then the queued rows
    /// aliasing `target` move to the spare.
    fn retire_aliases<S: CacheSink>(
        &mut self,
        target: &ViewDesc,
        table: &dyn ViewTable,
        sink: &mut S,
    ) {
        for stage in GRAPHICS_ORDER {
            let mask = self.requeue_mask(stage);
            self.srv_mut(stage)
                .unbind_alias(target, mask, table, sink, stage);
        }
        for stage in GRAPHICS_ORDER {
            self.srv_mut(stage).retire_queued(target, table);
        }
    }

    /// The end record `0x00` (`0x14267102d`): the 14-helper unbind pass in
    /// the client's order — `FUN_142660620` for CS, VS, PS, HS, DS, GS
    /// (`0x14267103c..0x1426710a7`), `FUN_142678f30` (CS UAV,
    /// `0x14267104c`), `FUN_1426788b0` (CS SRV, `0x14267105c`),
    /// `FUN_1426790e0` (OM UAV, `0x1426710b7`), `FUN_142678bf0` (VS),
    /// `FUN_142678a50` (PS), `FUN_142678570` (HS), `FUN_142678710` (DS),
    /// `FUN_142678d90` (GS) (`0x1426710c7..0x142671107`).
    pub fn end_record<S: CacheSink>(&mut self, sink: &mut S) {
        for stage in [
            Stage::Cs,
            Stage::Vs,
            Stage::Ps,
            Stage::Hs,
            Stage::Ds,
            Stage::Gs,
        ] {
            self.cb_mut(stage).unbind(sink);
        }
        self.cs_uav.flush(sink, UavKind::Cs);
        self.srv_mut(Stage::Cs).flush(sink, Stage::Cs);
        self.om_uav.flush(sink, UavKind::Om);
        for stage in GRAPHICS_ORDER {
            self.srv_mut(stage).flush(sink, stage);
        }
    }
}

/// The complete `0x0c` operation on resolved descriptors: the RTV/DSV
/// shadows, per-RTV clear or release, the DSV release (both actions `0`,
/// `0x14266d481..0x14266d4a3`) and clear, the alias-unbind
/// ([`op_0c_alias_unbind`]), then the final `OMSetRenderTargets`.
#[allow(clippy::too_many_arguments)]
pub fn apply_render_targets<S: TargetSink>(
    state: &mut ReplayState,
    targets: &[RenderTargetEntry],
    depth: Option<DepthStencilEntry>,
    table: &dyn ViewTable,
    sink: &mut S,
) {
    state.set_target_shadows(targets, depth);

    for target in targets {
        match target.action {
            0 => sink.release_render_target_view(target.desc.view),
            2 => sink.clear_render_target_view(target.desc.view, target.colour),
            _ => {}
        }
    }
    if let Some(depth) = depth {
        if depth.depth_action == 0 && depth.stencil_action == 0 {
            sink.release_render_target_view(depth.desc.view);
        }
        let flags = depth.flags();
        if flags != 0 {
            sink.clear_depth_stencil_view(depth.desc.view, flags, depth.depth, depth.stencil);
        }
    }

    op_0c_alias_unbind(state, table, sink);

    let views: Vec<Handle> = targets.iter().map(|target| target.desc.view).collect();
    sink.set_render_targets(&views, depth.map(|depth| depth.desc.view));
}

/// The `0x0d` pending-target resolve, release and final unbind.
///
/// The client loops the saved RTV entries and then the saved DSV. The resolve
/// action at `+0x11` drives the work: `0` releases only, `1` does nothing,
/// `2` resolves and releases, `3` resolves only. The final
/// `OMSetRenderTargets(0, NULL, NULL)` is unconditional.
pub fn resolve_pending_targets<S: TargetSink>(
    targets: &[RenderTargetEntry],
    depth: Option<DepthStencilEntry>,
    sink: &mut S,
) {
    for target in targets {
        if let Some(resolve) = target.resolve {
            if resolve.action == 2 || resolve.action == 3 {
                sink.resolve_subresource(
                    resolve.destination,
                    target.desc.view,
                    resolve.source_subresource,
                );
            }
            if resolve.action == 0 || resolve.action == 2 {
                sink.release_render_target_view(target.desc.view);
            }
        }
    }
    if let Some(depth) = depth {
        if let Some(resolve) = depth.resolve {
            if resolve.action == 2 || resolve.action == 3 {
                sink.resolve_subresource(
                    resolve.destination,
                    depth.desc.view,
                    resolve.source_subresource,
                );
            }
            if (resolve.action == 0 || resolve.action == 2)
                && (depth.release_action == 0 || depth.release_action == 2)
            {
                sink.release_render_target_view(depth.desc.view);
            }
        }
    }
    sink.set_render_targets(&[], None);
}

/// The `0x0c` alias-unbind: the CS UAV and CS SRV live ranges are flushed
/// unconditionally (`0x14266d524..0x14266d795`), then every RTV descriptor
/// below `[sc+0x74]` and the DSV descriptor are run through the five
/// graphics banks ([`GRAPHICS_ORDER`]) with each stage's re-queue mask from
/// the `0x0e` block (`sc+0xf298`: VS, `+0xf2a8`: PS, `+0xf2c0`: HS,
/// `+0xf2d0`: DS, `+0xf2e0`: GS).
pub fn op_0c_alias_unbind<S: CacheSink>(
    state: &mut ReplayState,
    table: &dyn ViewTable,
    sink: &mut S,
) {
    state.cs_uav.flush(sink, UavKind::Cs);
    state.srv_mut(Stage::Cs).flush(sink, Stage::Cs);

    let live = state.rtv_count.min(RTV_SLOTS as u32) as usize;
    let mut targets: Vec<ViewDesc> = state.rtvs[..live].to_vec();
    targets.push(state.dsv);
    for target in &targets {
        for stage in GRAPHICS_ORDER {
            let mask = state.requeue_mask(stage);
            state
                .srv_mut(stage)
                .unbind_alias(target, mask, table, sink, stage);
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    /// The `ViewTable` of the tests: view handle → resource handle.
    struct TestViews(std::collections::HashMap<Handle, Handle>);

    impl TestViews {
        fn new(entries: &[(Handle, Handle)]) -> Self {
            Self(entries.iter().copied().collect())
        }
    }

    impl ViewTable for TestViews {
        fn get_resource(&self, view: Handle) -> Handle {
            self.0.get(&view).copied().unwrap_or(0)
        }
    }

    /// One recorded sink call.
    #[derive(Debug, PartialEq)]
    enum Call {
        RenderTargets {
            views: Vec<Handle>,
            depth: Option<Handle>,
        },
        OmUavs {
            first: u32,
            views: Vec<Handle>,
        },
        OmDss {
            state: Handle,
            stencil_ref: u32,
        },
        OmBlend {
            state: Handle,
            factor: [f32; 4],
            sample_mask: u32,
        },
        RsState(Handle),
        IaInputLayout(Handle),
        IaTopology(u32),
        Shader(Stage, Handle),
        SetCb {
            stage: Stage,
            start: u32,
            buffers: Vec<Handle>,
        },
        SetCb1 {
            stage: Stage,
            start: u32,
            buffers: Vec<Handle>,
            firsts: Vec<u32>,
            nums: Vec<u32>,
        },
        SetSrv {
            stage: Stage,
            start: u32,
            views: Vec<Handle>,
        },
        CsUav {
            start: u32,
            views: Vec<Handle>,
        },
        Samplers {
            stage: Stage,
            start: u32,
            samplers: Vec<Handle>,
        },
        Sync {
            resource: Handle,
            usage: u32,
            write: bool,
        },
        Upload {
            buffer: Handle,
            key: u32,
            offset: u32,
            size: u32,
        },
        PmBlend {
            kind: u8,
            arg_68: f32,
            arg_6c: f32,
        },
        ClearRtv {
            view: Handle,
            colour: [f32; 4],
        },
        ReleaseRtv(Handle),
        ClearDsv {
            view: Handle,
            flags: u32,
            depth: f32,
            stencil: u8,
        },
        Resolve {
            destination: Handle,
            source_view: Handle,
            source_subresource: u32,
        },
    }

    /// The recording sink: the oracle. A sync of `r` yields `r | SYNC`,
    /// an upload of `b` yields `b | UPLOAD`, so the sequences tell the
    /// two pm calls apart.
    #[derive(Default)]
    struct RecordingSink {
        calls: Vec<Call>,
    }

    const SYNC: Handle = 0x1_0000_0000;
    const UPLOAD: Handle = 0x2_0000_0000;

    // TV1 handles.
    const H0: Handle = 0x1000;
    const H1: Handle = 0x1001;
    const F0: u32 = 0x20;
    const F1: u32 = 0x21;
    const N0: u32 = 0x40;
    const N1: u32 = 0x41;
    const R0: Handle = 0x2000;
    const R1: Handle = 0x2001;
    // TV2 handles.
    const V: Handle = 0x5000;
    const K: u32 = 7;
    const R: u32 = 3;
    const RES: Handle = 0x6000;
    const U: u32 = 9;
    const U0: Handle = 0x7000;
    const U1: Handle = 0x7001;

    impl RecordingSink {
        fn take(&mut self) -> Vec<Call> {
            std::mem::take(&mut self.calls)
        }
    }

    impl CacheSink for RecordingSink {
        fn set_render_targets(&mut self, views: &[Handle], depth: Option<Handle>) {
            self.calls.push(Call::RenderTargets {
                views: views.to_vec(),
                depth,
            });
        }

        fn om_set_render_targets_and_uavs(&mut self, first: u32, views: &[Handle]) {
            self.calls.push(Call::OmUavs {
                first,
                views: views.to_vec(),
            });
        }

        fn om_set_depth_stencil_state(&mut self, state: Handle, stencil_ref: u32) {
            self.calls.push(Call::OmDss { state, stencil_ref });
        }

        fn om_set_blend_state(&mut self, state: Handle, factor: [f32; 4], sample_mask: u32) {
            self.calls.push(Call::OmBlend {
                state,
                factor,
                sample_mask,
            });
        }

        fn rs_set_state(&mut self, state: Handle) {
            self.calls.push(Call::RsState(state));
        }

        fn ia_set_input_layout(&mut self, layout: Handle) {
            self.calls.push(Call::IaInputLayout(layout));
        }

        fn ia_set_primitive_topology(&mut self, topology: u32) {
            self.calls.push(Call::IaTopology(topology));
        }

        fn vs_set_shader(&mut self, shader: Handle) {
            self.calls.push(Call::Shader(Stage::Vs, shader));
        }

        fn hs_set_shader(&mut self, shader: Handle) {
            self.calls.push(Call::Shader(Stage::Hs, shader));
        }

        fn ds_set_shader(&mut self, shader: Handle) {
            self.calls.push(Call::Shader(Stage::Ds, shader));
        }

        fn gs_set_shader(&mut self, shader: Handle) {
            self.calls.push(Call::Shader(Stage::Gs, shader));
        }

        fn ps_set_shader(&mut self, shader: Handle) {
            self.calls.push(Call::Shader(Stage::Ps, shader));
        }

        fn cs_set_shader(&mut self, shader: Handle) {
            self.calls.push(Call::Shader(Stage::Cs, shader));
        }

        fn set_constant_buffers(&mut self, stage: Stage, start: u32, buffers: &[Handle]) {
            self.calls.push(Call::SetCb {
                stage,
                start,
                buffers: buffers.to_vec(),
            });
        }

        fn set_constant_buffers1(
            &mut self,
            stage: Stage,
            start: u32,
            buffers: &[Handle],
            firsts: &[u32],
            nums: &[u32],
        ) {
            self.calls.push(Call::SetCb1 {
                stage,
                start,
                buffers: buffers.to_vec(),
                firsts: firsts.to_vec(),
                nums: nums.to_vec(),
            });
        }

        fn set_shader_resources(&mut self, stage: Stage, start: u32, views: &[Handle]) {
            self.calls.push(Call::SetSrv {
                stage,
                start,
                views: views.to_vec(),
            });
        }

        fn cs_set_unordered_access_views(&mut self, start: u32, views: &[Handle]) {
            self.calls.push(Call::CsUav {
                start,
                views: views.to_vec(),
            });
        }

        fn set_samplers(&mut self, stage: Stage, start: u32, samplers: &[Handle]) {
            self.calls.push(Call::Samplers {
                stage,
                start,
                samplers: samplers.to_vec(),
            });
        }

        fn sync_buffer_for_usage(&mut self, resource: Handle, usage: u32, write: bool) -> Handle {
            self.calls.push(Call::Sync {
                resource,
                usage,
                write,
            });
            if resource == 0 {
                0
            } else {
                resource | SYNC
            }
        }

        fn upload_constants(&mut self, buffer: Handle, key: u32, offset: u32, size: u32) -> Handle {
            self.calls.push(Call::Upload {
                buffer,
                key,
                offset,
                size,
            });
            buffer | UPLOAD
        }

        fn open_pm_blend(&mut self, kind: u8, arg_68: f32, arg_6c: f32) {
            self.calls.push(Call::PmBlend {
                kind,
                arg_68,
                arg_6c,
            });
        }
    }

    impl TargetSink for RecordingSink {
        fn clear_render_target_view(&mut self, view: Handle, colour: [f32; 4]) {
            self.calls.push(Call::ClearRtv { view, colour });
        }

        fn release_render_target_view(&mut self, view: Handle) {
            self.calls.push(Call::ReleaseRtv(view));
        }

        fn clear_depth_stencil_view(&mut self, view: Handle, flags: u32, depth: f32, stencil: u8) {
            self.calls.push(Call::ClearDsv {
                view,
                flags,
                depth,
                stencil,
            });
        }

        fn resolve_subresource(
            &mut self,
            destination: Handle,
            source_view: Handle,
            source_subresource: u32,
        ) {
            self.calls.push(Call::Resolve {
                destination,
                source_view,
                source_subresource,
            });
        }
    }

    fn view(view: Handle, key: u32) -> ViewDesc {
        ViewDesc {
            view,
            key,
            range: ViewDesc::from_ranges(0, 0, 0, 0).range,
        }
    }

    fn bind(view: Handle, first: u32, num: u32, resource: Handle, usage: u32) -> BindDescriptor {
        BindDescriptor {
            view,
            first,
            num,
            resource,
            usage,
        }
    }

    fn sync(resource: Handle, usage: u32, write: bool) -> Call {
        Call::Sync {
            resource,
            usage,
            write,
        }
    }

    fn set_srv(stage: Stage, start: u32, views: &[Handle]) -> Call {
        Call::SetSrv {
            stage,
            start,
            views: views.to_vec(),
        }
    }

    fn set_cb(stage: Stage, start: u32, buffers: &[Handle]) -> Call {
        Call::SetCb {
            stage,
            start,
            buffers: buffers.to_vec(),
        }
    }

    fn set_om_uavs(first: u32, views: &[Handle]) -> Call {
        Call::OmUavs {
            first,
            views: views.to_vec(),
        }
    }

    /// A render state with every handle distinct and non-zero.
    fn render_state(masks: [u64; 11]) -> RenderState {
        RenderState {
            input_layout: 0x100,
            vertex_shader: 0x101,
            pixel_shader: 0x102,
            domain_shader: 0x103,
            hull_shader: 0x104,
            geometry_shader: 0x105,
            depth_stencil_state: 0x106,
            blend_kind: 1,
            blend_state: 0x107,
            rasterizer_state: 0x108,
            topology: 4,
            masks,
        }
    }

    fn pipeline(requeue: [u64; 11], compute: [u64; 3]) -> PipelineState {
        PipelineState {
            table_index: 0,
            bind_rows: Vec::new(),
            samplers: Vec::new(),
            requeue_masks: requeue,
            compute_masks: compute,
        }
    }

    #[test]
    fn alias_truth_table_matches_the_client() {
        let table = TestViews::new(&[(0x11, 0x900), (0x22, 0x900), (0x33, 0x901), (0x44, 0x902)]);

        let a = view(0x11, 7);
        assert!(test_view_alias(&a, &view(0x22, 7), &table));
        assert!(!test_view_alias(&a, &view(0x22, 8), &table));
        assert!(!test_view_alias(&a, &view(0x33, 7), &table));

        let mip0 = ViewDesc {
            view: 0x11,
            key: 7,
            range: ViewDesc::from_ranges(0, 0, 0, 0).range,
        };
        let mip1 = ViewDesc {
            view: 0x11,
            key: 7,
            range: ViewDesc::from_ranges(1, 1, 0, 0).range,
        };
        assert!(!test_view_alias(&mip0, &mip1, &table));

        let array01 = ViewDesc {
            view: 0x11,
            key: 7,
            range: ViewDesc::from_ranges(0, 0, 0, 1).range,
        };
        let array23 = ViewDesc {
            view: 0x11,
            key: 7,
            range: ViewDesc::from_ranges(0, 0, 2, 3).range,
        };
        let array03 = ViewDesc {
            view: 0x11,
            key: 7,
            range: ViewDesc::from_ranges(0, 0, 0, 3).range,
        };
        let array27 = ViewDesc {
            view: 0x11,
            key: 7,
            range: ViewDesc::from_ranges(0, 0, 2, 7).range,
        };
        assert!(!test_view_alias(&array01, &array23, &table));
        assert!(test_view_alias(&array03, &array27, &table));
        assert!(!test_view_alias(&ViewDesc::default(), &a, &table));
        assert!(!test_view_alias(&view(0x11, 7), &view(0x44, 7), &table));
    }

    #[test]
    fn range_bitfield_round_trips_at_the_boundaries() {
        let zero = ViewDesc::from_ranges(0, 0, 0, 0);
        assert_eq!(
            (
                zero.mip_first(),
                zero.mip_last(),
                zero.array_first(),
                zero.array_last()
            ),
            (0, 0, 0, 0)
        );

        let max = ViewDesc::from_ranges(0xf, 0xf, 0x7ff, 0x7ff);
        assert_eq!(max.range, 0x3fff_ffff);
        assert_eq!(
            (
                max.mip_first(),
                max.mip_last(),
                max.array_first(),
                max.array_last()
            ),
            (0xf, 0xf, 0x7ff, 0x7ff)
        );
    }

    #[test]
    fn stage_orders_match_the_client_layout() {
        for (index, stage) in MEMORY_ORDER.iter().enumerate() {
            assert_eq!(stage.memory_index(), index);
        }
        for (index, stage) in GRAPHICS_ORDER.iter().enumerate() {
            assert_eq!(stage.graphics_index(), Some(index));
        }
        assert_eq!(Stage::Cs.graphics_index(), None);
        assert_eq!(Stage::from_id(4), None);
        assert_eq!(Stage::from_id(5), None);
        assert_eq!(Stage::from_id(6), Some(Stage::Ps));
        for stage in Stage::ALL {
            assert_eq!(Stage::from_id(stage.id()), Some(stage));
        }
    }

    #[test]
    fn srv_flush_is_idempotent_and_preserves_the_queue() {
        let mut cache = SrvCache::new(0x100);
        cache.start = 3;
        cache.count = 2;
        cache.slots[3] = view(0x11, 1);
        cache.slots[4] = view(0x22, 2);
        cache.live = (1 << 3) | (1 << 4);
        cache.queue.push(QueueEntry {
            desc: view(0x11, 1),
            slot: 3,
        });

        let mut sink = RecordingSink::default();
        cache.flush(&mut sink, Stage::Vs);
        assert_eq!(sink.calls, vec![set_srv(Stage::Vs, 3, &[0, 0])]);
        assert_eq!(cache.start, 0);
        assert_eq!(cache.count, 0);
        assert_eq!(cache.live, 0);
        // Only the view pointer is zeroed (`0x142678d06`); key and range stay.
        assert_eq!(cache.slots[3].view, 0);
        assert_eq!(cache.slots[3].key, 1);
        assert_eq!(cache.slots[4].view, 0);
        assert_eq!(cache.queue.len(), 2);
        assert_eq!(cache.queue[0].slot, 3);
        assert_eq!(cache.queue[1].slot, 4);

        cache.flush(&mut sink, Stage::Vs);
        assert_eq!(sink.calls.len(), 1);
    }

    #[test]
    fn uav_flush_uses_the_om_idiom_and_the_cs_setter() {
        let mut cache = UavCache::new(0x100);
        cache.start = 2;
        cache.count = 2;
        cache.slots[3] = view(0x11, 1);
        cache.live = 1 << 3;

        let mut sink = RecordingSink::default();
        cache.flush(&mut sink, UavKind::Cs);
        assert_eq!(
            sink.take(),
            vec![Call::CsUav {
                start: 2,
                views: vec![0, 0]
            }]
        );
        assert_eq!(cache.start, 0);
        assert_eq!(cache.count, 0);
        assert_eq!(cache.live, 0);
        assert_eq!(cache.queue.len(), 1);
        assert_eq!(cache.queue[0].slot, 3);

        cache.start = 1;
        cache.count = 1;
        cache.slots[1] = view(0x22, 2);
        cache.live = 1 << 1;
        cache.flush(&mut sink, UavKind::Om);
        assert_eq!(sink.take(), vec![set_om_uavs(1, &[0])]);
        assert_eq!(cache.queue.len(), 2);
    }

    /// TV1 (`R3` "Test vectors"): a synthetic `0x10` (VS CB, start 2,
    /// count 2), the following draw and the end record.
    #[test]
    fn tv1_constant_buffer_record_draw_and_end() {
        let descriptors = [bind(H0, F0, N0, R0, 0), bind(H1, F1, N1, R1, 0)];
        for tracked in [false, true] {
            let mut state = ReplayState::new(tracked);
            let mut sink = RecordingSink::default();

            // The record (`0x142676130`): two syncs, two pending rows, no
            // D3D11 call.
            state.op_10_constant_buffers(Stage::Vs, 2, &descriptors, &mut sink);
            assert_eq!(
                sink.take(),
                vec![
                    sync(H0, CB_SYNC_USAGE, false),
                    sync(H1, CB_SYNC_USAGE, false),
                ]
            );
            let cache = state.cb(Stage::Vs);
            assert_eq!(cache.pending.len(), 2);
            assert_eq!(cache.pending[0].slot, 2);
            assert_eq!(cache.pending[1].slot, 3);
            assert_eq!(cache.dirty, 0);

            // The draw with `[sc+0xf230] = 0b1100`.
            state.pipeline_masks[1] = 0b1100;
            state.flush_before_draw(&TestViews::new(&[]), &mut sink);
            let key = |slot: u32, num: u32| (slot << 16) | (num & 0xfffffff);
            let expected = if tracked {
                vec![
                    sync(H0, CB_SYNC_USAGE, false),
                    sync(H1, CB_SYNC_USAGE, false),
                    Call::SetCb1 {
                        stage: Stage::Vs,
                        start: 2,
                        buffers: vec![H0 | SYNC, H1 | SYNC],
                        firsts: vec![F0, F1],
                        nums: vec![N0, N1],
                    },
                ]
            } else {
                vec![
                    Call::Upload {
                        buffer: H0,
                        key: key(2, N0),
                        offset: F0 << 4,
                        size: N0 << 4,
                    },
                    Call::Upload {
                        buffer: H1,
                        key: key(3, N1),
                        offset: F1 << 4,
                        size: N1 << 4,
                    },
                    set_cb(Stage::Vs, 2, &[H0 | UPLOAD, H1 | UPLOAD]),
                ]
            };
            assert_eq!(sink.take(), expected);
            let cache = state.cb(Stage::Vs);
            assert_eq!(cache.shadow[2], CbDesc::from_bind(descriptors[0]));
            assert_eq!(cache.shadow[3], CbDesc::from_bind(descriptors[1]));
            assert_eq!(cache.dirty, 0xc);
            assert!(cache.pending.is_empty());

            // The end record (`FUN_142660620`, mask 0xc).
            state.end_record(&mut sink);
            let expected = if tracked {
                vec![
                    sync(0, CB_SYNC_USAGE, false),
                    sync(0, CB_SYNC_USAGE, false),
                    Call::SetCb1 {
                        stage: Stage::Vs,
                        start: 2,
                        buffers: vec![0, 0],
                        firsts: vec![0, 0],
                        nums: vec![0, 0],
                    },
                ]
            } else {
                vec![set_cb(Stage::Vs, 2, &[0, 0])]
            };
            assert_eq!(sink.take(), expected);
            let cache = state.cb(Stage::Vs);
            assert_eq!(cache.shadow[2], CbDesc::default());
            assert_eq!(cache.shadow[3], CbDesc::default());
            assert_eq!(cache.dirty, 0);
            // A second end record issues nothing.
            state.end_record(&mut sink);
            assert!(sink.calls.is_empty());
        }
    }

    /// TV1: with bit 2 of the apply mask clear the row for slot 2 is skipped
    /// and the run is `[3, 4)` only.
    #[test]
    fn tv1_mask_bit_clear_skips_the_row() {
        let descriptors = [bind(H0, F0, N0, R0, 0), bind(H1, F1, N1, R1, 0)];
        let mut state = ReplayState::new(false);
        let mut sink = RecordingSink::default();
        state.op_10_constant_buffers(Stage::Vs, 2, &descriptors, &mut sink);
        sink.take();

        state.pipeline_masks[1] = 0b1000;
        state.flush_before_draw(&TestViews::new(&[]), &mut sink);
        assert_eq!(
            sink.take(),
            vec![
                Call::Upload {
                    buffer: H1,
                    key: (3 << 16) | (N1 & 0xfffffff),
                    offset: F1 << 4,
                    size: N1 << 4,
                },
                set_cb(Stage::Vs, 3, &[H1 | UPLOAD]),
            ]
        );
        let cache = state.cb(Stage::Vs);
        assert_eq!(cache.dirty, 0b1000);
        assert_eq!(cache.shadow[2], CbDesc::default());
        assert!(cache.pending.is_empty());
    }

    /// TV1: the end record with dirty mask `0x5` issues two null setters.
    #[test]
    fn tv1_end_record_with_two_runs() {
        for tracked in [false, true] {
            let mut state = ReplayState::new(tracked);
            state.cb_mut(Stage::Vs).dirty = 0x5;
            let mut sink = RecordingSink::default();
            state.end_record(&mut sink);
            let expected = if tracked {
                vec![
                    sync(0, CB_SYNC_USAGE, false),
                    Call::SetCb1 {
                        stage: Stage::Vs,
                        start: 0,
                        buffers: vec![0],
                        firsts: vec![0],
                        nums: vec![0],
                    },
                    sync(0, CB_SYNC_USAGE, false),
                    Call::SetCb1 {
                        stage: Stage::Vs,
                        start: 2,
                        buffers: vec![0],
                        firsts: vec![0],
                        nums: vec![0],
                    },
                ]
            } else {
                vec![set_cb(Stage::Vs, 0, &[0]), set_cb(Stage::Vs, 2, &[0])]
            };
            assert_eq!(sink.take(), expected);
            assert_eq!(state.cb(Stage::Vs).dirty, 0);
        }
    }

    /// TV2: a synthetic `0x16` (VS SRV, start 5, count 1), the following
    /// draw and the end record.
    #[test]
    fn tv2_shader_resource_record_draw_and_end() {
        let descriptor = bind(V, K, R, RES, U);
        let mut state = ReplayState::new(false);
        let mut sink = RecordingSink::default();

        // The record (`0x14266eb30`).
        state.op_16_shader_resources(Stage::Vs, 5, &[descriptor], &mut sink);
        assert_eq!(sink.take(), vec![sync(RES, U, false)]);
        let cache = state.srv(Stage::Vs);
        assert_eq!(cache.queue.len(), 1);
        assert_eq!(cache.queue[0].desc, ViewDesc::from_bind(descriptor));
        assert_eq!(cache.queue[0].slot, 5);
        assert_eq!(cache.slots[5], ViewDesc::default());

        // The draw: the VS bank commit (`FUN_1426723c0`).
        state.flush_before_draw(&TestViews::new(&[]), &mut sink);
        assert_eq!(sink.take(), vec![set_srv(Stage::Vs, 5, &[V])]);
        let cache = state.srv(Stage::Vs);
        assert_eq!(cache.slots[5], ViewDesc::from_bind(descriptor));
        assert_eq!(cache.live, 1 << 5);
        assert_eq!((cache.start, cache.count), (5, 1));
        assert!(cache.queue.is_empty());

        // The end record: the row is re-queued, the slot zeroed and cleared.
        state.end_record(&mut sink);
        assert_eq!(sink.take(), vec![set_srv(Stage::Vs, 5, &[0])]);
        let cache = state.srv(Stage::Vs);
        assert_eq!(cache.queue.len(), 1);
        assert_eq!(cache.queue[0].slot, 5);
        assert_eq!(cache.slots[5].view, 0);
        assert_eq!(cache.live, 0);
        assert_eq!((cache.start, cache.count), (0, 0));
    }

    /// TV2: with `v == 0` the live bit is cleared, not set, and the setter
    /// still receives `[NULL]` at the draw.
    #[test]
    fn tv2_null_view_clears_the_live_bit() {
        let mut state = ReplayState::new(false);
        let mut sink = RecordingSink::default();
        // Slot 5 is live with a non-null view first, so a null descriptor
        // differs from the shadow and is queued.
        state.op_16_shader_resources(Stage::Vs, 5, &[bind(V, K, R, RES, U)], &mut sink);
        state.flush_before_draw(&TestViews::new(&[]), &mut sink);
        sink.take();
        assert_eq!(state.srv(Stage::Vs).live, 1 << 5);

        state.op_16_shader_resources(Stage::Vs, 5, &[bind(0, K, R, RES, U)], &mut sink);
        assert_eq!(sink.take(), vec![sync(RES, U, false)]);
        assert_eq!(state.srv(Stage::Vs).queue.len(), 1);

        state.flush_before_draw(&TestViews::new(&[]), &mut sink);
        assert_eq!(sink.take(), vec![set_srv(Stage::Vs, 5, &[0])]);
        let cache = state.srv(Stage::Vs);
        assert_eq!(cache.live, 0);
        assert_eq!((cache.start, cache.count), (0, 0));
        assert_eq!(cache.slots[5].view, 0);

        // The end record has nothing live to unbind.
        state.end_record(&mut sink);
        assert!(sink.calls.is_empty());
    }

    /// TV3: a synthetic `0x0f` on a fresh cache, then the same `S` again.
    #[test]
    fn tv3_render_state_apply_and_replay() {
        let masks = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11];
        let state_object = render_state(masks);
        let mut state = ReplayState::new(false);
        state.last.stencil_ref = 7;
        let mut sink = RecordingSink::default();

        state.op_0f_apply_state(&state_object, &mut sink);
        assert_eq!(
            sink.take(),
            vec![
                Call::IaInputLayout(0x100),
                Call::IaTopology(4),
                Call::Shader(Stage::Vs, 0x101),
                Call::Shader(Stage::Ps, 0x102),
                Call::Shader(Stage::Ds, 0x103),
                Call::Shader(Stage::Hs, 0x104),
                Call::Shader(Stage::Gs, 0x105),
                Call::OmDss {
                    state: 0x106,
                    stencil_ref: 7,
                },
                Call::PmBlend {
                    kind: 1,
                    arg_68: 0.0,
                    arg_6c: 0.0,
                },
                Call::OmBlend {
                    state: 0x107,
                    factor: [0.0; 4],
                    sample_mask: 0xffff_ffff,
                },
                Call::RsState(0x108),
            ]
        );
        assert_eq!(state.pipeline_masks, masks);
        assert_eq!(state.last.input_layout, 0x100);
        assert_eq!(state.last.blend_kind, 1);

        // Replaying the same `S` issues nothing and only re-copies `M`.
        state.pipeline_masks = [0; 11];
        state.op_0f_apply_state(&state_object, &mut sink);
        assert!(sink.calls.is_empty());
        assert_eq!(state.pipeline_masks, masks);
    }

    /// TV3: a changed field re-issues only its own setter, in the shadow's
    /// order, and the pm blend call carries `sc+0x68`/`sc+0x6c` as floats.
    #[test]
    fn tv3_partial_reapply_issues_only_the_changed_setters() {
        let mut state_object = render_state([0; 11]);
        let mut state = ReplayState::new(false);
        let mut sink = RecordingSink::default();
        state.op_0f_apply_state(&state_object, &mut sink);
        sink.take();

        state.last.blend_arg_68 = (0.5f32).to_bits();
        state.last.blend_arg_6c = (1.5f32).to_bits();
        state_object.blend_state = 0x207;
        state_object.blend_kind = 2;
        state_object.topology = 5;
        state.op_0f_apply_state(&state_object, &mut sink);
        assert_eq!(
            sink.take(),
            vec![
                Call::IaTopology(5),
                Call::PmBlend {
                    kind: 2,
                    arg_68: 0.5,
                    arg_6c: 1.5,
                },
                Call::OmBlend {
                    state: 0x207,
                    factor: [0.0; 4],
                    sample_mask: 0xffff_ffff,
                },
            ]
        );
    }

    /// The cached OM binds `0x2b`/`0x2c`.
    #[test]
    fn op_2b_and_op_2c_rebind_the_cached_om_state() {
        let mut state = ReplayState::new(false);
        let mut sink = RecordingSink::default();
        state.last.depth_stencil_state = 0x106;
        state.last.blend_state = 0x107;

        state.op_2b_set_stencil_ref(9, &mut sink);
        state.op_2c_set_blend_factor([0.25, 0.5, 0.75, 1.0], &mut sink);
        assert_eq!(
            sink.take(),
            vec![
                Call::OmDss {
                    state: 0x106,
                    stencil_ref: 9,
                },
                Call::OmBlend {
                    state: 0x107,
                    factor: [0.25, 0.5, 0.75, 1.0],
                    sample_mask: 0xffff_ffff,
                },
            ]
        );
        assert_eq!(state.last.stencil_ref, 9);
        assert_eq!(state.last.blend_factor, [0.25, 0.5, 0.75, 1.0]);

        // A later 0x0f DSS change uses the updated stencil reference.
        let mut state_object = render_state([0; 11]);
        state_object.depth_stencil_state = 0x306;
        state.op_0f_apply_state(&state_object, &mut sink);
        assert!(sink.calls.contains(&Call::OmDss {
            state: 0x306,
            stencil_ref: 9,
        }));
    }

    /// `0x1c` maps the table index to the stage; the null rows 4/5 issue
    /// nothing.
    #[test]
    fn op_1c_sampler_table() {
        let mut state = ReplayState::new(false);
        let mut sink = RecordingSink::default();
        state.op_1c_samplers(0, 3, &[0x50], &mut sink);
        state.op_1c_samplers(1, 0, &[0x51, 0x52], &mut sink);
        state.op_1c_samplers(2, 1, &[0x53], &mut sink);
        state.op_1c_samplers(3, 2, &[0x54], &mut sink);
        state.op_1c_samplers(6, 0, &[0x55], &mut sink);
        state.op_1c_samplers(7, 4, &[0x56], &mut sink);
        state.op_1c_samplers(4, 0, &[0x57], &mut sink);
        state.op_1c_samplers(5, 0, &[0x58], &mut sink);
        assert_eq!(
            sink.take(),
            vec![
                Call::Samplers {
                    stage: Stage::Vs,
                    start: 3,
                    samplers: vec![0x50],
                },
                Call::Samplers {
                    stage: Stage::Hs,
                    start: 0,
                    samplers: vec![0x51, 0x52],
                },
                Call::Samplers {
                    stage: Stage::Ds,
                    start: 1,
                    samplers: vec![0x53],
                },
                Call::Samplers {
                    stage: Stage::Gs,
                    start: 2,
                    samplers: vec![0x54],
                },
                Call::Samplers {
                    stage: Stage::Ps,
                    start: 0,
                    samplers: vec![0x55],
                },
                Call::Samplers {
                    stage: Stage::Cs,
                    start: 4,
                    samplers: vec![0x56],
                },
            ]
        );
    }

    /// `0x2f` sets the compute shader and copies the 0x18 bytes.
    #[test]
    fn op_2f_compute_shader() {
        let mut state = ReplayState::new(false);
        let mut sink = RecordingSink::default();
        let mut copied = [0u8; 0x18];
        copied[3] = 9;
        state.op_2f_compute_shader(
            &ComputeState {
                compute_shader: 0x300,
                copied,
            },
            &mut sink,
        );
        assert_eq!(sink.take(), vec![Call::Shader(Stage::Cs, 0x300)]);
        assert_eq!(state.compute_copied, copied);
    }

    /// `0x0e`: the OM UAV flush runs first, the graphics counters are
    /// cleared, the CS counters are not, the block is copied and the
    /// re-queue mask gates the `0x0c` loop.
    #[test]
    fn op_0e_resets_graphics_counters_and_copies_the_requeue_masks() {
        let mut requeue = [0u64; 11];
        requeue[0] = 1 << 5;
        requeue[6] = 0xff;
        let mut state = ReplayState::new(false);
        let mut sink = RecordingSink::default();

        // A live OM UAV in slot 1 and queued rows everywhere.
        state.om_uav.start = 1;
        state.om_uav.count = 1;
        state.om_uav.slots[1] = view(U1, 1);
        state.om_uav.live = 1 << 1;
        for stage in Stage::ALL {
            state.cb_mut(stage).pending.push(CbRow {
                desc: CbDesc::default(),
                slot: 0,
            });
            state.srv_mut(stage).queue.push(QueueEntry {
                desc: view(1, 1),
                slot: 0,
            });
            state.srv_mut(stage).spare.push(QueueEntry {
                desc: view(2, 2),
                slot: 1,
            });
        }
        state.om_uav.queue.push(QueueEntry {
            desc: view(3, 3),
            slot: 2,
        });
        state.cs_uav.queue.push(QueueEntry {
            desc: view(4, 4),
            slot: 3,
        });

        state.op_0e_graphics_reset(&pipeline(requeue, [7, 8, 9]), &mut sink);
        assert_eq!(sink.take(), vec![set_om_uavs(1, &[0])]);
        for stage in GRAPHICS_ORDER {
            assert!(state.cb(stage).pending.is_empty());
            assert!(state.srv(stage).queue.is_empty());
            assert!(state.srv(stage).spare.is_empty());
        }
        assert!(state.cb(Stage::Cs).pending.len() == 1);
        assert_eq!(state.srv(Stage::Cs).queue.len(), 1);
        assert_eq!(state.srv(Stage::Cs).spare.len(), 1);
        assert!(state.om_uav.queue.is_empty());
        assert_eq!(state.cs_uav.queue.len(), 1);
        assert_eq!(state.requeue_masks, requeue);
        assert_eq!(state.requeue_mask(Stage::Vs), 1 << 5);
        assert_eq!(state.requeue_mask(Stage::Gs), 0xff);
        assert_eq!(state.requeue_mask(Stage::Cs), 0);
        assert_eq!(state.compute_masks, [0; 3]);
    }

    /// `0x2e`: the CS UAV flush, the CS counters, the compute block.
    #[test]
    fn op_2e_resets_compute_counters() {
        let mut state = ReplayState::new(false);
        let mut sink = RecordingSink::default();
        state.cs_uav.start = 0;
        state.cs_uav.count = 1;
        state.cs_uav.slots[0] = view(U0, 1);
        state.cs_uav.live = 1;
        state.cb_mut(Stage::Cs).pending.push(CbRow {
            desc: CbDesc::default(),
            slot: 0,
        });
        state.srv_mut(Stage::Cs).queue.push(QueueEntry {
            desc: view(1, 1),
            slot: 0,
        });
        state.cb_mut(Stage::Vs).pending.push(CbRow {
            desc: CbDesc::default(),
            slot: 0,
        });

        state.op_2e_compute_reset(&pipeline([0; 11], [1, 2, 3]), &mut sink);
        assert_eq!(
            sink.take(),
            vec![Call::CsUav {
                start: 0,
                views: vec![0]
            }]
        );
        assert!(state.cb(Stage::Cs).pending.is_empty());
        assert!(state.srv(Stage::Cs).queue.is_empty());
        assert!(state.cs_uav.queue.is_empty());
        assert_eq!(state.cb(Stage::Vs).pending.len(), 1);
        assert_eq!(state.compute_masks, [1, 2, 3]);
    }

    /// The double-buffer swap after a commit (`FUN_1426723c0` tail): the
    /// queue becomes the old spare, the spare is emptied, and the spared
    /// row is bound by the next commit.
    #[test]
    fn commit_swaps_the_queue_and_the_spare() {
        let mut cache = SrvCache::new(0x100);
        cache.queue = vec![
            QueueEntry {
                desc: view(0xa, 1),
                slot: 5,
            },
            QueueEntry {
                desc: view(0xb, 2),
                slot: 9,
            },
        ];
        cache.spare = vec![QueueEntry {
            desc: view(0xc, 3),
            slot: 3,
        }];
        let mut sink = RecordingSink::default();

        cache.commit(&mut sink, Stage::Vs);
        assert_eq!(
            sink.take(),
            vec![set_srv(Stage::Vs, 5, &[0xa]), set_srv(Stage::Vs, 9, &[0xb])]
        );
        assert_eq!(cache.slots[5], view(0xa, 1));
        assert_eq!(cache.slots[9], view(0xb, 2));
        assert_eq!(cache.live, (1 << 5) | (1 << 9));
        assert_eq!((cache.start, cache.count), (5, 5));
        assert_eq!(
            cache.queue,
            vec![QueueEntry {
                desc: view(0xc, 3),
                slot: 3
            }]
        );
        assert!(cache.spare.is_empty());

        cache.commit(&mut sink, Stage::Vs);
        assert_eq!(sink.take(), vec![set_srv(Stage::Vs, 3, &[0xc])]);
        assert!(cache.queue.is_empty());
        assert!(cache.spare.is_empty());
        assert_eq!(cache.live, (1 << 3) | (1 << 5) | (1 << 9));
        assert_eq!((cache.start, cache.count), (3, 7));

        // Nothing queued: no call, no change.
        cache.commit(&mut sink, Stage::Vs);
        assert!(sink.calls.is_empty());
        assert_eq!((cache.start, cache.count), (3, 7));
    }

    /// Contiguous queued slots form one run; a gap ends it.
    #[test]
    fn commit_groups_contiguous_slots_into_runs() {
        let mut cache = SrvCache::new(0x100);
        cache.queue = vec![
            QueueEntry {
                desc: view(0xa, 1),
                slot: 5,
            },
            QueueEntry {
                desc: view(0xb, 2),
                slot: 6,
            },
            QueueEntry {
                desc: view(0xc, 3),
                slot: 4,
            },
            QueueEntry {
                desc: view(0xd, 4),
                slot: 9,
            },
        ];
        let mut sink = RecordingSink::default();
        cache.commit(&mut sink, Stage::Ps);
        assert_eq!(
            sink.take(),
            vec![
                set_srv(Stage::Ps, 5, &[0xa, 0xb]),
                set_srv(Stage::Ps, 4, &[0xc]),
                set_srv(Stage::Ps, 9, &[0xd]),
            ]
        );
        assert_eq!((cache.start, cache.count), (4, 6));
    }

    /// The OM UAV run bind uses the `0xffffffff` idiom per run.
    #[test]
    fn om_uav_commit_binds_runs() {
        let mut cache = UavCache::new(0x100);
        cache.queue = vec![
            QueueEntry {
                desc: view(0xa, 1),
                slot: 0,
            },
            QueueEntry {
                desc: view(0xb, 2),
                slot: 1,
            },
            QueueEntry {
                desc: view(0xc, 3),
                slot: 4,
            },
        ];
        let mut sink = RecordingSink::default();
        cache.commit(&mut sink);
        assert_eq!(
            sink.take(),
            vec![set_om_uavs(0, &[0xa, 0xb]), set_om_uavs(4, &[0xc])]
        );
        assert_eq!(cache.live, 0b1_0011);
        assert_eq!((cache.start, cache.count), (0, 5));
        assert!(cache.queue.is_empty());
    }

    /// The `0x0c` re-queue mask comes from the `0x0e` block: a live VS slot
    /// aliasing the new RTV is queued only when its bit is set, and the
    /// setter runs either way.
    #[test]
    fn op_0c_requeue_mask_gates_the_queue() {
        let table = TestViews::new(&[(0x11, 0x900), (0x33, 0x900)]);
        for (mask_bit, queued) in [(1u64 << 5, true), (0, false)] {
            let mut requeue = [0u64; 11];
            requeue[0] = mask_bit;
            let mut state = ReplayState::new(false);
            state.op_0e_graphics_reset(&pipeline(requeue, [0; 3]), &mut RecordingSink::default());
            let vs = state.srv_mut(Stage::Vs);
            vs.start = 5;
            vs.count = 1;
            vs.slots[5] = view(0x11, 7);
            vs.live = 1 << 5;

            let targets = [RenderTargetEntry {
                desc: view(0x33, 7),
                action: 1,
                ..Default::default()
            }];
            let mut sink = RecordingSink::default();
            state.apply_targets(&targets, None, &table, &mut sink);
            assert_eq!(
                sink.take(),
                vec![
                    set_srv(Stage::Vs, 5, &[0]),
                    Call::RenderTargets {
                        views: vec![0x33],
                        depth: None,
                    },
                ]
            );
            let vs = state.srv(Stage::Vs);
            assert_eq!(vs.queue.len(), usize::from(queued));
            assert_eq!(vs.slots[5].view, 0);
            assert_eq!(vs.live, 0);
            assert_eq!((vs.start, vs.count), (0, 0));
            assert_eq!(state.rtv_count, 1);
            assert_eq!(state.rtvs[0], view(0x33, 7));
        }
    }

    #[test]
    fn op_0c_unbinds_in_the_read_order() {
        let table = TestViews::new(&[(0x11, 0x900), (0x33, 0x900), (0x44, 0x901), (0x22, 0x901)]);
        let mut state = ReplayState::new(false);
        let vs = state.srv_mut(Stage::Vs);
        vs.start = 5;
        vs.count = 1;
        vs.slots[5] = view(0x11, 7);
        vs.live = 1 << 5;
        let ps = state.srv_mut(Stage::Ps);
        ps.start = 9;
        ps.count = 1;
        ps.slots[9] = view(0x44, 8);
        ps.live = 1 << 9;
        state.requeue_masks[0] = 1 << 5;
        state.requeue_masks[2] = 1 << 9;
        // The two new render targets, already in the shadow by `0x0c`.
        state.rtvs[0] = view(0x33, 7);
        state.rtvs[1] = view(0x22, 8);
        state.rtv_count = 2;

        let mut sink = RecordingSink::default();
        op_0c_alias_unbind(&mut state, &table, &mut sink);
        assert_eq!(
            sink.take(),
            vec![set_srv(Stage::Vs, 5, &[0]), set_srv(Stage::Ps, 9, &[0])]
        );
        assert_eq!(state.srv(Stage::Vs).queue.len(), 1);
        assert_eq!(state.srv(Stage::Ps).queue.len(), 1);

        // Nothing is live any more: a second pass is silent.
        op_0c_alias_unbind(&mut state, &table, &mut sink);
        assert!(sink.calls.is_empty());
    }

    #[test]
    fn op_0c_mask_clear_still_calls_the_setter_without_queueing() {
        let table = TestViews::new(&[(0x11, 0x900), (0x33, 0x900)]);
        let mut state = ReplayState::new(false);
        let vs = state.srv_mut(Stage::Vs);
        vs.start = 5;
        vs.count = 1;
        vs.slots[5] = view(0x11, 7);
        vs.live = 1 << 5;

        let targets = [RenderTargetEntry {
            desc: view(0x33, 7),
            action: 1,
            ..Default::default()
        }];
        let mut sink = RecordingSink::default();
        state.apply_targets(&targets, None, &table, &mut sink);
        assert_eq!(sink.calls[0], set_srv(Stage::Vs, 5, &[0]));
        assert!(state.srv(Stage::Vs).queue.is_empty());
        assert_eq!(state.srv(Stage::Vs).count, 0);
    }

    #[test]
    fn op_0c_dsv_only_still_binds_the_depth_view() {
        let table = TestViews::new(&[(0x44, 0x901), (0x55, 0x901)]);
        let mut state = ReplayState::new(false);
        let ps = state.srv_mut(Stage::Ps);
        ps.start = 2;
        ps.count = 1;
        ps.slots[2] = view(0x44, 8);
        ps.live = 1 << 2;
        state.requeue_masks[2] = 1 << 2;

        let depth = DepthStencilEntry {
            desc: view(0x55, 8),
            // Both actions `1`: no release, no clear of the depth entry.
            depth_action: 1,
            stencil_action: 1,
            ..Default::default()
        };
        let mut sink = RecordingSink::default();
        state.apply_targets(&[], Some(depth), &table, &mut sink);
        assert_eq!(
            sink.take(),
            vec![
                set_srv(Stage::Ps, 2, &[0]),
                Call::RenderTargets {
                    views: vec![],
                    depth: Some(0x55),
                },
            ]
        );
        assert_eq!(state.dsv, view(0x55, 8));
        assert_eq!(state.rtv_count, 0);

        // Without a DSV entry only the view pointer of the shadow is cleared.
        state.apply_targets(&[], None, &table, &mut sink);
        assert_eq!(state.dsv.view, 0);
        assert_eq!(state.dsv.key, 8);
    }

    #[test]
    fn depth_flags_are_the_read_expression() {
        let mut entry = DepthStencilEntry {
            desc: ViewDesc::default(),
            depth_action: 2,
            depth: 1.0,
            stencil_action: 2,
            stencil: 7,
            ..Default::default()
        };
        assert_eq!(entry.flags(), 3);
        entry.stencil_action = 1;
        assert_eq!(entry.flags(), 1);
        entry.depth_action = 1;
        entry.stencil_action = 2;
        assert_eq!(entry.flags(), 2);
        entry.stencil_action = 1;
        assert_eq!(entry.flags(), 0);
    }

    #[test]
    fn apply_render_targets_clears_releases_and_binds_in_order() {
        let table = TestViews::new(&[(0x11, 0x900), (0x33, 0x900), (0x44, 0x901), (0x55, 0x901)]);
        let mut state = ReplayState::new(false);
        let vs = state.srv_mut(Stage::Vs);
        vs.start = 1;
        vs.count = 1;
        vs.slots[1] = view(0x11, 7);
        vs.live = 1 << 1;
        let ps = state.srv_mut(Stage::Ps);
        ps.start = 4;
        ps.count = 1;
        ps.slots[4] = view(0x44, 9);
        ps.live = 1 << 4;
        state.requeue_masks[0] = 1 << 1;
        state.requeue_masks[2] = 1 << 4;

        let targets = [
            RenderTargetEntry {
                desc: view(0x33, 7),
                action: 0,
                colour: [0.0; 4],
                ..Default::default()
            },
            RenderTargetEntry {
                desc: view(0x22, 8),
                action: 2,
                colour: [0.25, 0.5, 0.75, 1.0],
                ..Default::default()
            },
        ];
        let depth = DepthStencilEntry {
            desc: view(0x55, 9),
            depth_action: 2,
            depth: 1.0,
            stencil_action: 2,
            stencil: 7,
            ..Default::default()
        };

        let mut sink = RecordingSink::default();
        state.apply_targets(&targets, Some(depth), &table, &mut sink);
        assert_eq!(
            sink.take(),
            vec![
                Call::ReleaseRtv(0x33),
                Call::ClearRtv {
                    view: 0x22,
                    colour: [0.25, 0.5, 0.75, 1.0],
                },
                Call::ClearDsv {
                    view: 0x55,
                    flags: 3,
                    depth: 1.0,
                    stencil: 7,
                },
                set_srv(Stage::Vs, 1, &[0]),
                set_srv(Stage::Ps, 4, &[0]),
                Call::RenderTargets {
                    views: vec![0x33, 0x22],
                    depth: Some(0x55),
                },
            ]
        );
        assert_eq!(state.rtv_count, 2);
        assert_eq!(state.rtvs[1], view(0x22, 8));
        assert_eq!(state.dsv, view(0x55, 9));
    }

    /// A depth entry whose two actions are `0` is released (`0x14266d481`).
    #[test]
    fn apply_render_targets_releases_an_idle_depth_entry() {
        let table = TestViews::new(&[]);
        let mut state = ReplayState::new(false);
        let targets = [RenderTargetEntry {
            desc: view(0x33, 7),
            action: 1,
            ..Default::default()
        }];
        let depth = DepthStencilEntry::default();
        let mut sink = RecordingSink::default();
        state.apply_targets(&targets, Some(depth), &table, &mut sink);
        assert_eq!(
            sink.take(),
            vec![
                Call::ReleaseRtv(0),
                Call::RenderTargets {
                    views: vec![0x33],
                    depth: Some(0),
                },
            ]
        );
    }

    #[test]
    fn the_target_rows_decode_as_the_handler_reads_them() {
        let mut row = [0u8; 0x30];
        row[0..8].copy_from_slice(&0x1234u64.to_le_bytes());
        row[8..12].copy_from_slice(&7u32.to_le_bytes());
        row[0xc..0x10].copy_from_slice(&9u32.to_le_bytes());
        row[0x10] = 2;
        row[0x11] = 3;
        row[0x18..0x20].copy_from_slice(&0x55u64.to_le_bytes());
        row[0x20..0x24].copy_from_slice(&0.25f32.to_le_bytes());
        row[0x2c..0x30].copy_from_slice(&1f32.to_le_bytes());
        let entry = RenderTargetEntry::from_row(&row);
        assert_eq!(
            entry.desc,
            ViewDesc {
                view: 0x1234,
                key: 7,
                range: 9
            }
        );
        assert_eq!(entry.action, 2);
        assert_eq!(entry.colour, [0.25, 0.0, 0.0, 1.0]);
        assert_eq!(
            entry.resolve,
            Some(ResolveInfo {
                action: 3,
                destination: 0x55,
                source_subresource: 0
            })
        );
        row[0x11] = 0;
        assert_eq!(RenderTargetEntry::from_row(&row).resolve, None);

        let mut block = [0u8; 0x40];
        block[0..8].copy_from_slice(&0x77u64.to_le_bytes());
        block[0x10] = 2;
        block[0x11] = 2;
        block[0x18..0x20].copy_from_slice(&0x88u64.to_le_bytes());
        block[0x20..0x24].copy_from_slice(&1f32.to_le_bytes());
        block[0x28] = 2;
        block[0x29] = 2;
        block[0x38] = 0x3c;
        let depth = DepthStencilEntry::from_block(&block);
        assert_eq!(depth.desc.view, 0x77);
        assert_eq!((depth.depth_action, depth.depth), (2, 1.0));
        assert_eq!((depth.stencil_action, depth.stencil), (2, 0x3c));
        assert_eq!(depth.release_action, 2);
        assert_eq!(depth.flags(), 3);
        assert_eq!(
            depth.resolve,
            Some(ResolveInfo {
                action: 2,
                destination: 0x88,
                source_subresource: 0
            })
        );
    }

    #[test]
    fn resolve_pending_targets_follows_the_action_matrix() {
        let targets = [
            RenderTargetEntry {
                desc: view(0x11, 1),
                resolve: Some(ResolveInfo {
                    action: 2,
                    destination: 0x100,
                    source_subresource: 1,
                }),
                ..Default::default()
            },
            RenderTargetEntry {
                desc: view(0x22, 2),
                resolve: Some(ResolveInfo {
                    action: 0,
                    destination: 0,
                    source_subresource: 0,
                }),
                ..Default::default()
            },
            RenderTargetEntry {
                desc: view(0x33, 3),
                resolve: Some(ResolveInfo {
                    action: 1,
                    destination: 0,
                    source_subresource: 0,
                }),
                ..Default::default()
            },
            RenderTargetEntry {
                desc: view(0x44, 4),
                resolve: Some(ResolveInfo {
                    action: 3,
                    destination: 0x103,
                    source_subresource: 3,
                }),
                ..Default::default()
            },
        ];
        let depth = DepthStencilEntry {
            desc: view(0x55, 5),
            release_action: 2,
            resolve: Some(ResolveInfo {
                action: 2,
                destination: 0x104,
                source_subresource: 4,
            }),
            ..Default::default()
        };
        let mut sink = RecordingSink::default();
        resolve_pending_targets(&targets, Some(depth), &mut sink);
        assert_eq!(
            sink.take(),
            vec![
                Call::Resolve {
                    destination: 0x100,
                    source_view: 0x11,
                    source_subresource: 1,
                },
                Call::ReleaseRtv(0x11),
                Call::ReleaseRtv(0x22),
                Call::Resolve {
                    destination: 0x103,
                    source_view: 0x44,
                    source_subresource: 3,
                },
                Call::Resolve {
                    destination: 0x104,
                    source_view: 0x55,
                    source_subresource: 4,
                },
                Call::ReleaseRtv(0x55),
                Call::RenderTargets {
                    views: vec![],
                    depth: None,
                },
            ]
        );
    }

    /// `FUN_142674980` step order on a synthetic state with two RTVs, queued
    /// CB/SRV/UAV rows, a stale live OM UAV and a live VS SRV aliasing a
    /// queued OM UAV.
    #[test]
    fn flush_before_draw_runs_the_steps_in_order() {
        const RTV0: Handle = 0x3000;
        const RTV1: Handle = 0x3001;
        const SRV_A: Handle = 0x3010;
        const SRV_B: Handle = 0x3011;
        const SRV_C: Handle = 0x3012;
        const UAV0: Handle = 0x3020;
        const UAV3: Handle = 0x3023;
        const UAV5: Handle = 0x3025;
        const CB1: Handle = 0x1001;
        const CB2: Handle = 0x1002;
        const CB9: Handle = 0x1009;

        // Resources: RTV0 and the VS SRV slot 4 share 0x900; the OM UAV slot
        // 0 and the VS SRV slot 2 share 0x904.
        let table = TestViews::new(&[
            (RTV0, 0x900),
            (RTV1, 0x901),
            (SRV_A, 0x900),
            (SRV_B, 0x902),
            (SRV_C, 0x904),
            (UAV0, 0x904),
        ]);
        let mut state = ReplayState::new(false);
        let mut sink = RecordingSink::default();

        // Two RTVs.
        state.set_target_shadows(
            &[
                RenderTargetEntry {
                    desc: view(RTV0, 7),
                    ..Default::default()
                },
                RenderTargetEntry {
                    desc: view(RTV1, 7),
                    ..Default::default()
                },
            ],
            None,
        );

        // VS CB rows for slots 1 and 2 (apply mask 0b110).
        state.pipeline_masks[1] = 0b110;
        state.op_10_constant_buffers(
            Stage::Vs,
            1,
            &[
                bind(CB1, 0x10, 0x20, 0x2001, 0),
                bind(CB2, 0x11, 0x21, 0x2002, 0),
            ],
            &mut sink,
        );
        // PS CB row whose apply mask (`sc+0xf248`, block index 4) is clear:
        // skipped.
        state.op_10_constant_buffers(Stage::Ps, 0, &[bind(CB9, 0, 0, 0x2009, 0)], &mut sink);

        // VS SRV rows: slot 4 aliases RTV0 (retired in step 1), slot 7 is
        // committed in step 6.
        state.op_16_shader_resources(
            Stage::Vs,
            4,
            &[
                bind(SRV_A, 7, 0, 0x4001, 0),
                bind(0, 0, 0, 0, 0),
                bind(0, 0, 0, 0, 0),
                bind(SRV_B, 7, 0, 0x4002, 0),
            ],
            &mut sink,
        );
        assert_eq!(state.srv(Stage::Vs).queue.len(), 2);

        // OM UAV rows: slot 0 inside the keep mask, slot 5 outside (pruned).
        state.pipeline_masks[OM_UAV_KEEP_MASK] = 1 << 0;
        state.op_1e_unordered_access_views(
            UavKind::Om,
            0,
            &[
                bind(UAV0, 7, 0, 0x5001, 1),
                bind(0, 0, 0, 0, 0),
                bind(0, 0, 0, 0, 0),
                bind(0, 0, 0, 0, 0),
                bind(0, 0, 0, 0, 0),
                bind(UAV5, 7, 0, 0x5001, 1),
            ],
            &mut sink,
        );
        // A stale live OM UAV in slot 3 and a live VS SRV in slot 2 aliasing
        // the queued OM UAV of slot 0.
        let om = &mut state.om_uav;
        om.start = 2;
        om.count = 2;
        om.slots[3] = view(UAV3, 7);
        om.live = 1 << 3;
        let vs = state.srv_mut(Stage::Vs);
        vs.start = 2;
        vs.count = 1;
        vs.slots[2] = view(SRV_C, 7);
        vs.live = 1 << 2;
        // The re-queue masks: VS slot 2 is re-queued.
        let mut requeue = [0u64; 11];
        requeue[0] = 1 << 2;
        state.requeue_masks = requeue;
        assert!(sink
            .take()
            .iter()
            .all(|call| matches!(call, Call::Sync { .. })));

        state.flush_before_draw(&table, &mut sink);
        let upload = |buffer: Handle, slot: u32, first: u32, num: u32| Call::Upload {
            buffer,
            key: (slot << 16) | num,
            offset: first << 4,
            size: num << 4,
        };
        assert_eq!(
            sink.take(),
            vec![
                // 2. the stale OM UAV slot 3 is outside the keep mask.
                set_om_uavs(3, &[0]),
                // 3. the retire master unbinds the VS SRV slot 2 aliasing the
                //    queued OM UAV slot 0.
                set_srv(Stage::Vs, 2, &[0]),
                // 4. the VS CB run [1, 3).
                upload(CB1, 1, 0x10, 0x20),
                upload(CB2, 2, 0x11, 0x21),
                set_cb(Stage::Vs, 1, &[CB1 | UPLOAD, CB2 | UPLOAD]),
                // 5. the OM UAV run [0, 1).
                set_om_uavs(0, &[UAV0]),
                // 6. the VS SRV run [7, 8).
                set_srv(Stage::Vs, 7, &[SRV_B]),
            ]
        );

        // Step 1 retired the RTV0-aliasing row to the spare; step 3 re-queued
        // the UAV-aliasing row and its queue pass moved it to the spare too;
        // step 6 swapped the spare back in as the queue.
        let vs = state.srv(Stage::Vs);
        assert_eq!(
            vs.queue,
            vec![
                QueueEntry {
                    desc: view(SRV_A, 7),
                    slot: 4
                },
                QueueEntry {
                    desc: view(SRV_C, 7),
                    slot: 2
                },
            ]
        );
        assert!(vs.spare.is_empty());
        assert_eq!(vs.slots[4], ViewDesc::default());
        assert_eq!(vs.slots[7], view(SRV_B, 7));
        assert_eq!(vs.slots[2].view, 0);
        assert_eq!(vs.live, 1 << 7);
        assert_eq!((vs.start, vs.count), (7, 1));

        // Step 2 zeroed and re-queued slot 3, step 3 pruned slot 5 to the
        // spare, step 5 bound slot 0 and swapped the spared rows back in.
        let om = &state.om_uav;
        assert_eq!(om.slots[0], view(UAV0, 7));
        assert_eq!(om.slots[3].view, 0);
        assert!(om.spare.is_empty());
        assert_eq!(
            om.queue,
            vec![
                QueueEntry {
                    desc: view(UAV3, 7),
                    slot: 3
                },
                QueueEntry {
                    desc: view(UAV5, 7),
                    slot: 5
                },
            ]
        );
        assert_eq!(om.live, 1 << 0);
        assert_eq!((om.start, om.count), (0, 1));

        // Step 4 bound the VS CBs and skipped the PS row (mask clear).
        assert_eq!(state.cb(Stage::Vs).dirty, 0b110);
        assert!(state.cb(Stage::Vs).pending.is_empty());
        assert!(state.cb(Stage::Ps).pending.is_empty());
        assert_eq!(state.cb(Stage::Ps).dirty, 0);
    }

    /// The DSV retire walk of the per-draw flush runs only when the DSV
    /// range word is negative as a signed dword.
    #[test]
    fn flush_before_draw_dsv_retire_needs_a_negative_range_word() {
        let table = TestViews::new(&[(0x11, 0x900), (0x55, 0x900)]);
        for (range, retired) in [(0x8000_0000u32, true), (0x7fff_ffff, false)] {
            let mut state = ReplayState::new(false);
            state.dsv = ViewDesc {
                view: 0x55,
                key: 7,
                range,
            };
            state.rtv_count = 0;
            state.srv_mut(Stage::Gs).queue.push(QueueEntry {
                desc: view(0x11, 7),
                slot: 3,
            });
            let mut sink = RecordingSink::default();
            state.flush_before_draw(&table, &mut sink);
            let gs = state.srv(Stage::Gs);
            if retired {
                assert!(sink.calls.is_empty());
                // Retired to the spare, then swapped back in as the queue.
                assert_eq!(
                    gs.queue,
                    vec![QueueEntry {
                        desc: view(0x11, 7),
                        slot: 3
                    }]
                );
                assert!(gs.spare.is_empty());
                assert_eq!(gs.slots[3], ViewDesc::default());
            } else {
                assert_eq!(sink.take(), vec![set_srv(Stage::Gs, 3, &[0x11])]);
                assert!(gs.queue.is_empty());
                assert_eq!(gs.slots[3], view(0x11, 7));
                assert_eq!(gs.live, 1 << 3);
            }
        }
    }

    /// The end record produces exactly the null setters for the touched
    /// slots, in the 14-helper order.
    #[test]
    fn end_record_nulls_every_touched_slot_in_order() {
        const C1: Handle = 0x4001;
        const C4: Handle = 0x4004;
        const C5: Handle = 0x4005;
        const O0: Handle = 0x4010;
        const O1: Handle = 0x4011;
        const P7: Handle = 0x4020;

        let mut state = ReplayState::new(true);
        let mut sink = RecordingSink::default();

        // CS CB slots 0 and 2; VS CB slot 13.
        state.cb_mut(Stage::Cs).dirty = 0x5;
        state.cb_mut(Stage::Vs).dirty = 1 << 13;
        // CS UAV live range [1, 3) with slot 2 empty.
        let cs_uav = &mut state.cs_uav;
        cs_uav.start = 1;
        cs_uav.count = 2;
        cs_uav.slots[1] = view(C1, 1);
        cs_uav.live = 1 << 1;
        // CS SRV live range [4, 6).
        let cs_srv = state.srv_mut(Stage::Cs);
        cs_srv.start = 4;
        cs_srv.count = 2;
        cs_srv.slots[4] = view(C4, 1);
        cs_srv.slots[5] = view(C5, 1);
        cs_srv.live = (1 << 4) | (1 << 5);
        // OM UAV live range [0, 2).
        let om = &mut state.om_uav;
        om.start = 0;
        om.count = 2;
        om.slots[0] = view(O0, 1);
        om.slots[1] = view(O1, 1);
        om.live = 0b11;
        // PS SRV live range [7, 8).
        let ps = state.srv_mut(Stage::Ps);
        ps.start = 7;
        ps.count = 1;
        ps.slots[7] = view(P7, 1);
        ps.live = 1 << 7;
        // DS SRV live range [0, 1) with nothing bound: the setter still runs.
        let ds = state.srv_mut(Stage::Ds);
        ds.start = 0;
        ds.count = 1;
        ds.live = 0;

        state.end_record(&mut sink);
        let cb1 = |stage: Stage, start: u32| Call::SetCb1 {
            stage,
            start,
            buffers: vec![0],
            firsts: vec![0],
            nums: vec![0],
        };
        assert_eq!(
            sink.take(),
            vec![
                // 1. CS CB: two runs.
                sync(0, CB_SYNC_USAGE, false),
                cb1(Stage::Cs, 0),
                sync(0, CB_SYNC_USAGE, false),
                cb1(Stage::Cs, 2),
                // 4. VS CB slot 13 (PS, HS and DS are clean).
                sync(0, CB_SYNC_USAGE, false),
                cb1(Stage::Vs, 13),
                // 7. CS UAV.
                Call::CsUav {
                    start: 1,
                    views: vec![0, 0]
                },
                // 8. CS SRV.
                set_srv(Stage::Cs, 4, &[0, 0]),
                // 9. OM UAV.
                set_om_uavs(0, &[0, 0]),
                // 11. PS SRV, 13. DS SRV (its range is live even when empty).
                set_srv(Stage::Ps, 7, &[0]),
                set_srv(Stage::Ds, 0, &[0]),
            ]
        );
        assert_eq!(state.cb(Stage::Cs).dirty, 0);
        assert_eq!(state.cb(Stage::Vs).dirty, 0);
        assert_eq!(state.cb(Stage::Cs).shadow[2], CbDesc::default());
        assert_eq!(state.cs_uav.live, 0);
        assert_eq!(state.cs_uav.queue.len(), 1);
        assert_eq!(state.srv(Stage::Cs).live, 0);
        assert_eq!(state.srv(Stage::Cs).queue.len(), 2);
        assert_eq!(state.om_uav.live, 0);
        assert_eq!(state.om_uav.queue.len(), 2);
        assert_eq!(state.srv(Stage::Ps).live, 0);
        assert_eq!(state.srv(Stage::Ps).queue.len(), 1);
        assert_eq!(
            (state.srv(Stage::Ds).start, state.srv(Stage::Ds).count),
            (0, 0)
        );

        // A second end record issues nothing.
        state.end_record(&mut sink);
        assert!(sink.calls.is_empty());
    }

    /// The end record with nothing touched issues nothing.
    #[test]
    fn end_record_on_a_fresh_state_is_silent() {
        let mut state = ReplayState::new(false);
        let mut sink = RecordingSink::default();
        state.end_record(&mut sink);
        assert!(sink.calls.is_empty());
    }

    /// `FUN_142679440`: the re-queue of a stale slot is skipped when the
    /// slot is already queued or spared, and the live range is left alone
    /// when every live slot is inside the keep mask.
    #[test]
    fn stale_om_uav_unbind_respects_the_queue_and_the_keep_mask() {
        let mut cache = UavCache::new(0x100);
        cache.start = 1;
        cache.count = 2;
        cache.slots[1] = view(0xa, 1);
        cache.slots[2] = view(0xb, 2);
        cache.live = 0b110;
        cache.spare.push(QueueEntry {
            desc: view(0xb, 2),
            slot: 2,
        });
        let mut sink = RecordingSink::default();

        cache.unbind_outside_keep(0, &mut sink);
        assert_eq!(
            sink.take(),
            vec![set_om_uavs(1, &[0]), set_om_uavs(2, &[0])]
        );
        assert_eq!(cache.queue.len(), 1);
        assert_eq!(cache.queue[0].slot, 1);
        assert_eq!(cache.live, 0);
        assert_eq!((cache.start, cache.count), (0, 0));

        cache.start = 0;
        cache.count = 1;
        cache.slots[0] = view(0xc, 3);
        cache.live = 1;
        cache.unbind_outside_keep(1, &mut sink);
        assert!(sink.calls.is_empty());
        assert_eq!(cache.live, 1);
    }
}
