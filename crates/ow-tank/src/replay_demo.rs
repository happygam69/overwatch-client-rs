//! The replay/demo frame tier: the demo magic, the sample-record FourCC
//! vocabulary, and the playback command model.
//!
//! The research's pass-31/34/54 records establish that the replay and demo
//! frame payload is the client's own state bitstream ("replay format IS
//! the bitstream"), read by `0x1406232f0` — the primitive
//! [`ow_sim::bitstream`] already ports — and layered with a FourCC-keyed
//! sample-record schema on top (pass 54, `0x140a1c3c0` and family). This
//! module carries the tier's recorded constants and vocabulary; the
//! per-record field layouts are **not** recorded, so nothing here guesses
//! them.
//!
//! ## The demo container guard
//!
//! `FUN_1406ab520` — the 0x190-byte replay-file state apply — guards on
//! the content marker at `*(param_2 + 8) == 0x7495174655b5d763` and then
//! dispatches a record-type byte:
//!
//! | type | consumer |
//! |---|---|
//! | `2`, `3` | `0x1409ec2f0` (the manifest-refresher factory) |
//! | `4` | `0x140c0fe60` |
//! | `5` | `0x1409ea7d0` (the `manifest.json` loader) |
//! | `6` | `0x140f78a90` |
//! | `7` | `0x140f78ec0` |
//!
//! with events `9` and `0x1a` fired and the state word at `+0x148` set
//! to `1`. [`DEMO_MAGIC`] and [`record_consumer`] carry that dispatch.
//!
//! ## The FourCC vocabulary and its byte order
//!
//! The sample-record keys are FourCCs whose on-stream bytes are the
//! **reverse** of the readable tag: the constant `0x53465346` is the
//! little-endian u32 of the byte run `46 53 46 53` (`FSFS` in memory),
//! which reads as `SFSF`. Every key below is derived by that rule and
//! cross-checked against the printed constants in the pass-54 record.
//!
//! | group | reader | keys |
//! |---|---|---|
//! | header | `0x140a1c3c0`/`0x140a1c760` | `SFSF` (the magic), `Size`, `CmFD`, `LBSS` |
//! | sample records | `0x140a1fc30` (0x18-stride rows) | `PIID`, `PSIn`, `SPUI`, `PrIn`, `PUAI`, `SrcI`, `SrcS` |
//! | stat table | `0x140a22510` (0x48-stride rows) | `StEC`, `SpEC`, `SpBN`, `SpKC`, `SIID`, `SUDa` |
//! | frame loop | `0x140a21cd0` | `RMFr`, `RMSz` |
//! | timeline events | `0x140a20ab0` (tick-sorted list) | `TmrU`, `DelT` |
//! | per-player ingest | `0x140a21450`/`0x140a21600`/`0x140a21a30` | `StDt`, `IVDt`, `UVGu` |
//! | (consumers not enumerated) | — | `Inst`, `TriD` |
//!
//! [`sample_header`] checks the `SFSF` magic on a decompressed stream;
//! the layout behind the remaining header keys is not recorded, so the
//! check is where the read stops.
//!
//! ## The playback command model
//!
//! `FUN_1409f9f30` and `FUN_1409fab70` both read one 16-bit bitstream
//! field, convert it from ticks to seconds
//! (`(float)v * _DAT_143871e08 * _DAT_142f85108` — the two scale factors'
//! values are not in the record, so [`PlaybackClock::tick_to_seconds`]
//! takes their product as a parameter), and queue a playback command:
//! op `1` is a **seek/advance** (`time = now + round(seconds)`), op `2` is
//! a **hold for duration** (`time = seconds`). `FUN_1409fa480` sets the
//! window `[start, end]` and enters a third state; `FUN_1409fa180`
//! computes the normalised progress `(now - start) / (end - start)`.

/// The demo container's content marker, `FUN_1406ab520`'s guard at
/// `*(param_2 + 8)`.
pub const DEMO_MAGIC: u64 = 0x7495_1746_55b5_d763;

/// The state word `FUN_1406ab520` sets after the guard passes.
pub const DEMO_STATE_APPLIED: u64 = 1;

