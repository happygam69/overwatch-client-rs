//! The render-pass catalogue the factory `FUN_141e6ba70` (`0x141e6ba70`)
//! builds in the render context, and the pure pieces of the per-family
//! dispatch, the render-graph master's family table and the final composite's
//! constant block.
//!
//! Read from the current image (`dev/data/render_units.csv` rows 276–322 and
//! `E:/overwatch-research/work/flood/ranges/0x141e41550-0x141e6ec20.md`;
//! every address below is an instruction or data address in
//! `Overwatch_clean.exe`).
//!
//! **The catalogue.** The factory allocates 28 pass objects in a fixed order
//! (`FUN_141baff30(size, 0)` at `0x141baff30`, raw allocation: the memory is
//! not zeroed by it), stamps a vtable, decodes the object's name from an XOR-8
//! page (`key[8] | len u24 | flag u8 | name[len]`, `name[i] ^= key[i & 7]`,
//! e.g. `0x141e6bb30..0x141e6bb58` for SkyModels), calls `(vt+8)(obj, &name,
//! ctx)` and then writes the pass's own fields. Each object's identity is the
//! page pointer the factory hands to that call; [`PASSES`] is in that order
//! with the page address, size, final vtable and the `+0x9fc` type-mask
//! writes (the init's write first, then the factory's).
//!
//! **Three variants.** The factory branches on `*(int*)(ctx+0x18f0)` twice:
//! `== 1` keeps Standard Opaque at `0x603 | 0x2000 | 4` and creates neither
//! Opaque Forward pass (`0x141e6c822`); every other variant creates both
//! Opaque Forward passes (`0x141e6c848`), and `== 2` only skips Background
//! Opaque on top (created at `0x141e6cb99` otherwise) and sets Standard Opaque
//! to `7`. [`PassVariant`] names the three; the "last write wins: `7`" is the
//! `== 2` column only.
//!
//! **Grids.** Grid A (`ctx+0x10`, 21 pass types × 15 bits, head pointers at
//! `(type*0xf + bit)*8`) is filled by `FUN_141e6b970` (`0x141e6b970`) from
//! the 41 registrations the factory makes in source order: for every bit set
//! in the pass's `+0x9fc` the pass is appended to that type's cell for the
//! bit. Grid B (`ctx+0x9e8`, 21 families × 16 slots, count per family at
//! `ctx+0x1468 + family*4`) is appended to in the same source order, the three
//! conditionally created passes only when they exist. Both are built by
//! [`PassTables::build`]. Grid A's consumer is `FUN_141e66ae0`: it walks
//! `ctx+0x10 + (byte[pass+0x4f]*0xf + byte[pass+0x4e])*8` and the pass list
//! from `[cell+3]`.
//!
//! **Dispatch.** `FUN_141e6b0e0` (`0x141e6b0e0`) begins the family on the
//! draw context (`dc->vt[+0x90]`, call at `0x141e6b127`) and draws every
//! slotted pass of the family whose `+0x9f8` item list is non-zero
//! (`0x141e6b14f`):
//! [`PassTables::dispatch_family`]. The render-graph master `FUN_141e5e6e0`
//! dispatches eleven families directly; [`MASTER_DIRECT_DISPATCHES`] pins
//! their call sites and guards.
//!
//! **Open.** The per-family names; the composite's field names.

use std::fmt;

/// The number of passes the factory creates.
pub const PASS_COUNT: usize = 28;
/// The pass types of grid A and the families of grid B (`FUN_141c23430(ctx+0x10,
/// 0x9d8)` = 21 × 15 × 8 and `(ctx+0x9e8, 0xa80)` = 21 × 16 × 8, `0x141e6ba90`,
/// `0x141e6ba9c`).
pub const PASS_TYPE_COUNT: usize = 21;
/// The bits of grid A per pass type (`0x9d8 / 21 / 8`).
pub const PASS_TYPE_BITS: usize = 15;
/// The slots of grid B per family (`0xa80 / 21 / 8`).
pub const FAMILY_SLOTS: usize = 16;
/// The ctx offset of the all-passes list head `FUN_141e6b970` pushes onto.
pub const ALL_PASSES_HEAD: usize = 0x14c0;
/// The ctx field the factory branches on for the three variants.
pub const CTX_VARIANT_FIELD: usize = 0x18f0;

/// The `len & 0xffffff` mask of the XOR-8 page length.
pub const NAME_LENGTH_MASK: u32 = 0x00ff_ffff;

/// One XOR-8 name page: `key[8] | len u24 | flag u8 | name[len] | pad to 8`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct NamePage {
    /// The page address in the image.
    pub address: u64,
    /// `page+0x00`: the eight key bytes.
    pub key: [u8; 8],
    /// `page+0x08`: the name length (`len & 0xffffff`).
    pub length: u32,
    /// `page+0x0b`: 1 while the name is still encoded; the decode clears it.
    pub flag: u8,
    /// `page+0x0c`: the encoded name bytes.
    pub encoded: &'static [u8],
    /// The decoded name, pinned by the tests.
    pub name: &'static str,
}

impl NamePage {
    /// `page+0x0c`: the pointer the factory hands to `(vt+8)`.
    pub const fn name_address(self) -> u64 {
        self.address + 0x0c
    }
}

/// The factory's decode loop (`name[i] ^= key[i & 7]` for `i < len & 0xffffff`;
/// e.g. `0x141e6bb30..0x141e6bb58`). The caller clears the flag byte
/// afterwards (`_DAT_143a6c2f0 &= 0xffffff`, `0x141e6bb5a`).
pub fn decode_xor8_name(key: &[u8; 8], length: u32, encoded: &[u8]) -> Vec<u8> {
    let length = (length & NAME_LENGTH_MASK) as usize;
    encoded
        .iter()
        .take(length)
        .enumerate()
        .map(|(index, byte)| byte ^ key[index & 7])
        .collect()
}

/// Decode a page and return its name; `None` when the encoded bytes are
/// shorter than the page's length.
pub fn decode_name_page(page: &NamePage) -> Option<String> {
    let bytes = decode_xor8_name(&page.key, page.length, page.encoded);
    if bytes.len() != page.length as usize {
        return None;
    }
    String::from_utf8(bytes).ok()
}

