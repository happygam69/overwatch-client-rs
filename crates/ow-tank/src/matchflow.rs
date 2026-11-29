//! The match-flow enums — queue errors, saved-match errors, game modes,
//! roles and match phases, decoded from the image's own name pages.
//!
//! These are the client's vocabulary tiers, read as in-place XOR-8 page
//! belts and switch tables. Every name below is a decoded page, not a
//! guessed label; every value-to-name mapping is the array order the record
//! states.
//!
//! | tier | source | shape |
//! |---|---|---|
//! | queue error | `0x1405ddb40` | 13 consecutive pages `0x14384dad0`–`0x14384dc80`, `i ≤ 0xc` indexes them, the page at `0x14384dc8c` answers beyond |
//! | saved-match errors | `0x140620410` / `0x14061fef0` | two name groups (`0x143850698`–`0x14385078c`, an 8-entry pointer table at `0x143850540`) |
//! | game mode | `0x1409d2f00` | 16-case switch, name pages from `0x143865878` |
//! | role | `0x1406a0e70` | names at `0x143850dc0`–`0x143850e24`, `!!UNKNOWN!!` beyond 3 |
//! | match phase | `0x143850ff8`–`0x14385112c` | the phase-name table |
//!
//! The UI composer that consumes the queue errors is `0x1405df080`; the
//! game-mode switch's twin document writer is `0x1409d3630`.

/// The match-queue error enum, `0x1405ddb40`: the value-to-name mapping is
/// the array order of the 13 decoded pages.
pub const QUEUE_ERRORS: [&str; 13] = [
    "UserRequest",
    "QueuePopped",
    "QueueNotReserved",
    "InvalidRulesetGUID",
    "ServerError",
    "ServerDraining",
    "ReadyCheckTimeout",
    "PartyNotFound",
    "PartyAlreadyExistsInDifferentQueue",
    "PartyFailedToJoinMatch",
    "RulesetGUIDNotEnabled",
    "CrossPlayChanged",
    "MatchInputPoolChanged",
];

/// The queue-error name for `code`; every code past the table answers the
/// record's else-page, `Invalid`.
#[must_use]
pub fn queue_error_name(code: u32) -> &'static str {
    QUEUE_ERRORS
        .get(code as usize)
        .copied()
        .unwrap_or("Invalid")
}

/// The first saved-match error group (`0x140620410`'s mode-name pages).
pub const SAVED_MATCH_ERRORS: [&str; 9] = [
    "SUCCESS",
    "INTERNAL_ERROR",
    "ENTITY_EXPIRED",
    "PERSISTENCE_ERROR",
    "MAX_SAVED_MATCHES",
    "ALREADY_SAVED",
    "NOT_IN_RECENT_MATCHES",
    "MATCH_NOT_EXISTS",
    "UNKNOWN",
];

/// The second saved-match error group (`0x14061fef0`'s 8-entry pointer
/// table). The table holds one more entry than the record's name list; the
/// names are listed in the record's order and the lookup answers
/// `UNKNOWN` past them.
pub const SAVED_MATCH_ERRORS_2: [&str; 7] = [
    "SUCCESS",
    "PERSISTENCE_ERROR",
    "MATCH_NOT_TRACKED",
    "FEATURE_DISABLED",
    "INTERNAL_ERROR",
    "PROFANITY_ERROR",
    "UNKNOWN",
];

/// The saved-match name for `code` in the first group's numbering.
#[must_use]
pub fn saved_match_error_name(code: u32) -> &'static str {
    SAVED_MATCH_ERRORS
        .get(code as usize)
        .copied()
        .unwrap_or("UNKNOWN")
}

/// The game-mode enum of `0x1409d2f00`'s 16-case switch.
///
/// Values `1..=0xf` carry names; `0` and anything `>= 0x10` are the
/// record's `Unknown` arm.
pub const GAME_MODES: [(u32, &str); 15] = [
    (0x1, "Unranked"),
    (0x2, "Custom Game"),
    (0x3, "Practice"),
    (0x4, "PvE"),
    (0x5, "Tutorial"),
    (0x6, "Skirmish"),
    (0x7, "VS AI"),
    (0x8, "VS AI Skirmish"),
    (0x9, "Ranked"),
    (0xa, "Ranked Skirmish"),
    (0xb, "Ruleset"),
    (0xc, "Ruleset Skirmish"),
    (0xd, "Ranked Offseason"),
    (0xe, "Ranked Offseason Skirmish"),
    (0xf, "Development"),
];