/// The events the apply fires.
pub const DEMO_EVENTS: [u64; 2] = [9, 0x1a];

/// The record types `FUN_1406ab520`'s switch dispatches, with the consumer
/// each one names. Types `2` and `3` share the manifest-refresher factory.
pub const RECORD_CONSUMERS: [(u64, u64); 6] = [
    (2, 0x1409ec2f0),
    (3, 0x1409ec2f0),
    (4, 0x140c0fe60),
    (5, 0x1409ea7d0),
    (6, 0x140f78a90),
    (7, 0x140f78ec0),
];

/// The consumer for a record type, when the switch has an arm for it.
#[must_use]
pub fn record_consumer(record_type: u64) -> Option<u64> {
    RECORD_CONSUMERS
        .iter()
        .find(|(ty, _)| *ty == record_type)
        .map(|(_, consumer)| *consumer)
}

/// The sample-record key: a little-endian `u32` on the stream whose byte
/// run is the readable tag reversed.
pub type Tag = u32;

/// `SFSF` — the sample-stream header's magic key.
pub const TAG_SFSF: Tag = 0x5346_5346;
/// `Size` — a header key.
pub const TAG_SIZE: Tag = 0x5369_7a65;
/// `CmFD` — a header key.
pub const TAG_CMFD: Tag = 0x436d_4644;
/// `LBSS` — a header key.
pub const TAG_LBSS: Tag = 0x4c42_5353;
/// `PIID` — a sample-record key.
pub const TAG_PIID: Tag = 0x5049_4944;
/// `PSIn` — a sample-record key.
pub const TAG_PSIN: Tag = 0x5053_496e;
/// `SPUI` — a sample-record key.
pub const TAG_SPUI: Tag = 0x5350_5549;
/// `PrIn` — a sample-record key.
pub const TAG_PRIN: Tag = 0x5072_496e;
/// `PUAI` — a sample-record key.
pub const TAG_PUAI: Tag = 0x5055_4149;
/// `SrcI` — a sample-record key.
pub const TAG_SRCI: Tag = 0x5372_6349;
/// `SrcS` — a sample-record key.
pub const TAG_SRCS: Tag = 0x5372_6353;
/// `StEC` — a stat-table key.
pub const TAG_STEC: Tag = 0x5374_4543;
/// `SpEC` — a stat-table key.
pub const TAG_SPEC: Tag = 0x5370_4543;
/// `SpBN` — a stat-table key.
pub const TAG_SPBN: Tag = 0x5370_424e;
/// `SpKC` — a stat-table key.
pub const TAG_SPKC: Tag = 0x5370_4b43;
/// `SIID` — a stat-table key.
pub const TAG_SIID: Tag = 0x5349_4944;
/// `SUDa` — a stat-table key.
pub const TAG_SUDA: Tag = 0x5355_4461;
/// `StDt` — a per-player ingest key.
pub const TAG_STDT: Tag = 0x5374_4474;
/// `IVDt` — a per-player ingest key.
pub const TAG_IVDT: Tag = 0x4956_4474;
/// `UVGu` — a per-player ingest key.
pub const TAG_UVGU: Tag = 0x5556_4775;
/// `RMFr` — the frame-loop key pair's first member.
pub const TAG_RMFR: Tag = 0x524d_4672;
/// `RMSz` — the frame-loop key pair's second member.
pub const TAG_RMSZ: Tag = 0x524d_537a;
/// `TmrU` — the timeline-event reader's key pair.
pub const TAG_TMRU: Tag = 0x546d_7255;
/// `DelT` — the timeline-event reader's key pair.
pub const TAG_DELT: Tag = 0x4465_6c54;
/// `Inst` — recorded in the pass-54 tag set without a named consumer.
pub const TAG_INST: Tag = 0x496e_7374;
/// `TriD` — recorded in the pass-54 tag set without a named consumer.
pub const TAG_TRID: Tag = 0x5472_6944;