/// The 28 pass pages in factory order, then the two `Unknown` pages the
/// deferred-queue submit `FUN_141e676b0` decodes for its two batch closures
/// (`0x143a6c678`, `0x143a6c690`).
pub const NAME_PAGES: [NamePage; 30] = [
    NamePage { address: 0x143a6c2e8, key: [0x90, 0xee, 0x97, 0xc5, 0xe3, 0xf6, 0xf2, 0x71], length: 9, flag: 1, encoded: b"\xc3\x85\xee\x88\x8c\x92\x97\x1d\xe3", name: "SkyModels" },
    NamePage { address: 0x143a6c300, key: [0xff, 0xb1, 0x71, 0xcf, 0x96, 0x2d, 0x89, 0x2d], length: 7, flag: 1, encoded: b"\xb0\xc4\x05\xa3\xff\x43\xec", name: "Outline" },
    NamePage { address: 0x143a6c318, key: [0xf6, 0x6b, 0x03, 0x35, 0xf9, 0x2b, 0xf4, 0x2f], length: 9, flag: 1, encoded: b"\xb9\x1e\x77\x59\x90\x45\x91\x67\xa7", name: "OutlineHQ" },
    NamePage { address: 0x143a6c330, key: [0xc3, 0xdb, 0x20, 0xf9, 0xaa, 0xf9, 0x4f, 0x28], length: 16, flag: 1, encoded: b"\x90\xb8\x52\x9c\xcf\x97\x6f\x78\xa2\xa9\x54\x90\xc9\x95\x2a\x5b", name: "Screen Particles" },
    NamePage { address: 0x143a6c350, key: [0xbe, 0x66, 0x79, 0x47, 0xee, 0x6c, 0xf0, 0xbf], length: 9, flag: 1, encoded: b"\xe9\x0f\x0b\x22\xa8\x1e\x91\xd2\xdb", name: "WireFrame" },
    NamePage { address: 0x143a6c368, key: [0x19, 0xf5, 0xc9, 0x31, 0x31, 0xdf, 0x6a, 0x65], length: 15, flag: 1, encoded: b"\x56\x85\xa8\x40\x44\xba\x4a\x35\x78\x87\xbd\x58\x52\xb3\x0f", name: "Opaque Particle" },
    NamePage { address: 0x143a6c388, key: [0xfe, 0xbc, 0xeb, 0x3f, 0xfb, 0xf1, 0xc0, 0x03], length: 14, flag: 1, encoded: b"\xb1\xcc\x8a\x4e\x8e\x94\xe0\x51\x97\xde\x89\x50\x95\x82", name: "Opaque Ribbons" },
    NamePage { address: 0x143a6c3a8, key: [0xc9, 0xa9, 0x64, 0xd7, 0x15, 0xc9, 0x0b, 0xb3], length: 21, flag: 1, encoded: b"\x8f\xc6\x03\xf7\x51\xac\x65\xc0\xa0\xdd\x1d\xf7\x45\xa8\x79\xc7\xa0\xca\x08\xb2\x66", name: "Fog Density Particles" },
    NamePage { address: 0x143a6c3d0, key: [0x40, 0x03, 0xd7, 0x70, 0x0b, 0x8f, 0x58, 0x41], length: 21, flag: 1, encoded: b"\x15\x6d\xa4\x1f\x79\xfb\x3d\x25\x60\x57\xa5\x11\x65\xfc\x34\x34\x23\x66\xb9\x13\x72", name: "Unsorted Translucency" },
    NamePage { address: 0x143a6c3f8, key: [0xbc, 0x08, 0x1e, 0x84, 0xd7, 0xaa, 0xca, 0x66], length: 31, flag: 1, encoded: b"\xfd\x6e\x6a\xe1\xa5\x8a\x8e\x29\xfa\x28\x4b\xea\xa4\xc5\xb8\x12\xd9\x6c\x3e\xd0\xa5\xcb\xa4\x15\xd0\x7d\x7d\xe1\xb9\xc9\xb3", name: "After DOF Unsorted Translucency" },
    NamePage { address: 0x143a6c428, key: [0x8c, 0xe1, 0x4a, 0xe0, 0x72, 0x6b, 0xf9, 0x85], length: 11, flag: 1, encoded: b"\xc3\x91\x2b\x91\x07\x0e\xd9\xcd\xed\x88\x38", name: "Opaque Hair" },
    NamePage { address: 0x143a6c440, key: [0x8f, 0x1e, 0x2a, 0x3f, 0xb9, 0x76, 0xc4, 0x9c], length: 10, flag: 1, encoded: b"\xc0\x6e\x4b\x4e\xcc\x13\xe4\xda\xfa\x6c", name: "Opaque Fur" },
    NamePage { address: 0x143a6c458, key: [0x7e, 0xb1, 0xca, 0x7f, 0xbb, 0xb6, 0x45, 0x24], length: 12, flag: 1, encoded: b"\x2a\xc3\xab\x11\xc8\xda\x30\x47\x1b\xdf\xa9\x06", name: "Translucency" },
    NamePage { address: 0x143a6c478, key: [0x05, 0xfd, 0xd0, 0xf7, 0x08, 0x0f, 0xdb, 0xde], length: 13, flag: 1, encoded: b"\x4a\x8d\xb1\x86\x7d\x6a\xfb\x9a\x60\x9e\xb1\x9b\x7b", name: "Opaque Decals" },
    NamePage { address: 0x143a6c498, key: [0xef, 0x8b, 0x38, 0xed, 0x7c, 0x6c, 0xb6, 0xca], length: 18, flag: 1, encoded: b"\xbb\xf9\x59\x83\x0f\x1c\xd7\xb8\x8a\xe5\x4c\xcd\x38\x09\xd5\xab\x83\xf8", name: "Transparent Decals" },
    NamePage { address: 0x143a6c4b8, key: [0xad, 0x58, 0x90, 0xdd, 0x0d, 0x97, 0xea, 0x0a], length: 13, flag: 1, encoded: b"\xe9\x3d\xe0\xa9\x65\xb7\xba\x78\xc8\x28\xf1\xae\x7e", name: "Depth Prepass" },
    NamePage { address: 0x143a6c4d8, key: [0x29, 0xef, 0x4f, 0x4a, 0xd8, 0x78, 0x26, 0x3c], length: 15, flag: 1, encoded: b"\x7a\x9b\x2e\x24\xbc\x19\x54\x58\x09\xa0\x3f\x2b\xa9\x0d\x43", name: "Standard Opaque" },
    NamePage { address: 0x143a6c4f8, key: [0x63, 0x6d, 0x23, 0xcf, 0xcb, 0x50, 0xe4, 0x28], length: 17, flag: 1, encoded: b"\x25\x0c\x48\xaa\xeb\x04\x96\x49\x0d\x1e\x03\x80\xbb\x31\x95\x5d\x06", name: "Fake Trans Opaque" },
    NamePage { address: 0x143a6c518, key: [0x72, 0x7b, 0x7e, 0xb4, 0x62, 0x42, 0xc7, 0x8c], length: 14, flag: 1, encoded: b"\x3d\x0b\x1f\xc5\x17\x27\xe7\xca\x1d\x09\x09\xd5\x10\x26", name: "Opaque Forward" },
    NamePage { address: 0x143a6c538, key: [0xdd, 0xfc, 0xe9, 0xac, 0x44, 0xf3, 0x17, 0x29], length: 14, flag: 1, encoded: b"\x92\x8c\x88\xdd\x31\x96\x37\x6f\xb2\x8e\x9e\xcd\x36\x97", name: "Opaque Forward" },
    NamePage { address: 0x143a6c558, key: [0x28, 0xa0, 0xe4, 0x28, 0x29, 0xcd, 0x0b, 0x9c], length: 5, flag: 1, encoded: b"\x7f\xc1\x90\x4d\x5b", name: "Water" },
    NamePage { address: 0x143a6c570, key: [0x2f, 0x82, 0x31, 0xb3, 0x8e, 0x54, 0xfc, 0xbb], length: 11, flag: 1, encoded: b"\x78\xe3\x45\xd6\xfc\x74\xb8\xde\x4c\xe3\x5d", name: "Water Decal" },
    NamePage { address: 0x143a6c588, key: [0x43, 0x1e, 0xaf, 0x5a, 0xa5, 0xc7, 0x3f, 0x22], length: 17, flag: 1, encoded: b"\x01\x7f\xcc\x31\xc2\xb5\x50\x57\x2d\x7a\x8f\x15\xd5\xa6\x4e\x57\x26", name: "Background Opaque" },
    NamePage { address: 0x143a6c5a8, key: [0x9d, 0x50, 0xb7, 0xd5, 0x4e, 0x71, 0x50, 0xa8], length: 22, flag: 1, encoded: b"\xdc\x36\xc3\xb0\x3c\x51\x14\xe7\xdb\x70\xe3\xa7\x2f\x1f\x23\xc4\xe8\x33\xd2\xbb\x2d\x08", name: "After DOF Translucency" },
    NamePage { address: 0x143a6c5d0, key: [0x45, 0x11, 0x94, 0x16, 0xfa, 0x93, 0x91, 0x97], length: 28, flag: 1, encoded: b"\x04\x77\xe0\x73\x88\xb3\xd5\xd8\x03\x31\xc0\x64\x9b\xfd\xe2\xe7\x24\x63\xf1\x78\x8e\xb3\xd5\xf2\x26\x70\xf8\x65", name: "After DOF Transparent Decals" },
    NamePage { address: 0x143a6c600, key: [0x5b, 0xef, 0x3d, 0x07, 0xb4, 0xaa, 0x20, 0x2e], length: 25, flag: 1, encoded: b"\x1f\x8a\x5b\x62\xc6\xd8\x45\x4a\x7b\xa2\x5c\x73\xd1\xd8\x49\x4f\x37\xcf\x78\x61\xd2\xcf\x43\x5a\x28", name: "Deferred Material Effects" },
    NamePage { address: 0x143a6c628, key: [0x91, 0x05, 0xf0, 0x0a, 0xb6, 0xe9, 0x29, 0xbe], length: 11, flag: 1, encoded: b"\xdd\x60\x9e\x79\x96\xaf\x45\xdf\xe3\x60\x83", name: "Lens Flares" },
    NamePage { address: 0x143a6c640, key: [0x73, 0xe1, 0x67, 0x30, 0x86, 0xdf, 0xef, 0x82], length: 13, flag: 1, encoded: b"\x27\x8e\x08\x5e\xa6\x90\x9a\xf6\x1f\x88\x09\x55\xf5", name: "Toon Outlines" },
    NamePage { address: 0x143a6c678, key: [0x00, 0xdf, 0x1e, 0x74, 0xd2, 0x3d, 0x80, 0x0b], length: 7, flag: 1, encoded: b"\x55\xb1\x75\x1a\xbd\x4a\xee", name: "Unknown" },
    NamePage { address: 0x143a6c690, key: [0x40, 0x32, 0xfe, 0x72, 0x16, 0x6f, 0xb7, 0x48], length: 7, flag: 1, encoded: b"\x15\x5c\x95\x1c\x79\x18\xd9", name: "Unknown" },
];

/// A write to the pass's `+0x9fc` type mask.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum MaskWrite {
    /// `mask |= bits`.
    Or(u32),
    /// `mask = value`.
    Set(u32),
}

impl MaskWrite {
    /// Apply the write to `mask`.
    pub const fn apply(self, mask: u32) -> u32 {
        match self {
            Self::Or(bits) => mask | bits,
            Self::Set(value) => value,
        }
    }
}

/// The `*(int*)(ctx+0x18f0)` value a factory write is gated on.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum MaskCondition {
    /// Every variant.
    Always,
    /// `== 1` (`0x141e6c822`).
    Variant1,
    /// `== 2` (`0x141e6cb79`).
    Variant2,
    /// Neither `1` nor `2` (`0x141e6cb99`).
    Other,
}

/// The three shapes the factory can take, selected by `*(int*)(ctx+0x18f0)`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum PassVariant {
    /// `== 1`.
    Variant1,
    /// `== 2`.
    Variant2,
    /// Any other value.
    Other,
}

impl PassVariant {
    /// The branch the factory takes for a `ctx+0x18f0` value.
    pub const fn from_ctx_field(value: i32) -> Self {
        match value {
            1 => Self::Variant1,
            2 => Self::Variant2,
            _ => Self::Other,
        }
    }

    const fn matches(self, condition: MaskCondition) -> bool {
        matches!(
            (self, condition),
            (_, MaskCondition::Always)
                | (Self::Variant1, MaskCondition::Variant1)
                | (Self::Variant2, MaskCondition::Variant2)
                | (Self::Other, MaskCondition::Other)
        )
    }
}

/// When the factory creates a pass.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Creation {
    /// Every variant.
    Always,
    /// Every variant but `== 1` (the two Opaque Forward passes, `0x141e6c848`).
    NotVariant1,
    /// Neither `1` nor `2` (Background Opaque, `0x141e6cb99`).
    Other,
}

impl Creation {
    /// Whether the pass exists in `variant`.
    pub const fn created_in(self, variant: PassVariant) -> bool {
        match self {
            Self::Always => true,
            Self::NotVariant1 => !matches!(variant, PassVariant::Variant1),
            Self::Other => matches!(variant, PassVariant::Other),
        }
    }
}

/// How the factory constructed the object before the init call.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Construction {
    /// The factory stamps `vtable` itself.
    Stamped { vtable: u64 },
    /// The factory calls a ctor (`0x141e65550` stamps `0x14333b238`,
    /// `0x141f64980` stamps `0x14335c1d0`), then overrides the stamp for
    /// OutlineHQ (`0x14333b290`) and Screen Particles (`0x14333b320`);
    /// `vtable` is the final stamp.
    Ctor { function: u64, vtable: u64 },
}

/// One pass of the catalogue.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct PassSpec {
    /// The decoded page name.
    pub name: &'static str,
    /// The XOR-8 page the factory decodes for this pass.
    pub page: &'static NamePage,
    /// The `FUN_141baff30(size, 0)` size.
    pub size: usize,
    /// How the object was built.
    pub construction: Construction,
    /// The `(vt+8)` init body the factory calls.
    pub init: u64,
    /// The init's own `+0x9fc` write, if any.
    pub init_mask: Option<MaskWrite>,
    /// The factory's `+0x9fc` writes after the init, in source order.
    pub factory_mask: &'static [(MaskCondition, MaskWrite)],
    /// The ctx field the object is stored into, when the factory stores it.
    pub stored_at: Option<usize>,
    /// Whether the factory creates the object.
    pub created: Creation,
}

impl PassSpec {
    /// The `+0x9fc` mask after the init's write and the factory's writes for
    /// `variant`, starting from the memory value `base` (the client's is
    /// always 0: the base initializer `FUN_141f529b0` zeroes it).
    pub fn type_mask(&self, variant: PassVariant, base: u32) -> u32 {
        let mut mask = base;
        if let Some(write) = self.init_mask {
            mask = write.apply(mask);
        }
        for (condition, write) in self.factory_mask {
            if variant.matches(*condition) {
                mask = write.apply(mask);
            }
        }
        mask
    }
}

