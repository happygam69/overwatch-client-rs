//! The highlight-clip file layer: the share-code shape, the highlight
//! file's gates, and the replay `manifest.json` loader's error cell.
//!
//! Passes 50 and 52 read this layer as **plain, non-obfuscated code** —
//! "the only fully readable blocks of the pass" — so everything here is a
//! recorded constant or row layout:
//!
//! * the **share code** — `FUN_1409e8e00` (verify) and `FUN_1409e9430`
//!   (build), zone `0x1409e7f70`–`0x1409ecf60`;
//! * the **highlight file** — reader `FUN_1409a0330`, writer
//!   `FUN_1409a3bf0`, with the branch/build/account/staleness gates;
//! * the **manifest loader** — `FUN_1409ea7d0`, with its own status codes
//!   and error cell.
//!
//! ## What is and is not verifiable
//!
//! The share-code **hash** is a seeded HMAC-style combine
//! (`FUN_1409a29e0` + `FUN_1426aca30` + `FUN_1409a0ba0`, key schedule
//! `FUN_1409e9300`) whose body the record describes only by shape, so
//! this module parses and builds the code's *shape* — the segment count,
//! the colon-count-to-payload-size rule, the digest length — and does not
//! verify the hash. The base64 alphabet is likewise not printed in the
//! record; the port uses the standard RFC 4648 alphabet and says so here.
//!
//! The mismatch-on-retry rule ("on mismatch retry with `len-1`") belongs
//! to the hash comparison and lands with it.

/// The share code's segment separator, the two recorded `':'` pages
/// (`0x143865dd8`, `0x143865de8`).
pub const SHARE_SEPARATOR: char = ':';

/// The digest segment's decoded length: `0x20` bytes (`FUN_1409e8e00`'s
/// base64 decode "expect 0x20 bytes").
pub const SHARE_DIGEST_LEN: usize = 0x20;

/// The base64 decode buffer's recorded ceiling (`0x79`).
pub const SHARE_DECODE_BUFFER: usize = 0x79;

/// The builder's own payload length (`FUN_1409e9430` base64s `0x58`
/// bytes for the clip form).
pub const SHARE_BUILDER_PAYLOAD_LEN: usize = 0x58;

/// The prefix's length: "append a 3-char prefix" (`&DAT_143064810`).
pub const SHARE_PREFIX_LEN: usize = 3;

/// The colon-count rule of the verifier's second form: 2 colons expect a
/// `0x30`-byte payload, 3 expect `0x50`, 4 or more expect `0x58`.
#[must_use]
pub fn payload_len_for_colons(colons: usize) -> Option<usize> {
    match colons {
        2 => Some(0x30),
        3 => Some(0x50),
        _ if colons >= 4 => Some(0x58),
        _ => None,
    }
}

/// A share code's parsed shape.
#[derive(Clone, Debug, PartialEq, Eq)]
pub struct ShareCodeShape {
    /// The segments between colons, in order.
    pub segments: Vec<String>,
    /// The payload bytes the colon count declares (decoded length).
    pub payload_len: usize,
    /// The digest's decoded length, always [`SHARE_DIGEST_LEN`].
    pub digest_len: usize,
}

/// Why a share-code shape refused.
#[derive(Debug, PartialEq, Eq)]
pub enum ShareCodeError {
    /// No colon-count rule covers the code (fewer than two colons).
    UnknownLayout { colons: usize },
    /// A segment is not valid base64 under the standard alphabet.
    BadBase64 { segment: usize },
    /// The digest segment decoded to a length other than `0x20`.
    WrongDigestLen { found: usize },
    /// The payload segment decoded to a length other than the declared
    /// one.
    WrongPayloadLen { expected: usize, found: usize },
    /// A decoded segment would not fit the recorded `0x79`-byte buffer.
    TooLarge { len: usize },
}