/// The readable tag for a key, when it is in the recorded vocabulary.
#[must_use]
pub fn tag_name(tag: Tag) -> Option<&'static str> {
    Some(match tag {
        TAG_SFSF => "SFSF",
        TAG_SIZE => "Size",
        TAG_CMFD => "CmFD",
        TAG_LBSS => "LBSS",
        TAG_PIID => "PIID",
        TAG_PSIN => "PSIn",
        TAG_SPUI => "SPUI",
        TAG_PRIN => "PrIn",
        TAG_PUAI => "PUAI",
        TAG_SRCI => "SrcI",
        TAG_SRCS => "SrcS",
        TAG_STEC => "StEC",
        TAG_SPEC => "SpEC",
        TAG_SPBN => "SpBN",
        TAG_SPKC => "SpKC",
        TAG_SIID => "SIID",
        TAG_SUDA => "SUDa",
        TAG_STDT => "StDt",
        TAG_IVDT => "IVDt",
        TAG_UVGU => "UVGu",
        TAG_RMFR => "RMFr",
        TAG_RMSZ => "RMSz",
        TAG_TMRU => "TmrU",
        TAG_DELT => "DelT",
        TAG_INST => "Inst",
        TAG_TRID => "TriD",
        _ => return None,
    })
}

/// The header keys, in the header reader's recorded order.
pub const HEADER_KEYS: [Tag; 4] = [TAG_SFSF, TAG_SIZE, TAG_CMFD, TAG_LBSS];
/// The sample-record keys, in the record reader's recorded order.
pub const RECORD_KEYS: [Tag; 7] = [
    TAG_PIID, TAG_PSIN, TAG_SPUI, TAG_PRIN, TAG_PUAI, TAG_SRCI, TAG_SRCS,
];
/// The stat-table keys, in the stat builder's recorded order.
pub const STAT_KEYS: [Tag; 6] = [TAG_STEC, TAG_SPEC, TAG_SPBN, TAG_SPKC, TAG_SIID, TAG_SUDA];
/// The frame-loop key pair.
pub const FRAME_KEYS: [Tag; 2] = [TAG_RMFR, TAG_RMSZ];
/// The timeline-event key pair.
pub const TIMELINE_KEYS: [Tag; 2] = [TAG_TMRU, TAG_DELT];
/// The per-player ingest keys.
pub const PLAYER_KEYS: [Tag; 3] = [TAG_STDT, TAG_IVDT, TAG_UVGU];

/// The sample-record reader's row stride (`FUN_140a1fc30`).
pub const RECORD_ROW_STRIDE: usize = 0x18;
/// The stat-table builder's row stride (`FUN_140a22510`).
pub const STAT_ROW_STRIDE: usize = 0x48;

/// Decode the readable tag out of a stream's first four bytes: the byte
/// run reversed. This is the pass-54 byte-order rule ("decode by reversing
/// Ghidra's little-endian u32 print"), applied to bytes rather than to the
/// printed constant.
#[must_use]
pub fn readable_from_bytes(bytes: [u8; 4]) -> String {
    let mut out = String::with_capacity(4);
    for &b in bytes.iter().rev() {
        out.push(b as char);
    }
    out
}

/// The key for a readable tag, when the tag is in the vocabulary. The
/// inverse of [`readable_from_bytes`]: `SFSF` reverses to the byte run
/// `FSFS`, whose little-endian u32 is the key.
#[must_use]
pub fn tag_key(name: &str) -> Option<Tag> {
    let bytes = name.as_bytes();
    if bytes.len() != 4 {
        return None;
    }
    let run = [bytes[3], bytes[2], bytes[1], bytes[0]];
    let key = u32::from_le_bytes(run);
    // Only the recorded vocabulary answers: a reversed key that is not a
    // recorded tag is a name this tier does not know.
    tag_name(key).map(|_| key)
}

/// A parsed sample-stream header: the `SFSF` magic, checked.
///
/// The header reader's remaining keys (`Size`, `CmFD`, `LBSS`) have no
/// recorded field layout, so the parse stops after the magic — the open
/// part is the layout, and this struct says where the read ends rather
/// than inventing the rest of the header.
#[derive(Debug, PartialEq, Eq)]
pub struct SampleHeader {
    /// The first four bytes of the decompressed stream, as the key.
    pub magic: Tag,
}

