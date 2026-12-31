#[cfg(windows)]
mod gfx;
#[cfg(windows)]
mod window;

#[cfg(windows)]
use std::error::Error;
#[cfg(windows)]
use std::time::Instant;

#[cfg(windows)]
use glam::Vec3;
#[cfg(windows)]
use ow_render::request::{DeviceRequest, SwapChainRequest};
#[cfg(windows)]
use ow_render::WindowSurface;
#[cfg(windows)]
use ow_viewer::camera::{Camera, MoveInput};

#[cfg(windows)]
use crate::gfx::{DrawParams, Renderer};

#[cfg(windows)]
struct Options {
    scene_args: Vec<String>,
    screenshot: Option<String>,
    frames: u32,
    width: u32,
    height: u32,
    tour: bool,
}

#[cfg(windows)]
impl Default for Options {
    fn default() -> Self {
        Self {
            scene_args: Vec::new(),
            screenshot: None,
            frames: 3,
            width: 1280,
            height: 720,
            tour: false,
        }
    }
}

#[cfg(windows)]
fn next_arg(args: &[String], i: &mut usize, flag: &str) -> Result<String, String> {
    *i += 1;
    args.get(*i)
        .cloned()
        .ok_or_else(|| format!("{flag} needs a value"))
}

/// Split the viewer's own flags from the arguments `ow_scene::build` reads.
#[cfg(windows)]
fn parse_args(args: &[String]) -> Result<Options, String> {
    let mut opts = Options::default();
    let mut i = 0;
    while i < args.len() {
        let flag = args[i].as_str();
        match flag {
            "--screenshot" | "--shot" => {
                opts.screenshot = Some(next_arg(args, &mut i, flag)?);
            }
            "--frames" => {
                let value = next_arg(args, &mut i, flag)?;
                opts.frames = value
                    .parse()
                    .map_err(|_| format!("--frames: not a number: {value}"))?;
            }
            "--width" => {
                let value = next_arg(args, &mut i, flag)?;
                opts.width = value
                    .parse()
                    .map_err(|_| format!("--width: not a number: {value}"))?;
            }
            "--height" => {
                let value = next_arg(args, &mut i, flag)?;
                opts.height = value
                    .parse()
                    .map_err(|_| format!("--height: not a number: {value}"))?;
            }
            "--tour" => opts.tour = true,
            "--no-vsync" => {}
            _ => opts.scene_args.push(args[i].clone()),
        }
        i += 1;
    }
    if opts.width == 0 || opts.height == 0 {
        return Err("window size must be non-zero".into());
    }
    Ok(opts)
}

/// Advance the tour camera: through the scene's placements when there are
/// any, otherwise an orbit around the hero's spot.
#[cfg(windows)]
fn update_tour(cam: &mut Camera, points: &[Vec3], segment: &mut usize, t: &mut f32, dt: f32) {
    if points.len() >= 2 {
        *t += dt / 6.0;
        while *t >= 1.0 {
            *t -= 1.0;
            *segment = (*segment + 1) % points.len();
        }
        let a = points[*segment];
        let b = points[(*segment + 1) % points.len()];
        let s = *t * *t * (3.0 - 2.0 * *t);
        cam.eye = a.lerp(b, s);
        let ahead = a.lerp(b, (s + 0.12).min(1.0));
        let d = ahead - cam.eye;
        if d.length_squared() > 1e-6 {
            cam.yaw = d.x.atan2(d.z);
            cam.pitch = (d.y / d.length()).asin().clamp(-1.2, 1.2);
        }
    } else {
        let center = Vec3::new(0.0, 1.0, 0.0);
        let dx = cam.eye.x - center.x;
        let dz = cam.eye.z - center.z;
        let radius = dx.hypot(dz).max(3.0);
        let angle = dx.atan2(dz) + dt * 0.2;
        cam.eye = center + Vec3::new(radius * angle.sin(), 0.0, radius * angle.cos());
        cam.yaw = angle + std::f32::consts::PI;
        cam.pitch = -0.15;
    }
}