/// Parse a share code's shape: split on the separator, apply the
/// colon-count rule to the payload segment, and base64-decode the last
/// segment as the digest.
///
/// The code's last segment is the digest (the builder appends it last);
/// with two colons the middle segment is the payload, and with more
/// colons the payload is the segment before the digest. The hash itself
/// is not checked — see the module docs.
pub fn parse_share_code(code: &str) -> Result<ShareCodeShape, ShareCodeError> {
    let segments: Vec<String> = code.split(SHARE_SEPARATOR).map(str::to_owned).collect();
    let colons = segments.len() - 1;
    let payload_len =
        payload_len_for_colons(colons).ok_or(ShareCodeError::UnknownLayout { colons })?;
    let shape = |payload: usize, digest: usize| ShareCodeShape {
        segments: segments.clone(),
        payload_len: payload,
        digest_len: digest,
    };
    // The digest is the final segment; the payload is the one before it.
    let digest = b64_decode(segments.last().expect("split yields a segment")).ok_or(
        ShareCodeError::BadBase64 {
            segment: segments.len() - 1,
        },
    )?;
    if digest.len() > SHARE_DECODE_BUFFER {
        return Err(ShareCodeError::TooLarge { len: digest.len() });
    }
    if digest.len() != SHARE_DIGEST_LEN {
        return Err(ShareCodeError::WrongDigestLen {
            found: digest.len(),
        });
    }
    let payload_seg = segments
        .get(segments.len() - 2)
        .expect("two colons mean at least two segments before the digest");
    let payload = b64_decode(payload_seg).ok_or(ShareCodeError::BadBase64 {
        segment: segments.len() - 2,
    })?;
    if payload.len() > SHARE_DECODE_BUFFER {
        return Err(ShareCodeError::TooLarge { len: payload.len() });
    }
    if payload.len() != payload_len {
        return Err(ShareCodeError::WrongPayloadLen {
            expected: payload_len,
            found: payload.len(),
        });
    }
    Ok(shape(payload.len(), digest.len()))
}

/// Build a share code the way `FUN_1409e9430` does: the 3-char prefix,
/// then the base64 payload, then the base64 digest, joined by the
/// separator.
///
/// The digest is the 32-byte hash the caller supplies — the builder
/// hashes through the seeded combine this module does not model (see the
/// module docs).
#[must_use]
pub fn build_share_code(prefix: &str, payload: &[u8], digest: &[u8]) -> String {
    debug_assert!(prefix.len() == SHARE_PREFIX_LEN, "the prefix is 3 chars");
    debug_assert!(digest.len() == SHARE_DIGEST_LEN, "the digest is 0x20 bytes");
    format!(
        "{prefix}{sep}{payload}{sep}{digest}",
        sep = SHARE_SEPARATOR,
        payload = b64_encode(payload),
        digest = b64_encode(digest),
    )
}

/// The highlight file's writer magic (`FUN_1409a3bf0`).
pub const HIGHLIGHT_MAGIC_WRITER: u32 = 0x056c_6870;
/// The reader's magic check (`FUN_1409a0330`): `0x6c6870` then the `0x05`
/// format byte.
pub const HIGHLIGHT_MAGIC_READER: u32 = 0x006c_6870;
/// The reader's format byte.
pub const HIGHLIGHT_FORMAT: u8 = 0x05;
/// The file's name block is `0x20` bytes.
pub const HIGHLIGHT_NAME_LEN: usize = 0x20;
/// The meta block the reader copies.
pub const HIGHLIGHT_META_LEN: usize = 0x208;
/// The staleness gate (`FUN_1409a4400`): a highlight older than one day
/// (`0x15180` seconds) is refused.
pub const HIGHLIGHT_STALENESS_SECONDS: u64 = 0x15180;