/// Check a decompressed sample stream's `SFSF` magic.
///
/// `Err` carries what was found, so a caller can tell a wrong container
/// from a truncated one.
pub fn sample_header(bytes: &[u8]) -> Result<SampleHeader, HeaderError> {
    if bytes.len() < 4 {
        return Err(HeaderError::Truncated {
            have: bytes.len(),
            need: 4,
        });
    }
    let magic = u32::from_le_bytes([bytes[0], bytes[1], bytes[2], bytes[3]]);
    if magic != TAG_SFSF {
        return Err(HeaderError::BadMagic { found: magic });
    }
    Ok(SampleHeader { magic })
}

/// Why a sample header check refused.
#[derive(Debug, PartialEq, Eq)]
pub enum HeaderError {
    /// Fewer than four bytes.
    Truncated { have: usize, need: usize },
    /// The first key is not `SFSF`.
    BadMagic { found: Tag },
}

/// The playback clock: the tick→seconds scale and the window the playback
/// model drives.
///
/// The scale is `(float)v * _DAT_143871e08 * _DAT_142f85108`
/// (`FUN_1409f9f30`); the two factors' values are not in the record, so
/// the product is a construction parameter here and the doc names where a
/// future read would pin it.
#[derive(Clone, Copy, Debug)]
pub struct PlaybackClock {
    /// The product of the two recorded scale factors.
    pub ticks_per_second: f64,
    /// The window start (`+0x360`), in seconds.
    pub start: f64,
    /// The window end (`+0x368`), in seconds.
    pub end: f64,
}

impl PlaybackClock {
    /// `FUN_1409f9f30`'s conversion: a 16-bit tick field to seconds.
    #[must_use]
    pub fn tick_to_seconds(&self, ticks: u16) -> f64 {
        ticks as f64 * self.ticks_per_second
    }

    /// `FUN_1409fa180`'s normalised progress: `(now - start) / (end -
    /// start)`. The record zeroes the field unless its `+0x352` gate is
    /// set, so an unset window (start == end) answers `None` rather than a
    /// division by zero.
    #[must_use]
    pub fn progress(&self, now: f64) -> Option<f64> {
        let span = self.end - self.start;
        if span == 0.0 {
            return None;
        }
        Some((now - self.start) / span)
    }
}

/// One queued playback command, as `FUN_1409f9f30`/`FUN_1409fab70` post
/// it: `{+0x18 u64 time, +0x20 u16, +0x30 op, +0x34 u16}`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct PlaybackCommand {
    /// `+0x18`.
    pub time: u64,
    /// `+0x20`.
    pub field_20: u16,
    /// `+0x34`.
    pub field_34: u16,
    /// `+0x30`: `1` = seek/advance, `2` = hold for duration.
    pub op: u8,
}

/// `PlaybackCommand`'s op `1`: seek/advance — `FUN_1409fab70`, with
/// `time = now + round(seconds)`.
#[must_use]
pub fn seek_command(now: u64, seconds: f64, field_20: u16, field_34: u16) -> PlaybackCommand {
    PlaybackCommand {
        time: now + seconds.round() as u64,
        field_20,
        field_34,
        op: 1,
    }
}

/// `PlaybackCommand`'s op `2`: hold for duration — `FUN_1409f9f30`, with
/// the converted duration as the time field.
#[must_use]
pub fn hold_command(seconds: f64, field_20: u16, field_34: u16) -> PlaybackCommand {
    PlaybackCommand {
        time: seconds as u64,
        field_20,
        field_34,
        op: 2,
    }
}