#[cfg(windows)]
fn main() -> Result<(), Box<dyn Error>> {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let opts = parse_args(&args)?;

    let loaded = ow_scene::load(&opts.scene_args)?;
    let load_state = loaded.load.state().name();
    let mut scene = loaded.scene;
    println!(
        "viewer: {}x{}, {} placements, {} models, {} draws, {} triangles, load {load_state}, {}",
        opts.width,
        opts.height,
        scene.placements,
        scene.models_loaded,
        scene.draws.len(),
        scene.triangle_count(),
        if opts.screenshot.is_some() {
            "screenshot mode"
        } else {
            "interactive"
        }
    );

    let screenshot_mode = opts.screenshot.is_some();
    let mut win = window::Window::new(opts.width, opts.height, !screenshot_mode)?;
    let hwnd = win.hwnd();
    let mut surface = WindowSurface::new(
        hwnd.0,
        DeviceRequest::default(),
        SwapChainRequest::client_default(opts.width, opts.height, 1),
    )?;
    let mut renderer = {
        let device = surface.device().raw();
        let context = surface.device().context();
        Renderer::new(device, context, opts.width, opts.height, &scene)?
    };

    let mut cam = Camera::from_scene(&scene);
    let mut width = opts.width;
    let mut height = opts.height;
    let mut paused = false;
    let mut tour = opts.tour;
    let tour_points = scene.tour_points(12);
    let mut tour_segment = 0usize;
    let mut tour_t = 0.0f32;
    let mut last = Instant::now();
    if !screenshot_mode {
        println!(
            "controls: WASD move, Shift run, Q/E down/up, hold RMB or arrows look, \
             F1 tour, P pause anim, R reset, Esc quit"
        );
    }

    let screenshot_frames = opts.frames.max(1);
    let mut frame = 0u32;
    loop {
        if !win.pump() {
            break;
        }
        let dt = if screenshot_mode {
            1.0 / 60.0
        } else {
            let now = Instant::now();
            let dt = (now - last).as_secs_f32().min(0.1);
            last = now;
            dt
        };

        if !screenshot_mode {
            let input = win.poll();
            if input.quit {
                break;
            }
            if input.reset {
                cam = Camera::from_scene(&scene);
            }
            if input.toggle_tour {
                tour = !tour;
            }
            if input.pause {
                paused = !paused;
            }
            cam.apply_look(input.look_dx, input.look_dy);
            let arrow_dx = (input.look_right as i32 - input.look_left as i32) as f32 * 650.0 * dt;
            let arrow_dy = (input.look_down as i32 - input.look_up as i32) as f32 * 650.0 * dt;
            if arrow_dx != 0.0 || arrow_dy != 0.0 {
                cam.apply_look(arrow_dx, arrow_dy);
            }
            if !tour {
                cam.move_input(
                    &MoveInput {
                        forward: input.forward,
                        back: input.back,
                        left: input.left,
                        right: input.right,
                        down: input.down,
                        up: input.up,
                        fast: input.fast,
                    },
                    dt,
                );
            }
        }

        if tour {
            update_tour(&mut cam, &tour_points, &mut tour_segment, &mut tour_t, dt);
        }

        let (cw, ch) = win.client_size();
        if cw > 0 && ch > 0 && (cw != width || ch != height) {
            surface.resize(cw, ch)?;
            {
                let device = surface.device().raw();
                let context = surface.device().context();
                renderer.resize(device, context, cw, ch)?;
            }
            width = cw;
            height = ch;
        }

        if !paused && scene.animation.is_some() {
            scene.animate(dt);
        }

        let aspect = width as f32 / height.max(1) as f32;
        let clear_color = if scene.placements == 0 {
            [0.06, 0.07, 0.09, 1.0]
        } else {
            [0.45, 0.60, 0.78, 1.0]
        };
        {
            let context = surface.device().context();
            renderer.update_joints(context, &scene.joints);
            renderer.update_instances(context, &scene.instances);
            renderer.render(
                context,
                &surface,
                &scene,
                &DrawParams {
                    view_proj: cam.view_proj(aspect).to_cols_array_2d(),
                    eye: cam.eye.to_array(),
                    clear_color,
                },
            )?;
        }

        if let Some(path) = opts.screenshot.as_deref() {
            frame += 1;
            if frame >= screenshot_frames {
                let device = surface.device().raw();
                let context = surface.device().context();
                renderer.save_backbuffer_bmp(device, context, &surface, path)?;
                println!("screenshot: {path}");
                break;
            }
        } else {
            surface.present()?;
        }
    }
    Ok(())
}