/// The reader's three mismatch gates, with their recorded format pages.
pub const HIGHLIGHT_GATES: [(&str, u64); 3] = [
    ("Branch mismatch: %d != %d", 0x143865010),
    ("Build mismatch: %d != %d", 0x143865038),
    ("Account mismatch: %llu != %llu", 0x143865060),
];

/// `FUN_1409a4400`'s staleness test: a saved age in seconds is stale past
/// one day.
#[must_use]
pub fn is_stale(age_seconds: u64) -> bool {
    age_seconds > HIGHLIGHT_STALENESS_SECONDS
}

/// The replay `manifest.json` loader's error cell (`FUN_1409ea7d0`):
/// `{u16 code, u64 detail, char text[0x100]}`.
pub const MANIFEST_ERROR_TEXT_LEN: usize = 0x100;
/// `0x203`: the manifest file could not be loaded ("Failed to load
/// manifest for %s").
pub const MANIFEST_STATUS_LOAD_FAILED: u16 = 0x203;
/// `0x202`: the manifest deserialized to an error value ("Failed to
/// deserialize manifest for %s").
pub const MANIFEST_STATUS_DESERIALIZE_FAILED: u16 = 0x202;

/// The loader's five recorded format pages, `0x143865E48`–`0x143865F30`.
pub const MANIFEST_ERROR_PAGES: [&str; 5] = [
    "Failed to load manifest for %s",
    "Failed to deserialize manifest for %s",
    "Failed to seek for %s, offset %ums, command frame %u",
    "Failed to parse base path for %s",
    "Failed to create manifest refresher with data source %d for %s",
];

/// The manifest object's size (`FUN_140f74450(0x318)`).
pub const MANIFEST_OBJECT_SIZE: usize = 0x318;
/// The group rows the manifest object holds, `0x40` bytes each.
pub const MANIFEST_GROUP_SIZE: usize = 0x40;
/// Each group's chunk records, `0xf0` bytes each.
pub const MANIFEST_CHUNK_RECORD_SIZE: usize = 0xf0;
/// The copied record the loader builds, `0x100` bytes.
pub const MANIFEST_COPY_RECORD_SIZE: usize = 0x100;
/// The offset of the start double of the duration pair.
pub const MANIFEST_TIME_START: usize = 0x128;
/// The offset of the end double of the duration pair.
pub const MANIFEST_TIME_END: usize = 0x130;

/// The duration the loader derives from a manifest object: the doubles at
/// `+0x130` and `+0x128`, subtracted in that order.
#[must_use]
pub fn manifest_duration(manifest: &[u8]) -> Option<f64> {
    let end = f64::from_le_bytes(
        manifest
            .get(MANIFEST_TIME_END..MANIFEST_TIME_END + 8)?
            .try_into()
            .ok()?,
    );
    let start = f64::from_le_bytes(
        manifest
            .get(MANIFEST_TIME_START..MANIFEST_TIME_START + 8)?
            .try_into()
            .ok()?,
    );
    Some(end - start)
}

/// The base64 alphabet the share code uses: the standard RFC 4648 set.
/// The record names the decoder (`FUN_142694c60`) but not its table, so
/// the alphabet is the one assumption this module makes and it is stated
/// here, in the one place a future read would replace.
const B64_ALPHABET: &[u8; 64] = b"ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";

/// Standard base64 with padding.
#[must_use]
pub fn b64_encode(data: &[u8]) -> String {
    let mut out = String::with_capacity(data.len().div_ceil(3) * 4);
    for chunk in data.chunks(3) {
        let b = [
            chunk[0],
            chunk.get(1).copied().unwrap_or(0),
            chunk.get(2).copied().unwrap_or(0),
        ];
        let n = (u32::from(b[0]) << 16) | (u32::from(b[1]) << 8) | u32::from(b[2]);
        out.push(B64_ALPHABET[(n >> 18) as usize & 0x3f] as char);
        out.push(B64_ALPHABET[(n >> 12) as usize & 0x3f] as char);
        out.push(if chunk.len() > 1 {
            B64_ALPHABET[(n >> 6) as usize & 0x3f] as char
        } else {
            '='
        });
        out.push(if chunk.len() > 2 {
            B64_ALPHABET[n as usize & 0x3f] as char
        } else {
            '='
        });
    }
    out
}

