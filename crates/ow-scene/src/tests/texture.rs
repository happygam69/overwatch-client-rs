//! Texture colour-space and exact-carrier decoding.

use crate::SceneTexture;

fn decoded_with(stored: u8) -> SceneTexture {
    let (format, _dxgi) = ow_tank::texture::Format::from_header(stored);
    let texture = ow_tank::texture::Texture {
        format_byte: stored,
        format,
        ..Default::default()
    };
    SceneTexture::decoded(0x0c0000000000e349, &texture)
}

#[test]
fn viewer_generated_textures_keep_their_srgb_look() {
    assert!(SceneTexture::white().srgb);
    assert!(SceneTexture::uv_checker().srgb);
}

#[test]
fn decoded_colour_space_follows_the_stored_format_byte() {
    // 0x64 (100) is BC7_UNORM_SRGB; 0x49 (73) is BC1_UNORM_SRGB.
    assert!(decoded_with(0x64).srgb, "stored 0x64 -> BC7_UNORM_SRGB");
    assert!(decoded_with(0x49).srgb, "stored 0x49 -> BC1_UNORM_SRGB");
    // 0x51 (81) is BC4_UNORM, a linear single-channel data map.
    assert!(!decoded_with(0x51).srgb, "stored 0x51 -> BC4_UNORM");
    // 0x60 (96) is BC6H_UF16, a linear HDR format.
    assert!(!decoded_with(0x60).srgb, "stored 0x60 -> BC6H_UF16");
}

#[test]
fn decoded_carries_exact_halves_and_the_stored_format() {
    // stored 0x0A is R16G16B16A16_FLOAT (DXGI 10): exact halves, linear.
    let exact = vec![0xC000u16, 0x7BFF, 0x0001, 0x3C00];
    let texture = ow_tank::texture::Texture {
        width: 1,
        height: 1,
        mip_count: 1,
        surfaces: 1,
        format_byte: 0x0A,
        format: ow_tank::texture::Format::Rgba16Float,
        rgba: vec![0, 255, 0, 255],
        rgba16: exact.clone(),
        levels: vec![ow_tank::texture::TextureLevel {
            mip: 0,
            surface: 0,
            width: 1,
            height: 1,
            rgba: vec![0, 255, 0, 255],
            rgba16: exact.clone(),
            ..Default::default()
        }],
        ..Default::default()
    };
    let scene = SceneTexture::decoded(0x0c0000000000e349, &texture);
    assert_eq!(scene.format_byte, 0x0A);
    assert_eq!(scene.levels[0].rgba16.as_deref(), Some(exact.as_slice()));
    assert!(scene.has_exact_half());
    assert!(!scene.srgb);

    // An 8-bit format carries no halves, so the uploader stays RGBA8.
    let plain = SceneTexture::decoded(0x0c0000000000e349, &decoded_texture(0x64));
    assert_eq!(plain.format_byte, 0x64);
    assert_eq!(plain.levels[0].rgba16, None);
    assert!(!plain.has_exact_half());
    assert!(!plain.has_exact_r16_unorm());
}

#[test]
fn decoded_carries_exact_r16_unorm_words_apart_from_halves() {
    // stored 0x39 is R16_UNORM (DXGI 56): a unorm integer, not a half.
    let words = vec![0x0001u16, 0x8000, 0xFFFE, 0xFFFF];
    let texture = ow_tank::texture::Texture {
        width: 2,
        height: 2,
        mip_count: 1,
        surfaces: 1,
        format_byte: 0x39,
        format: ow_tank::texture::Format::R16Unorm,
        rgba: [0u8, 128, 255, 255].repeat(4),
        r16_unorm: words.clone(),
        levels: vec![ow_tank::texture::TextureLevel {
            mip: 0,
            surface: 0,
            width: 2,
            height: 2,
            rgba: [0u8, 128, 255, 255].repeat(4),
            r16_unorm: words.clone(),
            ..Default::default()
        }],
        ..Default::default()
    };
    let scene = SceneTexture::decoded(0x0c0000000000e349, &texture);
    assert_eq!(scene.format_byte, 0x39);
    assert_eq!(scene.levels[0].r16_unorm.as_deref(), Some(words.as_slice()));
    assert!(scene.has_exact_r16_unorm());
    assert_eq!(scene.levels[0].rgba16, None, "a unorm is not a half");
    assert!(!scene.has_exact_half());
    assert!(!scene.srgb);
}

/// A hand-built one-level `Texture` for the carrier tests.
fn decoded_texture(stored: u8) -> ow_tank::texture::Texture {
    let (format, _dxgi) = ow_tank::texture::Format::from_header(stored);
    let rgba = vec![1, 2, 3, 255];
    ow_tank::texture::Texture {
        width: 1,
        height: 1,
        mip_count: 1,
        surfaces: 1,
        format_byte: stored,
        format,
        rgba: rgba.clone(),
        levels: vec![ow_tank::texture::TextureLevel {
            width: 1,
            height: 1,
            rgba,
            ..Default::default()
        }],
        ..Default::default()
    }
}
