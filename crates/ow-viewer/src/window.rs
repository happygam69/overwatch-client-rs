//! Win32 window creation, message pumping and per-frame input polling.

use std::error::Error;

use windows::core::PCWSTR;
use windows::Win32::Foundation::{BOOL, HINSTANCE, HWND, LPARAM, LRESULT, POINT, RECT, WPARAM};
use windows::Win32::Graphics::Gdi::{ClientToScreen, COLOR_WINDOW, HBRUSH};
use windows::Win32::System::LibraryLoader::GetModuleHandleW;
use windows::Win32::UI::Input::KeyboardAndMouse::{
    GetAsyncKeyState, VIRTUAL_KEY, VK_A, VK_D, VK_DOWN, VK_E, VK_ESCAPE, VK_F1, VK_LEFT, VK_P,
    VK_Q, VK_R, VK_RBUTTON, VK_RIGHT, VK_S, VK_SHIFT, VK_UP, VK_W,
};
use windows::Win32::UI::WindowsAndMessaging::{
    AdjustWindowRectEx, CreateWindowExW, DefWindowProcW, DestroyWindow, DispatchMessageW,
    GetClientRect, GetCursorPos, LoadCursorW, PeekMessageW, PostQuitMessage, RegisterClassW,
    SetCursorPos, ShowWindow, TranslateMessage, CS_HREDRAW, CS_OWNDC, CS_VREDRAW, CW_USEDEFAULT,
    HICON, HMENU, IDC_ARROW, MSG, PM_REMOVE, SW_HIDE, SW_SHOW, WINDOW_EX_STYLE, WM_CLOSE,
    WM_DESTROY, WM_QUIT, WNDCLASSW, WS_OVERLAPPEDWINDOW,
};

/// One frame's sampled input. Look deltas are in pixels and already exclude
/// the recentre jump of a freshly pressed right mouse button.
#[derive(Debug, Clone, Copy, Default)]
pub struct Input {
    pub quit: bool,
    pub forward: bool,
    pub back: bool,
    pub left: bool,
    pub right: bool,
    pub up: bool,
    pub down: bool,
    pub fast: bool,
    pub look_dx: f32,
    pub look_dy: f32,
    pub look_left: bool,
    pub look_right: bool,
    pub look_up: bool,
    pub look_down: bool,
    pub toggle_tour: bool,
    pub pause: bool,
    pub reset: bool,
}

/// The viewer's one top-level window.
pub struct Window {
    hwnd: HWND,
    quit: bool,
    rmb_down: bool,
    prev_f1: bool,
    prev_p: bool,
    prev_r: bool,
}

impl Window {
    /// Create the window with a client area of exactly `width` x `height`.
    pub fn new(width: u32, height: u32, visible: bool) -> Result<Self, Box<dyn Error>> {
        unsafe {
            let module = GetModuleHandleW(PCWSTR::null())?;
            let hinstance = HINSTANCE(module.0);
            let class_wide: Vec<u16> = "ow-viewer\0".encode_utf16().collect();
            let title_wide: Vec<u16> = "ow-viewer\0".encode_utf16().collect();
            let class_name = PCWSTR::from_raw(class_wide.as_ptr());
            let title = PCWSTR::from_raw(title_wide.as_ptr());

            let wc = WNDCLASSW {
                style: CS_HREDRAW | CS_VREDRAW | CS_OWNDC,
                lpfnWndProc: Some(wnd_proc),
                cbClsExtra: 0,
                cbWndExtra: 0,
                hInstance: hinstance,
                hIcon: HICON(0),
                hCursor: LoadCursorW(HINSTANCE(0), IDC_ARROW)?,
                hbrBackground: HBRUSH((COLOR_WINDOW.0 + 1) as isize),
                lpszMenuName: PCWSTR::null(),
                lpszClassName: class_name,
            };
            if RegisterClassW(&wc) == 0 {
                return Err("RegisterClassW failed".into());
            }

            let mut rect = RECT {
                left: 0,
                top: 0,
                right: width as i32,
                bottom: height as i32,
            };
            AdjustWindowRectEx(&mut rect, WS_OVERLAPPEDWINDOW, BOOL(0), WINDOW_EX_STYLE(0))?;

            let hwnd = CreateWindowExW(
                WINDOW_EX_STYLE(0),
                class_name,
                title,
                WS_OVERLAPPEDWINDOW,
                CW_USEDEFAULT,
                CW_USEDEFAULT,
                rect.right - rect.left,
                rect.bottom - rect.top,
                HWND(0),
                HMENU(0),
                hinstance,
                None,
            );
            if hwnd.0 == 0 {
                return Err("CreateWindowExW failed".into());
            }
            ShowWindow(hwnd, if visible { SW_SHOW } else { SW_HIDE });

            Ok(Self {
                hwnd,
                quit: false,
                rmb_down: false,
                prev_f1: false,
                prev_p: false,
                prev_r: false,
            })
        }
    }

