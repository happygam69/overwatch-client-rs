//! The client's number-and-time formatters — the scoreboard, career and
//! social screens' arithmetic, read with its constants.
//!
//! Four tiers, each a single recorded function:
//!
//! * the **K/M/B/T magnitude formatter** — `0x1408eacc0`, with its four
//!   recorded thresholds `0x3e9`/`0xf4241`/`0x3b9aca01`/`0xe8d4a51001` and
//!   the five text atoms at `0xde00000000065d4`–`65d8`;
//! * the **duration ladder** — `0x1409d4b10`, units
//!   `s/min/h/day/week/month/year` over the division chain
//!   `0x3c/0x3c/0x18/7/4/0xc`;
//! * the **HUD time row** — `0x140a1bba0`'s mode-8 `H:MM:SS` format (the
//!   same tier's plain-number modes 6 and 9 need no arithmetic);
//! * the **battle-tag validator** — `0x1408f9340`, length 3–12 with the
//!   two byte-arithmetic letter tests.
//!
//! Where a rounding rule is not recorded (the magnitude division and the
//! time row's sub-second handling), the port truncates toward zero and says
//! so here rather than choosing a silent rounding mode.

/// The magnitude formatter's recorded thresholds (`0x1408eacc0`):
/// `0x3e9` (1,001), `0xf4241` (1,000,001), `0x3b9aca01` (10⁹+1) and
/// `0xe8d4a51001` (10¹²+1). A value below the first threshold prints plain;
/// each threshold above it moves one suffix along K/M/B/T.
pub const MAGNITUDE_THRESHOLDS: [u64; 4] = [0x3e9, 0xf4241, 0x3b9aca01, 0xe8d4a51001];

/// The suffixes the thresholds move through, in order; index 0 is the plain
/// number, and the four atoms at `0xde00000000065d4`–`65d8` carry the
/// client's own strings.
pub const MAGNITUDE_SUFFIXES: [&str; 5] = ["", "K", "M", "B", "T"];

/// The magnitude tier a value lands in: `0` plain, `1` K, `2` M, `3` B,
/// `4` T.
#[must_use]
pub fn magnitude_tier(value: u64) -> usize {
    let mut tier = 0;
    for threshold in MAGNITUDE_THRESHOLDS {
        if value >= threshold {
            tier += 1;
        }
    }
    tier
}

/// The scaled magnitude pair `(value, suffix)` the formatter prints.
///
/// The division truncates toward zero — the record gives the thresholds,
/// not the rounding of the scaled value, and a truncating divide is the
/// floor the client's integer path cannot go below.
#[must_use]
pub fn magnitude(value: u64) -> (u64, &'static str) {
    let tier = magnitude_tier(value);
    let mut scaled = value;
    for _ in 0..tier {
        scaled /= 1000;
    }
    (scaled, MAGNITUDE_SUFFIXES[tier])
}

/// The duration ladder's units, `0x1409d4b10`: indices `0..=6`.
pub const DURATION_UNITS: [&str; 7] = ["s", "min", "h", "day", "week", "month", "year"];

/// The ladder's division chain from seconds upward: minutes per second-step
/// (`0x3c`), minutes per hour (`0x3c`), hours per day (`0x18`), days per
/// week (`7`), weeks per month (`4`), months per year (`0xc`).
pub const DURATION_DIVISORS: [u64; 6] = [0x3c, 0x3c, 0x18, 7, 4, 0xc];

/// The ladder's unit for a duration in (whole) seconds: the largest unit
/// whose accumulated divisor still leaves at least one whole unit.
///
/// The record states the units, the divisions and a "half-step rounding"
/// phrase without the selection rule's comparison; the port reads the
/// ladder as the largest whole unit (`>= 1`), which is the reading the
/// division chain makes natural, and pins that choice here.
#[must_use]
pub fn duration_tier(seconds: u64) -> usize {
    let mut tier = 0;
    let mut value = seconds;
    for divisor in DURATION_DIVISORS {
        if value / divisor >= 1 {
            value /= divisor;
            tier += 1;
        } else {
            break;
        }
    }
    tier
}

/// The ladder pair `(value, unit)` for a duration in seconds.
#[must_use]
pub fn duration(seconds: u64) -> (u64, &'static str) {
    let tier = duration_tier(seconds);
    let mut value = seconds;
    for divisor in &DURATION_DIVISORS[..tier] {
        value /= divisor;
    }
    (value, DURATION_UNITS[tier])
}

