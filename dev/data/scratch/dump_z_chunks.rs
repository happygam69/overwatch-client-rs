//! TEMPORARY: dump small `Z` BLTE chunks from the install as hex, for the
//! `fn/Inflate` fixture. Not part of the shipped surface; delete after use.

use std::collections::HashMap;
use std::fs::{self, File};
use std::io::{Read, Seek, SeekFrom};
use std::path::PathBuf;

use ow_casc::blte::{self, DATA_HEADER_SIZE, FRAME_TYPE_NORMAL};
use ow_casc::index::{
    archive_name, bucket_of, parse_bucket_file, parse_segment_file_name, Location, SegmentEntries,
    ARCHIVE_MASK, ARCHIVE_SHIFT,
};
use ow_casc::{Install, Store};

fn idx_files(dir: &std::path::Path) -> Vec<(u8, u32, PathBuf)> {
    let mut out = Vec::new();
    for entry in fs::read_dir(dir).expect("read data/") {
        let entry = entry.expect("data/ entry");
        let name = entry.file_name();
        let Some(name) = name.to_str() else { continue };
        let Some(parsed) = parse_segment_file_name(name) else {
            continue;
        };
        if parsed.temporary {
            continue;
        }
        out.push((parsed.bucket, parsed.segment, entry.path()));
    }
    out.sort_by_key(|(b, s, _)| (*b, *s));
    out
}

fn selected_path(files: &[(u8, u32, PathBuf)], bucket: u8, segment: u32) -> Option<PathBuf> {
    files
        .iter()
        .find(|(b, s, _)| *b == bucket && *s == segment)
        .map(|(_, _, p)| p.clone())
}

fn read_record_at(
    files: &mut HashMap<u32, File>,
    data_dir: &std::path::Path,
    location: Location,
    offset: u64,
    buf: &mut [u8],
) {
    let mut at = location.packed() + offset;
    let mut filled = 0usize;
    while filled < buf.len() {
        let archive = (at >> ARCHIVE_SHIFT) as u32;
        let archive_offset = at & ARCHIVE_MASK;
        let file = files.entry(archive).or_insert_with(|| {
            File::open(data_dir.join(archive_name(archive))).expect("open archive")
        });
        let take = (buf.len() - filled).min((ARCHIVE_MASK + 1 - archive_offset) as usize);
        file.seek(SeekFrom::Start(archive_offset)).expect("seek");
        file.read_exact(&mut buf[filled..filled + take])
            .expect("read");
        filled += take;
        at += take as u64;
    }
}

fn main() {
    let Some(root) = ow_casc::install::detect_root() else {
        eprintln!("no install");
        return;
    };
    let dir = root.join("data").join("casc").join("data");
    let files = idx_files(&dir);
    let install = Install::open(&root).expect("open install");
    let store = Store::open(install).expect("open store");
    let data_dir = store.install().data_dir();
    let selected = store.segment_numbers();

    let mut archives: HashMap<u32, File> = HashMap::new();
    let mut found = 0;
    'outer: for bucket in 0u8..16 {
        let Some(segment) = selected[usize::from(bucket)] else {
            continue;
        };
        let Some(path) = selected_path(&files, bucket, segment) else {
            continue;
        };
        let file = parse_bucket_file(&path, Some(bucket)).expect("bucket file");
        let entries = SegmentEntries::with_pages(file.entries, file.pages);
        let mut at = 0usize;
        let mut scanned = 0usize;
        while at < entries.len() {
            let key = entries.as_slice()[at].0;
            let mut end = at + 1;
            while end < entries.len() && entries.as_slice()[end].0 == key {
                end += 1;
            }
            at = end;
            if bucket_of(&key, 0) != bucket {
                continue;
            }
            scanned += 1;
            if scanned % 7 != 0 {
                continue;
            }
            let Some(location) = store.location_of(&key) else {
                continue;
            };
            let size = u64::from(location.size);
            let mut magic = [0u8; 4];
            read_record_at(&mut archives, &data_dir, location, 0, &mut magic);
            let blte_at = if magic == blte::BLTE_MAGIC {
                0
            } else if size == u64::from(DATA_HEADER_SIZE as u32) {
                continue;
            } else {
                read_record_at(
                    &mut archives,
                    &data_dir,
                    location,
                    u64::from(DATA_HEADER_SIZE as u32),
                    &mut magic,
                );
                if magic != blte::BLTE_MAGIC {
                    continue;
                }
                u64::from(DATA_HEADER_SIZE as u32)
            };
            let mut prefix = [0u8; 12];
            read_record_at(&mut archives, &data_dir, location, blte_at, &mut prefix);
            let header_size = u32::from_be_bytes([prefix[4], prefix[5], prefix[6], prefix[7]]);
            if header_size == 0 {
                continue;
            }
            let mut header = vec![0u8; header_size as usize];
            read_record_at(&mut archives, &data_dir, location, blte_at, &mut header);
            let Ok(frame) = blte::parse_frame_header(&header, None) else {
                continue;
            };
            if frame.frame_type != FRAME_TYPE_NORMAL {
                continue;
            }
            let mut chunk_at = blte_at + u64::from(header_size);
            for (index, chunk) in frame.chunks.iter().enumerate() {
                let stored = u64::from(chunk.stored);
                if chunk_at + stored > size {
                    break;
                }
                let mut body = vec![0u8; stored as usize];
                read_record_at(&mut archives, &data_dir, location, chunk_at, &mut body);
                chunk_at += stored;
                if body.first() != Some(&b'Z') {
                    continue;
                }
                let decoded = chunk.decoded;
                let stored = stored as u32;
                if stored > 0x800 || decoded > 0x2000 {
                    continue;
                }
                println!(
                    "CHUNK key={} chunk={} stored={} decoded={}",
                    hex(&key),
                    index,
                    stored,
                    decoded
                );
                println!("HEX {}", hex(&body[1..]));
                found += 1;
                if found >= 20 {
                    break 'outer;
                }
            }
        }
    }
    eprintln!("found {found}");
}

fn hex(bytes: &[u8]) -> String {
    bytes.iter().map(|b| format!("{b:02x}")).collect()
}
