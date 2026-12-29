//! The viewer's free-flying camera: position, look angles and input mapping.

use glam::{Mat4, Vec3};

/// Which movement keys are held, independent of the windowing layer.
#[derive(Debug, Clone, Copy, Default)]
pub struct MoveInput {
    pub forward: bool,
    pub back: bool,
    pub left: bool,
    pub right: bool,
    pub down: bool,
    pub up: bool,
    pub fast: bool,
}

/// The viewer's camera.
#[derive(Debug, Clone, Copy)]
pub struct Camera {
    pub eye: Vec3,
    pub yaw: f32,
    pub pitch: f32,
    pub fov_y: f32,
    pub near: f32,
    pub far: f32,
}

impl Camera {
    /// Start from the scene's own eye and look angles, with the viewer's lens.
    pub fn from_scene(scene: &ow_scene::Scene) -> Self {
        Self {
            eye: scene.eye,
            yaw: scene.yaw,
            pitch: scene.pitch,
            fov_y: 70.53_f32.to_radians(),
            near: 0.1,
            far: 16384.0,
        }
    }

    /// Unit forward vector. At yaw 0 the camera looks down +Z, matching the
    /// scene's own convention.
    pub fn forward(&self) -> Vec3 {
        let (sy, cy) = self.yaw.sin_cos();
        let (sp, cp) = self.pitch.sin_cos();
        Vec3::new(sy * cp, sp, cy * cp)
    }

    /// Unit right vector. With `look_to_rh`, screen right at yaw 0 is -X.
    pub fn right(&self) -> Vec3 {
        self.forward().cross(Vec3::Y).normalize()
    }

    pub fn view(&self) -> Mat4 {
        Mat4::look_to_rh(self.eye, self.forward(), Vec3::Y)
    }

    pub fn proj(&self, aspect: f32) -> Mat4 {
        Mat4::perspective_rh(self.fov_y, aspect.max(0.01), self.near, self.far)
    }

    pub fn view_proj(&self, aspect: f32) -> Mat4 {
        self.proj(aspect) * self.view()
    }

    /// Apply mouse delta in pixels (relative motion; positive y is down).
    /// Right-hand look: at yaw 0 forward is +Z and screen right is -X, so a
    /// rightward mouse move (`dx > 0`) decreases yaw.
    pub fn apply_look(&mut self, dx: f32, dy: f32) {
        self.yaw -= dx * 0.0022;
        self.pitch -= dy * 0.0022;
        self.pitch = self.pitch.clamp(-1.5, 1.5);
    }

    /// Move at 6 m/s, quadrupled while Shift is held.
    pub fn move_input(&mut self, input: &MoveInput, dt: f32) {
        let mut dir = Vec3::ZERO;
        let forward = self.forward();
        let right = self.right();
        if input.forward {
            dir += forward;
        }
        if input.back {
            dir -= forward;
        }
        if input.right {
            dir += right;
        }
        if input.left {
            dir -= right;
        }
        if input.up {
            dir += Vec3::Y;
        }
        if input.down {
            dir -= Vec3::Y;
        }
        if dir.length_squared() > 1e-8 {
            let speed = if input.fast { 6.0 * 4.0 } else { 6.0 };
            self.eye += dir.normalize() * speed * dt;
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn level_camera() -> Camera {
        Camera {
            eye: Vec3::ZERO,
            yaw: 0.0,
            pitch: 0.0,
            fov_y: 70.53_f32.to_radians(),
            near: 0.1,
            far: 16384.0,
        }
    }

    #[test]
    fn forward_at_zero_yaw_and_pitch_is_plus_z_and_unit_length() {
        let f = level_camera().forward();
        assert!(f.abs_diff_eq(Vec3::Z, 1e-6), "forward = {f:?}");
        assert!((f.length() - 1.0).abs() < 1e-6, "length = {}", f.length());
    }

    #[test]
    fn right_at_zero_yaw_is_minus_x() {
        let r = level_camera().right();
        assert!(
            r.abs_diff_eq(Vec3::new(-1.0, 0.0, 0.0), 1e-6),
            "right = {r:?}"
        );
    }

    #[test]
    fn view_proj_centres_a_point_ten_metres_ahead() {
        let cam = level_camera();
        let point = cam.eye + cam.forward() * 10.0;
        let clip = cam.view_proj(16.0 / 9.0) * point.extend(1.0);
        assert!((clip.w - 10.0).abs() < 1e-3, "clip.w = {}", clip.w);
        let ndc = clip.truncate() / clip.w;
        assert!(ndc.x.abs() < 1e-5, "ndc.x = {}", ndc.x);
        assert!(ndc.y.abs() < 1e-5, "ndc.y = {}", ndc.y);
        assert!((0.0..=1.0).contains(&ndc.z), "ndc.z = {}", ndc.z);
    }

    #[test]
    fn from_scene_takes_pose_and_viewer_lens() {
        let mut scene = ow_scene::Scene::empty();
        scene.eye = Vec3::new(1.0, 2.0, 3.0);
        scene.yaw = 0.4;
        scene.pitch = -0.2;
        let cam = Camera::from_scene(&scene);
        assert_eq!(cam.eye, scene.eye);
        assert_eq!(cam.yaw, scene.yaw);
        assert_eq!(cam.pitch, scene.pitch);
        assert!((cam.fov_y - 70.53_f32.to_radians()).abs() < 1e-6);
        assert_eq!(cam.near, 0.1);
        assert_eq!(cam.far, 16384.0);
    }

    #[test]
    fn apply_look_turns_right_and_clamps_pitch() {
        let mut cam = level_camera();
        cam.apply_look(100.0, 0.0);
        assert!((cam.yaw + 0.22).abs() < 1e-5, "yaw = {}", cam.yaw);
        cam.apply_look(0.0, 100_000.0);
        assert_eq!(cam.pitch, -1.5);
        cam.apply_look(0.0, -100_000.0);
        assert_eq!(cam.pitch, 1.5);
    }

    #[test]
    fn move_input_walks_forward_at_six_metres_per_second() {
        let mut cam = level_camera();
        let forward = MoveInput {
            forward: true,
            ..MoveInput::default()
        };
        cam.move_input(&forward, 0.5);
        assert!(
            cam.eye.abs_diff_eq(Vec3::new(0.0, 0.0, 3.0), 1e-5),
            "eye = {:?}",
            cam.eye
        );
        let fast = MoveInput {
            forward: true,
            fast: true,
            ..MoveInput::default()
        };
        let before = cam.eye;
        cam.move_input(&fast, 0.5);
        assert!((cam.eye - before).length() - 12.0 < 1e-3);
    }
}
