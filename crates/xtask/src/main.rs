//! The project's own commands: one way to ask "is this tree healthy?".
//!
//! ```text
//! cargo xtask verify                 # the gate: fmt, the four doc checks,
//!                                    # clippy, the library tests
//! cargo xtask dev-index              # are the tool tables in docs/tools.md current?
//! cargo xtask deviation-check        # does the code match the deviations table?
//! cargo xtask frame-check            # do the docs cite only the one address frame?
//! ```
//!
//! The gate is what "done" means in this project: a change is done when
//! `cargo xtask verify` passes and the docs that describe it are updated.
//! There is one gate and it has no switches, because a second, cheaper gate
//! is a gate an agent believes it has run.
//!
//! **What the gate does not run is the integration suites** (`tests/*.rs` in
//! each crate). They read the operator's install, they are the expensive half,
//! and they are not part of this command: clippy still compiles every one of
//! them (`--all-targets`), so a broken test target fails the gate, but running
//! them is a separate act:
//!
//! ```text
//! cargo test --release --workspace --tests    # the integration suites
//! ```
//!
//! A suite left out has not been run. Say so; never imply a green install pass.

use std::process::{Command, ExitCode};

fn run(label: &str, program: &str, args: &[&str]) -> bool {
    println!("\n== {label} ==");
    match Command::new(program).args(args).status() {
        Ok(status) if status.success() => {
            println!("-- {label}: ok");
            true
        }
        Ok(status) => {
            println!("-- {label}: FAILED ({status})");
            false
        }
        Err(e) => {
            println!("-- {label}: could not run {program} ({e})");
            false
        }
    }
}

fn python(script: &str, args: &[&str]) -> bool {
    let mut all: Vec<String> = vec![format!("dev/{script}")];
    all.extend(args.iter().map(|a| a.to_string()));
    let all: Vec<&str> = all.iter().map(String::as_str).collect();
    // Windows names its interpreter `python`; most Linux distributions ship
    // only `python3`. Try both so the gate runs on either.
    let ok = run(&format!("{script} (python)"), "python", &all)
        || run(&format!("{script} (python3)"), "python3", &all);
    ok
}

fn verify() -> bool {
    // Cheap first: format and the four doc checks answer in a second, so a
    // stale table is visible before the workspace spends any time compiling.
    let mut ok = run("cargo fmt --check", "cargo", &["fmt", "--check"]);
    ok &= python("make_index.py", &["--check"]);
    ok &= python("deviation_check.py", &["--check"]);
    ok &= python("frame_check.py", &["--check"]);
    ok &= python("pe_layout.py", &["--check"]);

    // `--all-targets` is what keeps the integration suites honest here: they
    // are not run, but they are compiled, so a test target that no longer
    // builds still fails this gate.
    ok &= run(
        "cargo clippy",
        "cargo",
        &[
            "clippy",
            "--workspace",
            "--all-targets",
            "--",
            "-D",
            "warnings",
        ],
    );

    // The library targets only. `--no-fail-fast` keeps every crate's suite in
    // the report once one fails, so the log names all of them.
    ok &= run(
        "cargo test (lib)",
        "cargo",
        &[
            "test",
            "--release",
            "--workspace",
            "--lib",
            "--no-fail-fast",
        ],
    );
    ok
}

fn main() -> ExitCode {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let cmd = args.first().map(String::as_str).unwrap_or("verify");
    if args.len() > 1 {
        eprintln!("{cmd} takes no arguments\n\n{HELP}");
        return ExitCode::from(2);
    }
    let ok = match cmd {
        "verify" => verify(),
        "dev-index" => python("make_index.py", &["--check"]),
        "deviation-check" => python("deviation_check.py", &["--check"]),
        "frame-check" => python("frame_check.py", &["--check"]),
        "pe-layout" => python("pe_layout.py", &["--check"]),
        "help" | "--help" | "-h" => {
            println!("{HELP}");
            true
        }
        other => {
            eprintln!("unknown command: {other}\n\n{HELP}");
            return ExitCode::from(2);
        }
    };
    if ok {
        println!("\nall good");
        ExitCode::SUCCESS
    } else {
        println!("\nsomething failed");
        ExitCode::FAILURE
    }
}

const HELP: &str = "\
cargo xtask <command>

  verify            the gate: fmt, the four doc checks, clippy (-D warnings,
                    every target, so the integration suites compile) and the
                    library tests. It does not run the integration suites;
                    those read the install and are run with
                    `cargo test --release --workspace --tests`.
                    It takes no flags: there is one gate.
  dev-index         check that the generated tool tables in docs/tools.md
                    match the tools on disk
  deviation-check   check that the deviations table and the code agree
  frame-check       check that the docs cite only the one address frame
  pe-layout         check which addresses are install bytes and which are BSS
";