/// `0x140a1bba0`'s mode-8 row: a duration in seconds formatted `H:MM:SS`.
///
/// The hour is not zero-padded; the minute and second fields are. The
/// sub-second fraction truncates toward zero — the record gives the format,
/// not the fraction's rounding.
#[must_use]
pub fn hud_time(seconds: u64) -> String {
    let hours = seconds / 3600;
    let minutes = (seconds % 3600) / 60;
    let secs = seconds % 60;
    format!("{hours}:{minutes:02}:{secs:02}")
}

/// The battle-tag validator's recorded length bounds (`0x1408f9340`): the
/// gate at `DAT_1439b1e48` accepts 3 through 12 characters.
pub const BATTLE_TAG_MIN_LEN: usize = 3;
/// The battle-tag validator's upper length bound.
pub const BATTLE_TAG_MAX_LEN: usize = 12;

/// The two recorded letter tests of the battle-tag char check. The record
/// prints them as `0x19 < c+0x9f && 0x19 < c+0xbf`; as byte wrap-arounds
/// they are the classic unsigned range tests — `c+0x9f < 0x1a` is
/// `c - 'a' < 26` (lowercase) and `c+0xbf < 0x1a` is `c - 'A' < 26`
/// (uppercase).
#[must_use]
pub fn battle_tag_letter(c: u8) -> bool {
    c.wrapping_add(0x9f) < 0x1a || c.wrapping_add(0xbf) < 0x1a
}

/// The battle-tag char test: the two recorded letter arms, plus the digit
/// arm the record's word "alnum" implies. The digit comparison itself is
/// not printed in the record, so it is the standard `c - '0' < 10` and is
/// marked here as the one completed arm.
#[must_use]
pub fn battle_tag_char(c: u8) -> bool {
    battle_tag_letter(c) || c.wrapping_add(0xd0) < 0x0a
}

/// The validator's verdict, in the record's own result order: the ok page
/// `0x5f`, the bad-chars page `0x60`, and the invalid page
/// `0xde000000000013d`.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum BattleTagVerdict {
    /// `0x5f`.
    Ok,
    /// `0x60`.
    BadChars,
    /// `0xde000000000013d` — the length gate failed.
    Invalid,
}