/// The pass ids in factory order.
#[derive(Clone, Copy, Debug, PartialEq, Eq, PartialOrd, Ord, Hash)]
#[repr(usize)]
pub enum PassId {
    SkyModels = 0,
    Outline,
    OutlineHQ,
    ScreenParticles,
    WireFrame,
    OpaqueParticle,
    OpaqueRibbons,
    FogDensityParticles,
    UnsortedTranslucency,
    AfterDofUnsortedTranslucency,
    OpaqueHair,
    OpaqueFur,
    Translucency,
    OpaqueDecals,
    TransparentDecals,
    DepthPrepass,
    StandardOpaque,
    FakeTransOpaque,
    OpaqueForward1,
    OpaqueForward2,
    Water,
    WaterDecal,
    BackgroundOpaque,
    AfterDofTranslucency,
    AfterDofTransparentDecals,
    DeferredMaterialEffects,
    LensFlares,
    ToonOutlines,
}

impl PassId {
    /// Every id in factory order.
    pub const ALL: [Self; PASS_COUNT] = [
        Self::SkyModels,
        Self::Outline,
        Self::OutlineHQ,
        Self::ScreenParticles,
        Self::WireFrame,
        Self::OpaqueParticle,
        Self::OpaqueRibbons,
        Self::FogDensityParticles,
        Self::UnsortedTranslucency,
        Self::AfterDofUnsortedTranslucency,
        Self::OpaqueHair,
        Self::OpaqueFur,
        Self::Translucency,
        Self::OpaqueDecals,
        Self::TransparentDecals,
        Self::DepthPrepass,
        Self::StandardOpaque,
        Self::FakeTransOpaque,
        Self::OpaqueForward1,
        Self::OpaqueForward2,
        Self::Water,
        Self::WaterDecal,
        Self::BackgroundOpaque,
        Self::AfterDofTranslucency,
        Self::AfterDofTransparentDecals,
        Self::DeferredMaterialEffects,
        Self::LensFlares,
        Self::ToonOutlines,
    ];

    /// The id's factory index.
    pub const fn index(self) -> usize {
        self as usize
    }

    /// The catalogue entry.
    pub const fn spec(self) -> &'static PassSpec {
        &PASSES[self as usize]
    }

    /// The decoded page name.
    pub const fn name(self) -> &'static str {
        self.spec().name
    }
}

impl fmt::Display for PassId {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        f.write_str(self.name())
    }
}

const ALWAYS: MaskCondition = MaskCondition::Always;

/// The 28 passes in factory order. Mask writes: the init's `+0x9fc` store
/// (the address is the init body) then the factory's stores.
pub const PASSES: [PassSpec; PASS_COUNT] = [
    PassSpec {
        name: "SkyModels",
        page: &NAME_PAGES[0],
        size: 0xa20,
        construction: Construction::Stamped {
            vtable: 0x14333b358,
        },
        init: 0x141f7a730,
        init_mask: Some(MaskWrite::Or(0x8)),
        factory_mask: &[],
        stored_at: Some(0x14d8),
        created: Creation::Always,
    },
    PassSpec {
        name: "Outline",
        page: &NAME_PAGES[1],
        size: 0xaa8,
        construction: Construction::Ctor {
            function: 0x141e65550,
            vtable: 0x14333b238,
        },
        init: 0x141f76250,
        init_mask: Some(MaskWrite::Or(0x2603)),
        factory_mask: &[],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "OutlineHQ",
        page: &NAME_PAGES[2],
        size: 0xaa8,
        construction: Construction::Ctor {
            function: 0x141e65550,
            vtable: 0x14333b290,
        },
        init: 0x141f784d0,
        init_mask: Some(MaskWrite::Or(0x2603)),
        factory_mask: &[],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Screen Particles",
        page: &NAME_PAGES[3],
        size: 0xa70,
        construction: Construction::Ctor {
            function: 0x141f64980,
            vtable: 0x14333b320,
        },
        init: 0x141f7a420,
        init_mask: Some(MaskWrite::Set(0x10)),
        factory_mask: &[],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "WireFrame",
        page: &NAME_PAGES[4],
        size: 0xa78,
        construction: Construction::Stamped {
            vtable: 0x14333b390,
        },
        init: 0x141f7ea40,
        init_mask: Some(MaskWrite::Set(0x3)),
        factory_mask: &[],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Opaque Particle",
        page: &NAME_PAGES[5],
        size: 0xd48,
        construction: Construction::Stamped {
            vtable: 0x14333b2e8,
        },
        init: 0x141f79c80,
        init_mask: None,
        factory_mask: &[(ALWAYS, MaskWrite::Or(0x10))],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Opaque Ribbons",
        page: &NAME_PAGES[6],
        size: 0xd48,
        construction: Construction::Stamped {
            vtable: 0x14333b2e8,
        },
        init: 0x141f79c80,
        init_mask: None,
        factory_mask: &[(ALWAYS, MaskWrite::Or(0x80))],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Fog Density Particles",
        page: &NAME_PAGES[7],
        size: 0xd48,
        construction: Construction::Stamped {
            vtable: 0x14333b2e8,
        },
        init: 0x141f79c80,
        init_mask: None,
        factory_mask: &[(ALWAYS, MaskWrite::Or(0x10))],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Unsorted Translucency",
        page: &NAME_PAGES[8],
        size: 0xa30,
        construction: Construction::Ctor {
            function: 0x141f7cea0,
            vtable: 0x14335c6c0,
        },
        init: 0x141f7d0f0,
        init_mask: Some(MaskWrite::Or(0x6d3)),
        factory_mask: &[],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "After DOF Unsorted Translucency",
        page: &NAME_PAGES[9],
        size: 0xa30,
        construction: Construction::Ctor {
            function: 0x141f7cea0,
            vtable: 0x14335c6c0,
        },
        init: 0x141f7d0f0,
        init_mask: Some(MaskWrite::Or(0x6d3)),
        factory_mask: &[],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Opaque Hair",
        page: &NAME_PAGES[10],
        size: 0xa20,
        construction: Construction::Ctor {
            function: 0x141f7b770,
            vtable: 0x14335c600,
        },
        init: 0x141f7b970,
        init_mask: Some(MaskWrite::Or(0x200)),
        factory_mask: &[],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Opaque Fur",
        page: &NAME_PAGES[11],
        size: 0xa20,
        construction: Construction::Ctor {
            function: 0x141f7c640,
            vtable: 0x14335c660,
        },
        init: 0x141f7c730,
        init_mask: Some(MaskWrite::Or(0x400)),
        factory_mask: &[],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Translucency",
        page: &NAME_PAGES[12],
        size: 0xa70,
        construction: Construction::Ctor {
            function: 0x141f64980,
            vtable: 0x14335c1d0,
        },
        init: 0x141f65120,
        init_mask: Some(MaskWrite::Or(0x6d3)),
        factory_mask: &[],
        stored_at: Some(0x14c8),
        created: Creation::Always,
    },
    PassSpec {
        name: "Opaque Decals",
        page: &NAME_PAGES[13],
        size: 0x4420,
        construction: Construction::Stamped {
            vtable: 0x14333b158,
        },
        init: 0x141f74b60,
        init_mask: Some(MaskWrite::Or(0x67)),
        factory_mask: &[],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Transparent Decals",
        page: &NAME_PAGES[14],
        size: 0x1a40,
        construction: Construction::Stamped {
            vtable: 0x14333b190,
        },
        init: 0x141f74c40,
        init_mask: Some(MaskWrite::Or(0x20)),
        factory_mask: &[],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Depth Prepass",
        page: &NAME_PAGES[15],
        size: 0xa78,
        construction: Construction::Stamped {
            vtable: 0x14333b0e8,
        },
        init: 0x141f733b0,
        init_mask: None,
        factory_mask: &[(ALWAYS, MaskWrite::Set(0x2))],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Standard Opaque",
        page: &NAME_PAGES[16],
        size: 0xa78,
        construction: Construction::Stamped {
            vtable: 0x14333b0e8,
        },
        init: 0x141f733b0,
        init_mask: None,
        factory_mask: &[
            (ALWAYS, MaskWrite::Set(0x603)),
            (MaskCondition::Variant1, MaskWrite::Or(0x2000)),
            (MaskCondition::Variant1, MaskWrite::Or(0x4)),
            (MaskCondition::Variant2, MaskWrite::Set(0x7)),
        ],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Fake Trans Opaque",
        page: &NAME_PAGES[17],
        size: 0xa88,
        construction: Construction::Stamped {
            vtable: 0x14333b200,
        },
        init: 0x141f75cb0,
        init_mask: None,
        factory_mask: &[(ALWAYS, MaskWrite::Set(0x681))],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Opaque Forward",
        page: &NAME_PAGES[18],
        size: 0xa78,
        construction: Construction::Ctor {
            function: 0x141e65500,
            vtable: 0x14333b0e8,
        },
        init: 0x141f733b0,
        init_mask: None,
        factory_mask: &[(ALWAYS, MaskWrite::Set(0x2000))],
        stored_at: None,
        created: Creation::NotVariant1,
    },
    PassSpec {
        name: "Opaque Forward",
        page: &NAME_PAGES[19],
        size: 0xa78,
        construction: Construction::Ctor {
            function: 0x141e65500,
            vtable: 0x14333b0e8,
        },
        init: 0x141f733b0,
        init_mask: None,
        factory_mask: &[(ALWAYS, MaskWrite::Set(0x2000))],
        stored_at: None,
        created: Creation::NotVariant1,
    },
    PassSpec {
        name: "Water",
        page: &NAME_PAGES[20],
        size: 0xa20,
        construction: Construction::Stamped {
            vtable: 0x14333b0b0,
        },
        init: 0x141f68100,
        init_mask: Some(MaskWrite::Set(0x4000)),
        factory_mask: &[],
        stored_at: Some(0x14e0),
        created: Creation::Always,
    },
    PassSpec {
        name: "Water Decal",
        page: &NAME_PAGES[21],
        size: 0x24b8,
        construction: Construction::Stamped {
            vtable: 0x14333b1c8,
        },
        init: 0x141f74c90,
        init_mask: Some(MaskWrite::Or(0x47)),
        factory_mask: &[],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Background Opaque",
        page: &NAME_PAGES[22],
        size: 0xa78,
        construction: Construction::Ctor {
            function: 0x141e65500,
            vtable: 0x14333b0e8,
        },
        init: 0x141f733b0,
        init_mask: None,
        factory_mask: &[(ALWAYS, MaskWrite::Set(0x4))],
        stored_at: None,
        created: Creation::Other,
    },
    PassSpec {
        name: "After DOF Translucency",
        page: &NAME_PAGES[23],
        size: 0xa70,
        construction: Construction::Ctor {
            function: 0x141f64980,
            vtable: 0x14335c1d0,
        },
        init: 0x141f65120,
        init_mask: Some(MaskWrite::Or(0x6d3)),
        factory_mask: &[],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "After DOF Transparent Decals",
        page: &NAME_PAGES[24],
        size: 0x1a40,
        construction: Construction::Stamped {
            vtable: 0x14333b190,
        },
        init: 0x141f74c40,
        init_mask: Some(MaskWrite::Or(0x20)),
        factory_mask: &[],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Deferred Material Effects",
        page: &NAME_PAGES[25],
        size: 0xc48,
        construction: Construction::Stamped {
            vtable: 0x14333b3c8,
        },
        init: 0x141f7eed0,
        init_mask: Some(MaskWrite::Or(0x800)),
        factory_mask: &[],
        stored_at: None,
        created: Creation::Always,
    },
    PassSpec {
        name: "Lens Flares",
        page: &NAME_PAGES[26],
        size: 0xa38,
        construction: Construction::Stamped {
            vtable: 0x14333b078,
        },
        init: 0x141f67ad0,
        init_mask: Some(MaskWrite::Set(0x1000)),
        factory_mask: &[],
        stored_at: Some(0x14d0),
        created: Creation::Always,
    },
    PassSpec {
        name: "Toon Outlines",
        page: &NAME_PAGES[27],
        size: 0xa18,
        construction: Construction::Stamped {
            vtable: 0x14333b400,
        },
        init: 0x141f33fa0,
        init_mask: Some(MaskWrite::Set(0x1)),
        factory_mask: &[],
        stored_at: None,
        created: Creation::Always,
    },
];