    pub fn hwnd(&self) -> HWND {
        self.hwnd
    }

    /// Drain pending messages. Returns `false` once the window has quit.
    pub fn pump(&mut self) -> bool {
        unsafe {
            let mut msg: MSG = std::mem::zeroed();
            while PeekMessageW(&mut msg, HWND(0), 0, 0, PM_REMOVE).as_bool() {
                if msg.message == WM_QUIT {
                    self.quit = true;
                } else {
                    let _ = TranslateMessage(&msg);
                    DispatchMessageW(&msg);
                }
            }
        }
        !self.quit
    }

    /// Current client area size, or `(0, 0)` if it cannot be read.
    pub fn client_size(&self) -> (u32, u32) {
        unsafe {
            let mut rect = RECT::default();
            if GetClientRect(self.hwnd, &mut rect).is_err() {
                return (0, 0);
            }
            (
                (rect.right - rect.left).max(0) as u32,
                (rect.bottom - rect.top).max(0) as u32,
            )
        }
    }

    /// Sample the keyboard and right-mouse-drag look this frame.
    pub fn poll(&mut self) -> Input {
        let mut input = Input {
            quit: self.quit || key_down(VK_ESCAPE),
            forward: key_down(VK_W),
            back: key_down(VK_S),
            left: key_down(VK_A),
            right: key_down(VK_D),
            up: key_down(VK_E),
            down: key_down(VK_Q),
            fast: key_down(VK_SHIFT),
            look_left: key_down(VK_LEFT),
            look_right: key_down(VK_RIGHT),
            look_up: key_down(VK_UP),
            look_down: key_down(VK_DOWN),
            toggle_tour: pressed(&mut self.prev_f1, VK_F1),
            pause: pressed(&mut self.prev_p, VK_P),
            reset: pressed(&mut self.prev_r, VK_R),
            ..Input::default()
        };

        let rmb = key_down(VK_RBUTTON);
        if rmb && self.rmb_down {
            if let Some(center) = self.client_center_screen() {
                let mut pos = POINT::default();
                if unsafe { GetCursorPos(&mut pos) }.is_ok() {
                    input.look_dx = (pos.x - center.x) as f32;
                    input.look_dy = (pos.y - center.y) as f32;
                }
                if unsafe { SetCursorPos(center.x, center.y) }.is_err() {
                    // Recentring is best effort; a failed warp must not spin
                    // the view by leaving the cursor away from the centre.
                    input.look_dx = 0.0;
                    input.look_dy = 0.0;
                }
            }
        } else if rmb && !self.rmb_down {
            // First held frame: warp to the centre and drop the jump.
            if let Some(center) = self.client_center_screen() {
                let _ = unsafe { SetCursorPos(center.x, center.y) };
            }
        }
        self.rmb_down = rmb;
        input
    }

    /// Screen coordinates of the client-area centre.
    fn client_center_screen(&self) -> Option<POINT> {
        unsafe {
            let mut rect = RECT::default();
            if GetClientRect(self.hwnd, &mut rect).is_err() {
                return None;
            }
            let mut center = POINT {
                x: (rect.right - rect.left) / 2,
                y: (rect.bottom - rect.top) / 2,
            };
            if !ClientToScreen(self.hwnd, &mut center).as_bool() {
                return None;
            }
            Some(center)
        }
    }
}

fn key_down(vk: VIRTUAL_KEY) -> bool {
    unsafe { (GetAsyncKeyState(vk.0 as i32) as u16 & 0x8000) != 0 }
}

/// Edge-detect a key so held keys do not repeat a toggle every frame.
fn pressed(prev: &mut bool, vk: VIRTUAL_KEY) -> bool {
    let down = key_down(vk);
    let hit = down && !*prev;
    *prev = down;
    hit
}

unsafe extern "system" fn wnd_proc(
    hwnd: HWND,
    msg: u32,
    wparam: WPARAM,
    lparam: LPARAM,
) -> LRESULT {
    match msg {
        WM_DESTROY => {
            PostQuitMessage(0);
            LRESULT(0)
        }
        WM_CLOSE => {
            let _ = DestroyWindow(hwnd);
            LRESULT(0)
        }
        _ => DefWindowProcW(hwnd, msg, wparam, lparam),
    }
}