/// The game-mode name for `mode`: `Unknown` for `0` and every value past
/// the switch, exactly as the record's default arm does.
#[must_use]
pub fn game_mode_name(mode: u32) -> &'static str {
    if mode == 0 || mode > 0xf {
        return "Unknown";
    }
    GAME_MODES
        .iter()
        .find(|(value, _)| *value == mode)
        .map(|(_, name)| *name)
        .unwrap_or("Unknown")
}

/// The role enum (`0x1406a0e70`): `0` None, `1` Damage, `2` Tank,
/// `3` Support. The record's else-arm answers the literal page
/// `!!UNKNOWN!!`.
pub const ROLES: [&str; 4] = ["None", "Damage", "Tank", "Support"];

/// The role name for `role`.
#[must_use]
pub fn role_name(role: u32) -> &'static str {
    ROLES.get(role as usize).copied().unwrap_or("!!UNKNOWN!!")
}

/// The match-phase name table, `0x143850ff8`–`0x14385112c`.
pub const MATCH_PHASES: [&str; 10] = [
    "BanResolved",
    "HeroDraftStart",
    "HeroDraftPrep",
    "HeroDraftBan",
    "HeroDraftPick",
    "HeroDraftResolved",
    "InstanceSpinUp",
    "PregameLeaver",
    "Gameplay",
    "Failed",
];

/// The phase name for `phase`, in table order; phases past the table are
/// not in the record and answer `None` rather than a repeated name.
#[must_use]
pub fn match_phase_name(phase: u32) -> Option<&'static str> {
    MATCH_PHASES.get(phase as usize).copied()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_queue_error_mapping_is_the_recorded_array_order() {
        assert_eq!(queue_error_name(0), "UserRequest");
        assert_eq!(queue_error_name(1), "QueuePopped");
        assert_eq!(queue_error_name(6), "ReadyCheckTimeout");
        assert_eq!(queue_error_name(12), "MatchInputPoolChanged");
        // The else-page answers every code past 0xc.
        assert_eq!(queue_error_name(13), "Invalid");
        assert_eq!(queue_error_name(0xffff), "Invalid");
        assert_eq!(QUEUE_ERRORS.len(), 13, "13 consecutive pages");
    }

    #[test]
    fn both_saved_match_groups_end_in_unknown() {
        assert_eq!(saved_match_error_name(0), "SUCCESS");
        assert_eq!(saved_match_error_name(3), "PERSISTENCE_ERROR");
        assert_eq!(saved_match_error_name(8), "UNKNOWN");
        assert_eq!(saved_match_error_name(9), "UNKNOWN", "past the list");
        assert_eq!(SAVED_MATCH_ERRORS_2.last().copied(), Some("UNKNOWN"));
        assert_eq!(SAVED_MATCH_ERRORS_2[2], "MATCH_NOT_TRACKED");
    }

    #[test]
    fn every_named_game_mode_is_found_and_the_default_arm_is_unknown() {
        assert_eq!(game_mode_name(1), "Unranked");
        assert_eq!(game_mode_name(2), "Custom Game");
        assert_eq!(game_mode_name(9), "Ranked");
        assert_eq!(game_mode_name(0xf), "Development");
        // The record's default arm: 0 and >= 0x10.
        assert_eq!(game_mode_name(0), "Unknown");
        assert_eq!(game_mode_name(0x10), "Unknown");
        assert_eq!(game_mode_name(u32::MAX), "Unknown");
        // The named values are 1..=0xf with no gap.
        for mode in 1..=0xfu32 {
            assert_eq!(game_mode_name(mode), GAME_MODES[(mode - 1) as usize].1);
        }
    }

    #[test]
    fn the_role_enum_names_four_values_and_flags_the_rest() {
        assert_eq!(role_name(0), "None");
        assert_eq!(role_name(1), "Damage");
        assert_eq!(role_name(2), "Tank");
        assert_eq!(role_name(3), "Support");
        assert_eq!(role_name(4), "!!UNKNOWN!!", "the record's else page");
    }

    #[test]
    fn the_match_phase_table_is_in_recorded_order() {
        assert_eq!(match_phase_name(0), Some("BanResolved"));
        assert_eq!(match_phase_name(8), Some("Gameplay"));
        assert_eq!(match_phase_name(9), Some("Failed"));
        assert_eq!(match_phase_name(10), None, "past the table");
        // The phases the hero-draft tier walks, in order.
        let draft: Vec<_> = (1..=5).filter_map(match_phase_name).collect();
        assert_eq!(
            draft,
            [
                "HeroDraftStart",
                "HeroDraftPrep",
                "HeroDraftBan",
                "HeroDraftPick",
                "HeroDraftResolved"
            ]
        );
    }
}
