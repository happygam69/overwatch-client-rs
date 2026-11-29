//! The store tier — purchase errors, request states and the catalog cache
//! row, read from the `0x14099xxxx` band the research calls the store's
//! platform/purchase API.
//!
//! Everything here is a decoded name page or a recorded row layout:
//!
//! * the **Battle.net purchase-error enum** — `0x140993c80` decrypts 76
//!   in-place XOR-8 pages `0x143864110`–`0x143864c38` and answers
//!   `(&PTR_DAT_143863eb0)[id]` for `id <= 0x4b`, with the `UNKNOWN` page
//!   at `0x143864c44` beyond. The array order is the enum.
//! * the **purchase-failure-state enum** — `0x140995520`, six pages.
//! * the **store request states** — the `StoreSystem_C` state machine the
//!   pass-50 read closed: state words at `+0x98` (0, 0xd, 9) and `+0x108`
//!   (0, 4), named by the five plaintext entry points the stratum carries.
//! * the **pending-result status vocabulary** — the 0x98-byte row template
//!   (`DAT_143c39770`) whose `u16 status` field draws from one code set.
//! * the **catalog cache row** — the persisted store-catalog format
//!   (`0x14072e230`): a tagged header, version, build-id, scope, two JSON
//!   blobs, then `0x1b8`-byte product rows, with the schema row
//!   `[2, 0x19, 0, 1]`.
//!
//! The store clock is one recorded rule: every deadline the tier stores is
//! seconds × 1000 (`0x1409957f0` folds the server clock and the DST
//! correction into seconds, then the state machine multiplies).

/// The Battle.net purchase-error enum, `0x140993c80`: 76 pages in array
/// order, ids `0..=0x4b`.
pub const PURCHASE_ERRORS: [&str; 76] = [
    "OK",
    "GENERIC",
    "OTHER_PURCHASE_ACTIVE",
    "LICENSE_OWNED",
    "BPSERVER_UNAVAILABLE",
    "CHALLENGE_UNAVAILABLE",
    "CHALLENGE_FAILED",
    "CHALLENGE_DATA_ERROR",
    "DMAR_DENIED",
    "PRICE_IS_ZERO",
    "PRODUCT_DISABLED",
    "NO_PRODUCT",
    "ACCOUNT_BANNED",
    "BP_BLIZZARD_EXCEPTION",
    "BP_STORE_DOWN",
    "BP_ACCOUNT_DOES_NOT_EXIST",
    "BP_NO_WALLETS_EXIST",
    "BP_PRODUCT_UNIQUENESS",
    "BP_PAYMENT_RESTRICTION",
    "BP_INVALID_CC_NUMBER",
    "BP_INVALID_CC_EXPIRATION",
    "BP_BLOCKED_CC",
    "BP_PAYPAL_EXCEPTION",
    "BP_PAYPAL_INTERNAL_EXCEPTION",
    "BP_INSUFFICIENT_EBALANCE",
    "BP_INVALID_PARAMETER",
    "BP_DUPLICATE_REQUEST",
    "BP_PAYMENT_AUTH_FAILED",
    "BP_PAYMENT_PROVIDER_DENIED",
    "BP_PARENTAL_CONTROL_BLOCKED",
    "BP_THROTTLED",
    "BP_PAYMENT_SERVICE_FAILED",
    "BP_OVERSPENDING_LIMIT",
    "BP_PRICE_MISMATCH",
    "BP_VALIDATE_PURCHASE_RESULT_MISMATCH",
    "BP_INVALID_VALIDATE_PURCHASE_RESULT",
    "BP_UNIQUE_REQUEST_ID_COLLISION",
    "AGW_REQUEST_FAILURE",
    "AGW_REQUEST_TOKEN_ERROR",
    "NO_PURCHASE_TO_CONFIRM",
    "BAD_CONFIRM",
    "USER_CANCEL",
    "TIMEOUT",
    "INVALID_USER",
    "SSO_TOKEN_UNAVAILABLE",
    "SIMPLECHECKOUT_UNAVAILABLE",
    "EMPTY_STORE",
    "STEAM_OVERLAY_DISABLED",
    "VC_BAD_EXTERNAL_TRANSACTION_ID",
    "VC_INSUFFICIENT_BALANCE",
    "VC_INVALID_PRODUCT_ID",
    "VC_INVALID_CURRENCY_ID",
    "VC_CURRENCY_TYPE_MISMATCH",
    "VC_STORE_NOT_READY",
    "VC_OTHER_PURCHASE_ACTIVE",
    "VC_GENERIC_PURCHASE_FAILURE",
    "VC_EXCEED_MAX_IN_PROGRESS_RETRIES",
    "INVALID_PARAMETER_EXCEPTION",
    "CURRENCY_NOT_FOUND",
    "NO_PRICE_MAP_FOR_CURRENCY",
    "INVALID_CURRENCY_TYPE",
    "PRODUCT_NOT_PURCHASABLE",
    "INSUFFICIENT_ACC_VC_BALANCE",
    "DYNAMIC_BUNDLE_PRICE_MISMATCH",
    "DYNAMIC_BUNDLE_INFO_MISSING",
    "PRODUCT_NOT_FOUND_IN_LOCAL_CATALOG",
    "STORE_DISABLED_VIA_CONFIG",
    "PENDING_PLAYER_MERGE",
    "SILENT_FAILURE_VIA_BNET_CODE",
    "MISSING_PRODUCT_CLAIM_TOKEN",
    "PRODUCT_UNAVAILABLE_FOR_REGION",
    "NEXON_DELIVERY_FAILED",
    "NEXON_ITEM_NOT_CONSUMED",
    "NEXON_GENERIC",
    "NEXON_PURCHASE_LIMIT",
    "NEXON_INVALID_ITEM",
];