/// Standard base64 decode; `None` on a character outside the alphabet or
/// bad padding.
#[must_use]
pub fn b64_decode(text: &str) -> Option<Vec<u8>> {
    let mut out = Vec::with_capacity(text.len() / 4 * 3);
    let mut acc = 0u32;
    let mut bits = 0u32;
    let mut pad = 0usize;
    for c in text.bytes() {
        if c == b'=' {
            pad += 1;
            continue;
        }
        if pad > 0 {
            // Data after padding is malformed.
            return None;
        }
        let v = B64_ALPHABET.iter().position(|&a| a == c)? as u32;
        acc = (acc << 6) | v;
        bits += 6;
        if bits >= 8 {
            bits -= 8;
            out.push((acc >> bits) as u8);
        }
    }
    if pad > 2 || (pad > 0 && text.len() % 4 != 0) {
        return None;
    }
    Some(out)
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_colon_rule_is_the_recorded_three_forms() {
        assert_eq!(payload_len_for_colons(2), Some(0x30));
        assert_eq!(payload_len_for_colons(3), Some(0x50));
        assert_eq!(payload_len_for_colons(4), Some(0x58));
        assert_eq!(payload_len_for_colons(9), Some(0x58), "4+ all take 0x58");
        assert_eq!(payload_len_for_colons(0), None);
        assert_eq!(payload_len_for_colons(1), None);
    }

    #[test]
    fn the_builder_forms_a_two_colon_code_for_a_0x30_payload() {
        let payload = vec![0xa5u8; 0x30];
        let digest = [0x5au8; 0x20];
        let code = build_share_code("OW2", &payload, &digest);
        // 2 colons: the 0x30 form.
        assert_eq!(code.matches(':').count(), 2);
        assert!(code.starts_with("OW2:"));
        let shape = parse_share_code(&code).expect("the built code parses");
        assert_eq!(shape.payload_len, 0x30);
        assert_eq!(shape.digest_len, 0x20);
    }

    #[test]
    fn the_digest_is_always_thirty_two_bytes() {
        // base64 of 32 bytes is 44 chars (0x2c) — the record's own
        // "0x2c-byte digest segment".
        let digest = [0u8; 0x20];
        assert_eq!(b64_encode(&digest).len(), 0x2c);
        let payload = vec![0xffu8; 0x30];
        let code = build_share_code("PRE", &payload, &digest);
        let segs: Vec<&str> = code.split(':').collect();
        assert_eq!(b64_decode(segs[2]).map(|d| d.len()), Some(0x20));
    }

    #[test]
    fn a_wrong_digest_or_payload_length_is_refused_with_the_found_size() {
        // A 3-colon code whose payload segment (the one before the digest)
        // decodes to something other than 0x50 bytes is refused.
        let bad = format!(
            "PRE:x:{}:{}",
            b64_encode(&[0u8; 8]),
            b64_encode(&[0u8; 0x20])
        );
        match parse_share_code(&bad) {
            Err(ShareCodeError::WrongPayloadLen { expected, found }) => {
                assert_eq!((expected, found), (0x50, 8));
            }
            other => panic!("expected a payload-length refusal, got {other:?}"),
        }
        // A digest that is not 0x20 bytes is refused with its own variant.
        let bad_digest = format!("PRE:{}:{}", b64_encode(&[0u8; 0x30]), b64_encode(&[0u8; 8]));
        assert_eq!(
            parse_share_code(&bad_digest),
            Err(ShareCodeError::WrongDigestLen { found: 8 })
        );
        // One colon has no recorded layout.
        assert_eq!(
            parse_share_code("PRE:ONLY"),
            Err(ShareCodeError::UnknownLayout { colons: 1 })
        );
    }

    #[test]
    fn a_segment_outside_the_alphabet_is_refused() {
        let bad = format!(
            "PRE:!{}:{}",
            b64_encode(&[0u8; 0x30]),
            b64_encode(&[0u8; 0x20])
        );
        assert_eq!(
            parse_share_code(&bad),
            Err(ShareCodeError::BadBase64 { segment: 1 })
        );
    }

    #[test]
    fn base64_round_trips_the_lengths_the_layer_uses() {
        for len in [0x30usize, 0x50, 0x58, 0x20, 0, 1, 2, 3] {
            let data: Vec<u8> = (0..len).map(|i| (i * 37 % 256) as u8).collect();
            let text = b64_encode(&data);
            assert_eq!(text.len(), len.div_ceil(3) * 4, "padded length for {len}");
            assert_eq!(b64_decode(&text).as_deref(), Some(&data[..]));
        }
        // The standard alphabet's own test vector.
        assert_eq!(b64_encode(b"foobar"), "Zm9vYmFy");
        assert_eq!(
            b64_decode("Zm9vYmFy").as_deref(),
            Some(b"foobar".as_slice())
        );
        assert_eq!(b64_decode("!!!"), None);
    }

    #[test]
    fn the_highlight_gates_carry_their_recorded_pages() {
        assert_eq!(HIGHLIGHT_MAGIC_WRITER, 0x56c_6870);
        assert_eq!(HIGHLIGHT_MAGIC_READER, 0x6c_6870);
        assert_eq!(HIGHLIGHT_FORMAT, 5);
        assert_eq!(HIGHLIGHT_STALENESS_SECONDS, 86_400, "0x15180 is one day");
        assert!(!is_stale(86_400), "the gate is strictly greater");
        assert!(is_stale(86_401));
        assert_eq!(HIGHLIGHT_GATES[0].0, "Branch mismatch: %d != %d");
        assert_eq!(HIGHLIGHT_GATES[2].0, "Account mismatch: %llu != %llu");
        assert_eq!(HIGHLIGHT_NAME_LEN, 0x20);
        assert_eq!(HIGHLIGHT_META_LEN, 0x208);
    }

    #[test]
    fn the_manifest_layout_and_error_cell_match_the_record() {
        assert_eq!(MANIFEST_OBJECT_SIZE, 0x318);
        assert_eq!(MANIFEST_GROUP_SIZE, 0x40);
        assert_eq!(MANIFEST_CHUNK_RECORD_SIZE, 0xf0);
        assert_eq!(MANIFEST_COPY_RECORD_SIZE, 0x100);
        assert_eq!(MANIFEST_STATUS_LOAD_FAILED, 0x203);
        assert_eq!(MANIFEST_STATUS_DESERIALIZE_FAILED, 0x202);
        assert_eq!(MANIFEST_ERROR_TEXT_LEN, 0x100);
        assert_eq!(MANIFEST_ERROR_PAGES.len(), 5);
        assert_eq!(MANIFEST_ERROR_PAGES[0], "Failed to load manifest for %s");
    }

    #[test]
    fn the_duration_is_the_end_double_minus_the_start_double() {
        let mut manifest = vec![0u8; MANIFEST_OBJECT_SIZE];
        manifest[MANIFEST_TIME_START..MANIFEST_TIME_START + 8]
            .copy_from_slice(&10.5f64.to_le_bytes());
        manifest[MANIFEST_TIME_END..MANIFEST_TIME_END + 8].copy_from_slice(&73.25f64.to_le_bytes());
        assert!((manifest_duration(&manifest).expect("full object") - 62.75).abs() < 1e-12);
        // A short buffer answers None rather than reading past the end.
        let short = &manifest[..0x130];
        assert_eq!(manifest_duration(short), None);
    }
}