#[cfg(not(windows))]
fn main() {
    eprintln!("ow-viewer needs Windows D3D11");
}

#[cfg(all(test, windows))]
mod tests {
    use super::*;

    fn strings(args: &[&str]) -> Vec<String> {
        args.iter().map(|s| s.to_string()).collect()
    }

    #[test]
    fn parse_args_takes_viewer_flags_and_passes_the_rest_through() {
        let opts = parse_args(&strings(&[
            "--hero",
            "3",
            "--hero-only",
            "--look-at",
            "0,1.1,0",
            "--width",
            "900",
            "--height",
            "900",
            "--screenshot",
            "hero.bmp",
            "--frames",
            "5",
            "--no-vsync",
        ]))
        .unwrap();
        assert_eq!(opts.width, 900);
        assert_eq!(opts.height, 900);
        assert_eq!(opts.frames, 5);
        assert_eq!(opts.screenshot.as_deref(), Some("hero.bmp"));
        assert!(!opts.tour);
        assert_eq!(
            opts.scene_args,
            strings(&["--hero", "3", "--hero-only", "--look-at", "0,1.1,0"])
        );
    }

    #[test]
    fn parse_args_shot_alias_tour_and_default_frames() {
        let opts = parse_args(&strings(&["--shot", "x.bmp", "--tour"])).unwrap();
        assert_eq!(opts.screenshot.as_deref(), Some("x.bmp"));
        assert_eq!(opts.frames, 3);
        assert_eq!((opts.width, opts.height), (1280, 720));
        assert!(opts.tour);
        assert!(opts.scene_args.is_empty());
        assert!(parse_args(&strings(&["--width"])).is_err());
        assert!(parse_args(&strings(&["--width", "0"])).is_err());
    }

    #[test]
    fn tour_interpolates_between_points_over_six_seconds() {
        let mut cam = Camera::from_scene(&ow_scene::Scene::empty());
        let points = [Vec3::ZERO, Vec3::new(10.0, 0.0, 0.0)];
        let (mut segment, mut t) = (0usize, 0.0f32);
        update_tour(&mut cam, &points, &mut segment, &mut t, 3.0);
        assert!(
            cam.eye.abs_diff_eq(Vec3::new(5.0, 0.0, 0.0), 1e-4),
            "eye = {:?}",
            cam.eye
        );
        update_tour(&mut cam, &points, &mut segment, &mut t, 3.0);
        assert_eq!(segment, 1);
        assert!((t - 0.0).abs() < 1e-4);
    }

    #[test]
    fn tour_without_placements_orbits_the_hero_spot() {
        let mut cam = Camera::from_scene(&ow_scene::Scene::empty());
        cam.eye = Vec3::new(0.0, 2.0, 0.0);
        let points = [cam.eye];
        let (mut segment, mut t) = (0usize, 0.0f32);
        update_tour(&mut cam, &points, &mut segment, &mut t, 0.0);
        assert!(
            cam.eye.abs_diff_eq(Vec3::new(0.0, 1.0, 3.0), 1e-4),
            "eye = {:?}",
            cam.eye
        );
        assert!((cam.yaw - std::f32::consts::PI).abs() < 1e-5);
        assert!((cam.pitch + 0.15).abs() < 1e-5);
    }
}
