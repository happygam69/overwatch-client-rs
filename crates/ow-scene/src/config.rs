//! Command-line configuration, parsing and framing constants.

use glam::Vec3;

/// The viewer's spawn height above a floor: where `build` puts the eye when
/// the command line and the map do not say otherwise.
///
/// It is the **viewer's own framing constant and nothing else** — the client
/// has no eye-height constant to match. Its camera height is whatever the
/// first-person animation node's own `+0x1350` Y carries that frame
/// (`UpdateFirstPersonCameraPose`, `0x140997b90`, copies it verbatim), and
/// that writer is the FP clip, still unread. The one measured rig constant
/// this must stay consistent with is the neck at `y = 1.7104 m` (both rigs'
/// bind pose, `ow-tank-skel --guid 0x0d00000000000137`), which the spawn
/// clears by 4 cm.
pub const EYE_HEIGHT: f32 = 1.75;

pub(crate) fn parse_vec3(text: &str) -> Option<Vec3> {
    let parts: Vec<f32> = text
        .split(',')
        .map(|p| p.trim().parse().ok())
        .collect::<Option<Vec<_>>>()?;
    if parts.len() != 3 {
        return None;
    }
    Some(Vec3::new(parts[0], parts[1], parts[2]))
}

pub(crate) fn arg<'a>(args: &'a [String], name: &str) -> Option<&'a str> {
    args.iter()
        .position(|a| a == name)
        .and_then(|i| args.get(i + 1))
        .map(String::as_str)
}

/// Owned value following `name` in the argument list, if present.
pub(crate) fn flag(args: &[String], name: &str) -> Option<String> {
    arg(args, name).map(str::to_owned)
}

/// What `--anim` asked for.
#[derive(Debug, Clone)]
pub enum AnimRequest {
    /// `--clip <guid>` named a clip outright.
    Clip(u64),
    /// `--anim` alone: read the drawn model's own idle.
    Idle,
}

/// `Some` when `--anim` or `--clip` asked the scene to animate.
pub(crate) fn animation_request(args: &[String]) -> Option<AnimRequest> {
    let clip = args
        .iter()
        .position(|a| a == "--clip")
        .and_then(|i| args.get(i + 1))
        .and_then(|v| u64::from_str_radix(v.trim_start_matches("0x"), 16).ok());
    match clip {
        Some(clip) => Some(AnimRequest::Clip(clip)),
        None => args
            .iter()
            .any(|a| a == "--anim")
            .then_some(AnimRequest::Idle),
    }
}

/// Parse `--pose <bone>:<axis>:<deg>[,<bone>:<axis>:<deg>…]`.
///
/// An explicit pose is what makes the skinning path visible before the clips
/// are found: the clips are a data question (`docs/formats/animation.md`), while
/// everything the shader needs is here.
pub(crate) fn parse_pose(args: &[String], report: &mut Vec<String>) -> Vec<(usize, char, f32)> {
    let Some(spec) = args
        .iter()
        .position(|a| a == "--pose")
        .and_then(|i| args.get(i + 1))
        .cloned()
    else {
        return Vec::new();
    };
    let mut out = Vec::new();
    for part in spec.split(',') {
        let bits: Vec<&str> = part.trim().split(':').collect();
        if bits.len() != 3 {
            report.push(format!("--pose {part:?}: wants <bone>:<x|y|z>:<degrees>"));
            continue;
        }
        let (Ok(bone), Ok(deg)) = (bits[0].parse::<usize>(), bits[2].parse::<f32>()) else {
            report.push(format!("--pose {part:?}: bone and degrees must be numbers"));
            continue;
        };
        let axis = bits[1].chars().next().unwrap_or('x').to_ascii_lowercase();
        out.push((bone, axis, deg));
    }
    out
}