/// `0x1408f9340`'s local verdict for a tag string: length first, then every
/// character. (The record's further steps — the service name check
/// `0x1407bc8c0` and the telemetry gate — are runtime calls, not local
/// arithmetic, and are not modelled.)
#[must_use]
pub fn battle_tag_verdict(tag: &str) -> BattleTagVerdict {
    let len = tag.chars().count();
    if !(BATTLE_TAG_MIN_LEN..=BATTLE_TAG_MAX_LEN).contains(&len) {
        return BattleTagVerdict::Invalid;
    }
    if tag.bytes().all(battle_tag_char) {
        BattleTagVerdict::Ok
    } else {
        BattleTagVerdict::BadChars
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_magnitude_thresholds_are_the_recorded_constants() {
        assert_eq!(
            MAGNITUDE_THRESHOLDS,
            [1001, 1_000_001, 1_000_000_001, 1_000_000_000_001]
        );
        // The thresholds are 10^k + 1, so a value equal to 10^k stays in the
        // tier below — the boundary is one past the round number.
        assert_eq!(magnitude_tier(1000), 0, "10^3 itself is still plain");
        assert_eq!(magnitude_tier(1001), 1);
        assert_eq!(magnitude_tier(1_000_000), 1, "10^6 itself is still K");
        assert_eq!(magnitude_tier(1_000_001), 2);
        assert_eq!(magnitude_tier(1_000_000_000), 2, "10^9 itself is still M");
        assert_eq!(magnitude_tier(1_000_000_001), 3);
        assert_eq!(magnitude_tier(u64::MAX), 4);
    }

    #[test]
    fn the_magnitude_pair_scales_by_a_thousand_per_tier() {
        assert_eq!(magnitude(999), (999, ""));
        assert_eq!(magnitude(0x3e9), (1, "K"));
        assert_eq!(magnitude(2500), (2, "K"));
        assert_eq!(magnitude(0xf4241), (1, "M"));
        assert_eq!(magnitude(2_500_000), (2, "M"));
        assert_eq!(magnitude(3_500_000_000), (3, "B"));
        assert_eq!(magnitude(7_500_000_000_000), (7, "T"));
        // Zero never scales.
        assert_eq!(magnitude(0), (0, ""));
    }

    #[test]
    fn the_duration_ladder_walks_the_recorded_division_chain() {
        assert_eq!(DURATION_DIVISORS, [60, 60, 24, 7, 4, 12]);
        assert_eq!(duration(59), (59, "s"));
        assert_eq!(duration(60), (1, "min"));
        assert_eq!(duration(3600), (1, "h"));
        assert_eq!(duration(86400), (1, "day"));
        assert_eq!(duration(7 * 86400), (1, "week"));
        assert_eq!(
            duration(28 * 86400),
            (1, "month"),
            "4 weeks make the month step"
        );
        assert_eq!(
            duration(336 * 86400),
            (1, "year"),
            "12 months make the year step"
        );
        // A mixed duration reduces to the largest whole unit: 90 minutes
        // steps up to one whole hour.
        assert_eq!(duration(90 * 60 + 30), (1, "h"));
        assert_eq!(duration(2 * 86400 + 3 * 3600), (2, "day"));
    }

    #[test]
    fn the_ladder_stops_at_the_largest_whole_unit() {
        // 6 days is a day row, not a week row: the half-week does not step.
        assert_eq!(duration(6 * 86400), (6, "day"));
        // 11 whole months (as 30-day steps) is a month row: 11.78 months
        // is under a whole year, so the year step does not fire.
        assert_eq!(duration(11 * 30 * 86400), (11, "month"));
    }

    #[test]
    fn the_hud_time_row_formats_hours_without_padding_and_the_rest_with_it() {
        assert_eq!(hud_time(0), "0:00:00");
        assert_eq!(hud_time(9), "0:00:09");
        assert_eq!(hud_time(65), "0:01:05");
        assert_eq!(hud_time(3600), "1:00:00");
        assert_eq!(hud_time(3661), "1:01:01");
        assert_eq!(hud_time(10 * 3600 + 59 * 60 + 59), "10:59:59");
        assert_eq!(hud_time(100 * 3600), "100:00:00");
    }

    #[test]
    fn the_battle_tag_letter_arms_are_the_two_wrap_around_range_tests() {
        for c in b'a'..=b'z' {
            assert!(battle_tag_letter(c), "lowercase arm accepts {}", c as char);
        }
        for c in b'A'..=b'Z' {
            assert!(battle_tag_letter(c), "uppercase arm accepts {}", c as char);
        }
        // The punctuation the naive `> 0x19` reading would accept is not a
        // letter under the wrap-around form.
        for c in [0u8, b' ', b'!', b'-', b'@', b'[', b'{', 0xff] {
            assert!(!battle_tag_letter(c), "non-letter {c:#04x} refused");
        }
    }

    #[test]
    fn the_battle_tag_char_test_is_the_recorded_alnum_reading() {
        for c in b'0'..=b'9' {
            assert!(battle_tag_char(c), "digit arm accepts {}", c as char);
        }
        assert!(!battle_tag_char(b' '));
        assert!(!battle_tag_char(b'-'));
        assert!(!battle_tag_char(0xff));
    }

    #[test]
    fn the_battle_tag_verdict_applies_length_then_characters() {
        assert_eq!(battle_tag_verdict("Zarya"), BattleTagVerdict::Ok);
        assert_eq!(battle_tag_verdict("Genji123"), BattleTagVerdict::Ok);
        // Length: under 3 and over 12 are the invalid page.
        assert_eq!(battle_tag_verdict("ab"), BattleTagVerdict::Invalid);
        assert_eq!(
            battle_tag_verdict("abcdefghijklm"),
            BattleTagVerdict::Invalid
        );
        assert_eq!(battle_tag_verdict("abc"), BattleTagVerdict::Ok, "3 is in");
        assert_eq!(
            battle_tag_verdict("abcdefghijkl"),
            BattleTagVerdict::Ok,
            "12 is in"
        );
        // Characters: a bad one is the bad-chars page, not invalid.
        assert_eq!(battle_tag_verdict("Bad Tag"), BattleTagVerdict::BadChars);
        assert_eq!(battle_tag_verdict("ok?"), BattleTagVerdict::BadChars);
    }
}
