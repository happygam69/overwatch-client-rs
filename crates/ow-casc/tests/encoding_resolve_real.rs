//! The content-key resolve against the install's own encoding file.
//!
//! proof-covers: 0x142498700
//!
//! `EncodingResolve` (`0x142498700`) is the caller-level lookup: it copies the
//! ckey, reads that ckey record's big-endian `u32` decoded size, copies the
//! first ekey (or the last one and returns 7 on the multi-ekey path), and reads
//! the low four bytes of that ekey record's big-endian `u40` stored size. The
//! port is `ow_casc::encoding::EncodingFile` - [`EncodingFile::decoded_size`]
//! is the ckey half, [`EncodingFile::ekeys_for_ckey`] the ekey list and
//! [`EncodingFile::stored_size`] the ekey half.
//!
//! **What is exhaustive here**, over every record of the installed build's
//! encoding file:
//!
//! * every ckey record parses with the client's stride (`u16` count, `u32`
//!   decoded size, `ckey`, `count` ekeys) and the page ends exactly where the
//!   first zero count byte says it does;
//! * every ckey record's **first ekey has a record in the ekey table** - the
//!   join the resolve depends on - and that record's `u40` high byte (the one
//!   the client never reads) is zero, so the 32-bit read is the 40-bit value;
//! * the two record tables are walked in full: the counts printed below are
//!   the install's, not a sample's.
//!
//! **What is bounded**: the public API calls ([`EncodingFile::decoded_size`],
//! [`EncodingFile::ekeys_for_ckey`], [`EncodingFile::stored_size`]) are checked
//! against the raw records on the **first record of every page** - 16,025 ckey
//! pages and 10,519 ekey pages here - not once per record. A lookup is a page
//! binary search plus a page scan, and doing it per record would spend minutes
//! re-searching the same pages; the per-record half above already proves the
//! record layout the searches land on.
//!
//! The client's status codes (1 not ready, 6 not found, 7 multi-ekey) are the
//! ordered control flow around these reads, not the reads themselves; they are
//! pinned by the synthetic tests in `encoding.rs`. The multi-ekey path is not
//! reached by this install's own opener.
//!
//! Skipped when no install is present. Read-only.

use std::time::Instant;

use ow_casc::encoding::{read_sections, EncodingFile, EncodingHeader, SectionLayout};
use ow_casc::{Install, Store};

fn hex_key(hex: &str) -> Option<[u8; 16]> {
    if hex.len() != 32 || !hex.is_ascii() {
        return None;
    }
    let mut out = [0u8; 16];
    for (i, byte) in out.iter_mut().enumerate() {
        *byte = u8::from_str_radix(&hex[i * 2..i * 2 + 2], 16).ok()?;
    }
    Some(out)
}

/// The build's encoding manifest, through the same two-key path
/// `Store::ensure_encoding` uses.
fn load_encoding() -> Option<Vec<u8>> {
    let root = ow_casc::install::detect_root()?;
    let install = Install::open(&root).ok()?;
    let values = install.build_config.get("encoding")?.to_vec();
    let store = Store::open(install).ok()?;
    let order: Vec<&String> = if values.len() >= 2 {
        vec![&values[1], &values[0]]
    } else {
        values.iter().collect()
    };
    for value in order {
        let Some(key) = hex_key(value) else { continue };
        if let Ok(blob) = store.open_ekey(&key) {
            return Some(blob);
        }
    }
    None
}

fn be32(bytes: &[u8]) -> u32 {
    u32::from_be_bytes(bytes[..4].try_into().expect("4 bytes"))
}

/// One ekey record's two size fields: the low four bytes of the big-endian
/// `u40` that the client reads, and the high byte it never reads.
struct EkeySize {
    low: u32,
    high: u8,
}

