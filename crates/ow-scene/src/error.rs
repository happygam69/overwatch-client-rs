//! Error handling for scene construction.
//!
//! Builder failures are human-readable report lines naming the asset or step
//! that failed, so the crate's error is a `String` and callers can print it
//! directly.

/// The crate's error type: a human-readable failure report.
pub type Error = String;

/// Result alias used across the scene crate.
pub type Result<T> = std::result::Result<T, Error>;