/// The 41 `FUN_141e6b970(ctx, type, pass)` calls in source order
/// (`0x141e6cfa1..0x141e6d29e`), as `(pass type, pass)`.
pub const REGISTRATIONS: [(u8, PassId); 41] = [
    (0x0, PassId::FogDensityParticles),
    (0x1, PassId::DepthPrepass),
    (0x1, PassId::BackgroundOpaque),
    (0x1, PassId::StandardOpaque),
    (0x1, PassId::ToonOutlines),
    (0x1, PassId::FakeTransOpaque),
    (0x1, PassId::ScreenParticles),
    (0x1, PassId::OpaqueParticle),
    (0x1, PassId::OpaqueRibbons),
    (0x1, PassId::Outline),
    (0x1, PassId::OutlineHQ),
    (0x1, PassId::WireFrame),
    (0x1, PassId::SkyModels),
    (0x1, PassId::OpaqueDecals),
    (0x7, PassId::OpaqueDecals),
    (0x8, PassId::OpaqueHair),
    (0x8, PassId::OpaqueFur),
    (0x8, PassId::OpaqueForward1),
    (0x8, PassId::OpaqueForward2),
    (0x8, PassId::Outline),
    (0x8, PassId::OutlineHQ),
    (0xa, PassId::Water),
    (0xb, PassId::WaterDecal),
    (0xd, PassId::UnsortedTranslucency),
    (0xd, PassId::Translucency),
    (0xf, PassId::UnsortedTranslucency),
    (0xf, PassId::Translucency),
    (0xe, PassId::DeferredMaterialEffects),
    (0xe, PassId::WireFrame),
    (0xe, PassId::TransparentDecals),
    (0xe, PassId::ScreenParticles),
    (0xe, PassId::UnsortedTranslucency),
    (0xe, PassId::Translucency),
    (0xe, PassId::Outline),
    (0xe, PassId::OutlineHQ),
    (0xe, PassId::SkyModels),
    (0x10, PassId::LensFlares),
    (0x11, PassId::AfterDofUnsortedTranslucency),
    (0x11, PassId::AfterDofTranslucency),
    (0x11, PassId::AfterDofTransparentDecals),
    (0x11, PassId::LensFlares),
];

/// The grid B appends in factory source order (`0x141e6d2a3..0x141e6d70c`),
/// as `(family, pass)`; family `0x11`'s four stores sit at
/// `0x141e6d66d/0x141e6d689/0x141e6d6a2/0x141e6d6be`. A pass the variant does
/// not create is skipped: the factory guards its stores with a null test —
/// 7 guarded stores (`local_c8` ×3, `local_b0` ×2, `local_res8` ×2) for the
/// 3 conditionally created passes.
pub const FAMILY_SLOT_APPENDS: [(u8, PassId); 48] = [
    (0x0, PassId::FogDensityParticles),
    (0x1, PassId::DepthPrepass),
    (0x1, PassId::StandardOpaque),
    (0x4, PassId::StandardOpaque),
    (0x4, PassId::OpaqueForward1),
    (0x1, PassId::WireFrame),
    (0x1, PassId::OpaqueParticle),
    (0x1, PassId::OpaqueRibbons),
    (0x2, PassId::FakeTransOpaque),
    (0x3, PassId::BackgroundOpaque),
    (0x3, PassId::SkyModels),
    (0x3, PassId::ToonOutlines),
    (0x5, PassId::OpaqueParticle),
    (0x5, PassId::BackgroundOpaque),
    (0x5, PassId::ToonOutlines),
    (0x5, PassId::OpaqueRibbons),
    (0x5, PassId::FakeTransOpaque),
    (0x6, PassId::TransparentDecals),
    (0x6, PassId::OpaqueDecals),
    (0x7, PassId::OpaqueDecals),
    (0x8, PassId::OpaqueForward2),
    (0x8, PassId::DeferredMaterialEffects),
    (0x8, PassId::OpaqueHair),
    (0x8, PassId::OpaqueFur),
    (0x8, PassId::OpaqueForward1),
    (0xa, PassId::Water),
    (0xb, PassId::WaterDecal),
    (0xc, PassId::Water),
    (0xd, PassId::UnsortedTranslucency),
    (0xd, PassId::Translucency),
    (0xe, PassId::TransparentDecals),
    (0xe, PassId::SkyModels),
    (0xe, PassId::UnsortedTranslucency),
    (0xe, PassId::Translucency),
    (0xf, PassId::UnsortedTranslucency),
    (0xf, PassId::Translucency),
    (0x9, PassId::OpaqueForward2),
    (0x9, PassId::OpaqueHair),
    (0x9, PassId::OpaqueFur),
    (0x9, PassId::OpaqueForward1),
    (0x10, PassId::LensFlares),
    (0x11, PassId::AfterDofUnsortedTranslucency),
    (0x11, PassId::AfterDofTransparentDecals),
    (0x11, PassId::AfterDofTranslucency),
    (0x11, PassId::LensFlares),
    (0x12, PassId::Outline),
    (0x12, PassId::ScreenParticles),
    (0x14, PassId::OutlineHQ),
];

/// The grids and ctx fields the factory leaves behind for one variant.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct PassTables {
    /// The variant the tables were built for.
    pub variant: PassVariant,
    /// `pass+0x9fc` per pass id.
    pub masks: [u32; PASS_COUNT],
    /// Grid A at `ctx+0x10`: `cells[type * 15 + bit]` is the pass list of
    /// that cell in append order.
    pub grid_a: Vec<Vec<PassId>>,
    /// The all-passes list at `ctx+0x14c0`, head first.
    pub all_passes: Vec<PassId>,
    /// `pass+0xa0c`: the pass is in the all-passes list.
    pub registered: [bool; PASS_COUNT],
    /// Grid B at `ctx+0x9e8`: `family_slots[family][slot]`.
    pub family_slots: Vec<Vec<Option<PassId>>>,
    /// `ctx+0x1468 + family*4`: the slot count per family.
    pub family_counts: [u32; PASS_TYPE_COUNT],
    /// `ctx+0x14c8` (Translucency).
    pub ctx_14c8: Option<PassId>,
    /// `ctx+0x14d0` (Lens Flares, `0x141e6cee5`).
    pub ctx_14d0: Option<PassId>,
    /// `ctx+0x14d8` (SkyModels, `0x141e6bb75`).
    pub ctx_14d8: Option<PassId>,
    /// `ctx+0x14e0` (Water).
    pub ctx_14e0: Option<PassId>,
}

impl PassTables {
    /// Run the factory for `variant`. The `+0x9fc` mask starts at 0: the base
    /// initializer `FUN_141f529b0` zeroes the `0x9f8` qword (mask included,
    /// `0x141f529d1`) before every init and always returns 1 (`0x141f529f9`).
    pub fn build(variant: PassVariant) -> Self {
        let mut tables = Self {
            variant,
            masks: [0; PASS_COUNT],
            grid_a: vec![Vec::new(); PASS_TYPE_COUNT * PASS_TYPE_BITS],
            all_passes: Vec::new(),
            registered: [false; PASS_COUNT],
            family_slots: vec![vec![None; FAMILY_SLOTS]; PASS_TYPE_COUNT],
            family_counts: [0; PASS_TYPE_COUNT],
            ctx_14c8: None,
            ctx_14d0: None,
            ctx_14d8: None,
            ctx_14e0: None,
        };
        for pass in PassId::ALL {
            let spec = pass.spec();
            if !spec.created.created_in(variant) {
                continue;
            }
            let mask = spec.type_mask(variant, 0);
            tables.masks[pass.index()] = mask;
            // The four `stored_at` writes: Translucency (`ctx+0x14c8`,
            // `0x141e6c34d`), Water (`ctx+0x14e0`, `0x141e6ca41`), SkyModels
            // (`ctx+0x14d8`, `0x141e6bb75`) and Lens Flares (`ctx+0x14d0`,
            // `0x141e6cee5`) are all unconditional — the base initializer
            // `FUN_141f529b0` before each init always returns 1
            // (`0x141f529f9`).
            match spec.stored_at {
                Some(0x14c8) => tables.ctx_14c8 = Some(pass),
                Some(0x14d0) => tables.ctx_14d0 = Some(pass),
                Some(0x14d8) => tables.ctx_14d8 = Some(pass),
                Some(0x14e0) => tables.ctx_14e0 = Some(pass),
                _ => {}
            }
        }
        for (pass_type, pass) in REGISTRATIONS {
            // A pass the variant did not create is the client's null
            // pointer: `FUN_141e6b970` returns before touching anything.
            if pass.spec().created.created_in(variant) {
                tables.register(pass_type, pass);
            }
        }
        for (family, pass) in FAMILY_SLOT_APPENDS {
            if pass.spec().created.created_in(variant) {
                let family = family as usize;
                let slot = tables.family_counts[family] as usize;
                tables.family_slots[family][slot] = Some(pass);
                tables.family_counts[family] += 1;
            }
        }
        tables
    }

    /// `FUN_141e6b970(ctx, type, pass)` (`0x141e6b970`): link the pass into
    /// the all-passes list once (`+0xa0c` gate, `0x141e6b97f`; head push `0x141e6b9af`), then append it
    /// to grid A cell `[type][bit]` for every bit `bit < 15` set in its mask.
    pub fn register(&mut self, pass_type: u8, pass: PassId) {
        if !self.registered[pass.index()] {
            self.all_passes.insert(0, pass);
            self.registered[pass.index()] = true;
        }
        let mask = self.masks[pass.index()];
        for bit in 0..PASS_TYPE_BITS as u32 {
            if mask & (1u32 << bit) != 0 {
                let index = pass_type as usize * PASS_TYPE_BITS + bit as usize;
                self.grid_a[index].push(pass);
            }
        }
    }

