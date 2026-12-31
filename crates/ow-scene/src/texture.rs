//! Decoded scene textures and the scene's texture-slot loader.

use ow_tank::GameData;

use crate::scene::Scene;

/// A decoded texture, ready to be uploaded.
///
/// The 8-bit bytes are RGBA8 because that is what both viewers can take; a
/// format with a half-float form also carries its exact halves in
/// [`SceneTextureLevel::rgba16`]. The source format is kept for the report
/// (`docs/formats/materials.md` has the table of what the install ships).
///
/// `srgb` is the asset's own colour space, read from its **stored format byte**
/// through the client's two tables (`ow_tank::texture::is_srgb_format`: stored
/// byte → renderer format at `0x143356f50`, renderer format → DXGI at
/// `0x14348f500`).
/// It is not inferred from the material and not from the viewer's base-colour
/// heuristic. An sRGB texture is uploaded with an sRGB view format so sampling
/// linearises it; a linear data map (normal, mask, height) is uploaded raw.
///
/// The client's D3D12 resource descriptor (`FUN_1426545d0`) and its texture SRV
/// (`FUN_142653b90`, written by `FUN_14264be60`) both take their DXGI id from
/// that same table, so the asset's DXGI id decides the colour space on both
/// sides. The resource is created from the typeless companion table
/// (`0x14348f730`) when the object's `+0x3c` byte is set, or for a depth format
/// whose `+4` bit 0 is set, but the view still uses the typed id from
/// `0x14348f500`.
#[derive(Debug, Clone)]
pub struct SceneTextureLevel {
    pub mip: u8,
    /// Layer index in the asset's own order. A cube is six consecutive layers;
    /// the cube-face direction mapping is not read.
    pub surface: u16,
    pub width: u16,
    pub height: u16,
    pub rgba: Vec<u8>,
    /// The exact half-float decode, four per pixel (`r, g, b, a`), for the
    /// formats with a half-float form: BC6H, R16G16B16A16_FLOAT and R16_FLOAT.
    /// R16_FLOAT is padded with `(0, 0, 1.0)`. `None` for every 8-bit format
    /// and for R16_UNORM, whose exact value is a unorm word, not a half float.
    pub rgba16: Option<Vec<u16>>,
    /// The exact R16_UNORM words (DXGI 56), one per pixel. `Some` only when the
    /// asset's stored format is R16_UNORM and every word was decoded; `None`
    /// for every other format. These are not half floats and are never put in
    /// [`Self::rgba16`]; an `R16Unorm` upload stages them bit for bit.
    pub r16_unorm: Option<Vec<u16>>,
}

#[derive(Debug, Clone)]
pub struct SceneTexture {
    pub guid: u64,
    pub width: u16,
    pub height: u16,
    /// Mip 0 of surface 0, kept for the viewers' mean/colour checks and for
    /// the existing tests.
    pub rgba: Vec<u8>,
    /// Every decoded subresource, surface-major and mip-minor (the D3D12
    /// subresource order the client copies at `0x141e296a0`). The uploader
    /// writes all of them; the viewer samples layer 0 with the full mip chain.
    pub levels: Vec<SceneTextureLevel>,
    pub mip_count: u8,
    /// The header's `surfaces` byte: the array layer count, or six per cube.
    pub surfaces: u8,
    /// A display name for the report; never parsed to choose a format.
    pub format: String,
    /// The asset's stored engine format byte, exactly as the header carries it
    /// (`ow_tank::texture::Format::from_header` is the read mapping). Zero for
    /// the viewer-generated white/checker textures and the unreadable
    /// stand-in, which have no asset.
    pub format_byte: u8,
    /// The asset's stored format resolves to an sRGB DXGI id ([`Self::decoded`]).
    pub srgb: bool,
}

impl SceneTexture {
    /// A UV checker, for making "no material data" unmistakable: it is visibly
    /// *not* a texture, and it doubles as a UV reference (squares are 8 px on a
    /// 64 px tile, so tiling and seams are readable).
    pub fn uv_checker() -> SceneTexture {
        const N: usize = 64;
        const SQUARE: usize = 8;
        let mut rgba = vec![0u8; N * N * 4];
        for y in 0..N {
            for x in 0..N {
                let dark = ((x / SQUARE) + (y / SQUARE)) % 2 == 0;
                let v = if dark { 90 } else { 190 };
                let at = (y * N + x) * 4;
                rgba[at] = v;
                rgba[at + 1] = v;
                rgba[at + 2] = v;
                rgba[at + 3] = 255;
            }
        }
        SceneTexture {
            guid: 0,
            width: N as u16,
            height: N as u16,
            rgba: rgba.clone(),
            levels: vec![SceneTextureLevel {
                mip: 0,
                surface: 0,
                width: N as u16,
                height: N as u16,
                rgba,
                rgba16: None,
                r16_unorm: None,
            }],
            mip_count: 1,
            surfaces: 1,
            format: "uv checker (no material data)".into(),
            format_byte: 0,
            // Viewer-generated, and its grey squares are authored in sRGB:
            // sampling it as linear would shift them.
            srgb: true,
        }
    }

    /// The 1×1 white slot every untextured draw points at.
    pub fn white() -> SceneTexture {
        SceneTexture {
            guid: 0,
            width: 1,
            height: 1,
            rgba: vec![255, 255, 255, 255],
            levels: vec![SceneTextureLevel {
                mip: 0,
                surface: 0,
                width: 1,
                height: 1,
                rgba: vec![255, 255, 255, 255],
                rgba16: None,
                r16_unorm: None,
            }],
            mip_count: 1,
            surfaces: 1,
            format: "white".into(),
            format_byte: 0,
            srgb: true,
        }
    }