/// The largest id the page table answers (`id <= 0x4b`).
pub const PURCHASE_ERROR_MAX_ID: u32 = 0x4b;

/// The purchase-error name for `id`; every id past the table answers the
/// `UNKNOWN` page at `0x143864c44`.
#[must_use]
pub fn purchase_error_name(id: u32) -> &'static str {
    if id <= PURCHASE_ERROR_MAX_ID {
        PURCHASE_ERRORS[id as usize]
    } else {
        "UNKNOWN"
    }
}

/// The purchase-failure-state enum, `0x140995520`: six decoded pages.
pub const PURCHASE_FAILURE_STATES: [&str; 6] = [
    "None",
    "PreValidation",
    "NoResponseOrTimeout",
    "InvalidResponseCode",
    "ResponseWithError",
    "UNKNOWN",
];

/// The failure-state name for `state`, in page order.
#[must_use]
pub fn purchase_failure_state_name(state: u32) -> &'static str {
    PURCHASE_FAILURE_STATES
        .get(state as usize)
        .copied()
        .unwrap_or("UNKNOWN")
}

/// The store's named request entries, with the address of each plaintext
/// entry point the stratum carries (`StoreSystem_C`).
pub const REQUEST_STATES: [(&str, u64); 5] = [
    ("LoadProductCatalog", 0x1409930f0),
    ("FinishRequestingExternalProducts", 0x1409931b0),
    ("RequestDynamicBundlePrice", 0x140996750),
    ("RequestGenericProductSetRefresh", 0x1409967f0),
    ("RequestNewGenericProductSet", 0x140996830),
];

/// The two state words the request machine drives, with the value sets the
/// read observed: `+0x98` moves through `{0, 0xd, 9}` and `+0x108` through
/// `{0, 4}`.
pub const REQUEST_STATE_WORD_0X98: [u32; 3] = [0, 0xd, 9];
/// The `+0x108` state word's observed value set.
pub const REQUEST_STATE_WORD_0X108: [u32; 2] = [0, 4];

/// The pending-result template's status vocabulary: the 0x98-byte rows at
/// `DAT_143c39770` draw their `u16 status` from this code set.
pub const PENDING_STATUS_CODES: [u16; 11] = [
    0x102, 0x103, 0x104, 0x105, 0x202, 0x203, 0x204, 0x206, 0x207, 0x208, 0x209,
];

/// The persisted store-catalog cache's row layout, `0x14072e230`:
/// `[tag, header, version, build-id, scope, JSON blob 1, JSON blob 2,
/// product rows]`, with the schema row `[2, 0x19, 0, 1]` and `0x1b8`-byte
/// product rows.
pub const CATALOG_SCHEMA_ROW: [u32; 4] = [2, 0x19, 0, 1];
/// The product row stride inside the catalog cache.
pub const CATALOG_PRODUCT_ROW_SIZE: usize = 0x1b8;

/// The catalog's recorded top-level key strings.
pub const CATALOG_KEYS: [&str; 6] = [
    "PersonalizedShop",
    "AccountDefaultCurrency",
    "Products",
    "GenericProducts",
    "None",
    "UNKNOWN",
];

