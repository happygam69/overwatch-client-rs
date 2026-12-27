//! The message-format keyword matcher, read from `Overwatch.exe`.
//!
//! `0x142ca9290` (160 B) is a predicate over one span: does it contain a `|`
//! immediately followed by one of the localization keyword table's entries?
//! The table lives at `0x143b0cda8` — ten rows of `0x30` stride, the
//! matcher's do-while bound `0x143b0cf88` being one row past the last —
//! and is zero in the file: the static initialiser `0x142ca9510` fills it
//! through the shared string assign `0x140593b20`, storing each row's
//! `(name, length, handler)` — the name pointer at `+0x00`, the length at
//! `+0x08`, the handler at `+0x28` (the handler slots at `0x143b0cdd0 + i*0x30`
//! are the same rows' `+0x28` column, not a second table).
//!
//! The client walks the span's bytes; at every `|` it walks the rows in
//! order and byte-compares the row's name against the bytes that follow —
//! case-sensitive, no delimiter required after the keyword, first hit wins,
//! and a length of zero matches any bar. The compare may run past the
//! span's end because the span is a NUL-terminated C string; a port that
//! bounds the compare at the span's end is identical, because a name byte
//! is never NUL, so the terminator mismatches every row.
//!
//! The matcher never calls a handler: the return is `al` only, and both
//! callers (`0x142ca4e20`, the string-tier gateway, and `0x141b1db50`, the
//! frontend function) test it as a byte before handing the span to the
//! `|`-grammar interpreter `0x142ca8fc0`. Taking the table as an argument
//! makes the matcher an ordinary exact function.

/// The keyword table's row stride (`0x30`): name at `+0x00`, length at
/// `+0x08`, handler at `+0x28`.
pub const ROW_STRIDE: usize = 0x30;

/// The table's ten rows: `0x143b0cda8 .. 0x143b0cf88`.
pub const ROWS: usize = 10;

/// One keyword row: the name (the `+0x00` string's first `+0x08` bytes)
/// and the handler column at `+0x28`.
pub struct KeywordRow<'a> {
    /// The keyword bytes, without the NUL.
    pub name: &'a [u8],
    /// The handler address the interpreter `0x142ca8fc0` dispatches on; the
    /// matcher itself never reads it.
    pub handler: u64,
}

/// The ten rows the static initialiser `0x142ca9510` writes: the literal at
/// `0x1435ec1a0 + i*4` (three bytes each) and the handler slot
/// `0x143b0cda8 + i*0x30 + 0x28`. The one-line roles are the band read's
/// (`0x142ca4a20..0x142cca460`).
pub const TABLE: [KeywordRow<'static>; ROWS] = [
    KeywordRow {
        name: b"Rjs",
        handler: 0x142caa5d0, // argument pass-through + case-fold
    },
    KeywordRow {
        name: b"Rps",
        handler: 0x142cab620, // French/Spanish contraction
    },
    KeywordRow {
        name: b"Rdc",
        handler: 0x142ca9b90, // digit choice
    },
    KeywordRow {
        name: b"Rpl",
        handler: 0x142cab2a0, // plural category
    },
    KeywordRow {
        name: b"Rcg",
        handler: 0x142ca9af0, // choice by caller
    },
    KeywordRow {
        name: b"Rwg",
        handler: 0x142cabe40, // gender select
    },
    KeywordRow {
        name: b"Raa",
        handler: 0x142ca9a90, // English article
    },
    KeywordRow {
        name: b"Rlc",
        handler: 0x142cab130, // letter case
    },
    KeywordRow {
        name: b"Rfn",
        handler: 0x142caa050, // number format
    },
    KeywordRow {
        name: b"Rfd",
        handler: 0x142ca9e90, // date format
    },
];

/// `0x142ca9290`: does the span contain a `|` immediately followed by one
/// of the rows? The rows are the table as an argument — the registered ten
/// are [`TABLE`] — so the matcher is an ordinary exact function.
pub fn contains_keyword(span: &[u8], rows: &[KeywordRow<'_>]) -> bool {
    // The walk visits every byte of the span in order; an unmatched bar
    // advances by one and keeps scanning ("||Rjs" matches at the second).
    for (cursor, &byte) in span.iter().enumerate() {
        if byte != b'|' {
            continue;
        }
        for row in rows {
            let len = row.name.len();
            // `+0x08` of zero: the empty keyword matches any bar.
            if len == 0 {
                return true;
            }
            // The byte-exact compare of the name against what follows the
            // bar. A tail shorter than the name cannot match: the client
            // would read the NUL the tail ends in, which mismatches every
            // name byte.
            if span.len() >= cursor + 1 + len && &span[cursor + 1..cursor + 1 + len] == row.name {
                return true;
            }
        }
    }
    false
}

#[cfg(test)]
mod tests {
    use super::*;

    fn rows<'a>(names: &'a [&'a [u8]]) -> Vec<KeywordRow<'a>> {
        names
            .iter()
            .map(|name| KeywordRow { name, handler: 0 })
            .collect()
    }

    #[test]
    fn a_bar_followed_by_a_registered_keyword_matches() {
        assert!(contains_keyword(b"Buy |Rpl items", &TABLE));
    }

    #[test]
    fn a_keyword_ending_exactly_at_the_span_end_matches() {
        assert!(contains_keyword(b"|Rjs", &TABLE));
    }

    #[test]
    fn a_span_without_a_bar_does_not_match() {
        assert!(!contains_keyword(b"Rjs Rpl", &TABLE));
    }

    #[test]
    fn the_compare_is_byte_exact_and_case_sensitive() {
        assert!(!contains_keyword(b"|rjs", &TABLE));
        assert!(!contains_keyword(b"|RJ", &TABLE));
        assert!(!contains_keyword(b"|Xjs", &TABLE));
    }

    #[test]
    fn an_unmatched_bar_keeps_scanning() {
        // The first bar's tail is another bar, so the match is at the second.
        assert!(contains_keyword(b"||Rjs", &TABLE));
    }

    #[test]
    fn a_truncated_keyword_at_the_end_does_not_match() {
        // The client would compare the third name byte against the NUL.
        assert!(!contains_keyword(b"|Rj", &TABLE));
    }

    #[test]
    fn an_empty_row_matches_any_bar() {
        let empty = rows(&[b"", b"abc"]);
        assert!(contains_keyword(b"x|y", &empty));
        assert!(contains_keyword(b"|", &empty));
    }

    #[test]
    fn the_registered_table_matches_every_keyword() {
        for row in &TABLE {
            let mut span: Vec<u8> = vec![b'|'];
            span.extend_from_slice(row.name);
            assert!(contains_keyword(&span, &TABLE));
        }
    }

    #[test]
    fn the_registered_table_carries_the_ten_initialiser_rows() {
        assert_eq!(TABLE.len(), ROWS);
        // Every registered keyword is three bytes long — the length the
        // initialiser passes to the string assign.
        for row in &TABLE {
            assert_eq!(row.name.len(), 3);
        }
        // The handler slots are distinct, so no row was doubled.
        let mut seen: Vec<u64> = TABLE.iter().map(|row| row.handler).collect();
        seen.sort_unstable();
        seen.dedup();
        assert_eq!(seen.len(), ROWS);
    }
}
