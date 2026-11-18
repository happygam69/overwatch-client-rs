//! Temporary probe (deleted after measurement): the idle rule over every hero.
//!
//! usage: cargo run -p ow-tank --example charset_probe

use ow_tank::blendtree::{item_idle, IdleRule};
use ow_tank::classreg::ClassRegistry;
use ow_tank::{GameData, ManifestSelector};

fn main() -> std::process::ExitCode {
    let root = ow_casc::install::detect_root().expect("no install");
    let sources = ow_tank::keytable::Sources::discover(std::slice::from_ref(&root));
    let data = GameData::open(
        root.display().to_string(),
        &ManifestSelector::default(),
        &sources,
    )
    .expect("open install");
    let reg = ClassRegistry::load_from_sources(&sources);

    for item in [1usize, 3] {
        let mut ok = 0usize;
        let mut single = 0usize;
        let mut first = 0usize;
        let mut errs = Vec::new();
        let mut clips: Vec<(u32, u64)> = Vec::new();
        let mut heroes = 0usize;
        for guid in data.guids_of_type(ow_tank::guid::types::HERO) {
            if !ow_tank::hero_select::hero_is_playable(&data, guid).unwrap_or(false) {
                continue;
            }
            heroes += 1;
            let Some(parts) =
                ow_tank::entity::hero_parts(&data, ow_tank::guid::index_of(guid)).ok()
            else {
                continue;
            };
            let set = if item == 1 {
                parts.anim_set
            } else {
                parts.view_model_anim_set
            };
            if set == 0 {
                errs.push(format!("0x{guid:016x}: no set"));
                continue;
            }
            match item_idle(&data, reg.inner(), set, item) {
                Ok(idle) => {
                    ok += 1;
                    match idle.rule {
                        IdleRule::SingleAnimationTree => single += 1,
                        IdleRule::FirstClipOfItem => first += 1,
                        IdleRule::NamedByClip => {}
                    }
                    clips.push((ow_tank::guid::index_of(guid), idle.clip));
                }
                Err(e) => errs.push(format!("0x{guid:016x}: {e}")),
            }
        }
        let mut distinct: Vec<u64> = clips.iter().map(|(_, c)| *c).collect();
        distinct.sort_unstable();
        distinct.dedup();
        println!(
            "item {item}: {heroes} hero(es), {ok} idle(s), {single} single-animation, {first} first-clip, {} distinct clip(s), {} error(s)",
            distinct.len(),
            errs.len()
        );
        for d in distinct.iter().take(6) {
            println!(
                "    clip 0x{d:016x} (index {})",
                ow_tank::guid::index_of(*d)
            );
        }
        for e in errs.iter().take(6) {
            println!("    {e}");
        }
    }
    std::process::ExitCode::SUCCESS
}