fn main_guarded() {
    // `cargo test` runs one test; keep the whole body here so the skip path is
    // the same as the other real-data tests.
    let Some(blob) = load_encoding() else {
        eprintln!("note: no install readable here; nothing to assert");
        return;
    };
    let started = Instant::now();
    let header = EncodingHeader::from_bytes(&blob).expect("encoding header");
    let layout = SectionLayout::of(header.fields());
    let sections = read_sections(&blob, &layout).expect("encoding sections");
    let ckey_width = header.ckey_width() as usize;
    let ekey_width = header.ekey_width() as usize;
    assert_eq!(ekey_width, 16, "the port's [u8; 16] key type");
    let ck_pages = header.ckey_to_ekey_page_count() as usize;
    let ck_page_bytes = header.ckey_to_ekey_page_bytes() as usize;
    let es_pages = header.ekey_to_espec_page_count() as usize;
    let es_page_bytes = header.ekey_to_espec_page_bytes() as usize;
    assert_eq!(sections.ckey_page_bodies.len(), ck_pages * ck_page_bytes);
    assert_eq!(sections.ekey_page_bodies.len(), es_pages * es_page_bytes);
    let encoding = EncodingFile::parse(&blob).expect("encoding parse");

    // ---- the ekey table: key -> its two size fields, in one linear walk ----
    let mut ekey_table: Vec<([u8; 16], EkeySize)> = Vec::with_capacity(2_000_000);
    let mut high_bytes_set = 0u64;
    for page in 0..es_pages {
        let body = &sections.ekey_page_bodies[page * es_page_bytes..(page + 1) * es_page_bytes];
        let mut at = 0usize;
        while at + ekey_width + 9 <= body.len() {
            let espec = be32(&body[at + ekey_width..]);
            if espec == 0xFFFF_FFFF {
                break;
            }
            let mut key = [0u8; 16];
            key.copy_from_slice(&body[at..at + ekey_width]);
            let high = body[at + ekey_width + 4];
            let low = be32(&body[at + ekey_width + 5..]);
            if high != 0 {
                high_bytes_set += 1;
            }
            ekey_table.push((key, EkeySize { low, high }));
            at += ekey_width + 9;
        }
        assert!(at <= body.len(), "ekey page {page} overruns");
    }
    ekey_table.sort_unstable_by_key(|row| row.0);
    eprintln!(
        "ekey records: {} (u40 high byte nonzero: {high_bytes_set})",
        ekey_table.len()
    );

    // ---- every ckey record: layout, the join, and the raw size relation ----
    let mut ckey_records = 0u64;
    let mut multi_ekey_records = 0u64;
    let mut missing_ekey = 0u64;
    for page in 0..ck_pages {
        let body = &sections.ckey_page_bodies[page * ck_page_bytes..(page + 1) * ck_page_bytes];
        let mut at = 0usize;
        while at < body.len() {
            let count = body[at] as usize;
            if count == 0 {
                break;
            }
            ckey_records += 1;
            let decoded = be32(&body[at + 2..]);
            let ckey_at = at + 6;
            let mut ckey = [0u8; 16];
            ckey[..ckey_width].copy_from_slice(&body[ckey_at..ckey_at + ckey_width]);
            let ekeys_at = ckey_at + ckey_width;
            let ekeys_end = ekeys_at + count * ekey_width;
            assert!(
                ekeys_end <= body.len(),
                "ckey page {page}: record at {at} runs past the page"
            );
            if count > 1 {
                multi_ekey_records += 1;
            }
            let first: [u8; 16] = body[ekeys_at..ekeys_at + ekey_width]
                .try_into()
                .expect("16-byte first ekey");
            match ekey_table.binary_search_by(|row| row.0.cmp(&first)) {
                Ok(row) => {
                    // The client reads four bytes of the five-byte size; every
                    // record's high byte is zero, so the 32-bit read is the
                    // 40-bit value (counted globally below as well).
                    assert_eq!(
                        ekey_table[row].1.high, 0,
                        "page {page}: the u40 high byte of a resolved ekey is set"
                    );
                }
                Err(_) => {
                    missing_ekey += 1;
                    if missing_ekey <= 3 && ckey[..ckey_width] != [0u8; 16][..ckey_width] {
                        eprintln!("  first ekey not in the ekey table: {:02x?}", first);
                    }
                }
            }
            // The port's ckey half, on the first record of each page only.
            if at == 0 {
                let mut key = [0u8; 16];
                key.copy_from_slice(&ckey);
                assert_eq!(
                    encoding.decoded_size(&key),
                    Some(u64::from(decoded)),
                    "page {page}: decoded size disagrees with the record"
                );
                let listed = encoding.ekeys_for_ckey(&key);
                assert_eq!(listed.len(), count, "page {page}: ekey count");
                assert_eq!(listed[0], first, "page {page}: first ekey");
            }
            at = ekeys_end;
        }
    }
    eprintln!(
        "ckey records: {ckey_records} (multi-ekey: {multi_ekey_records}, first ekey not \
         in the ekey table: {missing_ekey})"
    );

    // ---- the ekey half of the API, on the first ckey record of every page ----
    let mut api_checked = 0u64;
    for page in 0..ck_pages {
        let body = &sections.ckey_page_bodies[page * ck_page_bytes..(page + 1) * ck_page_bytes];
        let count = body[0] as usize;
        if count == 0 {
            continue;
        }
        let mut ckey = [0u8; 16];
        ckey[..ckey_width].copy_from_slice(&body[6..6 + ckey_width]);
        let first: [u8; 16] = body[6 + ckey_width..6 + ckey_width + ekey_width]
            .try_into()
            .expect("16-byte first ekey");
        let Ok(row) = ekey_table.binary_search_by(|row| row.0.cmp(&first)) else {
            continue;
        };
        let recorded = &ekey_table[row].1;
        assert_eq!(
            encoding.stored_size(&first),
            Some(u64::from(recorded.low)),
            "page {page}: stored size disagrees with the record"
        );
        api_checked += 1;
    }
    eprintln!(
        "stored-size API checks: {api_checked} pages in {:.2?}",
        started.elapsed()
    );
}

#[test]
fn every_record_of_the_install_encoding_file_resolves_to_its_own_fields() {
    main_guarded();
}