/// The store clock's recorded unit conversion: every deadline is
/// seconds × 1000. The clock itself (`0x1409957f0`) folds the server time
/// and the DST correction; this is the arithmetic the deadlines share.
#[must_use]
pub fn deadline_from_seconds(seconds: u64) -> u64 {
    seconds * 1000
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_purchase_enum_has_exactly_the_recorded_page_count() {
        assert_eq!(PURCHASE_ERRORS.len(), 76, "76 in-place pages");
        assert_eq!(PURCHASE_ERROR_MAX_ID, 0x4b, "ids <= 0x4b index the table");
        assert!(PURCHASE_ERRORS.len() as u32 > PURCHASE_ERROR_MAX_ID);
    }

    #[test]
    fn the_purchase_enum_is_the_array_order_and_unknown_answers_beyond() {
        assert_eq!(purchase_error_name(0), "OK");
        assert_eq!(purchase_error_name(1), "GENERIC");
        assert_eq!(purchase_error_name(0x4b), "NEXON_INVALID_ITEM");
        assert_eq!(
            purchase_error_name(0x4c),
            "UNKNOWN",
            "the page at 0x143864c44"
        );
        assert_eq!(purchase_error_name(u32::MAX), "UNKNOWN");
        // Spot members of the BP/VC/NEXON bands the record spells in full.
        assert_eq!(purchase_error_name(0x1e), "BP_THROTTLED");
        assert_eq!(purchase_error_name(0x2e), "EMPTY_STORE");
        assert_eq!(purchase_error_name(0x3a), "CURRENCY_NOT_FOUND");
    }

    #[test]
    fn the_failure_state_enum_six_pages_in_order() {
        assert_eq!(purchase_failure_state_name(0), "None");
        assert_eq!(purchase_failure_state_name(1), "PreValidation");
        assert_eq!(purchase_failure_state_name(4), "ResponseWithError");
        assert_eq!(purchase_failure_state_name(5), "UNKNOWN");
        assert_eq!(purchase_failure_state_name(6), "UNKNOWN", "past the pages");
    }

    #[test]
    fn the_request_states_carry_their_entry_points() {
        assert_eq!(REQUEST_STATES[0].0, "LoadProductCatalog");
        assert_eq!(REQUEST_STATES[0].1, 0x1409930f0);
        assert_eq!(
            REQUEST_STATES[2].0, "RequestDynamicBundlePrice",
            "state 1 per the read"
        );
        assert_eq!(
            REQUEST_STATES[3].0, "RequestGenericProductSetRefresh",
            "state 2, deadline +0x10*1000"
        );
        // The state words' observed value sets.
        assert_eq!(REQUEST_STATE_WORD_0X98, [0, 0xd, 9]);
        assert_eq!(REQUEST_STATE_WORD_0X108, [0, 4]);
    }

    #[test]
    fn the_pending_status_vocabulary_is_the_recorded_code_set() {
        assert_eq!(PENDING_STATUS_CODES.len(), 11);
        assert!(PENDING_STATUS_CODES.contains(&0x202));
        assert!(PENDING_STATUS_CODES.contains(&0x203));
        assert!(PENDING_STATUS_CODES.contains(&0x209));
        assert_eq!(PENDING_STATUS_CODES[0], 0x102);
    }

    #[test]
    fn the_catalog_row_layout_matches_the_record() {
        assert_eq!(CATALOG_SCHEMA_ROW, [2, 0x19, 0, 1]);
        assert_eq!(CATALOG_PRODUCT_ROW_SIZE, 0x1b8);
        assert_eq!(CATALOG_KEYS[0], "PersonalizedShop");
        assert_eq!(CATALOG_KEYS[1], "AccountDefaultCurrency");
        assert_eq!(CATALOG_KEYS[2], "Products");
        assert_eq!(CATALOG_KEYS[3], "GenericProducts");
    }

    #[test]
    fn every_deadline_is_seconds_times_one_thousand() {
        assert_eq!(deadline_from_seconds(0), 0);
        assert_eq!(deadline_from_seconds(1), 1000);
        assert_eq!(deadline_from_seconds(60), 60_000);
        // The read's own deadline: a refresh at +0x10 seconds.
        assert_eq!(deadline_from_seconds(0x10), 0x10 * 1000);
    }
}