/// The replay chunk loader's slot states (`FUN_1409ed4c0`/`FUN_1409ed8a0`):
/// `2` marks a slot in flight, `4` a failed read.
pub const SLOT_STATE_IN_FLIGHT: u32 = 2;
/// A failed chunk read.
pub const SLOT_STATE_FAILED: u32 = 4;
/// The loader's slot count.
pub const CHUNK_LOADER_SLOTS: usize = 5;
/// Each slot is a `{ptr, count, cap}` triple, 0x18 bytes.
pub const CHUNK_LOADER_SLOT_STRIDE: usize = 0x18;

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_demo_magic_and_dispatch_match_the_record() {
        assert_eq!(DEMO_MAGIC, 0x7495_1746_55b5_d763);
        assert_eq!(record_consumer(2), Some(0x1409ec2f0));
        assert_eq!(
            record_consumer(3),
            Some(0x1409ec2f0),
            "2 and 3 share the factory"
        );
        assert_eq!(record_consumer(4), Some(0x140c0fe60));
        assert_eq!(
            record_consumer(5),
            Some(0x1409ea7d0),
            "5 is the manifest.json loader"
        );
        assert_eq!(record_consumer(6), Some(0x140f78a90));
        assert_eq!(record_consumer(7), Some(0x140f78ec0));
        assert_eq!(record_consumer(0), None, "no arm for 0");
        assert_eq!(record_consumer(8), None, "no arm past 7");
        assert_eq!(DEMO_EVENTS, [9, 0x1a]);
        assert_eq!(DEMO_STATE_APPLIED, 1);
    }

    #[test]
    fn every_recorded_key_prints_its_readable_tag_by_reversal() {
        // The pass-54 pairs: printed constant -> readable tag.
        let pairs: [(Tag, &str); 26] = [
            (TAG_SFSF, "SFSF"),
            (TAG_SIZE, "Size"),
            (TAG_CMFD, "CmFD"),
            (TAG_LBSS, "LBSS"),
            (TAG_PIID, "PIID"),
            (TAG_PSIN, "PSIn"),
            (TAG_SPUI, "SPUI"),
            (TAG_PRIN, "PrIn"),
            (TAG_PUAI, "PUAI"),
            (TAG_SRCI, "SrcI"),
            (TAG_SRCS, "SrcS"),
            (TAG_STEC, "StEC"),
            (TAG_SPEC, "SpEC"),
            (TAG_SPBN, "SpBN"),
            (TAG_SPKC, "SpKC"),
            (TAG_SIID, "SIID"),
            (TAG_SUDA, "SUDa"),
            (TAG_STDT, "StDt"),
            (TAG_IVDT, "IVDt"),
            (TAG_UVGU, "UVGu"),
            (TAG_RMFR, "RMFr"),
            (TAG_RMSZ, "RMSz"),
            (TAG_TMRU, "TmrU"),
            (TAG_DELT, "DelT"),
            (TAG_INST, "Inst"),
            (TAG_TRID, "TriD"),
        ];
        for (key, name) in pairs {
            assert_eq!(tag_name(key), Some(name), "key {key:#010x}");
            // The byte-reversal rule: the key's little-endian bytes read
            // backwards spell the tag.
            let bytes = key.to_le_bytes();
            assert_eq!(readable_from_bytes(bytes), name, "bytes of {key:#010x}");
            assert_eq!(tag_key(name), Some(key), "name {name}");
        }
    }

    #[test]
    fn the_recorded_constants_carry_the_printed_hex() {
        // The constants exactly as the pass-54 record prints them.
        assert_eq!(TAG_SFSF, 0x5346_5346);
        assert_eq!(TAG_SIZE, 0x5369_7a65);
        assert_eq!(TAG_CMFD, 0x436d_4644);
        assert_eq!(TAG_LBSS, 0x4c42_5353);
        assert_eq!(TAG_PIID, 0x5049_4944);
        assert_eq!(TAG_PSIN, 0x5053_496e);
        assert_eq!(TAG_SPUI, 0x5350_5549);
        assert_eq!(TAG_SRCI, 0x5372_6349);
        assert_eq!(TAG_STEC, 0x5374_4543);
        assert_eq!(TAG_SUDA, 0x5355_4461);
        assert_eq!(TAG_UVGU, 0x5556_4775);
        assert_eq!(TAG_RMFR, 0x524d_4672);
        assert_eq!(TAG_RMSZ, 0x524d_537a);
        assert_eq!(TAG_TMRU, 0x546d_7255);
        assert_eq!(TAG_DELT, 0x4465_6c54);
        // The groups carry their readers' orders.
        assert_eq!(HEADER_KEYS[0], TAG_SFSF);
        assert_eq!(RECORD_KEYS.len(), 7);
        assert_eq!(STAT_KEYS.len(), 6);
        assert_eq!(RECORD_ROW_STRIDE, 0x18);
        assert_eq!(STAT_ROW_STRIDE, 0x48);
    }

    #[test]
    fn an_unknown_key_has_no_name_and_a_vocabulary_name_has_its_key() {
        assert_eq!(tag_name(0), None);
        assert_eq!(tag_name(0xffff_ffff), None);
        assert_eq!(tag_key(""), None, "not four bytes");
        assert_eq!(tag_key("ABCDE"), None);
        assert_eq!(tag_key("XXXX"), None, "reverses to no recorded key");
    }

    #[test]
    fn the_sample_header_checks_the_magic_and_only_the_magic() {
        // SFSF on the stream is the byte run FSFS (the reversal rule).
        let bytes = TAG_SFSF.to_le_bytes();
        assert_eq!(sample_header(&bytes), Ok(SampleHeader { magic: TAG_SFSF }));
        // Anything else names what it found.
        assert_eq!(
            sample_header(&[0, 0, 0, 0]),
            Err(HeaderError::BadMagic { found: 0 })
        );
        assert_eq!(
            sample_header(&[1, 2, 3]),
            Err(HeaderError::Truncated { have: 3, need: 4 })
        );
    }

    #[test]
    fn the_playback_clock_converts_ticks_and_normalises_progress() {
        // A 30-tick-per-second scale (the 1/30 s constant the demo record
        // carries as 0x3c888889 in its sibling tier) exercises both paths.
        let clock = PlaybackClock {
            ticks_per_second: 1.0 / 30.0,
            start: 10.0,
            end: 70.0,
        };
        assert!((clock.tick_to_seconds(30) - 1.0).abs() < 1e-12);
        assert!((clock.tick_to_seconds(0) - 0.0).abs() < 1e-12);
        assert!((clock.tick_to_seconds(u16::MAX) - 65535.0 / 30.0).abs() < 1e-12);
        // Progress: the window's midpoint answers 0.5.
        assert!((clock.progress(40.0).expect("window is set") - 0.5).abs() < 1e-12);
        assert!((clock.progress(10.0).expect("window is set") - 0.0).abs() < 1e-12);
        assert!((clock.progress(70.0).expect("window is set") - 1.0).abs() < 1e-12);
        // An unset window answers None instead of dividing by zero.
        let unset = PlaybackClock {
            ticks_per_second: 1.0,
            start: 5.0,
            end: 5.0,
        };
        assert_eq!(unset.progress(5.0), None);
    }

    #[test]
    fn the_two_ops_are_seek_and_hold() {
        // Op 1: time = now + round(seconds).
        let seek = seek_command(100, 2.6, 7, 8);
        assert_eq!(
            seek,
            PlaybackCommand {
                time: 103,
                field_20: 7,
                field_34: 8,
                op: 1
            }
        );
        // Op 2: time = the converted duration.
        let hold = hold_command(2.6, 7, 8);
        assert_eq!(hold.time, 2, "the duration truncates into the u64 field");
        assert_eq!(hold.op, 2);
        // A half-second seek rounds to the nearer whole second.
        assert_eq!(seek_command(0, 0.5, 0, 0).time, 1);
        assert_eq!(seek_command(0, 0.4, 0, 0).time, 0);
    }

    #[test]
    fn the_chunk_loader_slot_states_are_the_recorded_pair() {
        assert_eq!(SLOT_STATE_IN_FLIGHT, 2);
        assert_eq!(SLOT_STATE_FAILED, 4);
        assert_eq!(CHUNK_LOADER_SLOTS, 5);
        assert_eq!(CHUNK_LOADER_SLOT_STRIDE, 0x18);
    }
}