    /// Grid A cell `[pass type][bit]` in append order.
    pub fn grid_a_cell(&self, pass_type: usize, bit: usize) -> &[PassId] {
        &self.grid_a[pass_type * PASS_TYPE_BITS + bit]
    }

    /// The passes slotted for `family`, in slot order.
    pub fn family_passes(&self, family: usize) -> Vec<PassId> {
        let count = self.family_counts[family] as usize;
        self.family_slots[family][..count]
            .iter()
            .flatten()
            .copied()
            .collect()
    }

    /// `FUN_141e6b0e0(ctx, dc, arg3, family)` (`0x141e6b0e0`): the passes
    /// the family would draw. The begin call `dc->vt[+0x90](dc, ctx+0x1600,
    /// *(f32*)(ctx+0x18d0), *(f32*)(ctx+0x18d4))` — the args are `f32`, loaded
    /// by `movss` (`0x141e6b0fe`, `0x141e6b109`) — happens once before the
    /// loop (`0x141e6b127`) whatever the family holds; a slotted pass is
    /// drawn (`pass->vt[+0x30](pass, dc, arg3, family)`) when its `+0x9f8`
    /// item list head is non-zero (`0x141e6b14f`); the draw call is `0x141e6b164`. `has_items` answers that
    /// for a pass.
    pub fn dispatch_family(
        &self,
        family: usize,
        has_items: impl Fn(PassId) -> bool,
    ) -> Vec<PassId> {
        let count = self.family_counts[family] as usize;
        (0..count)
            .filter_map(|slot| self.family_slots[family][slot])
            .filter(|pass| has_items(*pass))
            .collect()
    }
}

/// The guard of a direct family dispatch in the render-graph master
/// `FUN_141e5e6e0` (section 11).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum MasterGuard {
    /// `(flags >> 0x13) & 1` (`bt $0x13`).
    Bit19Flags,
    /// `ok0`: `F+0x8e8 != 0 && st == 0 && D+0xa8 != -1` and the RT size test
    /// at `0x141e5ee18` when `V+0x1280 != -1` (the whole predicate spans
    /// `0x141e5e7a1..0x141e5ee7b`).
    Ok,
    /// No guard.
    None,
    /// `T != 0x19` (`S+0x15e4`).
    TNot0x19,
}

impl MasterGuard {
    /// Whether the dispatch runs.
    pub const fn holds(self, flags: u64, ok: bool, t: u32) -> bool {
        match self {
            Self::Bit19Flags => (flags >> 0x13) & 1 != 0,
            Self::Ok => ok,
            Self::None => true,
            Self::TNot0x19 => t != 0x19,
        }
    }
}

/// One direct `FUN_141e6b0e0(X, C, arg, family)` call of the master.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct MasterDispatch {
    /// The chain order.
    pub order: u8,
    /// The `call` instruction address.
    pub call_site: u64,
    /// The family (`%r9d` immediate).
    pub family: u8,
    /// The guard.
    pub guard: MasterGuard,
    /// The render-target bind `(vt+0x380)` that precedes it.
    pub target_bind: &'static str,
}

/// The eleven direct family dispatches of `FUN_141e5e6e0`, in chain order
/// (the `%r9d` immediates sit at `call_site - 7`; family 1 uses
/// `mov r9d, %esi`).
pub const MASTER_DIRECT_DISPATCHES: [MasterDispatch; 11] = [
    MasterDispatch {
        order: 1,
        call_site: 0x141e5f357,
        family: 0x1,
        guard: MasterGuard::Bit19Flags,
        target_bind: "(C, V+0x1250, V+0x1288, 6) @0x141e5f31b",
    },
    MasterDispatch {
        order: 2,
        call_site: 0x141e5f3f1,
        family: 0x4,
        guard: MasterGuard::Ok,
        target_bind: "(C, stack copy of *(V+0x1280), V+0x1288, 1) @0x141e5f38d, then (vt+0x200)(C, dev+0x68)",
    },
    MasterDispatch {
        order: 3,
        call_site: 0x141e5fb6f,
        family: 0x2,
        guard: MasterGuard::Bit19Flags,
        target_bind: "(C, V+0x1250, V+0x1288, 6) @0x141e5fb10",
    },
    MasterDispatch {
        order: 4,
        call_site: 0x141e5fbdc,
        family: 0x3,
        guard: MasterGuard::Bit19Flags,
        target_bind: "same as order 3",
    },
    MasterDispatch {
        order: 5,
        call_site: 0x141e5fcde,
        family: 0x5,
        guard: MasterGuard::Ok,
        target_bind: "(C, stack copy of *(V+0x1280), V+0x1288, 1) @0x141e5fc7a",
    },
    MasterDispatch {
        order: 6,
        call_site: 0x141e5fd38,
        family: 0x6,
        guard: MasterGuard::None,
        target_bind: "(C, 0, V+0x1288, 0) @0x141e5fd1b",
    },
    MasterDispatch {
        order: 7,
        call_site: 0x141e5fe81,
        family: 0x7,
        guard: MasterGuard::Bit19Flags,
        target_bind: "(C, V+0x1250, V+0x1288, 3) @0x141e5fd8a + scratch V+0x12d0",
    },
    MasterDispatch {
        order: 8,
        call_site: 0x141e6035f,
        family: 0x8,
        guard: MasterGuard::TNot0x19,
        target_bind: "(C, V+0x12b0, V+0x1288, 1) @0x141e60342",
    },
    MasterDispatch {
        order: 9,
        call_site: 0x141e605d1,
        family: 0xe,
        guard: MasterGuard::TNot0x19,
        target_bind: "(C, V+0x12b0, V+0x1288, 1) @0x141e605b4",
    },
    MasterDispatch {
        order: 10,
        call_site: 0x141e60691,
        family: 0x9,
        guard: MasterGuard::Ok,
        target_bind: "(C, stack copy of *(V+0x1280), V+0x1288, 1) @0x141e6062d, then (vt+0x200)(C, dev+0x68) @0x141e60678",
    },
    MasterDispatch {
        order: 11,
        call_site: 0x141e60705,
        family: 0x10,
        guard: MasterGuard::TNot0x19,
        target_bind: "(C, V+0x12b0, V+0x1288, 1) @0x141e606e8",
    },
];

/// The families the master dispatches directly, in chain order, for the
/// frame's `flags` (`S+0x15d8`), `ok0` and `T` (`S+0x15e4`).
pub fn master_direct_families(flags: u64, ok: bool, t: u32) -> Vec<u8> {
    MASTER_DIRECT_DISPATCHES
        .iter()
        .filter(|dispatch| dispatch.guard.holds(flags, ok, t))
        .map(|dispatch| dispatch.family)
        .collect()
}

/// One indirect family dispatch of the master: the callee walks the family
/// itself; the families are the ones the spec reads in the callee.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct IndirectDispatch {
    /// The `call` instruction address.
    pub call_site: u64,
    /// The callee.
    pub callee: u64,
    /// The families the callee dispatches.
    pub families: &'static [u8],
    /// The guard, as read.
    pub guard: &'static str,
}

/// The indirect dispatches of `FUN_141e5e6e0`, in chain order (section 11).
pub const MASTER_INDIRECT_DISPATCHES: [IndirectDispatch; 5] = [
    IndirectDispatch {
        call_site: 0x141e5f2c1,
        callee: 0x141d49f90,
        families: &[0x0],
        guard: "always",
    },
    IndirectDispatch {
        call_site: 0x141e5fb45,
        callee: 0x141d4d900,
        families: &[0x1, 0x2, 0x3, 0xe],
        guard: "always",
    },
    IndirectDispatch {
        call_site: 0x141e60386,
        callee: 0x141d4ed00,
        families: &[0xa, 0xb, 0xc],
        guard: "*(X+0x14e0) != 0 && *(*(X+0x14e0)+0xa10) != 0",
    },
    IndirectDispatch {
        call_site: 0x141e6058a,
        callee: 0x141e5d740,
        families: &[0xd],
        guard: "T != 0x19 && func_141b2be10() >= 3",
    },
    IndirectDispatch {
        call_site: 0x141e60856,
        callee: 0x141e60a00,
        families: &[0x11, 0x12, 0x14],
        guard: "st == 0 && local_5e2 != 0",
    },
];

/// The families no dispatcher of the master reaches (crossref of
/// `0x141e6b0e0`: 8 callers; `FUN_141e5d9e0` / `FUN_141e5dc80` carry 1, 2,
/// 3, 8 and one memory-loaded family).
pub const UNDISPATCHED_FAMILIES: [u8; 2] = [0xf, 0x13];

/// The inputs of the final composite's constant block (`FUN_141df2280`,
/// `0x141df2280`, section 7).
#[derive(Clone, Copy, Debug, PartialEq)]
pub struct CompositeInput {
    /// `settings->vt[+0x448](settings)`: the gamma flag.
    pub gamma: bool,
    /// `param_9`: the HDR request; `hdr = gamma ? hdr_request : 0`.
    pub hdr_request: bool,
    /// `*(f32*)(sc+0x7fc)`.
    pub sc_7fc: f32,
    /// `*(f32*)(sc+0x800)`.
    pub sc_800: f32,
    /// `*(f32*)(sc+0x804)`.
    pub sc_804: f32,
    /// `*(u32*)(sc+0x80c)`.
    pub sc_80c: u32,
    /// `*(byte*)(sc+0x81c)`.
    pub sc_81c: u8,
    /// HDR only: the `u32` read at `tmp+0x28` of the
    /// `settings->vt[+0x458](settings, tmp)` block — block offset `+0x58`
    /// (`0x141df2679`).
    pub hdr_tmp_58: u32,
    /// HDR only: the `u32` read at `tmp+0x30` of the same block — block
    /// offset `+0x60` (`0x141df2683`).
    pub hdr_tmp_60: u32,
    /// HDR only: the `u32` `settings->vt[+0x450](settings)` returns.
    pub setting_450: u32,
    /// The eight stack bytes `cb+0x28..+0x2f` the client copies without
    /// writing (`FUN_141deebd0` zeroes `+0x00..+0x27` only).
    pub stack_tail: [u32; 2],
}

impl CompositeInput {
    /// `hdr = gamma ? hdr_request : 0`.
    pub const fn hdr(self) -> bool {
        self.gamma && self.hdr_request
    }
}

/// `2.2f` (`_DAT_143281138`).
pub const COMPOSITE_2_2: f32 = f32::from_bits(0x400c_cccd);