    /// A texture decoded by `ow_tank::texture`, carrying the colour space its
    /// stored format byte names and every level the client copies.
    pub fn decoded(guid: u64, t: &ow_tank::texture::Texture) -> SceneTexture {
        let levels: Vec<SceneTextureLevel> = t
            .levels
            .iter()
            .map(|level| SceneTextureLevel {
                mip: level.mip,
                surface: level.surface,
                width: level.width,
                height: level.height,
                rgba: level.rgba.clone(),
                rgba16: (!level.rgba16.is_empty()).then(|| level.rgba16.clone()),
                r16_unorm: (!level.r16_unorm.is_empty()).then(|| level.r16_unorm.clone()),
            })
            .collect();
        // A hand-built `Texture` (the colour tests) has no level list; keep the
        // single mip-0 view usable.
        let levels = if levels.is_empty() && !t.rgba.is_empty() {
            vec![SceneTextureLevel {
                mip: 0,
                surface: 0,
                width: t.width,
                height: t.height,
                rgba: t.rgba.clone(),
                rgba16: (!t.rgba16.is_empty()).then(|| t.rgba16.clone()),
                r16_unorm: (!t.r16_unorm.is_empty()).then(|| t.r16_unorm.clone()),
            }]
        } else {
            levels
        };
        SceneTexture {
            guid,
            width: t.width,
            height: t.height,
            rgba: t.rgba.clone(),
            levels,
            mip_count: t.mip_count,
            surfaces: t.surfaces,
            format: format!("{:?}", t.format),
            format_byte: t.format_byte,
            srgb: t.is_srgb(),
        }
    }

    /// Whether every decoded level carries exact half floats, so an upload can
    /// use a 16-bit float resource instead of the clamped RGBA8 view.
    ///
    /// The decision is made per asset: `ow_tank::texture` fills `rgba16` for a
    /// whole texture or for none of it (BC6H, R16G16B16A16_FLOAT, R16_FLOAT).
    /// Viewer-generated textures have no levels-with-halves and answer false.
    pub fn has_exact_half(&self) -> bool {
        !self.levels.is_empty() && self.levels.iter().all(|level| level.rgba16.is_some())
    }

    /// Whether every decoded level carries exact R16_UNORM words, so an upload
    /// can use `R16Unorm` instead of the clamped RGBA8 view.
    ///
    /// This is a separate predicate from [`Self::has_exact_half`] on purpose:
    /// an R16_UNORM word is a 16-bit unorm integer, not a half float, so it is
    /// never placed in `rgba16` and `has_exact_half` stays false for it.
    pub fn has_exact_r16_unorm(&self) -> bool {
        !self.levels.is_empty() && self.levels.iter().all(|level| level.r16_unorm.is_some())
    }
}

/// Decode a texture into `scene.textures`, returning its slot. The slot's GUID
/// records the load even when the decode fails, so a retry does not re-read the
/// install.
pub(crate) fn texture_slot_loaded(
    scene: &mut Scene,
    data: &GameData,
    texture_guid: u64,
    report: &mut Vec<String>,
) -> u32 {
    let slot = scene.texture_slot(texture_guid);
    if texture_guid == 0 || scene.textures[slot as usize].guid != 0 {
        return slot;
    }
    let loader = |g: u64| data.open_asset(g).ok();
    match data
        .open_asset(texture_guid)
        .map_err(|e| e.to_string())
        .and_then(|b| {
            ow_tank::texture::parse_asset(&b, texture_guid, &loader).map_err(|e| e.to_string())
        }) {
        Ok(t) => {
            // The mean colour of the decode: a white or blank texture would show
            // up here, so "this submesh is painted with a real texture" is a
            // number rather than an impression.
            let pixels = (t.rgba.len() / 4).max(1) as u64;
            let mean_of =
                |c: usize| t.rgba.chunks_exact(4).map(|px| px[c] as u64).sum::<u64>() / pixels;
            let sd_of = |c: usize, mean: u64| {
                let variance = t
                    .rgba
                    .chunks_exact(4)
                    .map(|px| {
                        let d = px[c] as f64 - mean as f64;
                        d * d
                    })
                    .sum::<f64>()
                    / pixels as f64;
                variance.sqrt()
            };
            let mean = [mean_of(0), mean_of(1), mean_of(2)];
            let sd = [sd_of(0, mean[0]), sd_of(1, mean[1]), sd_of(2, mean[2])];
            let flat = sd.iter().cloned().fold(0.0f64, f64::max) < 2.0;
            let srgb = t.is_srgb();
            report.push(format!(
                "texture 0x{texture_guid:016x}: {}x{} {:?} ({} mip{}), {}, mean RGB ({}, {}, {}), sd ({:.1}, {:.1}, {:.1}){}",
                t.width,
                t.height,
                t.format,
                t.mip_count,
                if t.mip_count == 1 { "" } else { "s" },
                if srgb { "sRGB" } else { "linear" },
                mean[0],
                mean[1],
                mean[2],
                sd[0],
                sd[1],
                sd[2],
                if flat { " — a flat fill, which carries no colour" } else { "" }
            ));
            scene.textures[slot as usize] = SceneTexture::decoded(texture_guid, &t);
        }
        Err(e) => {
            report.push(format!("texture 0x{texture_guid:016x}: {e}"));
            // Keep the GUID so the failure is remembered, and give the slot a
            // readable stand-in rather than a stretched neighbour.
            scene.textures[slot as usize] = SceneTexture {
                guid: texture_guid,
                format: "unreadable".into(),
                ..SceneTexture::white()
            };
        }
    }
    slot
}