/// The 0x30-byte constant block `FUN_141df2280` writes (`sc` = the scene
/// object): twelve little-endian dwords. `FUN_141deebd0` zeroes `+0x00..+0x27`
/// first (`0x141df2632`), so every dword the variant does not write is 0,
/// except the tail `+0x28..+0x2f`, which is `input.stack_tail`.
pub fn composite_constant_block(input: &CompositeInput) -> [u32; 12] {
    let mut block = [0u32; 12];
    block[10] = input.stack_tail[0];
    block[11] = input.stack_tail[1];
    if !input.hdr() {
        if !input.gamma {
            // `0x141df2706`, `0x141df272d`, `0x141df271b`
            block[0] = input.sc_800.to_bits();
            block[1] = input.sc_804.to_bits();
            block[2] = (COMPOSITE_2_2 / input.sc_7fc).to_bits();
        } else {
            // `0x141df26ef` (0.0), `0x141df272d` (1.0), `0x141df26ea` (1.0 / 2.2)
            block[0] = 0;
            block[1] = 1.0f32.to_bits();
            block[2] = (1.0f32 / COMPOSITE_2_2).to_bits();
        }
        // `0x141df2728`, `0x141df2732`, `0x141df2739`
        block[3] = input.sc_80c;
        block[5] = 1.0f32.to_bits();
        block[6] = 1.0f32.to_bits();
    } else {
        // `0x141df2667`, `0x141df267e`, `0x141df2697`, `0x141df2674`
        block[0] = 0;
        block[1] = 1.0f32.to_bits();
        block[2] = 1.0f32.to_bits();
        block[3] = input.sc_80c;
        // `0x141df2688`, `0x141df268d`, `0x141df2692`
        block[4] = input.hdr_tmp_60;
        block[5] = input.hdr_tmp_58;
        block[6] = input.hdr_tmp_58;
        if input.sc_81c == 0 {
            // `0x141df26a0` (125.0), `0x141df26a7` (0)
            block[6] = 125.0f32.to_bits();
            block[4] = 0;
        }
        // `0x141df26c2`: 1 when `vt[+0x450]() - 0x18 < 2`
        if input.setting_450.wrapping_sub(0x18) < 2 {
            block[7] = 1;
        }
    }
    block
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn passes_names_decode_from_the_xor8_pages() {
        let expected = [
            "SkyModels",
            "Outline",
            "OutlineHQ",
            "Screen Particles",
            "WireFrame",
            "Opaque Particle",
            "Opaque Ribbons",
            "Fog Density Particles",
            "Unsorted Translucency",
            "After DOF Unsorted Translucency",
            "Opaque Hair",
            "Opaque Fur",
            "Translucency",
            "Opaque Decals",
            "Transparent Decals",
            "Depth Prepass",
            "Standard Opaque",
            "Fake Trans Opaque",
            "Opaque Forward",
            "Opaque Forward",
            "Water",
            "Water Decal",
            "Background Opaque",
            "After DOF Translucency",
            "After DOF Transparent Decals",
            "Deferred Material Effects",
            "Lens Flares",
            "Toon Outlines",
            "Unknown",
            "Unknown",
        ];
        for (page, name) in NAME_PAGES.iter().zip(expected) {
            assert_eq!(page.flag, 1, "page 0x{:x}", page.address);
            assert_eq!(
                page.length as usize,
                page.encoded.len(),
                "page 0x{:x}",
                page.address
            );
            assert_eq!(
                decode_name_page(page).as_deref(),
                Some(name),
                "page 0x{:x}",
                page.address
            );
        }
        // The catalogue's pages are the first 28, in factory order.
        for (index, spec) in PASSES.iter().enumerate() {
            assert_eq!(spec.page, &NAME_PAGES[index], "{}", spec.name);
            assert_eq!(spec.page.name_address(), spec.page.address + 0xc);
        }
        // The two deferred batch closures both decode to `Unknown`.
        assert_eq!(NAME_PAGES[28].address, 0x143a6c678);
        assert_eq!(NAME_PAGES[29].address, 0x143a6c690);
        assert_eq!(
            decode_name_page(&NAME_PAGES[28]).as_deref(),
            Some("Unknown")
        );
        assert_eq!(
            decode_name_page(&NAME_PAGES[29]).as_deref(),
            Some("Unknown")
        );
        assert_ne!(NAME_PAGES[28].key, NAME_PAGES[29].key);
        // The decode is the client's loop: `name[i] ^= key[i & 7]`, `len & 0xffffff`.
        assert_eq!(
            decode_xor8_name(&[1, 2, 3, 4, 5, 6, 7, 8], 9, &[1, 2, 3, 4, 5, 6, 7, 8, 1]),
            vec![0; 9]
        );
        assert_eq!(decode_xor8_name(&[0xff; 8], 9, &[0; 9]), vec![0xff; 9]);
        assert_eq!(
            decode_xor8_name(&[0xff; 8], 0x0100_0003, &[1, 2, 3, 4]),
            vec![0xfe, 0xfd, 0xfc]
        );
        assert_eq!(
            decode_name_page(&NamePage {
                length: 10,
                ..NAME_PAGES[0]
            }),
            None
        );
        assert_eq!(
            decode_name_page(&NamePage {
                length: 5,
                ..NAME_PAGES[0]
            })
            .as_deref(),
            Some("SkyMo")
        );
    }

    #[test]
    fn passes_catalogue_matches_the_factory_order_sizes_and_masks() {
        let pages: Vec<u64> = PASSES.iter().map(|spec| spec.page.address).collect();
        assert_eq!(pages[0], 0x143a6c2e8);
        assert_eq!(pages[13], 0x143a6c478);
        assert_eq!(pages[27], 0x143a6c640);
        let sizes: Vec<usize> = PASSES.iter().map(|spec| spec.size).collect();
        assert_eq!(
            sizes,
            vec![
                0xa20, 0xaa8, 0xaa8, 0xa70, 0xa78, 0xd48, 0xd48, 0xd48, 0xa30, 0xa30, 0xa20, 0xa20,
                0xa70, 0x4420, 0x1a40, 0xa78, 0xa78, 0xa88, 0xa78, 0xa78, 0xa20, 0x24b8, 0xa78,
                0xa70, 0x1a40, 0xc48, 0xa38, 0xa18
            ]
        );
        assert_eq!(PassId::SkyModels.spec().stored_at, Some(0x14d8));
        assert_eq!(PassId::Translucency.spec().stored_at, Some(0x14c8));
        assert_eq!(PassId::Water.spec().stored_at, Some(0x14e0));
        assert_eq!(PassId::LensFlares.spec().stored_at, Some(0x14d0));
        assert_eq!(
            PASSES
                .iter()
                .filter(|spec| spec.stored_at.is_some())
                .count(),
            4
        );
        assert_eq!(
            PassId::Water.spec().construction,
            Construction::Stamped {
                vtable: 0x14333b0b0
            }
        );
        assert_eq!(
            PassId::OutlineHQ.spec().construction,
            Construction::Ctor {
                function: 0x141e65550,
                vtable: 0x14333b290
            }
        );
        assert_eq!(
            PassId::BackgroundOpaque.spec().construction,
            Construction::Ctor {
                function: 0x141e65500,
                vtable: 0x14333b0e8
            }
        );
        assert_eq!(
            PassId::OpaqueDecals.spec().construction,
            Construction::Stamped {
                vtable: 0x14333b158
            }
        );

        // The init writes, read in the init bodies.
        assert_eq!(PassId::SkyModels.spec().init_mask, Some(MaskWrite::Or(0x8)));
        assert_eq!(
            PassId::Outline.spec().init_mask,
            Some(MaskWrite::Or(0x2603))
        );
        assert_eq!(
            PassId::OutlineHQ.spec().init_mask,
            Some(MaskWrite::Or(0x2603))
        );
        assert_eq!(
            PassId::ScreenParticles.spec().init_mask,
            Some(MaskWrite::Set(0x10))
        );
        assert_eq!(
            PassId::WireFrame.spec().init_mask,
            Some(MaskWrite::Set(0x3))
        );
        assert_eq!(
            PassId::UnsortedTranslucency.spec().init_mask,
            Some(MaskWrite::Or(0x6d3))
        );
        assert_eq!(
            PassId::AfterDofUnsortedTranslucency.spec().init_mask,
            Some(MaskWrite::Or(0x6d3))
        );
        assert_eq!(
            PassId::Translucency.spec().init_mask,
            Some(MaskWrite::Or(0x6d3))
        );
        assert_eq!(
            PassId::AfterDofTranslucency.spec().init_mask,
            Some(MaskWrite::Or(0x6d3))
        );
        assert_eq!(
            PassId::OpaqueHair.spec().init_mask,
            Some(MaskWrite::Or(0x200))
        );
        assert_eq!(
            PassId::OpaqueFur.spec().init_mask,
            Some(MaskWrite::Or(0x400))
        );
        assert_eq!(
            PassId::OpaqueDecals.spec().init_mask,
            Some(MaskWrite::Or(0x67))
        );
        assert_eq!(
            PassId::TransparentDecals.spec().init_mask,
            Some(MaskWrite::Or(0x20))
        );
        assert_eq!(
            PassId::AfterDofTransparentDecals.spec().init_mask,
            Some(MaskWrite::Or(0x20))
        );
        assert_eq!(PassId::Water.spec().init_mask, Some(MaskWrite::Set(0x4000)));
        assert_eq!(
            PassId::WaterDecal.spec().init_mask,
            Some(MaskWrite::Or(0x47))
        );
        assert_eq!(
            PassId::DeferredMaterialEffects.spec().init_mask,
            Some(MaskWrite::Or(0x800))
        );
        assert_eq!(
            PassId::LensFlares.spec().init_mask,
            Some(MaskWrite::Set(0x1000))
        );
        assert_eq!(
            PassId::ToonOutlines.spec().init_mask,
            Some(MaskWrite::Set(0x1))
        );
        for pass in [
            PassId::OpaqueParticle,
            PassId::OpaqueRibbons,
            PassId::FogDensityParticles,
            PassId::DepthPrepass,
            PassId::StandardOpaque,
            PassId::FakeTransOpaque,
        ] {
            assert_eq!(pass.spec().init_mask, None, "{}", pass);
        }

        // The factory writes, with the three `ctx+0x18f0` variants.
        let masks = |variant: PassVariant| -> Vec<u32> {
            PassId::ALL
                .iter()
                .map(|pass| pass.spec().type_mask(variant, 0))
                .collect()
        };
        let other = masks(PassVariant::Other);
        assert_eq!(other[PassId::OpaqueParticle.index()], 0x10);
        assert_eq!(other[PassId::OpaqueRibbons.index()], 0x80);
        assert_eq!(other[PassId::FogDensityParticles.index()], 0x10);
        assert_eq!(other[PassId::DepthPrepass.index()], 0x2);
        assert_eq!(other[PassId::StandardOpaque.index()], 0x603);
        assert_eq!(other[PassId::FakeTransOpaque.index()], 0x681);
        assert_eq!(other[PassId::OpaqueForward1.index()], 0x2000);
        assert_eq!(other[PassId::OpaqueForward2.index()], 0x2000);
        assert_eq!(other[PassId::BackgroundOpaque.index()], 0x4);
        assert_eq!(other[PassId::Water.index()], 0x4000);
        assert_eq!(other[PassId::SkyModels.index()], 0x8);
        assert_eq!(other[PassId::LensFlares.index()], 0x1000);
        assert_eq!(
            masks(PassVariant::Variant1)[PassId::StandardOpaque.index()],
            0x2607
        );
        assert_eq!(
            masks(PassVariant::Variant2)[PassId::StandardOpaque.index()],
            0x7
        );
        // The `|=` writes start from the base value (always 0 in the
        // client); a non-zero base pins Or against Set.
        assert_eq!(
            PassId::Outline
                .spec()
                .type_mask(PassVariant::Other, 0xff_0000),
            0xff_2603
        );
        assert_eq!(
            PassId::DepthPrepass
                .spec()
                .type_mask(PassVariant::Other, 0xff_0000),
            0x2
        );
        assert_eq!(PassVariant::from_ctx_field(1), PassVariant::Variant1);
        assert_eq!(PassVariant::from_ctx_field(2), PassVariant::Variant2);
        assert_eq!(PassVariant::from_ctx_field(0), PassVariant::Other);
        assert_eq!(PassVariant::from_ctx_field(-1), PassVariant::Other);
        assert!(!PassId::OpaqueForward1
            .spec()
            .created
            .created_in(PassVariant::Variant1));
        assert!(!PassId::BackgroundOpaque
            .spec()
            .created
            .created_in(PassVariant::Variant2));
        assert!(PassId::BackgroundOpaque
            .spec()
            .created
            .created_in(PassVariant::Other));
    }

    #[test]
    fn passes_grid_a_is_filled_by_the_41_registrations() {
        assert_eq!(REGISTRATIONS.len(), 41);
        assert_eq!(REGISTRATIONS[0], (0, PassId::FogDensityParticles));
        assert_eq!(REGISTRATIONS[14], (7, PassId::OpaqueDecals));
        assert_eq!(REGISTRATIONS[21], (0xa, PassId::Water));
        assert_eq!(REGISTRATIONS[36], (0x10, PassId::LensFlares));
        assert_eq!(REGISTRATIONS[40], (0x11, PassId::LensFlares));

        let tables = PassTables::build(PassVariant::Other);
        assert_eq!(tables.grid_a.len(), 21 * 15);
        // `FUN_141e6b970` appends per mask bit: Fog Density Particles (0x10)
        // under type 0 lands in cell [0][4] only.
        assert_eq!(tables.grid_a_cell(0, 4), [PassId::FogDensityParticles]);
        for bit in 0..15 {
            if bit != 4 {
                assert!(tables.grid_a_cell(0, bit).is_empty(), "bit {}", bit);
            }
            if bit != 1 {
                assert!(
                    tables.grid_a_cell(1, bit).is_empty()
                        || !tables.grid_a_cell(1, bit).contains(&PassId::DepthPrepass),
                    "bit {}",
                    bit
                );
            }
        }
        assert_eq!(
            tables.grid_a_cell(1, 1),
            [
                PassId::DepthPrepass,
                PassId::StandardOpaque,
                PassId::Outline,
                PassId::OutlineHQ,
                PassId::WireFrame,
                PassId::OpaqueDecals
            ]
        );
        assert_eq!(
            tables.grid_a_cell(1, 0),
            [
                PassId::StandardOpaque,
                PassId::ToonOutlines,
                PassId::FakeTransOpaque,
                PassId::Outline,
                PassId::OutlineHQ,
                PassId::WireFrame,
                PassId::OpaqueDecals
            ]
        );
        assert_eq!(
            tables.grid_a_cell(1, 2),
            [PassId::BackgroundOpaque, PassId::OpaqueDecals]
        );
        assert_eq!(tables.grid_a_cell(1, 3), [PassId::SkyModels]);
        assert_eq!(
            tables.grid_a_cell(1, 4),
            [PassId::ScreenParticles, PassId::OpaqueParticle]
        );
        assert_eq!(
            tables.grid_a_cell(1, 7),
            [PassId::FakeTransOpaque, PassId::OpaqueRibbons]
        );
        assert_eq!(
            tables.grid_a_cell(1, 9),
            [
                PassId::StandardOpaque,
                PassId::FakeTransOpaque,
                PassId::Outline,
                PassId::OutlineHQ
            ]
        );
        assert_eq!(
            tables.grid_a_cell(1, 10),
            [
                PassId::StandardOpaque,
                PassId::FakeTransOpaque,
                PassId::Outline,
                PassId::OutlineHQ
            ]
        );
        assert_eq!(
            tables.grid_a_cell(1, 13),
            [PassId::Outline, PassId::OutlineHQ]
        );
        assert_eq!(tables.grid_a_cell(7, 5), [PassId::OpaqueDecals]);
        assert_eq!(
            tables.grid_a_cell(8, 9),
            [PassId::OpaqueHair, PassId::Outline, PassId::OutlineHQ]
        );
        assert_eq!(
            tables.grid_a_cell(8, 10),
            [PassId::OpaqueFur, PassId::Outline, PassId::OutlineHQ]
        );
        assert_eq!(
            tables.grid_a_cell(8, 13),
            [
                PassId::OpaqueForward1,
                PassId::OpaqueForward2,
                PassId::Outline,
                PassId::OutlineHQ
            ]
        );
        assert_eq!(tables.grid_a_cell(10, 14), [PassId::Water]);
        assert_eq!(tables.grid_a_cell(11, 6), [PassId::WaterDecal]);
        assert_eq!(
            tables.grid_a_cell(13, 4),
            [PassId::UnsortedTranslucency, PassId::Translucency]
        );
        assert_eq!(
            tables.grid_a_cell(14, 11),
            [PassId::DeferredMaterialEffects]
        );
        assert_eq!(tables.grid_a_cell(14, 5), [PassId::TransparentDecals]);
        assert_eq!(
            tables.grid_a_cell(14, 0),
            [
                PassId::WireFrame,
                PassId::UnsortedTranslucency,
                PassId::Translucency,
                PassId::Outline,
                PassId::OutlineHQ
            ]
        );
        assert_eq!(tables.grid_a_cell(14, 3), [PassId::SkyModels]);
        assert_eq!(
            tables.grid_a_cell(15, 0),
            [PassId::UnsortedTranslucency, PassId::Translucency]
        );
        assert_eq!(tables.grid_a_cell(16, 12), [PassId::LensFlares]);
        assert_eq!(
            tables.grid_a_cell(17, 0),
            [
                PassId::AfterDofUnsortedTranslucency,
                PassId::AfterDofTranslucency
            ]
        );
        assert_eq!(
            tables.grid_a_cell(17, 5),
            [PassId::AfterDofTransparentDecals]
        );
        assert_eq!(tables.grid_a_cell(17, 12), [PassId::LensFlares]);
        // Cells for types 2-6, 9, 0xc, 0x12-0x14 are never written.
        for pass_type in [2, 3, 4, 5, 6, 9, 0xc, 0x12, 0x13, 0x14] {
            for bit in 0..15 {
                assert!(
                    tables.grid_a_cell(pass_type, bit).is_empty(),
                    "type {} bit {}",
                    pass_type,
                    bit
                );
            }
        }
        // One link per set mask bit per registration: 132 with every pass
        // created; `== 1` drops the two Opaque Forward passes and Background
        // Opaque (-3) and gives Standard Opaque two more bits (+2); `== 2`
        // drops Background Opaque (-1) and one Standard Opaque bit (-1).
        let links = |tables: &PassTables| tables.grid_a.iter().map(Vec::len).sum::<usize>();
        assert_eq!(links(&tables), 132);
        assert_eq!(links(&PassTables::build(PassVariant::Variant1)), 131);
        assert_eq!(links(&PassTables::build(PassVariant::Variant2)), 130);
        // The all-passes list is a head push at first registration: the
        // last pass registered first (After DOF Transparent Decals, type
        // 0x11) is the head, Fog Density Particles (type 0) the tail.
        assert_eq!(tables.all_passes.len(), 28);
        assert_eq!(tables.all_passes[0], PassId::AfterDofTransparentDecals);
        assert_eq!(tables.all_passes[1], PassId::AfterDofTranslucency);
        assert_eq!(tables.all_passes[27], PassId::FogDensityParticles);
        assert!(tables.registered.iter().all(|flag| *flag));
        assert_eq!(
            PassTables::build(PassVariant::Variant1).all_passes.len(),
            25
        );
        assert_eq!(
            PassTables::build(PassVariant::Variant2).all_passes.len(),
            27
        );
    }

    #[test]
    fn passes_grid_b_slots_in_factory_order() {
        let tables = PassTables::build(PassVariant::Other);
        let names = |family: usize| -> Vec<&'static str> {
            tables
                .family_passes(family)
                .iter()
                .map(|pass| pass.name())
                .collect()
        };
        assert_eq!(names(0), ["Fog Density Particles"]);
        assert_eq!(
            names(1),
            [
                "Depth Prepass",
                "Standard Opaque",
                "WireFrame",
                "Opaque Particle",
                "Opaque Ribbons"
            ]
        );
        assert_eq!(names(2), ["Fake Trans Opaque"]);
        assert_eq!(
            names(3),
            ["Background Opaque", "SkyModels", "Toon Outlines"]
        );
        assert_eq!(names(4), ["Standard Opaque", "Opaque Forward"]);
        assert_eq!(
            names(5),
            [
                "Opaque Particle",
                "Background Opaque",
                "Toon Outlines",
                "Opaque Ribbons",
                "Fake Trans Opaque"
            ]
        );
        assert_eq!(names(6), ["Transparent Decals", "Opaque Decals"]);
        assert_eq!(names(7), ["Opaque Decals"]);
        assert_eq!(
            names(8),
            [
                "Opaque Forward",
                "Deferred Material Effects",
                "Opaque Hair",
                "Opaque Fur",
                "Opaque Forward"
            ]
        );
        assert_eq!(
            names(9),
            [
                "Opaque Forward",
                "Opaque Hair",
                "Opaque Fur",
                "Opaque Forward"
            ]
        );
        assert_eq!(names(10), ["Water"]);
        assert_eq!(names(11), ["Water Decal"]);
        assert_eq!(names(12), ["Water"]);
        assert_eq!(names(13), ["Unsorted Translucency", "Translucency"]);
        assert_eq!(
            names(14),
            [
                "Transparent Decals",
                "SkyModels",
                "Unsorted Translucency",
                "Translucency"
            ]
        );
        assert_eq!(names(15), ["Unsorted Translucency", "Translucency"]);
        assert_eq!(names(16), ["Lens Flares"]);
        assert_eq!(
            names(17),
            [
                "After DOF Unsorted Translucency",
                "After DOF Transparent Decals",
                "After DOF Translucency",
                "Lens Flares"
            ]
        );
        assert_eq!(names(18), ["Outline", "Screen Particles"]);
        assert!(names(19).is_empty());
        assert_eq!(names(20), ["OutlineHQ"]);
        assert_eq!(
            tables.family_counts,
            [1, 5, 1, 3, 2, 5, 2, 1, 5, 4, 1, 1, 1, 2, 4, 2, 1, 4, 2, 0, 1]
        );
        assert_eq!(tables.ctx_14c8, Some(PassId::Translucency));
        assert_eq!(tables.ctx_14d0, Some(PassId::LensFlares));
        assert_eq!(tables.ctx_14d8, Some(PassId::SkyModels));
        assert_eq!(tables.ctx_14e0, Some(PassId::Water));

        // The conditional slots follow the variant: `== 1` has neither
        // Opaque Forward pass nor Background Opaque; `== 2` keeps the Opaque
        // Forward passes and lacks Background Opaque.
        let variant1 = PassTables::build(PassVariant::Variant1);
        assert_eq!(
            variant1.family_counts,
            [1, 5, 1, 2, 1, 4, 2, 1, 3, 2, 1, 1, 1, 2, 4, 2, 1, 4, 2, 0, 1]
        );
        assert_eq!(variant1.family_passes(4), [PassId::StandardOpaque]);
        assert_eq!(
            variant1.family_passes(8),
            [
                PassId::DeferredMaterialEffects,
                PassId::OpaqueHair,
                PassId::OpaqueFur
            ]
        );
        assert_eq!(
            variant1.family_passes(9),
            [PassId::OpaqueHair, PassId::OpaqueFur]
        );
        assert_eq!(
            variant1.family_passes(3),
            [PassId::SkyModels, PassId::ToonOutlines]
        );
        let variant2 = PassTables::build(PassVariant::Variant2);
        assert_eq!(
            variant2.family_counts,
            [1, 5, 1, 2, 2, 4, 2, 1, 5, 4, 1, 1, 1, 2, 4, 2, 1, 4, 2, 0, 1]
        );
        assert_eq!(
            variant2.family_passes(3),
            [PassId::SkyModels, PassId::ToonOutlines]
        );
        assert_eq!(
            variant2.family_passes(8),
            [
                PassId::OpaqueForward2,
                PassId::DeferredMaterialEffects,
                PassId::OpaqueHair,
                PassId::OpaqueFur,
                PassId::OpaqueForward1
            ]
        );
        assert_eq!(variant1.all_passes.len(), 25);
        assert_eq!(variant2.all_passes.len(), 27);
    }

    #[test]
    fn passes_dispatch_family_draws_slotted_passes_with_items() {
        let tables = PassTables::build(PassVariant::Other);
        let full = |_: PassId| true;
        assert_eq!(
            tables.dispatch_family(1, full),
            [
                PassId::DepthPrepass,
                PassId::StandardOpaque,
                PassId::WireFrame,
                PassId::OpaqueParticle,
                PassId::OpaqueRibbons
            ]
        );
        let only = |pass: PassId| matches!(pass, PassId::StandardOpaque | PassId::OpaqueRibbons);
        assert_eq!(
            tables.dispatch_family(1, only),
            [PassId::StandardOpaque, PassId::OpaqueRibbons]
        );
        assert!(tables.dispatch_family(1, |_: PassId| false).is_empty());
        assert!(tables.dispatch_family(19, full).is_empty());
        assert_eq!(
            tables.dispatch_family(0xe, full),
            [
                PassId::TransparentDecals,
                PassId::SkyModels,
                PassId::UnsortedTranslucency,
                PassId::Translucency
            ]
        );
        // Standard Opaque is slotted in families 1 and 4 and drawn in both.
        assert_eq!(tables.dispatch_family(4, only), [PassId::StandardOpaque]);
    }

    #[test]
    fn passes_master_direct_dispatch_table_is_pinned() {
        let rows: Vec<(u64, u8)> = MASTER_DIRECT_DISPATCHES
            .iter()
            .map(|dispatch| (dispatch.call_site, dispatch.family))
            .collect();
        assert_eq!(
            rows,
            vec![
                (0x141e5f357, 1),
                (0x141e5f3f1, 4),
                (0x141e5fb6f, 2),
                (0x141e5fbdc, 3),
                (0x141e5fcde, 5),
                (0x141e5fd38, 6),
                (0x141e5fe81, 7),
                (0x141e6035f, 8),
                (0x141e605d1, 0xe),
                (0x141e60691, 9),
                (0x141e60705, 0x10)
            ]
        );
        let guards: Vec<MasterGuard> = MASTER_DIRECT_DISPATCHES
            .iter()
            .map(|dispatch| dispatch.guard)
            .collect();
        assert_eq!(
            guards,
            vec![
                MasterGuard::Bit19Flags,
                MasterGuard::Ok,
                MasterGuard::Bit19Flags,
                MasterGuard::Bit19Flags,
                MasterGuard::Ok,
                MasterGuard::None,
                MasterGuard::Bit19Flags,
                MasterGuard::TNot0x19,
                MasterGuard::TNot0x19,
                MasterGuard::Ok,
                MasterGuard::TNot0x19
            ]
        );
        // Nothing set (and T == 0x19): only the unguarded family 6 runs.
        assert_eq!(master_direct_families(0, false, 0x19), vec![6]);
        // bit 19 alone.
        assert_eq!(
            master_direct_families(1 << 0x13, false, 0x19),
            vec![1, 2, 3, 6, 7]
        );
        // OK alone.
        assert_eq!(master_direct_families(0, true, 0x19), vec![4, 5, 6, 9]);
        // T != 0x19 alone.
        assert_eq!(master_direct_families(0, false, 0), vec![6, 8, 0xe, 0x10]);
        // Everything: all eleven in chain order.
        assert_eq!(
            master_direct_families(1 << 0x13, true, 0),
            vec![1, 4, 2, 3, 5, 6, 7, 8, 0xe, 9, 0x10]
        );
        assert_eq!(
            master_direct_families(1 << 0x13, true, 0x19),
            vec![1, 4, 2, 3, 5, 6, 7, 9]
        );
        assert_eq!(
            master_direct_families(1 << 0x13, false, 0x19),
            vec![1, 2, 3, 6, 7]
        );
        assert_eq!(
            master_direct_families(0, false, 0x1a),
            vec![6, 8, 0xe, 0x10]
        );
        assert!(!master_direct_families(u64::MAX, true, 0).contains(&0xf));
        assert!(!master_direct_families(u64::MAX, true, 0).contains(&0x13));
        assert_eq!(UNDISPATCHED_FAMILIES, [0xf, 0x13]);
        assert_eq!(MASTER_INDIRECT_DISPATCHES.len(), 5);
        assert_eq!(
            MASTER_INDIRECT_DISPATCHES[1].families,
            &[0x1, 0x2, 0x3, 0xe]
        );
    }

    #[test]
    fn passes_composite_constant_block_three_columns() {
        let base = CompositeInput {
            gamma: false,
            hdr_request: false,
            sc_7fc: 2.0,
            sc_800: 0.25,
            sc_804: 0.75,
            sc_80c: 0x1234_5678,
            sc_81c: 1,
            hdr_tmp_58: 0x3f00_0000,
            hdr_tmp_60: 0x3f80_0000,
            setting_450: 0x18,
            stack_tail: [0xdead_beef, 0x0bad_f00d],
        };
        // Column 1: non-HDR, gamma == 0.
        let column1 = composite_constant_block(&base);
        assert_eq!(column1[0], 0.25f32.to_bits());
        assert_eq!(column1[1], 0.75f32.to_bits());
        assert_eq!(column1[2], (2.2f32 / 2.0f32).to_bits());
        assert_eq!(column1[2], 0x3f8c_cccd);
        assert_eq!(COMPOSITE_2_2.to_bits(), 0x400c_cccd);
        assert_eq!(column1[3], 0x1234_5678);
        assert_eq!(column1[4], 0);
        assert_eq!(column1[5], 1.0f32.to_bits());
        assert_eq!(column1[6], 1.0f32.to_bits());
        assert_eq!(column1[7], 0);
        assert_eq!(&column1[8..10], &[0, 0]);
        assert_eq!(&column1[10..], &[0xdead_beef, 0x0bad_f00d]);

        // Column 2: non-HDR, gamma != 0 (hdr stays 0 without the request).
        let column2 = composite_constant_block(&CompositeInput {
            gamma: true,
            ..base
        });
        assert_eq!(column2[0], 0.0f32.to_bits());
        assert_eq!(column2[1], 1.0f32.to_bits());
        assert_eq!(column2[2], (1.0f32 / 2.2f32).to_bits());
        assert_eq!(column2[2], 0x3ee8_ba2e);
        assert_eq!(&column2[3..7], &column1[3..7]);
        assert_eq!(&column2[7..], &column1[7..]);

        // Column 3: HDR (gamma and the request both set).
        let column3 = composite_constant_block(&CompositeInput {
            gamma: true,
            hdr_request: true,
            ..base
        });
        assert_eq!(
            &column3[0..4],
            &[0, 1.0f32.to_bits(), 1.0f32.to_bits(), 0x1234_5678]
        );
        assert_eq!(column3[4], 0x3f80_0000);
        assert_eq!(column3[5], 0x3f00_0000);
        assert_eq!(column3[6], 0x3f00_0000);
        assert_eq!(column3[7], 1);
        assert_eq!(&column3[8..10], &[0, 0]);
        assert_eq!(&column3[10..], &[0xdead_beef, 0x0bad_f00d]);
        // sc+0x81c == 0: +0x18 = 125.0 and +0x10 = 0.
        let hdr = CompositeInput {
            gamma: true,
            hdr_request: true,
            sc_81c: 0,
            ..base
        };
        let flat = composite_constant_block(&hdr);
        assert_eq!(flat[6], 0x42fa_0000);
        assert_eq!(flat[4], 0);
        assert_eq!(&flat[..4], &column3[..4]);
        assert_eq!(flat[5], column3[5]);
        // +0x1c is 1 only for 0x18 and 0x19.
        assert_eq!(
            composite_constant_block(&CompositeInput {
                setting_450: 0x19,
                ..hdr
            })[7],
            1
        );
        assert_eq!(
            composite_constant_block(&CompositeInput {
                setting_450: 0x1a,
                ..hdr
            })[7],
            0
        );
        assert_eq!(
            composite_constant_block(&CompositeInput {
                setting_450: 0x17,
                ..hdr
            })[7],
            0
        );
        assert_eq!(
            composite_constant_block(&CompositeInput {
                setting_450: 0xffff_ffff,
                ..hdr
            })[7],
            0
        );
        assert!(hdr.hdr());
        assert!(!CompositeInput {
            hdr_request: true,
            ..base
        }
        .hdr());
        // gamma == 0 keeps the request out.
        assert_eq!(
            composite_constant_block(&CompositeInput {
                hdr_request: true,
                gamma: false,
                ..base
            }),
            column1
        );
    }
}
