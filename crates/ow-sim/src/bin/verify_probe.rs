//! Tier-2 verification probe for `ow-sim`.
//!
//! The harness builds this binary with `cargo build --release --bin
//! verify_probe` and speaks its line protocol:
//!
//! ```text
//! -> ping
//! <- pong
//!
//! -> state <hex base> <hex bytes>
//! <- ok
//!
//! -> call <entry> <nargs> [ptr <hex> <relocs> <guest|-> | f32 <8hex> |
//!                          f64 <16hex> | u64 <16hex>]*
//! <- ok <retbits-hex|-> <outhex> [<statehex>]
//! <- err <message-with-no-spaces>
//! ```
//!
//! `mover_ramp_vector` proves `MoverRampVector` (`0x140ca75b0`): the probe
//! reads the timer, the two scale slots and the four-lane direction from the
//! body pointee, and the flags byte and scalar from the caller's
//! `body + 0x10d0` block, then calls `ow_sim::movement::ramp_vector`.

use std::io::{self, BufRead, Write};

/// The probe's copy of a unit's preloaded state snapshot. The ramp unit has
/// no state block, but the protocol's `state` line is still accepted so the
/// binary stays a general probe.
#[allow(dead_code)]
struct State {
    base: u64,
    snapshot: Vec<u8>,
    buf: Vec<u8>,
    /// Keep `buf` between calls. False for a single-call unit, whose every call
    /// must answer from the snapshot (the runner caches answers for identical
    /// args, so a call that inherited another call's writes could not be
    /// reproduced). True for a steps unit, which calls the entry several times
    /// on one region and compares it after each call (`persist on`).
    persist: bool,
}

impl State {
    fn new() -> State {
        State {
            base: 0,
            snapshot: Vec::new(),
            buf: Vec::new(),
            persist: false,
        }
    }

    fn loaded(&self) -> bool {
        !self.snapshot.is_empty()
    }

    /// A guest address inside the state region, as an offset into `buf`.
    fn off(&self, guest: u64) -> Option<usize> {
        let off = guest.checked_sub(self.base)? as usize;
        (off <= self.buf.len()).then_some(off)
    }

    /// Put the buffer back to the unit's snapshot. A steps unit keeps the
    /// buffer between its calls and starts every corpus case from here.
    fn reset(&mut self) {
        if self.loaded() {
            self.buf.copy_from_slice(&self.snapshot);
        }
    }
}

#[allow(dead_code)] // f32/f64/u64 slots are part of the protocol surface.
enum Arg {
    Ptr(Vec<u8>, Vec<usize>, Option<u64>),
    F32(u32),
    F64(u64),
    U64(u64),
}

fn hex_decode(s: &str) -> Option<Vec<u8>> {
    if s == "-" {
        return Some(Vec::new());
    }
    if s.len() % 2 != 0 {
        return None;
    }
    (0..s.len())
        .step_by(2)
        .map(|i| u8::from_str_radix(&s[i..i + 2], 16).ok())
        .collect()
}

fn hex_encode(b: &[u8]) -> String {
    if b.is_empty() {
        return "-".to_string();
    }
    let mut s = String::with_capacity(b.len() * 2);
    for x in b {
        s.push_str(&format!("{:02x}", x));
    }
    s
}

fn f32_at(bytes: &[u8], offset: usize) -> f32 {
    f32::from_le_bytes(bytes[offset..offset + 4].try_into().unwrap())
}

/// `MoverRampVector` (`0x140ca75b0`): `void (body*, out[4], flags_block*)`.
///
/// The client reads `body + 0x10ec`, `body + 0x5a8`, `body + 0x5b4`,
/// `body + 0xc0..0xd0`, and `flags_block + 0` / `+0x2c`; it writes four f32
/// lanes to `out`. The probe performs the same field reads and calls the
/// shipped arithmetic.
fn mover_ramp_vector_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let body = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x10f0 => b,
        _ => return Err("arg0 must be the mover body".into()),
    };
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 16 => b,
        _ => return Err("arg1 must be the 16-byte out".into()),
    };
    let flags = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x30 => b,
        _ => return Err("arg2 must be the 0x30-byte flags block".into()),
    };
    let timer = f32_at(&body, ow_sim::movement::TIMER);
    let scale_clear = f32_at(&body, ow_sim::movement::SCALE_CLEAR);
    let scale_set = f32_at(&body, ow_sim::movement::SCALE_SET);
    let direction = [
        f32_at(&body, ow_sim::movement::DIRECTION),
        f32_at(&body, ow_sim::movement::DIRECTION + 4),
        f32_at(&body, ow_sim::movement::DIRECTION + 8),
        f32_at(&body, ow_sim::movement::DIRECTION + 12),
    ];
    let flag_bit_set = flags[0] & ow_sim::movement::SCALE_BIT != 0;
    let offset = f32_at(&flags, ow_sim::movement::RAMP_OFFSET);
    let lanes = ow_sim::movement::ramp_vector(
        timer,
        flag_bit_set,
        scale_clear,
        scale_set,
        offset,
        direction,
    );
    let mut out_after = out;
    for (lane, value) in lanes.iter().enumerate() {
        out_after[lane * 4..lane * 4 + 4].copy_from_slice(&value.to_le_bytes());
    }
    Ok(("-".to_string(), vec![body, out_after, flags]))
}

/// `BuildMoverPhysicsCommand` (`0x140cb74a0`): `void (body*, out[8])`.
///
/// The client calls the movement gate (`0x140ca7d80`) first. The unit pins
/// `body + 0x698` to zero, so the gate's record loop cannot run and the gate
/// is exactly `body[0x1a78] != 0 && body[0x658] != 0`; the probe refuses a
/// positive record count instead of guessing the indirect path.
fn build_mover_command_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let body = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x1a80 => b,
        _ => return Err("arg0 must be the mover body".into()),
    };
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 8 => b,
        _ => return Err("arg1 must be the 8-byte out".into()),
    };
    let record_count = i32::from_le_bytes(body[0x698..0x69c].try_into().unwrap());
    if record_count > 0 {
        return Err("gate-record-loop-not-modelled".into());
    }
    let gate = body[0x1a78] != 0 && body[0x658] != 0;
    let state = ow_sim::movement::MoverCommandState {
        gate,
        state_1a79: body[0x1a79],
        flag_652: body[0x652] != 0,
        byte_1a7a: body[0x1a7a],
        byte_1a7b: body[0x1a7b] != 0,
        byte_1a75: body[0x1a75] != 0,
        state_1a60: i32::from_le_bytes(body[0x1a60..0x1a64].try_into().unwrap()),
        byte_1a7f: body[0x1a7f] != 0,
        action_23c: u16::from_le_bytes(body[0x23c..0x23e].try_into().unwrap()),
    };
    let command = ow_sim::movement::build_physics_command(&state);
    let mut out_after = out;
    out_after[..6].copy_from_slice(&command);
    Ok(("-".to_string(), vec![body, out_after]))
}

fn scalar_body(args: Vec<Arg>) -> Result<Vec<u8>, String> {
    let mut it = args.into_iter();
    match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x1100 => Ok(b),
        _ => Err("arg0 must be the mover body".into()),
    }
}

/// `MoverRampScalar` (`0x140ca75f0`): `f32 (body*)`.
fn mover_ramp_scalar_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    let body = scalar_body(args)?;
    let value = ow_sim::movement::ramp_scale(
        f32_at(&body, ow_sim::movement::TIMER),
        body[ow_sim::movement::FLAGS_BLOCK] & ow_sim::movement::SCALE_BIT != 0,
        f32_at(&body, ow_sim::movement::SCALE_CLEAR),
        f32_at(&body, ow_sim::movement::SCALE_SET),
    );
    Ok((format!("{:x}", value.to_bits()), vec![body]))
}

/// `MoverRampScalarOffset` (`0x140ca7570`): `f32 (body*)`, with the scalar at
/// `body + 0x10fc` added after the scale multiply.
fn mover_ramp_scalar_offset_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    let body = scalar_body(args)?;
    let value = ow_sim::movement::ramp_offset(
        f32_at(&body, ow_sim::movement::TIMER),
        body[ow_sim::movement::FLAGS_BLOCK] & ow_sim::movement::SCALE_BIT != 0,
        f32_at(&body, ow_sim::movement::SCALE_CLEAR),
        f32_at(&body, ow_sim::movement::SCALE_SET),
        f32_at(&body, 0x10fc),
    );
    Ok((format!("{:x}", value.to_bits()), vec![body]))
}

/// `MoverWishSpring` (`0x140cc0dc0`): `void (body*, input*, float dt)`.
///
/// The fixture pins the matching state branch and the state-id sentinel, so
/// `FUN_140ca5d00` is the identity; the probe supplies a zero world velocity
/// for the non-matching branch, which the unit does not cover.
fn mover_wish_spring_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let body = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x1a80 => b,
        _ => return Err("arg0 must be the mover body".into()),
    };
    let input = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0xa0 => b,
        _ => return Err("arg1 must be the 0xa0-byte input object".into()),
    };
    let dt = match it.next() {
        Some(Arg::F32(bits)) => f32::from_bits(bits),
        _ => return Err("arg2 must be f32".into()),
    };
    let mut body_after = body;
    ow_sim::movement::wish_spring(&mut body_after, &input, dt, [0.0; 4]);
    Ok(("-".to_string(), vec![body_after, input]))
}

/// `MoverWishForward` (`0x140cb5510`): `void (vec4*, matrix16*)`.
///
/// The oracle starts inside the leaf at `0x140cb5534` with the vector in RBX
/// and the matrix on the stack; the unit's `startRegs` seeds both. The probe
/// receives the same matrix as a normal pointee and calls the shipped
/// `forward_transform`.
fn mover_wish_forward_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let v = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 16 => b,
        _ => return Err("arg0 must be the 16-byte vector".into()),
    };
    let matrix = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 64 => b,
        _ => return Err("arg1 must be the 16-float matrix".into()),
    };
    let mut vector = [0.0f32; 4];
    for (lane, value) in vector.iter_mut().enumerate() {
        *value = f32::from_le_bytes(v[lane * 4..lane * 4 + 4].try_into().unwrap());
    }
    let mut m = [0.0f32; 16];
    for (i, value) in m.iter_mut().enumerate() {
        *value = f32::from_le_bytes(matrix[i * 4..i * 4 + 4].try_into().unwrap());
    }
    ow_sim::movement::forward_transform(&mut vector, &m);
    let mut v_after = v;
    for (lane, value) in vector.iter().enumerate() {
        v_after[lane * 4..lane * 4 + 4].copy_from_slice(&value.to_le_bytes());
    }
    Ok(("-".to_string(), vec![v_after, matrix]))
}

/// `MoverWishInverse` (`0x140cb5350`): `void (vec4*, matrix16*)`.
///
/// The oracle starts inside the block at `0x140cb537b` with the vector in RBX
/// and the matrix at `[RSP+0x30]`; the unit's `startRegs` and state block seed
/// both. The probe receives the same matrix as a normal pointee.
fn mover_wish_inverse_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let v = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 16 => b,
        _ => return Err("arg0 must be the 16-byte vector".into()),
    };
    let matrix = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 64 => b,
        _ => return Err("arg1 must be the 16-float matrix".into()),
    };
    let mut vector = [0.0f32; 4];
    for (lane, value) in vector.iter_mut().enumerate() {
        *value = f32::from_le_bytes(v[lane * 4..lane * 4 + 4].try_into().unwrap());
    }
    let mut m = [0.0f32; 16];
    for (i, value) in m.iter_mut().enumerate() {
        *value = f32::from_le_bytes(matrix[i * 4..i * 4 + 4].try_into().unwrap());
    }
    ow_sim::movement::inverse_transform(&mut vector, &m);
    let mut v_after = v;
    for (lane, value) in vector.iter().enumerate() {
        v_after[lane * 4..lane * 4 + 4].copy_from_slice(&value.to_le_bytes());
    }
    Ok(("-".to_string(), vec![v_after, matrix]))
}

/// `FUN_140ca7700`: `void (body*, vec4* out, vec4* input)`.
///
/// The oracle resolves the matrix through the synthetic state record; the
/// probe receives the same matrix as its fourth argument and passes it to the
/// shipped `wish_forward_copy`. The two body variants exercise the transform
/// path (flag/handle set, state id 1) and the sentinel no-op path (flag 0,
/// state id `0xffffffff`).
fn mover_wish_copy_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let body = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x1a80 => b,
        _ => return Err("arg0 must be the mover body".into()),
    };
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 16 => b,
        _ => return Err("arg1 must be the 16-byte output".into()),
    };
    let input = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 16 => b,
        _ => return Err("arg2 must be the 16-byte input".into()),
    };
    let matrix = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 64 => b,
        _ => return Err("arg3 must be the 16-float matrix".into()),
    };
    let id = u32::from_le_bytes(body[0x1520..0x1524].try_into().unwrap());
    let sentinel = id == 0xffff_ffff || (id & 0x1fff_ffff) == 0x1fff_ffff;
    let mut out_v = [0.0f32; 4];
    for (lane, value) in out_v.iter_mut().enumerate() {
        *value = f32::from_le_bytes(out[lane * 4..lane * 4 + 4].try_into().unwrap());
    }
    let mut in_v = [0.0f32; 4];
    for (lane, value) in in_v.iter_mut().enumerate() {
        *value = f32::from_le_bytes(input[lane * 4..lane * 4 + 4].try_into().unwrap());
    }
    let mut m = [0.0f32; 16];
    for (i, value) in m.iter_mut().enumerate() {
        *value = f32::from_le_bytes(matrix[i * 4..i * 4 + 4].try_into().unwrap());
    }
    let resolved = if sentinel { None } else { Some(&m) };
    ow_sim::movement::wish_forward_copy(&mut out_v, &in_v, resolved);
    let mut out_after = out;
    for (lane, value) in out_v.iter().enumerate() {
        out_after[lane * 4..lane * 4 + 4].copy_from_slice(&value.to_le_bytes());
    }
    Ok(("-".to_string(), vec![body, out_after, input, matrix]))
}

/// `FUN_140cb83b0` / `FUN_140c71e10`: the state-record transform lookup.
///
/// The first five arguments match the client call (`out`, state-id pointer,
/// state id, service field, handle); the rest give the candidate the state
/// block and the runtime decode constants. The oracle ignores the extras.
fn mover_state_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 11 {
        return Err(format!("expected 11 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 64 => b,
        _ => return Err("arg0 must be the 64-byte output matrix".into()),
    };
    let id_ptr = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 4 => b,
        _ => return Err("arg1 must be the 4-byte state id".into()),
    };
    let id = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg2 must be the state id".into()),
    };
    let _service = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg3 must be the service field".into()),
    };
    let handle = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg4 must be the state handle".into()),
    };
    let state = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x80 => b,
        _ => return Err("arg5 must be the state block".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg6 must be the state base".into()),
    };
    let record = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg7 must be the record address".into()),
    };
    let q = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg8 must be Q".into()),
    };
    let decode_byte = match it.next() {
        Some(Arg::U64(v)) => v as u8,
        _ => return Err("arg9 must be the decode byte".into()),
    };
    let sentinel = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg10 must be the sentinel id".into()),
    };

    let mem = ow_sim::state::MemoryView::new(base, &state);
    let mut matrix = [0.0f32; 16];
    let found = ow_sim::state::state_transform(
        &mut matrix,
        record,
        id,
        handle,
        &mem,
        ow_sim::state::StateLookup {
            q,
            decode_byte,
            sentinel_id: sentinel,
        },
    );
    let mut out_after = out;
    if found {
        for (lane, value) in matrix.iter().enumerate() {
            out_after[lane * 4..lane * 4 + 4].copy_from_slice(&value.to_le_bytes());
        }
    }
    Ok(("-".to_string(), vec![out_after, id_ptr, state]))
}

/// `FUN_140ca5c50`: `void (body*, vec4*)`, the state transform in place.
///
/// The client resolves the state handle and service field itself; the probe
/// receives the same state block and composes the already-verified
/// `state_transform` with `forward_transform`. Extra args give the candidate
/// the block and the runtime decode constants; the oracle ignores them.
fn mover_state_vector_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 8 {
        return Err(format!("expected 8 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let body = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x1a80 => b,
        _ => return Err("arg0 must be the mover body".into()),
    };
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 16 => b,
        _ => return Err("arg1 must be the 16-byte vector".into()),
    };
    let state = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x80 => b,
        _ => return Err("arg2 must be the state block".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg3 must be the state base".into()),
    };
    let record = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg4 must be the record address".into()),
    };
    let q = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg5 must be Q".into()),
    };
    let decode_byte = match it.next() {
        Some(Arg::U64(v)) => v as u8,
        _ => return Err("arg6 must be the decode byte".into()),
    };
    let sentinel = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg7 must be the sentinel id".into()),
    };

    let id = u32::from_le_bytes(body[0x1520..0x1524].try_into().unwrap());
    let handle = u64::from_le_bytes(body[0x19b0..0x19b8].try_into().unwrap());
    let mem = ow_sim::state::MemoryView::new(base, &state);
    let mut matrix = [0.0f32; 16];
    let found = ow_sim::state::state_transform(
        &mut matrix,
        record,
        id,
        handle,
        &mem,
        ow_sim::state::StateLookup {
            q,
            decode_byte,
            sentinel_id: sentinel,
        },
    );
    let mut out_after = out;
    if found {
        let mut v = [0.0f32; 4];
        for (lane, value) in v.iter_mut().enumerate() {
            *value = f32::from_le_bytes(out_after[lane * 4..lane * 4 + 4].try_into().unwrap());
        }
        ow_sim::movement::forward_transform(&mut v, &matrix);
        for (lane, value) in v.iter().enumerate() {
            out_after[lane * 4..lane * 4 + 4].copy_from_slice(&value.to_le_bytes());
        }
    }
    Ok(("-".to_string(), vec![body, out_after, state]))
}

/// `FUN_1405a87d0` (`0x1405a87d0`): default-construct the movement-settings
/// object. The client writes self-referential pointers from the object's own
/// address, so the probe receives that address (`base`) explicitly.
fn mover_default_settings_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x600 => b,
        _ => return Err("arg0 must be the settings object".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg1 must be the object address".into()),
    };
    let global = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg2 must be the sentinel global".into()),
    };
    let mut after = out;
    ow_sim::settings::default_settings(&mut after, base, global);
    Ok(("-".to_string(), vec![after]))
}

/// `FUN_140c862e0` (`0x140c862e0`): apply a movement asset to the settings
/// object. The asset's three pointer fields are passed as separate pointees;
/// the probe never dereferences an address.
fn mover_apply_settings_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 12 {
        return Err(format!("expected 12 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x600 => b,
        _ => return Err("arg0 must be the settings object".into()),
    };
    let asset = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x140 => b,
        _ => return Err("arg1 must be the asset".into()),
    };
    // The client's third argument. The remaining arguments are candidate-only.
    let record = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg2 must be the state record".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg3 must be the object address".into()),
    };
    let scales = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 8 => b,
        _ => return Err("arg4 must be the scale pair".into()),
    };
    let gates = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 3 => b,
        _ => return Err("arg5 must be the gate bytes".into()),
    };
    let ids = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg6 must be the id array".into()),
    };
    let state_block = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg7 must be the state block".into()),
    };
    let state_base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg8 must be the state base".into()),
    };
    let q = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg9 must be Q".into()),
    };
    let decode_byte = match it.next() {
        Some(Arg::U64(v)) => v as u8,
        _ => return Err("arg10 must be the decode byte".into()),
    };
    let sentinel = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg11 must be the sentinel id".into()),
    };

    let pointees = ow_sim::settings::AssetPointees {
        scales: &scales,
        gates: &gates,
        ids: &ids,
    };
    let state = if state_block.is_empty() {
        None
    } else {
        Some((record, state_base, state_block.as_slice()))
    };
    let mut after = out;
    let ret = ow_sim::settings::apply_settings(
        &mut after,
        base,
        &asset,
        &pointees,
        state,
        ow_sim::state::StateLookup {
            q,
            decode_byte,
            sentinel_id: sentinel,
        },
    )
    .ok_or("settings-vector-growth-open")?;
    // One pointee per pointer argument, in argument order: out, asset,
    // scales, gates, ids, state. The apply only writes `out`.
    Ok((
        format!("{ret:x}"),
        vec![after, asset, scales, gates, ids, state_block],
    ))
}

/// `FUN_140cbcbe0` (`0x140cbcbe0`): the 37-kind state-modifier evaluator.
fn mover_apply_modifiers_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 8 {
        return Err(format!("expected 8 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let body = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x1c00 => b,
        _ => return Err("arg0 must be the mover body".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg1 must be the body address".into()),
    };
    let records = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() % 0x38 == 0 => b,
        _ => return Err("arg2 must be the modifier records".into()),
    };
    let gate = match it.next() {
        Some(Arg::U64(v)) => v != 0,
        _ => return Err("arg3 must be the gate".into()),
    };
    let feature_bit = match it.next() {
        Some(Arg::U64(v)) => v != 0,
        _ => return Err("arg4 must be the feature bit".into()),
    };
    let g1 = match it.next() {
        Some(Arg::F64(v)) => f64::from_bits(v),
        _ => return Err("arg5 must be the first clamp bound".into()),
    };
    let g2 = match it.next() {
        Some(Arg::F64(v)) => f64::from_bits(v),
        _ => return Err("arg6 must be the second clamp bound".into()),
    };
    let vtable = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg7 must be the fake vtable".into()),
    };
    let mut after = body;
    ow_sim::modifiers::apply_state_modifiers(&mut after, base, &records, gate, feature_bit, g1, g2);
    Ok(("-".to_string(), vec![after, records, vtable]))
}

/// `FUN_140ca7d80` (`0x140ca7d80`): the mover's movement gate.
fn mover_gate_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let body = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x1c00 => b,
        _ => return Err("arg0 must be the mover body".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg1 must be the body address".into()),
    };
    let results = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg2 must be the per-record results".into()),
    };
    let gate = ow_sim::gate::movement_gate(&body, &results, base);
    Ok((format!("{:x}", u64::from(gate)), vec![body, results]))
}

/// `FUN_140cb3990` (`0x140cb3990`): the single-property query over the 0x38-byte
/// state records. `arg3` is the record array the body's `+0x870` names; the
/// probe receives it directly because it has no address space.
fn mover_property_records_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let body = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x1c00 => b,
        _ => return Err("arg0 must be the mover body".into()),
    };
    let value = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 4 => b,
        _ => return Err("arg1 must be the 4-byte value".into()),
    };
    let property = match it.next() {
        Some(Arg::U64(v)) => v as u32 as i32,
        _ => return Err("arg2 must be the property id".into()),
    };
    let records = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg3 must be the record array".into()),
    };
    let frame_id = u32::from_le_bytes(body[0xe4..0xe8].try_into().unwrap());
    let start = f32::from_le_bytes(value[0..4].try_into().unwrap());
    let (end, applied) =
        ow_sim::modifiers::apply_property_records(&records, frame_id, property, start);
    Ok((
        format!("{:x}", u64::from(applied)),
        vec![body, end.to_le_bytes().to_vec(), records],
    ))
}

/// `FUN_140cb3b10` (`0x140cb3b10`): the four-lane record applier. `arg3` is the
/// record array the body's `+0x960` names.
fn mover_vector_records_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let body = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x1c00 => b,
        _ => return Err("arg0 must be the mover body".into()),
    };
    let quad = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 16 => b,
        _ => return Err("arg1 must be the 16-byte quad".into()),
    };
    let mode = match it.next() {
        Some(Arg::U64(v)) => v as u32 as i32,
        _ => return Err("arg2 must be the mode".into()),
    };
    let records = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg3 must be the record array".into()),
    };
    let frame_id = u32::from_le_bytes(body[0xe4..0xe8].try_into().unwrap());
    let mut start = [0.0f32; 4];
    for (i, lane) in start.iter_mut().enumerate() {
        *lane = f32::from_le_bytes(quad[4 * i..4 * i + 4].try_into().unwrap());
    }
    let (end, applied) = ow_sim::modifiers::apply_vector_records(&records, frame_id, mode, start);
    let mut out = Vec::with_capacity(16);
    for lane in end {
        out.extend_from_slice(&lane.to_le_bytes());
    }
    Ok((
        format!("{:x}", u64::from(applied)),
        vec![body, out, records],
    ))
}

/// `FUN_140cb2220` (`0x140cb2220`): the per-frame vector resolve, phases 1-4
/// plus the closing landing test. `arg1` is the 0x38-byte record array the
/// body's `+0x870` names.
///
/// The fixture pins `body+0x968` (the 0x40-byte record count) to zero, which is
/// what keeps the client out of phase 5 - the two record passes sit behind
/// `if (n40 > 0) && (*body->vtable)[0xa8](body) != 2`. The transform block's
/// world-space bit (`0x1000000`) is set, so both transform helpers take their
/// direct-copy path and the stage reduces to the local law.
fn mover_resolve_vector_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() < 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut body = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x1c00 => b,
        _ => return Err("arg0 must be the mover body".into()),
    };
    let records = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg1 must be the record array".into()),
    };
    // The remaining arguments are the fake vtable and its stub: plumbing the
    // client reads through `(*body->vtable)[0xa8]`, echoed back untouched so
    // their channels stay equal.
    let mut extras = Vec::new();
    for arg in it {
        match arg {
            Arg::Ptr(b, r, g) if r.is_empty() && g.is_none() => extras.push(b),
            _ => return Err("arg2+ must be the vtable and stub".into()),
        }
    }
    let frame_id = u32::from_le_bytes(body[0xe4..0xe8].try_into().unwrap());
    let quad = |body: &[u8], at: usize| -> [f32; 4] {
        let mut out = [0.0f32; 4];
        for (i, lane) in out.iter_mut().enumerate() {
            *lane = f32::from_le_bytes(body[at + 4 * i..at + 4 * i + 4].try_into().unwrap());
        }
        out
    };
    let before = quad(&body, 0x1150);
    let direction = quad(&body, 0xc0);
    let cap = f32::from_le_bytes(body[0x60c..0x610].try_into().unwrap());
    let after = {
        let mut property = ow_sim::resolve::body_properties(&records, frame_id);
        ow_sim::resolve::resolve_local(before, cap, &mut property)
    };
    for (i, lane) in after.iter().enumerate() {
        body[0x1150 + 4 * i..0x1154 + 4 * i].copy_from_slice(&lane.to_le_bytes());
    }
    if ow_sim::resolve::landing_rise(before, after, direction) {
        let t = ow_sim::jump::mover_on_landing(u32::from_le_bytes(
            body[0x10d0..0x10d4].try_into().unwrap(),
        ));
        apply_transition(&mut body, t, frame_id);
    }
    let mut out = vec![body, records];
    out.extend(extras);
    Ok(("-".to_string(), out))
}

/// Write a state-file transition the way the client's mutators do: the flag
/// word, the `+0x10e0` frame stamp when it applies, and the `+0x1a76` latch.
fn apply_transition(body: &mut [u8], t: ow_sim::jump::Transition, frame_id: u32) {
    body[0x10d0..0x10d4].copy_from_slice(&t.flags.to_le_bytes());
    if t.stamp {
        body[0x10e0..0x10e4].copy_from_slice(&frame_id.to_le_bytes());
    }
    if let Some(latch) = t.latch {
        body[0x1a76] = u8::from(latch);
    }
}

/// The four state-file mutators `0x140ca9120`, `0x140ca9150`, `0x140ca9190` and
/// `0x140ca91e0`. The state channel is the whole body: each one writes the flag
/// word, may stamp the frame id into `+0x10e0`, and may move the `+0x1a76`
/// latch.
fn mover_flag_op_entry(args: Vec<Arg>, op: FlagOp) -> Result<(String, Vec<Vec<u8>>), String> {
    let expected = if op == FlagOp::Takeoff { 2 } else { 1 };
    if args.len() != expected {
        return Err(format!("expected {expected} args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut body = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x1c00 => b,
        _ => return Err("arg0 must be the mover body".into()),
    };
    let alt = match it.next() {
        Some(Arg::U64(v)) => v & 0xff != 0,
        _ => false,
    };
    let flags = u32::from_le_bytes(body[0x10d0..0x10d4].try_into().unwrap());
    let frame_id = u32::from_le_bytes(body[0xe4..0xe8].try_into().unwrap());
    let t = match op {
        FlagOp::Landing => ow_sim::jump::mover_on_landing(flags),
        FlagOp::EnterAir => ow_sim::jump::mover_enter_air(flags),
        FlagOp::Takeoff => ow_sim::jump::mover_on_takeoff(flags, alt),
        FlagOp::Ground => ow_sim::jump::mover_on_ground(flags),
    };
    apply_transition(&mut body, t, frame_id);
    Ok(("-".to_string(), vec![body]))
}

#[derive(PartialEq, Eq, Clone, Copy)]
enum FlagOp {
    Landing,
    EnterAir,
    Takeoff,
    Ground,
}

/// `FUN_142cd4ff0` (`0x142cd4ff0`): resolve a character handle and return
/// its position as four f32 lanes in XMM0.
fn mover_character_position_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let handle = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg0 must be the character handle".into()),
    };
    let state = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && !b.is_empty() => b,
        _ => return Err("arg1 must be the state block".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg2 must be the state base".into()),
    };
    let mem = ow_sim::state::MemoryView::new(base, &state);
    let out = ow_sim::world::character_position(handle, &mem, base);
    let mut bits = 0u128;
    for (lane, value) in out.iter().enumerate() {
        bits |= u128::from(value.to_bits()) << (lane * 32);
    }
    Ok((format!("{:032x}", bits), vec![state]))
}

fn position_bits(out: [f32; 4]) -> String {
    let mut bits = 0u128;
    for (lane, value) in out.iter().enumerate() {
        bits |= u128::from(value.to_bits()) << (lane * 32);
    }
    format!("{:032x}", bits)
}

fn matrix_at(bytes: &[u8]) -> [f32; 16] {
    let mut out = [0.0f32; 16];
    for (lane, value) in out.iter_mut().enumerate() {
        *value = f32_at(bytes, lane * 4);
    }
    out
}

fn bounds_bytes(bounds: [f32; 8]) -> Vec<u8> {
    bounds
        .iter()
        .flat_map(|value| value.to_le_bytes())
        .collect()
}

fn quad_bytes(quad: [f32; 4]) -> Vec<u8> {
    quad.iter().flat_map(|value| value.to_le_bytes()).collect()
}

/// The full 0x20-byte output pointee: the leaf writes only its first quad.
fn out_pointee(original: &[u8], quad: [f32; 4]) -> Vec<u8> {
    let mut bytes = original.to_vec();
    bytes[..0x10].copy_from_slice(&quad_bytes(quad));
    bytes
}

/// `0x142cf5020`: the client's step stage.
///
/// The signature is `void (block*, out_pos[4], out_count*, requested[4],
/// eps[4])`. The block carries the plane array's pointer at `+0x440` and the
/// plane count at `+0x44c`; a plane record is `0x40` bytes - the normal and
/// the offset at `+0x00`, the push limit at `+0x10` and the accumulated push
/// at `+0x20`. The array lives right after the block inside the block's own
/// pointee, so the probe parses it out of the same bytes the oracle reads.
fn controller_step_stage_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 5 {
        return Err(format!("expected 5 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let block = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x450 => b,
        _ => return Err("arg0 must be the variant block".into()),
    };
    let out_pos = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 16 => b,
        _ => return Err("arg1 must be the 16-byte position output".into()),
    };
    let out_count = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 4 => b,
        _ => return Err("arg2 must be the 4-byte round-count output".into()),
    };
    let requested = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 16 => b,
        _ => return Err("arg3 must be the 16-byte requested position".into()),
    };
    let eps = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 16 => b,
        _ => return Err("arg4 must be the 16-byte epsilon".into()),
    };
    let count = i32::from_le_bytes(block[0x44c..0x450].try_into().unwrap());
    let mut planes = Vec::new();
    for index in 0..count.max(0) as usize {
        let at = 0x450 + index * 0x40;
        if at + 0x40 > block.len() {
            break;
        }
        let record = &block[at..at + 0x40];
        planes.push(ow_sim::controller::Plane {
            normal: [
                f32_at(record, 0x00),
                f32_at(record, 0x04),
                f32_at(record, 0x08),
                f32_at(record, 0x0c),
            ],
            limit: [
                f32_at(record, 0x10),
                f32_at(record, 0x14),
                f32_at(record, 0x18),
                f32_at(record, 0x1c),
            ],
            accumulated: [
                f32_at(record, 0x20),
                f32_at(record, 0x24),
                f32_at(record, 0x28),
                f32_at(record, 0x2c),
            ],
        });
    }
    let target = [
        f32_at(&requested, 0x00),
        f32_at(&requested, 0x04),
        f32_at(&requested, 0x08),
        f32_at(&requested, 0x0c),
    ];
    let epsilon = f32_at(&eps, 0x00);
    let (position, rounds) = ow_sim::controller::step_stage(target, &mut planes, epsilon);
    // The stage writes the accumulated push back into the records.
    let mut block = block;
    for (index, plane) in planes.iter().enumerate() {
        let at = 0x450 + index * 0x40 + 0x20;
        for lane in 0..4 {
            block[at + lane * 4..at + lane * 4 + 4]
                .copy_from_slice(&plane.accumulated[lane].to_le_bytes());
        }
    }
    let mut out_pos = out_pos;
    out_pos[..16].copy_from_slice(&quad_bytes(position));
    let mut out_count = out_count;
    out_count[..4].copy_from_slice(&(rounds as i32).to_le_bytes());
    Ok((
        "-".to_string(),
        vec![block, out_pos, out_count, requested, eps],
    ))
}

/// `0x142cd5540`: the collision sweep's bounds stage.
///
/// One pointer carries the query block (0x80 bytes) followed by the local
/// support-point array its `+0x30` pointer refers to; the oracle's arena puts
/// both in the same pointee so the baked pointer is the real address.
fn collision_sweep_bounds_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let block = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x80 => b,
        _ => return Err("arg0 must be the query block plus its points".into()),
    };
    let expansion_out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 32 => b,
        _ => return Err("arg1 must be the 32-byte expansion output".into()),
    };
    let start_out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 32 => b,
        _ => return Err("arg2 must be the 32-byte start output".into()),
    };
    let end_out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 32 => b,
        _ => return Err("arg3 must be the 32-byte end output".into()),
    };
    let (start, end, expansion) = ow_sim::collide::sweep_bounds(&block[..0x80], &block[0x80..]);
    Ok((
        "-".to_string(),
        vec![
            block,
            out_pointee(&expansion_out, expansion),
            out_pointee(&start_out, start),
            out_pointee(&end_out, end),
        ],
    ))
}

/// `0x142cfc090`: the capsule narrowphase.
///
/// The signature is `bool (context, out[0x40], world, shape, transform[0x20],
/// other[0x20], direction[0x10])`. The world is one blob holding the world
/// record and everything behind it, and every pointer in it is an absolute
/// arena address, so the probe resolves them back into the blob the way
/// `ARENA_BASE` fixes it.
///
/// The context carries the candidate list the gather fills, so the probe
/// reads it, hands it over and writes the count back.
fn collision_capsule_narrowphase_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    const ARENA: u64 = 0x2_0000_0000;
    const ENTRY_COUNT: usize = 3;
    if args.len() != 7 {
        return Err(format!("expected 7 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut context = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x40 => b,
        _ => return Err("arg0 must be the 0x40-byte context".into()),
    };
    let mut out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x40 => b,
        _ => return Err("arg1 must be the 0x40-byte contact record".into()),
    };
    let blob = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x340 => b,
        _ => return Err("arg2 must be the world blob".into()),
    };
    let shape = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x28 => b,
        _ => return Err("arg3 must be the shape record".into()),
    };
    let transform = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg4 must be the shape's frame".into()),
    };
    let other = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg5 must be the other shape's frame".into()),
    };
    let direction = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x10 => b,
        _ => return Err("arg6 must be the sweep's direction".into()),
    };
    let read_u64 = |bytes: &[u8], at: usize| -> u64 {
        u64::from_le_bytes(bytes[at..at + 8].try_into().expect("eight bytes"))
    };
    let slice = |address: u64, len: usize| -> Result<&[u8], String> {
        let start = address.wrapping_sub(ARENA) as usize;
        blob.get(start..start + len)
            .ok_or_else(|| "world pointer".to_string())
    };
    let record = &blob[..0x340];
    let entries = slice(read_u64(record, 0x2b8), 0xc0 * ENTRY_COUNT)?;
    let owners = slice(read_u64(record, 0x2a0), 0x50 * ENTRY_COUNT)?;
    let poses = slice(read_u64(record, 0x288), 0x1c0 * ENTRY_COUNT)?;
    let bases = [0x2d0usize, 0x2e8, 0x300, 0x318, 0x330];
    let strides = [0x20usize, 0x30, 0x50, 0x50, 0x50];
    let mut pools: [&[u8]; 5] = [&[], &[], &[], &[], &[]];
    for slot in 0..5 {
        pools[slot] = slice(read_u64(record, bases[slot]), strides[slot] * ENTRY_COUNT)?;
    }
    // The runtime's height field: the vertex array its own record names.
    let runtime_vertices = slice(read_u64(&pools[4][..0x50], 0x38), 0x100)?;
    let world = ow_sim::collide::NarrowphaseWorld {
        record,
        entries,
        owners,
        poses,
        filter: &record[0x08..0x10],
        pools,
        mesh: Some(ow_sim::collide::MeshWorld {
            base: ARENA,
            bytes: &blob,
        }),
    };
    let mut state = ow_sim::collide::NarrowphaseContext {
        count: i32::from_le_bytes(context[0x30..0x34].try_into().expect("four bytes")),
        capacity: i32::from_le_bytes(context[0x34..0x38].try_into().expect("four bytes")),
        pool: Vec::new(),
        box8: {
            let mut box8 = [0u8; 0x20];
            box8.copy_from_slice(&context[0x10..0x30]);
            box8
        },
    };
    let mut contact = [0u8; 0x40];
    let found = ow_sim::collide::capsule_narrowphase(
        &mut state,
        &mut contact,
        &world,
        &shape[..0x28],
        &transform[..0x20],
        &other[..0x20],
        &direction[..0x10],
        runtime_vertices,
    );
    out[..0x40].copy_from_slice(&contact);
    // The gather leaves the context's swept box and its candidate count.
    context[0x10..0x30].copy_from_slice(&state.box8);
    context[0x30..0x34].copy_from_slice(&state.count.to_le_bytes());
    Ok((
        if found { "1" } else { "0" }.to_string(),
        vec![context, out, blob, shape, transform, other, direction],
    ))
}

/// `FUN_142ccf540`: the runtime's own height-field triangle record.
///
/// The signature is `void (record, out[0x84], triangle_index)`. The record is
/// the front of one blob that also holds the height field's vertex array and
/// the callback stub, and the record's two pointers are absolute arena
/// addresses, so the probe resolves them back into the blob the way
/// `ARENA_BASE` fixes it.
///
/// The callback is the client's own indirect call, so the probe hands the
/// candidate the answer the stub in the blob returns.
fn collision_runtime_triangle_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    const ARENA: u64 = 0x2_0000_0000;
    const RECORD_LEN: usize = 0x48;
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let blob = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= RECORD_LEN => b,
        _ => return Err("arg0 must be the record blob".into()),
    };
    let mut out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x84 => b,
        _ => return Err("arg1 must be the 0x84-byte output".into()),
    };
    let index = match it.next() {
        Some(Arg::U64(v)) => v as u32 as i32,
        _ => return Err("arg2 must be the triangle index".into()),
    };
    let record = &blob[..RECORD_LEN];
    let read_u64 = |bytes: &[u8], at: usize| -> u64 {
        u64::from_le_bytes(bytes[at..at + 8].try_into().expect("eight bytes"))
    };
    let slice = |address: u64| -> Result<&[u8], String> {
        let start = address.wrapping_sub(ARENA) as usize;
        blob.get(start..)
            .ok_or_else(|| "runtime pointer".to_string())
    };
    let vertices = slice(read_u64(record, 0x38))?;
    let callback = read_u64(record, 0x40);
    let layer = |_index: u32, _byte: u8| -> u16 { 0x1234 };
    let callback = if callback == 0 {
        None
    } else {
        Some(&layer as &dyn Fn(u32, u8) -> u16)
    };
    ow_sim::collide::runtime_triangle(record, vertices, index, callback, &mut out);
    Ok(("-".to_string(), vec![blob, out]))
}

/// `0x142cae760`: the type-3 mesh's own triangle record.
///
/// The signature is `void (mesh_record, out[0x86], triangle_index)`. The mesh
/// record is the front of one blob that also holds the vertex and the
/// triangle arrays, and the record's two pointers are absolute arena
/// addresses, so the probe resolves them back into the blob the way
/// `ARENA_BASE` fixes it.
fn collision_mesh_triangle_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    const ARENA: u64 = 0x2_0000_0000;
    const RECORD_LEN: usize = 0x50;
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let blob = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= RECORD_LEN => b,
        _ => return Err("arg0 must be the mesh blob".into()),
    };
    let mut out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x86 => b,
        _ => return Err("arg1 must be the 0x86-byte output".into()),
    };
    let index = match it.next() {
        Some(Arg::U64(v)) => v as u32 as i32,
        _ => return Err("arg2 must be the triangle index".into()),
    };
    let record = &blob[..RECORD_LEN];
    let read_u64 = |bytes: &[u8], at: usize| -> u64 {
        u64::from_le_bytes(bytes[at..at + 8].try_into().expect("eight bytes"))
    };
    let slice = |address: u64| -> Result<&[u8], String> {
        let start = address.wrapping_sub(ARENA) as usize;
        blob.get(start..).ok_or_else(|| "mesh pointer".to_string())
    };
    let vertices = slice(read_u64(record, 0x28))?;
    let triangles = slice(read_u64(record, 0x30))?;
    ow_sim::collide::mesh_triangle_record(record, vertices, triangles, index, &mut out);
    Ok(("-".to_string(), vec![blob, out]))
}

/// `0x142cb8950`: the shape's head - its points, their count and its radius.
///
/// The signature is `void *(entry, out[0x20], world)`. The world is one blob
/// holding the world record at its front and the three shape pools behind
/// it, and the record's pool pointers are absolute arena addresses, so the
/// probe resolves them back into the blob the way `ARENA_BASE` fixes it.
fn collision_shape_head_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    const ARENA: u64 = 0x2_0000_0000;
    const WORLD_LEN: usize = 0x340;
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let entry = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0xc0 => b,
        _ => return Err("arg0 must be the 0xc0-byte shape entry".into()),
    };
    let mut out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg1 must be the 0x20-byte head".into()),
    };
    let blob = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= WORLD_LEN => b,
        _ => return Err("arg2 must be the world blob".into()),
    };
    let world = &blob[..WORLD_LEN];
    let read_u64 = |bytes: &[u8], at: usize| -> u64 {
        u64::from_le_bytes(bytes[at..at + 8].try_into().expect("eight bytes"))
    };
    let pool = |at: usize| -> Result<&[u8], String> {
        let address = read_u64(world, at);
        let start = address.wrapping_sub(ARENA) as usize;
        blob.get(start..).ok_or_else(|| "pool pointer".to_string())
    };
    let pools = [pool(0x2d0)?, pool(0x2e8)?, pool(0x300)?];
    ow_sim::collide::shape_head(&entry[..0xc0], world, pools, &mut out);
    Ok(("-".to_string(), vec![entry, out, blob]))
}

/// `0x142cd5c80`: the shape's own box, carried into the query's frame.
///
/// The signature is `float *(out[8], transform[8], shape_box[8])`. The out
/// block's `+0x00` is the transformed box's minimum and its `+0x10` its
/// maximum; the transform block's `+0x00` is the rotation's first row and
/// its `+0x10` the quaternion (already conjugated by the caller); the shape
/// box's `+0x00` is the local minimum and `+0x10` the local maximum.
///
/// The client returns the out pointer, so the compared channel is the
/// pointee and the return value is not one.
fn collision_shape_box_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 32 => b,
        _ => return Err("arg0 must be the 32-byte output".into()),
    };
    let transform = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 32 => b,
        _ => return Err("arg1 must be the 32-byte transform".into()),
    };
    let shape_box = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 32 => b,
        _ => return Err("arg2 must be the 32-byte shape box".into()),
    };
    let mut result = [0u8; 32];
    ow_sim::collide::transform_shape_box(&transform[..32], &shape_box[..32], &mut result);
    let mut out = out;
    out[..32].copy_from_slice(&result);
    // One buffer per pointer argument: the out block is written, the other
    // two are only read.
    Ok(("-".to_string(), vec![out, transform, shape_box]))
}

fn shape_bounds_entry(
    args: Vec<Arg>,
    record_len: usize,
    kind: &str,
) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let record = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= record_len => b,
        _ => return Err("arg0 must be the shape record".into()),
    };
    let _out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 32 => b,
        _ => return Err("arg1 must be the 32-byte output".into()),
    };
    let matrix = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 64 => b,
        _ => return Err("arg2 must be the 4x4 matrix".into()),
    };
    let m = matrix_at(&matrix);
    let bounds = match kind {
        "sphere" => ow_sim::shapes::sphere_bounds(&record, &m),
        "capsule" => ow_sim::shapes::capsule_bounds(&record, &m),
        "box" => ow_sim::shapes::box_bounds(&record, &m),
        _ => return Err("unknown shape kind".into()),
    };
    Ok(("-".to_string(), vec![record, bounds_bytes(bounds), matrix]))
}

fn shape_record_entry(
    args: Vec<Arg>,
    record_len: usize,
    kind: &str,
) -> Result<(String, Vec<Vec<u8>>), String> {
    shape_bounds_entry(args, record_len, kind)
}

/// `0x142cb9030`: the shape-record dispatcher.
fn shape_dispatch_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let record = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x28 => b,
        _ => return Err("arg0 must be the shape record".into()),
    };
    let world = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x338 => b,
        _ => return Err("arg1 must be the world block".into()),
    };
    let matrix = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 64 => b,
        _ => return Err("arg2 must be the 4x4 matrix".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg3 must be the world base".into()),
    };
    let mut record_after = record;
    let applied =
        ow_sim::shapes::shape_bounds(&mut record_after, &world, base, &matrix_at(&matrix));
    if !applied {
        // The fixture never selects the open type 3, but keep the response
        // shape stable if a future case does.
    }
    Ok(("-".to_string(), vec![record_after, world, matrix]))
}

/// `0x142ccd410`: the type-0 sphere bounds.
fn shape_sphere_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    shape_record_entry(args, 0x20, "sphere")
}

/// `0x142ccd380`: the type-1 capsule bounds.
fn shape_capsule_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    shape_record_entry(args, 0x24, "capsule")
}

/// `0x142ccf460`: the type-4 box bounds.
fn shape_box_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    shape_record_entry(args, 0x30, "box")
}

/// `0x142cd3720`: the type-2 point-cloud bounds.
fn shape_points_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let record = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x34 => b,
        _ => return Err("arg0 must be the shape record".into()),
    };
    let _out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 32 => b,
        _ => return Err("arg1 must be the 32-byte output".into()),
    };
    let matrix = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 64 => b,
        _ => return Err("arg2 must be the 4x4 matrix".into()),
    };
    let points = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg3 must be the point array".into()),
    };
    let bounds = ow_sim::shapes::point_cloud_bounds(&record, &points, &matrix_at(&matrix));
    Ok((
        "-".to_string(),
        vec![record, bounds_bytes(bounds), matrix, points],
    ))
}

/// `0x142ccdf40` type 0 (sphere), no-support-point path: the swept-sphere
/// narrowphase. The oracle's record is `{centre, radius}`, the transform is
/// `{position, world->local quaternion}` and the block is the query block.
fn collision_sphere_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let record = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg0 must be the type-0 record".into()),
    };
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x44 => b,
        _ => return Err("arg1 must be the 0x44-byte output".into()),
    };
    let block = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x78 => b,
        _ => return Err("arg2 must be the query block".into()),
    };
    let xform = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg3 must be the shape transform".into()),
    };
    let mut out_after = out;
    if let Some(quads) = ow_sim::collide::sphere_sweep(&record, &block, &xform) {
        out_after[0x00..0x10].copy_from_slice(&quad_bytes(quads[0]));
        out_after[0x10..0x20].copy_from_slice(&quad_bytes(quads[1]));
        out_after[0x20..0x30].copy_from_slice(&quad_bytes(quads[2]));
        out_after[0x30..0x34].copy_from_slice(&(-1i32).to_le_bytes());
        out_after[0x34..0x38].copy_from_slice(&0i32.to_le_bytes());
        out_after[0x38..0x3a].copy_from_slice(&0xffffu16.to_le_bytes());
        out_after[0x3c..0x44].copy_from_slice(&0u64.to_le_bytes());
    }
    Ok(("-".to_string(), vec![record, out_after, block, xform]))
}

/// `0x142cbb350`: the query's layer filter. The compared channel is the
/// whole return register: the leaf writes only `AL` (the bool), and `EAX`
/// still holds the last 16-bit value it loaded - `a[2] & b[0]` on the two
/// early exits, `b[2]` once the second mask test has run. The probe
/// reproduces that so the byte above the bool is compared too.
fn collision_filter_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let a = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 8 => b,
        _ => return Err("arg0 must be the query filter words".into()),
    };
    let b = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 8 => b,
        _ => return Err("arg1 must be the shape filter words".into()),
    };
    let passed = ow_sim::collide::shape_filter(&a, &b);
    let first = u16::from_le_bytes([a[2], a[3]]) & u16::from_le_bytes([b[0], b[1]]);
    let second = u16::from_le_bytes([b[2], b[3]]);
    let residue = if a[7] != 0 || first == 0 {
        u32::from(first)
    } else {
        u32::from(second)
    };
    let ret = (residue & 0xffff_ff00) | u32::from(passed);
    Ok((format!("{:x}", ret), vec![a, b]))
}

/// `0x142cd58a0`: the triangle-box overlap test the mesh gather runs on every
/// candidate triangle. `arg0` is the 8-float box (low corner then high
/// corner), `arg1..arg3` the three vertices as float4 quads. The compared
/// channel is the whole return register, which the client leaves as `SETZ AL`
/// over the last `MOVMSKPS`, so it is `0` or `1`.
fn box_triangle_overlap_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let box8 = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg0 must be the 8-float box".into()),
    };
    let p0 = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x10 => b,
        _ => return Err("arg1 must be vertex 0".into()),
    };
    let p1 = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x10 => b,
        _ => return Err("arg2 must be vertex 1".into()),
    };
    let p2 = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x10 => b,
        _ => return Err("arg3 must be vertex 2".into()),
    };
    let ret = ow_sim::collide::box_triangle_overlap(&box8, &p0, &p1, &p2);
    Ok((format!("{:x}", ret), vec![box8, p0, p1, p2]))
}

/// `0x142cb8b80`: a shape entry's world frame. `arg0` is the `0xc0`-byte
/// shape entry, `arg1` the `0x20`-byte output (position quad then quaternion
/// quad), `arg2` the world record, and `arg3`/`arg4` the two pools the
/// record's `+0x2a0`/`+0x288` point at, resolved by the fixture. The leaf
/// returns the output pointer, so the compared channel is the output pointee.
/// `0x142cee300`: `(container, array)` as **guest addresses** inside the state
/// region, so a steps unit's pops all act on one buffer.
///
/// The container's `+0x18` holds the array pointer; the probe resolves it the
/// way the emulator does (guest -> offset) and hands the shipped function the
/// two slices. The client's argument order is `(container, array)`, so the
/// second guest must equal the value the container carries.
fn scope_pop_guest_entry(
    args: Vec<Arg>,
    state: &mut State,
) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let container_guest = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg0 must be the container's guest address".into()),
    };
    let array_guest = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg1 must the array's guest address".into()),
    };
    let c_off = state
        .off(container_guest)
        .ok_or("container outside the state")?;
    let a_off = state.off(array_guest).ok_or("array outside the state")?;
    if c_off + 0x24 > state.buf.len() {
        return Err("container is truncated".into());
    }
    if a_off > state.buf.len() {
        return Err("array starts past the state".into());
    }
    // The container carries the array pointer; the probe translates it, which
    // is exactly the guest -> offset step the emulator performs.
    let stored = u64::from_le_bytes(state.buf[c_off + 0x18..c_off + 0x20].try_into().unwrap());
    if stored != array_guest {
        return Err(format!(
            "container+0x18 is {stored:#x}, not the array guest {array_guest:#x}"
        ));
    }
    let guard = std::mem::take(&mut state.buf);
    let mut container = guard.clone();
    let verdict = ow_sim::scope::scope_pop(&mut container[c_off..], &guard[a_off..]);
    state.buf = container;
    if verdict.is_some() {
        Ok(("-".to_string(), Vec::new()))
    } else {
        Err("scope-pop: the element's flag selects the unported thunk path".into())
    }
}

/// `0x141b621a0`: `(object, flag, words)` -> the bit index in `eax`.
///
/// The client takes two arguments: the object in `rcx` and the flag in `rdx`,
/// which it reads as `dl`. The array is not an argument - the object points at
/// it - but the harness needs its bytes on the candidate side, so they travel
/// in the third register, which the client never reads.
///
/// The object's `+0x00` names the word array; the probe resolves that pointer
/// into the array it was handed, which is the client's own dereference one
/// translation step earlier. The client returns `eax`, which zero-extends
/// into `rax`, so `-1` reads as `0xffffffff`.
fn bit_scan_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let obj = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 0x10 => b,
        _ => return Err("arg0 must be the 16-byte object".into()),
    };
    // The client reads the flag as `dl`, the low byte of the second argument.
    let want_set = match it.next() {
        Some(Arg::U64(v)) => v & 0xff != 0,
        _ => return Err("arg1 must be the flag".into()),
    };
    let words = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg2 must be the word array".into()),
    };
    let ret = ow_sim::bits::find_first_bit(&obj, &words, want_set);
    // One pointee per `ptr` argument, in argument order: neither is written by
    // the call, but the protocol compares them.
    Ok((format!("{:x}", ret as u32 as u64), vec![obj, words]))
}

/// `0x141c5eb70`: `(record)` -> the three layer masks' cumulative bit counts.
///
/// The client takes the record in `rcx`, clears `+0x130` and writes the counts
/// to `+0x131`..`+0x133`; it returns nothing (the epilogue only restores `rbx`
/// and `rdi`), so the whole 0x140-byte record is the channel.
fn mask_layer_counts_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 1 {
        return Err(format!("expected 1 arg, got {}", args.len()));
    }
    let record = match args.into_iter().next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 0x140 => b,
        _ => return Err("arg0 must be the 0x140-byte record".into()),
    };
    let mut after = record;
    ow_sim::bits::mask_layer_counts(&mut after);
    Ok(("-".to_string(), vec![after]))
}

/// `0x140eb05b0`: `(node, out)` -> the chain's vec4 scale product, in place.
///
/// The chain is one pointee whose `+0x298` links are relative offsets (the
/// fixture declares them as relocs), so the probe walks it from offset 0. The
/// client's `rax` on return is whatever the recursion left there, so the leaf
/// has no compared return.
fn scale_accumulate_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let chain = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x2a0 => b,
        _ => return Err("arg0 must be the node chain".into()),
    };
    let mut out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 16 => b,
        _ => return Err("arg1 must be the 16-byte destination".into()),
    };
    let scale = ow_sim::hierarchy::scale_accumulate(&chain, 0);
    for (lane, value) in scale.iter().enumerate() {
        out[lane * 4..lane * 4 + 4].copy_from_slice(&value.to_le_bytes());
    }
    Ok(("-".to_string(), vec![chain, out]))
}

/// `0x1420b3520`: the component's resolved scale, four lanes in `xmm0`.
///
/// Two of the pointers are inside the pointee (`arg0+0x18`, `arg0+0xe0`), so the
/// fixture declares them as relocs and the port follows them as offsets; the
/// chain links behind them are the same kind of slot.
fn component_scale_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 1 {
        return Err(format!("expected 1 arg, got {}", args.len()));
    }
    let block = match args.into_iter().next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x200 => b,
        _ => return Err("arg0 must be the component block".into()),
    };
    let scale = ow_sim::hierarchy::component_scale(&block);
    Ok((position_bits(scale), vec![block]))
}

/// `0x141b46f70`: `(block)` -> the record's three bit arrays set to all ones,
/// in place. The array pointers live inside the block, so the fixture declares
/// them as relocs and the port follows them as offsets.
fn fill_bit_arrays_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 1 {
        return Err(format!("expected 1 arg, got {}", args.len()));
    }
    let mut block = match args.into_iter().next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x400 => b,
        _ => return Err("arg0 must the record block".into()),
    };
    ow_sim::camera::fill_bit_arrays(&mut block);
    Ok(("-".to_string(), vec![block]))
}

/// `0x141c233c0`: `(dst, byte, len)` -> the byte fill, in place.
fn byte_fill_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut dst = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x40 => b,
        _ => return Err("arg0 must the destination buffer".into()),
    };
    let byte = match it.next() {
        Some(Arg::U64(v)) => v as u8,
        _ => return Err("arg1 must the fill byte".into()),
    };
    let len = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg2 must the length".into()),
    };
    ow_sim::mem::byte_fill(&mut dst, byte, len);
    Ok(("-".to_string(), vec![dst]))
}

/// `0x1408021a0`: `(record)` -> the record, initialised in place.
fn reset_record_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 1 {
        return Err(format!("expected 1 arg, got {}", args.len()));
    }
    let mut record = match args.into_iter().next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x140 => b,
        _ => return Err("arg0 must the 0x140-byte record".into()),
    };
    ow_sim::camera::reset_record(&mut record);
    Ok(("-".to_string(), vec![record]))
}

/// `0x141ceade0`: `(block, out, kind)` -> the kind's quad, and the byte in `al`.
fn kind_vec4_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let block = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0xd00 => b,
        _ => return Err("arg0 must the component block".into()),
    };
    let mut out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 16 => b,
        _ => return Err("arg1 must be the 16-byte out".into()),
    };
    let kind = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg2 must be the kind".into()),
    };
    let wrote = ow_sim::hierarchy::kind_vec4(&block, &mut out, kind);
    Ok((format!("{:x}", wrote as u8), vec![block, out]))
}

/// `0x1405c2ea0`: `(node, out)` -> the same product, written once at the end.
///
/// The client returns the destination pointer in `rax` (`mov rax, rbx`), which
/// is the arena address on one side and a host address on the other, so the
/// return channel is void and the destination pointee carries the result.
fn scale_product_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let chain = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x2a0 => b,
        _ => return Err("arg0 must be the node chain".into()),
    };
    let mut out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 16 => b,
        _ => return Err("arg1 must be the 16-byte destination".into()),
    };
    let scale = ow_sim::hierarchy::scale_product(&chain, 0);
    for (lane, value) in scale.iter().enumerate() {
        out[lane * 4..lane * 4 + 4].copy_from_slice(&value.to_le_bytes());
    }
    Ok(("-".to_string(), vec![chain, out]))
}

/// `0x14203e290`: `(node, arg)` -> the chain predicate in `al`.
fn node_gate_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let chain = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x2e8 => b,
        _ => return Err("arg0 must be the gate node chain".into()),
    };
    // The client reads the argument as `edx`; the declared u64 is what the
    // caller put in `rdx`, and only the low 32 bits reach the body.
    let arg = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg1 must be the gate argument".into()),
    };
    let ret = ow_sim::hierarchy::node_gate(&chain, 0, arg);
    Ok((format!("{:x}", ret as u8 as u64), vec![chain]))
}

/// `0x141c69090`: `(unused, node)` -> the `1 << layer` mask OR-fold in `rax`.
///
/// The client's `rcx` is threaded through the recursion and never read, so it
/// is declared as a u64 the body ignores and the tree rides in `rdx`. The
/// walk writes the running mask into `+0x20` of every node it visits, so the
/// mutated tree is a compared channel too.
fn layer_mask_fold_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    match it.next() {
        Some(Arg::U64(_)) => {}
        _ => return Err("arg0 is the client's unread rcx".into()),
    }
    let mut tree = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x130 => b,
        _ => return Err("arg1 must be the layer node tree".into()),
    };
    let ret = ow_sim::hierarchy::layer_mask_fold(&mut tree, 0);
    Ok((format!("{ret:x}"), vec![tree]))
}

/// `0x141c2ff20`: `(node)` -> this node's `+0x26c` pushed onto every descendant.
///
/// The client returns nothing (the epilogue only restores `rbx` and `rdi`), so
/// the mutated tree is the whole channel. The child pointers are relative
/// offsets declared as relocs, so the probe walks the tree from offset 0.
fn tree_reset_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 1 {
        return Err(format!("expected 1 arg, got {}", args.len()));
    }
    let mut tree = match args.into_iter().next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x280 => b,
        _ => return Err("arg0 must be the tree node".into()),
    };
    ow_sim::hierarchy::tree_reset(&mut tree, 0);
    Ok(("-".to_string(), vec![tree]))
}

/// `0x141c2ff80`: `(node)` -> this node's `+0x270` pushed down the unflagged
/// children. The same frame shape as `tree_reset`, and the same channel.
fn tree_stamp_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 1 {
        return Err(format!("expected 1 arg, got {}", args.len()));
    }
    let mut tree = match args.into_iter().next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x280 => b,
        _ => return Err("arg0 must be the tree node".into()),
    };
    ow_sim::hierarchy::tree_stamp(&mut tree, 0);
    Ok(("-".to_string(), vec![tree]))
}

/// `0x142005ec0`: `(node, depth)` -> the depth stamped on every descendant.
///
/// The client returns nothing (the epilogue writes only `rbx` and `rdi`), so the
/// mutated tree is the whole channel.
fn set_depth_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut tree = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x2ea => b,
        _ => return Err("arg0 must be the sibling tree".into()),
    };
    // The client reads the depth as `edx`.
    let depth = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg1 must be the depth".into()),
    };
    ow_sim::hierarchy::set_depth(&mut tree, 0, depth);
    Ok(("-".to_string(), vec![tree]))
}

/// `0x141ffa420`: `(node, target, base)` -> "is `target` strictly below `node`".
///
/// The client takes the tree in `rcx` and the target pointer in `rdx`; `r8` is
/// never read, so the tree's own guest base rides there and the probe can turn
/// the target's absolute address into an offset into the pointee it walks.
fn is_descendant_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let tree = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x2b0 => b,
        _ => return Err("arg0 must be the sibling tree".into()),
    };
    let target = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg1 must be the target's guest address".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg2 must be the tree's guest base".into()),
    };
    if target == 0 {
        // a null target cannot match any node, and the client would compare it
        // against built nodes only; the fixture never produces it.
        return Err("arg1 must be a node address".into());
    }
    if target < base || (target - base) as usize + 8 > tree.len() {
        return Err("the target is outside the tree pointee".into());
    }
    let ret = ow_sim::hierarchy::is_descendant(&tree, 0, (target - base) as usize);
    Ok((format!("{:x}", ret as u8 as u64), vec![tree]))
}

/// `0x141c233c0`: `memset` in the client's two steps (dwords, then a tail).
///
/// args: the buffer, the fill byte in the low 8 bits, the length.
fn fill_bytes_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut buf = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && !b.is_empty() => b,
        _ => return Err("arg0 must be the buffer".into()),
    };
    let value = match it.next() {
        Some(Arg::U64(v)) => v as u8,
        _ => return Err("arg1 must be the byte".into()),
    };
    let len = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg2 must be the length".into()),
    };
    ow_sim::mem::fill_bytes(&mut buf, value, len);
    Ok(("0".to_string(), vec![buf]))
}

/// `0x142efe940`: `rep stosb`, the leaf the CRT memset tail-jumps into.
///
/// args: the buffer, the fill byte in the low 8 bits, the count. The client's
/// `rax` is its caller's `r9`, so the unit declares no return.
fn fill_raw_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut buf = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && !b.is_empty() => b,
        _ => return Err("arg0 must be the buffer".into()),
    };
    let byte = match it.next() {
        Some(Arg::U64(v)) => v as u8,
        _ => return Err("arg1 must be the byte".into()),
    };
    let count = match it.next() {
        Some(Arg::U64(v)) => v as usize,
        _ => return Err("arg2 must be the count".into()),
    };
    ow_sim::mem::fill_raw(&mut buf, byte, count);
    Ok(("0".to_string(), vec![buf]))
}

/// `0x142efe2a0`: the forward byte copy (`rep movsb`, DF clear).
///
/// arg0 is the buffer, args 1-3 are the destination offset, the source offset
/// and the count inside it. The port takes offsets rather than slices so the
/// overlapping cases - the reason the leaf exists - are expressible.
fn copy_bytes_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut buf = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg0 must be the buffer".into()),
    };
    let mut num = |what: &str| -> Result<usize, String> {
        match it.next() {
            Some(Arg::U64(v)) => Ok(v as usize),
            _ => Err(format!("{what} must be an offset")),
        }
    };
    // The fixture passes absolute arena addresses; the port works on offsets.
    // The destination is the pointee itself, so its offset is 0.
    const ARENA: usize = 0x0000_0002_0000_0000;
    let src = num("arg1")?.wrapping_sub(ARENA);
    let count = num("arg2")?;
    let dst = 0;
    ow_sim::mem::copy_bytes(&mut buf, dst, src, count);
    Ok(("0".to_string(), vec![buf]))
}

/// `0x1421cdfd0`: walk a descriptor's field table and call the visit slot.
///
/// arg0 is one block holding the descriptor, the field table, the type objects
/// and the vtable, with its internal pointers written absolute. arg1 is the
/// object base the entry offsets are added to, arg2 the block's own base, so
/// every absolute pointer, including the visit slot's field pointer, turns
/// back into an index.
///
/// The slot itself is the fixture's, not the client's: the oracle points it at
/// `mov [rdx], rcx; ret` (`0x142142cee`), and this side does the same thing -
/// writes the type pointer at the field pointer. Both blocks are then compared
/// byte for byte, so every visit's offset, order and count is checked.
fn descriptor_visit_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let block = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x2d0 => b,
        _ => return Err("arg0 must be the descriptor block".into()),
    };
    let object = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg1 must be the object base".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg2 must be the block base".into()),
    };
    let mut out = block.clone();
    // The fixture writes its pointers absolute; turn them into indices.
    let resolve = |p: u64| -> Option<Vec<u8>> {
        let at = usize::try_from(p.wrapping_sub(base)).ok()?;
        block.get(at..).map(<[u8]>::to_vec)
    };
    ow_sim::reflect::visit_fields(&block, object, &resolve, &mut |ty, field| {
        let at = field.wrapping_sub(base) as usize;
        if at + 8 <= out.len() {
            out[at..at + 8].copy_from_slice(&ty.to_le_bytes());
        }
    });
    Ok(("0".to_string(), vec![out]))
}

/// `0x141c57ba0`: the node-type registry's visited-marking walk.
///
/// arg0 is the visited array (one u32 per 32 node types), arg1 the node
/// table, arg2 the node the walk starts at and arg3 the table's own guest
/// base - the records' data pointers are absolute, so the port translates
/// them the way the client's dereference does. The client writes only the
/// visited array, so the table comes back unchanged.
fn node_type_mark_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut bits = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 0x20 => b,
        _ => return Err("arg0 must be the visited array".into()),
    };
    let blob = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg1 must be the node table".into()),
    };
    let index = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg2 must be the node index".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg3 must be the table's base".into()),
    };
    ow_sim::domino::mark_visited(&mut bits, &blob, index, base);
    Ok(("-".to_string(), vec![bits, blob]))
}

/// `0x142d19910` / `0x142d19990`: `(container, index)` -> relink the record.
///
/// The container's `+0x20` is a pointer to the 24-byte record array. The fixture
/// declares it a reloc, so the *unpatched* bytes the probe receives carry the
/// array's offset inside the pointee - the client's absolute pointer is the
/// oracle's business - and the port gets the array as a slice from there.
///
/// Both leaves are the same signature and differ only in which link they start
/// from, so the split and the slice are shared and the choice is one flag.
fn relink_split(args: Vec<Arg>) -> Result<(Vec<u8>, usize, i32), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut block = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x28 => b,
        _ => return Err("arg0 must be the record container".into()),
    };
    let index = match it.next() {
        Some(Arg::U64(v)) => v as u32 as i32,
        _ => return Err("arg1 must be the record index".into()),
    };
    let off = u64::from_le_bytes(block[0x20..0x28].try_into().unwrap()) as usize;
    if off > block.len() {
        return Err("the array pointer is outside the pointee".into());
    }
    if index < 0 || off + ow_sim::linkage::STRIDE * index as usize >= block.len() {
        return Err("the record index is outside the array".into());
    }
    block[0x20..0x28].copy_from_slice(&0u64.to_le_bytes());
    Ok((block, off, index))
}

fn relink_apply(mut block: Vec<u8>, off: usize, index: i32, from_fc: bool) -> Vec<u8> {
    {
        let array = &mut block[off..];
        if from_fc {
            ow_sim::linkage::relink_fc(array, index);
        } else {
            ow_sim::linkage::relink_f8(array, index);
        }
    }
    block
}

fn relink_fc_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    let (block, off, index) = relink_split(args)?;
    Ok(("-".to_string(), vec![relink_apply(block, off, index, true)]))
}

fn relink_f8_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    let (block, off, index) = relink_split(args)?;
    Ok((
        "-".to_string(),
        vec![relink_apply(block, off, index, false)],
    ))
}

fn promote_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    let (block, off, index) = relink_split(args)?;
    let mut block = block;
    {
        let array = &mut block[off..];
        ow_sim::linkage::promote(array, index);
    }
    Ok(("-".to_string(), vec![block]))
}

fn insert_fixup_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut block = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x28 => b,
        _ => return Err("arg0 must be the record container".into()),
    };
    let mut nums = [0i32; 3];
    for slot in nums.iter_mut() {
        *slot = match it.next() {
            Some(Arg::U64(v)) => v as u32 as i32,
            _ => return Err("args 1..3 must be record indices".into()),
        };
    }
    let off = u64::from_le_bytes(block[0x20..0x28].try_into().unwrap()) as usize;
    if off > block.len() {
        return Err("the array pointer is outside the pointee".into());
    }
    block[0x20..0x28].copy_from_slice(&0u64.to_le_bytes());
    {
        let array = &mut block[off..];
        ow_sim::linkage::insert_fixup(array, nums[0], nums[1], nums[2]);
    }
    Ok(("-".to_string(), vec![block]))
}

/// `0x1406232f0`: `(reader, count)` -> the next `count` bits.
///
/// The reader's `+0x00` is a pointer to its word array, declared as a reloc, so
/// the unpatched bytes the probe receives carry the array's offset and the port
/// follows it into the same pointee.
fn read_bits_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut block = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg0 must be the reader".into()),
    };
    let count = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg1 must be the bit count".into()),
    };
    let ret = ow_sim::bitstream::read_bits(&mut block, count);
    Ok((format!("{:x}", ret), vec![block]))
}

/// `0x140cadba0`: `(reader, base, out, flags, has_delta)` -> the next quantized
/// float, written to `out`.
///
/// The client's fourth argument is `r9` (`flags`, tested a byte at a time) and
/// its fifth is the caller's first stack argument (`has_delta`, tested as a
/// byte). Both cross the probe as `u64`.
fn quant_float_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 5 {
        return Err(format!("expected 5 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut reader = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg0 must be the reader".into()),
    };
    let base = match it.next() {
        Some(Arg::F32(bits)) => f32::from_bits(bits),
        _ => return Err("arg1 must be the base float".into()),
    };
    let mut out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 4 => b,
        _ => return Err("arg2 must be the 4-byte out".into()),
    };
    let flags = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg3 must be the flags word".into()),
    };
    let has_delta = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg4 must be the has_delta byte".into()),
    };
    let value = ow_sim::bitstream::read_quantized_float(&mut reader, base, flags, has_delta);
    out[0..4].copy_from_slice(&value.to_le_bytes());
    Ok(("-".to_string(), vec![reader, out]))
}

/// `0x140cadd80`: `(reader, in, out, flags, has_delta)` -> three quantized
/// floats. `in` is the 12-byte vector the components fall back to, `out` the
/// 12-byte vector the client writes.
fn quant_vec3_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 5 {
        return Err(format!("expected 5 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut reader = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg0 must be the reader".into()),
    };
    let input = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 12 => b,
        _ => return Err("arg1 must be the 12-byte input".into()),
    };
    let mut out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 12 => b,
        _ => return Err("arg2 must be the 12-byte out".into()),
    };
    let flags = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg3 must be the flags word".into()),
    };
    let has_delta = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg4 must be the has_delta byte".into()),
    };
    let f =
        |at: usize| f32::from_le_bytes([input[at], input[at + 1], input[at + 2], input[at + 3]]);
    let lanes =
        ow_sim::bitstream::read_quantized_vec3(&mut reader, [f(0), f(4), f(8)], flags, has_delta);
    for (lane, value) in lanes.iter().enumerate() {
        out[lane * 4..lane * 4 + 4].copy_from_slice(&value.to_le_bytes());
    }
    Ok(("-".to_string(), vec![reader, input, out]))
}

/// `0x140cade80`: `(reader, in, out, flags, has_group)` -> a quantized vec3 with
/// a per-component flag mask.
fn component_vec3_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 5 {
        return Err(format!("expected 5 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut reader = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg0 must be the reader".into()),
    };
    let input = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 12 => b,
        _ => return Err("arg1 must be the 12-byte input".into()),
    };
    let mut out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 12 => b,
        _ => return Err("arg2 must be the 12-byte out".into()),
    };
    let flags = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg3 must be the flags word".into()),
    };
    let has_group = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg4 must be the group byte".into()),
    };
    let f =
        |at: usize| f32::from_le_bytes([input[at], input[at + 1], input[at + 2], input[at + 3]]);
    let lanes =
        ow_sim::bitstream::read_component_vec3(&mut reader, [f(0), f(4), f(8)], flags, has_group);
    for (lane, value) in lanes.iter().enumerate() {
        out[lane * 4..lane * 4 + 4].copy_from_slice(&value.to_le_bytes());
    }
    Ok(("-".to_string(), vec![reader, input, out]))
}

/// `0x141bb83c0`: `(dst, src, n)` -> the NUL-bounded copy plus its zero fill.
///
/// The client returns `dst`; the destination pointee is the channel.
fn bounded_copy_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut dst = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 4 => b,
        _ => return Err("arg0 must be the destination buffer".into()),
    };
    let src = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() <= 0x100 => b,
        _ => return Err("arg1 must be the source buffer".into()),
    };
    // The client reads the bound as `r8d`.
    let n = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg2 must be the bound".into()),
    };
    if n as usize > dst.len() {
        return Err("the bound runs past the destination pointee".into());
    }
    ow_sim::mem::bounded_copy(&mut dst, &src, n);
    // One pointee per `ptr` argument, in argument order: the source is not
    // written by the call, but the protocol compares it.
    Ok(("-".to_string(), vec![dst, src]))
}

/// `0x14193e940`: `(node, default)` -> the node's value as an `f32`.
///
/// The default is read from `xmm1`, which the ABI slot rule gives to the second
/// declared argument (the first is the pointer in `rcx`); the body never touches
/// `xmm0`, so declaring the default second is what puts it where the client
/// reads it.
fn node_as_f32_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let node = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x300 => b,
        _ => return Err("arg0 must be the value node".into()),
    };
    let default = match it.next() {
        Some(Arg::F32(bits)) => f32::from_bits(bits),
        _ => return Err("arg1 must be the default value".into()),
    };
    let ret = ow_sim::value::node_as_f32(&node, 0, default);
    Ok((format!("{:x}", ret.to_bits()), vec![node]))
}

/// `0x14193ef80`: `(node, default)` -> the node's value as an integer in `eax`.
fn node_as_i32_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let node = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() >= 0x300 => b,
        _ => return Err("arg0 must be the value node".into()),
    };
    let default = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg1 must be the default value in edx".into()),
    };
    let ret = ow_sim::value::node_as_i32(&node, 0, default);
    Ok((format!("{ret:x}"), vec![node]))
}

/// `0x141946ac0` / `b40` / `bc0` / `c40`: `(arena, base)` -> the new record.
///
/// The four leaves are one body with four constants, so they share this entry
/// and differ by `Kind`. The client returns `arena + aligned + 0x90`, or null;
/// the arena's own base rides in `rdx`, which the body overwrites before
/// reading it, so the probe answers `base + offset` (or 0) and both sides
/// compare the same integer.
fn arena_append_entry(
    args: Vec<Arg>,
    kind: ow_sim::arena::Kind,
) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut arena = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x8a0 => b,
        _ => return Err("arg0 must be the arena".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg1 must be the arena's guest base".into()),
    };
    let ret = match ow_sim::arena::append(&mut arena, kind) {
        Some(offset) => base + offset as u64,
        None => 0,
    };
    Ok((format!("{ret:x}"), vec![arena]))
}

/// `0x141c23430`: `(dst, len)` -> `len` zero bytes, in the client's two steps.
///
/// The client zeroes `len & ~3` bytes and then `len & 3`, and returns `dst`.
/// The return is the destination pointer, which cannot be compared across the
/// two address frames, so the destination pointee is the channel - including
/// the bytes past `len`, which the leaf must leave alone.
fn zero_fill_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut dst = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 4 => b,
        _ => return Err("arg0 must be the destination buffer".into()),
    };
    // The client reads the length as `edx` and shifts it 32-bit.
    let len = match it.next() {
        Some(Arg::U64(v)) => v as u32,
        _ => return Err("arg1 must be the byte count".into()),
    };
    if len as usize > dst.len() {
        return Err("the count runs past the destination pointee".into());
    }
    ow_sim::mem::zero_fill(&mut dst, len);
    Ok(("-".to_string(), vec![dst]))
}

/// `0x141ffe590`: `(base, node)` -> the chain scale, a chain of guest links.
///
/// The client follows absolute pointers; the probe resolves the snapshot by
/// subtracting `base`, which is the same arithmetic one translation earlier.
fn camera_chain_scale_entry(
    args: Vec<Arg>,
    state: &mut State,
) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    // The client's only argument is the node (`rcx`); the guest base rides in
    // `rdx`, which the body never reads, so translating the links changes
    // nothing the client does.
    let node = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg0 must the node's guest address".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg1 must be the snapshot's guest base".into()),
    };
    if node < base || state.off(base).is_none() || state.off(node).is_none() {
        return Err("the node is outside the snapshot".into());
    }
    let off = state.off(node).ok_or("node outside the state")?;
    if off + ow_sim::chain::LINK + 8 > state.buf.len() {
        return Err("the node is truncated".into());
    }
    let ret = ow_sim::chain::chain_scale(&state.buf, base, node);
    Ok((format!("{:x}", ret.to_bits()), Vec::new()))
}

/// `0x141b331f0`: `(records, count, key, flags)` -> the matched index in `rax`.
///
/// The client returns `eax`, which zero-extends into `rax`, so the return is
/// compared as a `u64` and `-1` reads as `0xffffffff`.
fn keytable_find_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let records = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg0 must be the record block".into()),
    };
    let count = match it.next() {
        Some(Arg::U64(v)) => v as u32 as i32,
        _ => return Err("arg1 must be the record count".into()),
    };
    let key_bytes = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 0x28 => b,
        _ => return Err("arg2 must be the 0x28-byte key".into()),
    };
    let flags = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg3 must be the flags".into()),
    };
    if count > 0 && records.len() < count as usize * ow_sim::keytable::STRIDE {
        return Err("the record block is shorter than count * 0x30".into());
    }
    let key = ow_sim::keytable::key_of(&key_bytes);
    let ret = ow_sim::keytable::find(&records, count, &key, (flags & 0xff) != 0);
    // One pointee per `ptr` argument, in argument order: the block and the key
    // are unchanged by the call, but the protocol compares them.
    Ok((format!("{:x}", ret as u32 as u64), vec![records, key_bytes]))
}

/// `0x141b330c0`: `(records, count, key, flags)` -> the match as a bit mask.
///
/// The client forwards all four arguments to `0x141b331f0` and shifts `1` by
/// the returned index (`cl`), yielding `0` when the search returned `-1`.
fn keytable_find_mask_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let records = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg0 must be the record block".into()),
    };
    let count = match it.next() {
        Some(Arg::U64(v)) => v as u32 as i32,
        _ => return Err("arg1 must be the record count".into()),
    };
    let key_bytes = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 0x28 => b,
        _ => return Err("arg2 must be the 0x28-byte key".into()),
    };
    let flags = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg3 must be the flags".into()),
    };
    if count > 0 && records.len() < count as usize * ow_sim::keytable::STRIDE {
        return Err("the record block is shorter than count * 0x30".into());
    }
    let key = ow_sim::keytable::key_of(&key_bytes);
    let ret = ow_sim::keytable::find_mask(&records, count, &key, (flags & 0xff) != 0);
    Ok((format!("{:x}", ret), vec![records, key_bytes]))
}

/// `0x142697ac0`: `(out[8], matrix[16], segment[8])`, the two AABB corners.
fn segment_aabb_transform_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 32 => b,
        _ => return Err("arg0 must be the 8-float output".into()),
    };
    let matrix = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 64 => b,
        _ => return Err("arg1 must be the 16-float matrix".into()),
    };
    let seg = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 32 => b,
        _ => return Err("arg2 must be the two endpoints".into()),
    };
    let mut m = [0.0f32; 16];
    for (i, slot) in m.iter_mut().enumerate() {
        let b = &matrix[i * 4..i * 4 + 4];
        *slot = f32::from_le_bytes([b[0], b[1], b[2], b[3]]);
    }
    let mut segf = [0.0f32; 8];
    for (i, slot) in segf.iter_mut().enumerate() {
        let b = &seg[i * 4..i * 4 + 4];
        *slot = f32::from_le_bytes([b[0], b[1], b[2], b[3]]);
    }
    let r = ow_sim::aabb::segment_aabb_transform(&m, &segf);
    let mut after = out;
    for (i, v) in r.iter().enumerate() {
        after[i * 4..i * 4 + 4].copy_from_slice(&v.to_le_bytes());
    }
    // Closed form: the input buffers come back unchanged and are still compared.
    Ok(("-".to_string(), vec![after, matrix, seg]))
}

/// `0x140b90350`: `(out, q, p)` -> the quaternion product `q ⊗ p` at `out`.
///
/// The client writes four floats through its first argument and returns that
/// pointer in `rax`; a pointer return is not compared across the two address
/// frames, so the channel is the 16-byte output.
fn quat_mul_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 16 => b,
        _ => return Err("arg0 must be the 16-byte output".into()),
    };
    let q = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 16 => b,
        _ => return Err("arg1 must be the 16-byte left factor".into()),
    };
    let p = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 16 => b,
        _ => return Err("arg2 must be the 16-byte right factor".into()),
    };
    let floats = |b: &[u8]| {
        let mut f = [0.0f32; 4];
        for (i, slot) in f.iter_mut().enumerate() {
            *slot = f32::from_le_bytes([b[i * 4], b[i * 4 + 1], b[i * 4 + 2], b[i * 4 + 3]]);
        }
        f
    };
    let r = ow_sim::body::quat_mul(floats(&q), floats(&p));
    let mut after = out;
    for (i, v) in r.iter().enumerate() {
        after[i * 4..i * 4 + 4].copy_from_slice(&v.to_le_bytes());
    }
    Ok(("-".to_string(), vec![after, q, p]))
}

/// `0x142ccf460`: `(corners, out, matrix)` -> the box's AABB, low then high.
///
/// The client reads the two 4-wide corners at `+0x10` and `+0x20` of its first
/// argument (`rcx`), writes the low corner to `[rdx]` and the high one to
/// `[rdx+0x10]`, and returns `rdx` in `rax` - the return is a pointer and is
/// not compared across the two address frames.
fn shape_box_bounds_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let corners = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 48 => b,
        _ => return Err("arg0 must be the 0x30-byte corner record".into()),
    };
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 32 => b,
        _ => return Err("arg1 must be the 8-float output".into()),
    };
    let matrix = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 64 => b,
        _ => return Err("arg2 must be the 16-float matrix".into()),
    };
    let mut m = [0.0f32; 16];
    for (i, slot) in m.iter_mut().enumerate() {
        let b = &matrix[i * 4..i * 4 + 4];
        *slot = f32::from_le_bytes([b[0], b[1], b[2], b[3]]);
    }
    // The record's own `+0x10` and `+0x20` are slots 4..8 and 8..12 of these.
    let mut c = [0.0f32; 8];
    for (i, slot) in c.iter_mut().enumerate() {
        let b = &corners[0x10 + i * 4..0x10 + i * 4 + 4];
        *slot = f32::from_le_bytes([b[0], b[1], b[2], b[3]]);
    }
    let r = ow_sim::aabb::shape_box_bounds(&m, &c);
    let mut after = out;
    for (i, v) in r.iter().enumerate() {
        after[i * 4..i * 4 + 4].copy_from_slice(&v.to_le_bytes());
    }
    Ok(("-".to_string(), vec![corners, after, matrix]))
}

/// `0x142ccd380`: `(capsule, out, matrix)` -> the AABB of the two endpoints,
/// grown by the radius at `+0x20`.
fn shape_capsule_bounds_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let capsule = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 36 => b,
        _ => return Err("arg0 must be the 0x24-byte capsule record".into()),
    };
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 32 => b,
        _ => return Err("arg1 must be the 8-float output".into()),
    };
    let matrix = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 64 => b,
        _ => return Err("arg2 must be the 16-float matrix".into()),
    };
    let mut m = [0.0f32; 16];
    for (i, slot) in m.iter_mut().enumerate() {
        let b = &matrix[i * 4..i * 4 + 4];
        *slot = f32::from_le_bytes([b[0], b[1], b[2], b[3]]);
    }
    let mut c = [0.0f32; 9];
    for (i, slot) in c.iter_mut().enumerate() {
        let b = &capsule[i * 4..i * 4 + 4];
        *slot = f32::from_le_bytes([b[0], b[1], b[2], b[3]]);
    }
    let r = ow_sim::aabb::shape_capsule_bounds(&m, &c);
    let mut after = out;
    for (i, v) in r.iter().enumerate() {
        after[i * 4..i * 4 + 4].copy_from_slice(&v.to_le_bytes());
    }
    Ok(("-".to_string(), vec![capsule, after, matrix]))
}

fn collision_transform_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 5 {
        return Err(format!("expected 5 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let entry = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0xc0 => b,
        _ => return Err("arg0 must be the 0xc0-byte shape entry".into()),
    };
    let mut out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg1 must be the 0x20-byte output".into()),
    };
    let record = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x2a8 => b,
        _ => return Err("arg2 must be the world record".into()),
    };
    let owners = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg3 must be the owner pool".into()),
    };
    let poses = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg4 must be the pose array".into()),
    };
    let frame = ow_sim::collide::shape_world_transform(&entry, &record, &owners, &poses);
    out[0x00..0x10].copy_from_slice(&quad_bytes(frame[0]));
    out[0x10..0x20].copy_from_slice(&quad_bytes(frame[1]));
    // The leaf only returns its output pointer, so the unit declares the
    // return channel void and the compared channel is the output pointee.
    Ok(("-".to_string(), vec![entry, out, record, owners, poses]))
}

/// `0x142cc1610`: transform one shape entry, filter it, dispatch it on its type
/// byte. `arg0` is one blob holding the query context and, chained behind it,
/// the world record, the filter arguments, the entry array, the two transform
/// pools and the five per-type pools. Every pointer inside the blob is an
/// absolute arena address, so the entry translates it back into an offset the
/// way `ARENA_BASE` fixes it. `arg3` is the shape index.
fn collision_narrowphase_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    const ARENA: u64 = 0x2_0000_0000;
    const ENTRY_COUNT: usize = 2;
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let blob = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg0 must be the world blob".into()),
    };
    let mut out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg1 must be the 0x20-byte hit quad".into()),
    };
    let block = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x78 => b,
        _ => return Err("arg2 must be the query block".into()),
    };
    let shape = match it.next() {
        Some(Arg::U64(v)) => v as i32,
        _ => return Err("arg3 must be the shape index".into()),
    };
    let read_u64 = |bytes: &[u8], at: usize| -> u64 {
        u64::from_le_bytes(bytes[at..at + 8].try_into().expect("eight bytes"))
    };
    let quad = {
        let slice = |address: u64, len: usize| -> Option<&[u8]> {
            let at = address.wrapping_sub(ARENA) as usize;
            blob.get(at..at + len)
        };
        let record = slice(read_u64(&blob, 0x00), 0x340).ok_or("record pointer")?;
        let filter = blob.get(0x08..0x10).ok_or("filter bytes")?;
        let entries =
            slice(read_u64(record, 0x2b8), 0xc0 * ENTRY_COUNT).ok_or("entries pointer")?;
        let owners = slice(read_u64(record, 0x2a0), 0x50 * ENTRY_COUNT).ok_or("owners")?;
        let poses = slice(read_u64(record, 0x288), 0x1c0 * ENTRY_COUNT).ok_or("poses")?;
        let bases = [0x2d0usize, 0x2e8, 0x300, 0x318, 0x330];
        let strides = [0x20usize, 0x30, 0x50, 0x50, 0x50];
        let mut pools: [&[u8]; 5] = [&[], &[], &[], &[], &[]];
        for slot in 0..5 {
            pools[slot] = slice(read_u64(record, bases[slot]), strides[slot] * ENTRY_COUNT)
                .ok_or("pool pointer")?;
        }
        let world = ow_sim::collide::NarrowphaseWorld {
            record,
            entries,
            owners,
            poses,
            filter,
            pools,
            // The type-3 elements name their BVH, vertices and triangles by
            // absolute address, and the fixture places all three inside the
            // blob, so the world is the blob addressed from the arena base.
            mesh: Some(ow_sim::collide::MeshWorld {
                base: ARENA,
                bytes: &blob,
            }),
        };
        let mut quad = [0.0f32; 4];
        ow_sim::collide::shape_narrowphase(&world, &block, shape, &mut quad);
        quad
    };
    out[0x00..0x10].copy_from_slice(&quad_bytes(quad));
    Ok(("-".to_string(), vec![blob, out, block]))
}

/// `0x142cbd510`: the driver walks one island's broadphase in four passes and
/// folds every accepted hit into the swept box.
///
/// `arg0` is one blob holding the query context, the island's per-pass table
/// and the whole world; every pointer inside it is an absolute arena address,
/// so the entry translates it back into an offset the way `ARENA_BASE` fixes
/// it. `arg1` is the same context, `arg2` the query block plus its support
/// points, `arg3` the pass flag byte. The hit policy's stand-in is
/// `mov eax, N; ret` in the blob, so the verdict the wrapper returns on a hit
/// is a constant the probe decodes instead of executing.
fn query_driver_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    const ARENA: u64 = 0x2_0000_0000;
    const ENTRY_COUNT: usize = 2;
    const ISLAND_AT: usize = 0x000;
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let blob = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x2000 => b,
        _ => return Err("arg0 must be the world blob".into()),
    };
    let ctx = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x28 => b,
        _ => return Err("arg1 must be the query context".into()),
    };
    let block = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x80 => b,
        _ => return Err("arg2 must be the query block".into()),
    };
    let flags = match it.next() {
        Some(Arg::U64(v)) => v as u8,
        _ => return Err("arg3 must be the pass flag byte".into()),
    };
    let read_u64 = |bytes: &[u8], at: usize| -> u64 {
        u64::from_le_bytes(bytes[at..at + 8].try_into().expect("eight bytes"))
    };
    let read_i32 = |bytes: &[u8], at: usize| -> i32 {
        i32::from_le_bytes(bytes[at..at + 4].try_into().expect("four bytes"))
    };
    // The callback is `mov eax, verdict; ret`, so its immediate is the verdict
    // the client's wrapper would return to the driver.
    let callback = read_u64(&blob, 0x10).wrapping_sub(ARENA) as usize;
    if blob.get(callback) != Some(&0xb8) {
        return Err("the callback must be `mov eax, imm32; ret`".into());
    }
    let verdict = read_i32(&blob, callback + 1);
    let mut roots = [0i32; 4];
    for (pass, root) in roots.iter_mut().enumerate() {
        *root = read_i32(&blob, ISLAND_AT + 0x44 + 0x28 * pass);
    }
    let quad = {
        let slice = |address: u64, len: usize| -> Option<&[u8]> {
            let at = address.wrapping_sub(ARENA) as usize;
            blob.get(at..at + len)
        };
        let record = slice(read_u64(&blob, 0x00), 0x340).ok_or("record pointer")?;
        let filter = blob.get(0x08..0x10).ok_or("filter bytes")?;
        let entries =
            slice(read_u64(record, 0x2b8), 0xc0 * ENTRY_COUNT).ok_or("entries pointer")?;
        let owners = slice(read_u64(record, 0x2a0), 0x50 * ENTRY_COUNT).ok_or("owners")?;
        let poses = slice(read_u64(record, 0x288), 0x1c0 * ENTRY_COUNT).ok_or("poses")?;
        let bases = [0x2d0usize, 0x2e8, 0x300, 0x318, 0x330];
        let strides = [0x20usize, 0x30, 0x50, 0x50, 0x50];
        let mut pools: [&[u8]; 5] = [&[], &[], &[], &[], &[]];
        for slot in 0..5 {
            pools[slot] = slice(read_u64(record, bases[slot]), strides[slot] * ENTRY_COUNT)
                .ok_or("pool pointer")?;
        }
        let world = ow_sim::collide::NarrowphaseWorld {
            record,
            entries,
            owners,
            poses,
            filter,
            pools,
            mesh: Some(ow_sim::collide::MeshWorld {
                base: ARENA,
                bytes: &blob,
            }),
        };
        // The block names its support points by absolute address, and the
        // mesh walk reads them through the same world the shapes live in.
        let points_at = read_u64(&block, 0x30).wrapping_sub(ARENA) as usize;
        let count = read_i32(&block, 0x38).max(0) as usize;
        let points = blob
            .get(points_at..points_at + count * 0x10)
            .ok_or("support points")?;
        let mut query = DriverQuery {
            blob: &blob,
            world,
            block: &block[..0x80],
            verdict,
        };
        ow_sim::collide::query_driver(roots, &block[..0x80], points, flags, &mut query)
    };
    Ok((position_bits(quad), vec![blob, ctx, block]))
}

/// The world [`ow_sim::collide::query_driver`] walks, read out of one blob.
struct DriverQuery<'a> {
    blob: &'a [u8],
    world: ow_sim::collide::NarrowphaseWorld<'a>,
    block: &'a [u8],
    verdict: i32,
}

impl ow_sim::collide::QueryWorld for DriverQuery<'_> {
    fn entry(&self, pass: usize, index: i32) -> Option<&[u8]> {
        const ISLAND_AT: usize = 0x000;
        let at = ISLAND_AT + 0x30 + 0x28 * pass;
        let base = u64::from_le_bytes(self.blob.get(at..at + 8)?.try_into().ok()?);
        let index = usize::try_from(index).ok()?;
        let off = (base.wrapping_sub(0x2_0000_0000) as usize).checked_add(index * 0x40)?;
        self.blob.get(off..off + 0x40)
    }

    fn narrowphase(&mut self, _pass: usize, id: i32, hit: &mut [f32; 4]) -> i32 {
        let mut quad = [0.0f32; 4];
        let answer = ow_sim::collide::shape_narrowphase(&self.world, self.block, id, &mut quad);
        *hit = quad;
        // The wrapper `0x142cc1610` returns the hit callback's own value on a
        // hit and `3` on every path that produced none, because the fixture's
        // sink is null.
        match answer {
            ow_sim::collide::Narrowphase::Hit => self.verdict,
            _ => 3,
        }
    }
}

/// `0x142cd56e0`: the collider's "is this triangle unusable" test. Three vec4
/// corners, no pointee written; the compared channel is the whole return
/// register (a `MOVMSKPS` mask on the non-finite exit, else 1 or 0).
/// `FUN_141c6c830`: quantize a run of f32 to Q12. The client's loop reads
/// `count` dwords of `src` and writes `count` dwords of `dst`.
fn float_to_q12_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let dst = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg0 must be the dst buffer".into()),
    };
    let src = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg1 must be the src buffer".into()),
    };
    let count = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg2 must be the element count".into()),
    };
    if dst.len() != src.len() || dst.len() % 4 != 0 {
        return Err("buffers must be the same multiple of 4 bytes".into());
    }
    let elements = count as usize;
    if elements * 4 > src.len() {
        return Err("count exceeds the buffer".into());
    }
    let mut values = Vec::with_capacity(elements);
    for i in 0..elements {
        values.push(f32::from_bits(u32::from_le_bytes([
            src[i * 4],
            src[i * 4 + 1],
            src[i * 4 + 2],
            src[i * 4 + 3],
        ])));
    }
    let mut out = vec![0i32; elements];
    ow_sim::fixed::quantize_q12(&mut out, &values, count as u32);
    let mut after = dst.clone();
    for (i, v) in out.iter().enumerate() {
        after[i * 4..i * 4 + 4].copy_from_slice(&v.to_le_bytes());
    }
    Ok(("-".to_string(), vec![after, src]))
}

/// One 48-byte basis record, mutated in place; rows live at +0x10 and +0x20.
///
/// Two modes, and the argument says which:
/// - **pointee mode** - the basis is the argument's own bytes, and the
///   function mutates them in place;
/// - **state mode** - the basis lives inside the preloaded snapshot at a
///   guest address. The argument's bytes are that region's per-case
///   specialisation, exactly as the emulator writes them at the guest address
///   before the call; the probe translates the guest address into its state
///   buffer, which is the guest -> offset step the emulator performs, and the
///   mutated region is compared as the state channel.
fn orthonormalize_camera_basis_entry(
    args: Vec<Arg>,
    state: &mut State,
) -> Result<(String, Vec<Vec<u8>>), String> {
    let arg = match args.into_iter().next() {
        Some(a) => a,
        None => return Err("arg0 must be the basis buffer".into()),
    };
    match arg {
        Arg::Ptr(b, r, None) if r.is_empty() => {
            let mut basis = b;
            ow_sim::camera::orthonormalize_camera_basis(&mut basis);
            Ok(("-".to_string(), vec![basis]))
        }
        Arg::Ptr(b, r, Some(guest)) if r.is_empty() => {
            let off = state.off(guest).ok_or("basis starts outside the state")?;
            let end = off + b.len();
            if end > state.buf.len() {
                return Err("basis runs past the state".into());
            }
            state.buf[off..end].copy_from_slice(&b);
            ow_sim::camera::orthonormalize_camera_basis(&mut state.buf[off..end]);
            Ok(("-".to_string(), vec![state.buf[off..end].to_vec()]))
        }
        _ => Err("arg0 must be the basis buffer".into()),
    }
}

fn triangle_degenerate_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut quads = [[0.0f32; 4]; 3];
    let mut pointees = Vec::new();
    for (index, arg) in args.into_iter().enumerate() {
        let bytes = match arg {
            Arg::Ptr(b, r, g) if r.is_empty() && g.is_none() && b.len() == 16 => b,
            _ => return Err(format!("arg{index} must be a 16-byte vec4")),
        };
        for lane in 0..4 {
            let raw = u32::from_le_bytes([
                bytes[lane * 4],
                bytes[lane * 4 + 1],
                bytes[lane * 4 + 2],
                bytes[lane * 4 + 3],
            ]);
            quads[index][lane] = f32::from_bits(raw);
        }
        pointees.push(bytes);
    }
    let ret = ow_sim::collide::triangle_degenerate(quads[0], quads[1], quads[2]);
    Ok((format!("{:x}", ret), pointees))
}

/// `0x142cd3c80` type 2 (convex hull), both paths. Same record/output shape
/// as the sphere and capsule, with a `0x50`-byte element whose two pointers
/// are absolute arena addresses into the element blob the fixture pins at
/// arena offset 0, so the probe resolves them back into the blob the way
/// `ARENA_BASE` fixes it.
fn collision_hull_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    const ARENA: u64 = 0x2_0000_0000;
    const RECORD_LEN: usize = 0x50;
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let blob = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() > RECORD_LEN => b,
        _ => return Err("arg0 must be the type-2 element plus its world".into()),
    };
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x44 => b,
        _ => return Err("arg1 must be the 0x44-byte output".into()),
    };
    let block = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x78 => b,
        _ => return Err("arg2 must be the query block".into()),
    };
    let xform = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg3 must be the shape transform".into()),
    };
    let world = ow_sim::collide::MeshWorld {
        base: ARENA,
        bytes: &blob,
    };
    let hit = ow_sim::hull::hull_sweep(&blob[..RECORD_LEN], &world, &block, &xform);
    let mut out_after = out;
    let mut ret = "0".to_string();
    if let Some(quads) = hit {
        out_after[0x00..0x10].copy_from_slice(&quad_bytes(quads[0]));
        out_after[0x10..0x20].copy_from_slice(&quad_bytes(quads[1]));
        out_after[0x20..0x30].copy_from_slice(&quad_bytes(quads[2]));
        // The wrapper tail every hit path writes (`0x142cd4034..0x142cd4042`).
        out_after[0x30..0x34].copy_from_slice(&(-1i32).to_le_bytes());
        out_after[0x34..0x38].copy_from_slice(&0i32.to_le_bytes());
        out_after[0x38..0x3a].copy_from_slice(&0xffffu16.to_le_bytes());
        out_after[0x3c..0x44].copy_from_slice(&0u64.to_le_bytes());
        ret = "1".to_string();
    }
    Ok((ret, vec![blob, out_after, block, xform]))
}

/// `0x142ccd7b0` type 1 (capsule), the analytic path plus its two sphere-leaf
/// recursions. Same record/output shape as the sphere, with a 0x30-byte record.
fn collision_capsule_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let record = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x30 => b,
        _ => return Err("arg0 must be the type-1 record".into()),
    };
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x44 => b,
        _ => return Err("arg1 must be the 0x44-byte output".into()),
    };
    let block = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x78 => b,
        _ => return Err("arg2 must be the query block".into()),
    };
    let xform = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg3 must be the shape transform".into()),
    };
    let mut out_after = out;
    if let Some(quads) = ow_sim::collide::capsule_sweep(&record, &block, &xform) {
        out_after[0x00..0x10].copy_from_slice(&quad_bytes(quads[0]));
        out_after[0x10..0x20].copy_from_slice(&quad_bytes(quads[1]));
        out_after[0x20..0x30].copy_from_slice(&quad_bytes(quads[2]));
        out_after[0x30..0x34].copy_from_slice(&(-1i32).to_le_bytes());
        out_after[0x34..0x38].copy_from_slice(&0i32.to_le_bytes());
        out_after[0x38..0x3a].copy_from_slice(&0xffffu16.to_le_bytes());
        out_after[0x3c..0x44].copy_from_slice(&0u64.to_le_bytes());
    }
    Ok(("-".to_string(), vec![record, out_after, block, xform]))
}

/// `0x142caed30` type 3 (mesh), the no-support-point walk. The element
/// pointee carries the 0x50-byte pool element followed by its whole world;
/// the element's three pointers are relative to that base, so the mesh the
/// walk reads starts right after the element.
fn mesh_sweep_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let element = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() > 0x50 => b,
        _ => return Err("arg0 must be the type-3 element plus its world".into()),
    };
    let out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x44 => b,
        _ => return Err("arg1 must be the 0x44-byte output".into()),
    };
    let block = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x78 => b,
        _ => return Err("arg2 must be the query block".into()),
    };
    let xform = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x20 => b,
        _ => return Err("arg3 must be the shape transform".into()),
    };
    let world = ow_sim::collide::MeshWorld {
        base: 0x50,
        bytes: &element[0x50..],
    };
    let sweep = ow_sim::collide::mesh_sweep(&element[..0x50], &world, &block, &xform);
    let mut out_after = out;
    if let Some(hit) = sweep.hit {
        out_after[0x00..0x10].copy_from_slice(&quad_bytes(hit.point));
        out_after[0x10..0x20].copy_from_slice(&quad_bytes(hit.normal));
        out_after[0x20..0x30].copy_from_slice(&quad_bytes(hit.fraction));
        out_after[0x30..0x34].copy_from_slice(&hit.triangle.to_le_bytes());
        out_after[0x34..0x36].copy_from_slice(&hit.ids[0].to_le_bytes());
        out_after[0x36..0x38].copy_from_slice(&hit.ids[1].to_le_bytes());
        out_after[0x38..0x3a].copy_from_slice(&0xffffu16.to_le_bytes());
    }
    out_after[0x3c..0x40].copy_from_slice(&sweep.internals.to_le_bytes());
    out_after[0x40..0x44].copy_from_slice(&sweep.leaves.to_le_bytes());
    Ok(("-".to_string(), vec![element, out_after, block, xform]))
}

/// `0x142caea70`: the fan refinement's triangle gather.
///
/// `arg0` is the object record followed by its whole mesh world, the same shape
/// the `mesh_sweep` unit uses, so the record's three pointers are blob offsets.
/// `arg1` is the caller's container: the client's header at
/// `+0x200`/`+0x208`/`+0x20c` and the inline id array at `+0x210`. The probe
/// writes the count and the ids and leaves the rest - the caller's prelude, the
/// data pointer and the capacity - as the fixture set them, which is what the
/// client does while the count stays below the capacity. `arg2` is the
/// eight-float query box and `arg3` the layer mask, both taken as given.
fn mesh_gather_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let object = match it.next() {
        Some(Arg::Ptr(b, _, g)) if g.is_none() && b.len() > 0x50 => b,
        _ => return Err("arg0 must be the record plus its world".into()),
    };
    let mut container = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x410 => b,
        _ => return Err("arg1 must be the 0x410-byte container".into()),
    };
    let query = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 32 => b,
        _ => return Err("arg2 must be the 32-byte query box".into()),
    };
    let mask = match it.next() {
        Some(Arg::U64(v)) => v as u16,
        _ => return Err("arg3 must be the layer mask".into()),
    };
    let world = ow_sim::collide::MeshWorld {
        base: 0x50,
        bytes: &object[0x50..],
    };
    let ids = ow_sim::collide::mesh_gather(&object[..0x50], &world, &query, mask);
    container[0x20c..0x210].copy_from_slice(&(ids.len() as i32).to_le_bytes());
    for (slot, id) in ids.iter().enumerate() {
        let at = 0x210 + slot * 4;
        if at + 4 > container.len() {
            return Err("the gathered ids do not fit the inline container".into());
        }
        container[at..at + 4].copy_from_slice(&id.to_le_bytes());
    }
    Ok(("-".to_string(), vec![object, container, query]))
}

fn vec4_at(bytes: &[u8], offset: usize) -> [f32; 4] {
    let mut out = [0.0f32; 4];
    for (lane, value) in out.iter_mut().enumerate() {
        *value = f32_at(bytes, offset + lane * 4);
    }
    out
}

/// `MoveCharacterController` (`0x142cd4bc0`), no-shape path.
fn mover_move_character_entry(
    args: Vec<Arg>,
    _state: &mut State,
) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let entry = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x28 => b,
        _ => return Err("arg0 must be the entry".into()),
    };
    let record = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x194 => b,
        _ => return Err("arg1 must be the record".into()),
    };
    let block = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 32 => b,
        _ => return Err("arg2 must be the 32-byte move block".into()),
    };
    let mut entry_after = entry;
    let mut record_after = record;
    ow_sim::world::move_character_controller(
        &mut entry_after,
        &mut record_after,
        vec4_at(&block, 0),
        vec4_at(&block, 16),
    );
    Ok(("-".to_string(), vec![entry_after, record_after, block]))
}

/// `MoveCharacterController` (`0x142cd4bc0`) with the shape-query loop.
fn mover_move_character_world_entry(
    args: Vec<Arg>,
    _state: &mut State,
) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 5 {
        return Err(format!("expected 5 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let entry_addr = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg0 must be the entry address".into()),
    };
    let record_addr = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg1 must be the record address".into()),
    };
    let block = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 32 => b,
        _ => return Err("arg2 must be the 32-byte move block".into()),
    };
    let mut world = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x2000 => b,
        _ => return Err("arg3 must be the world block".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg4 must be the world base".into()),
    };
    let entry_off = entry_addr.checked_sub(base).ok_or("entry outside world")? as usize;
    let record_off = record_addr
        .checked_sub(base)
        .ok_or("record outside world")? as usize;
    if entry_off + 0x28 > world.len() || record_off + 0x338 > world.len() {
        return Err("entry/record outside world".into());
    }
    let (left, right) = world.split_at_mut(record_off);
    let entry = &mut left[entry_off..entry_off + 0x28];
    let applied = ow_sim::world::move_character_controller_world(
        entry,
        right,
        record_addr,
        vec4_at(&block, 0),
        vec4_at(&block, 16),
    );
    if !applied {
        // The fixture's contact id is -1; keep the response shape stable if
        // a future case enters the open event.
    }
    Ok(("-".to_string(), vec![block, world]))
}

/// `ApplyCharacterControllerMove` (`0x142cd5370`), no-shape path.
fn mover_apply_character_move_entry(
    args: Vec<Arg>,
    state: &mut State,
) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let handle = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg0 must be the character handle".into()),
    };
    let velocity = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 16 => b,
        _ => return Err("arg1 must be the velocity".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg2 must be the state base".into()),
    };
    if base != state.base {
        return Err("state base mismatch".into());
    }
    let mut after = state.buf.clone();
    ow_sim::world::apply_character_controller_move(
        handle,
        vec4_at(&velocity, 0),
        &mut after,
        base,
        base,
    );
    state.buf = after;
    Ok(("-".to_string(), vec![velocity]))
}

/// `SetCharacterControllerVelocity` (`0x142cbd1b0`), character path.
fn mover_set_velocity_entry(
    args: Vec<Arg>,
    state: &mut State,
) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let slot = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg0 must be the world slot".into()),
    };
    let velocity = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 16 => b,
        _ => return Err("arg1 must be the velocity".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg2 must be the state base".into()),
    };
    if base != state.base {
        return Err("state base mismatch".into());
    }
    let mut after = state.buf.clone();
    ow_sim::world::set_character_controller_velocity(
        slot,
        vec4_at(&velocity, 0),
        &mut after,
        base,
        base,
    );
    state.buf = after;
    Ok(("-".to_string(), vec![velocity]))
}

/// `FUN_142cb4770` (`0x142cb4770`): the rigid-body position leaf.
fn mover_rigid_position_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let handle = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg0 must be the rigid handle".into()),
    };
    let state = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && !b.is_empty() => b,
        _ => return Err("arg1 must be the state block".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg2 must be the state base".into()),
    };
    let mem = ow_sim::state::MemoryView::new(base, &state);
    Ok((
        position_bits(ow_sim::world::rigid_position(handle, &mem, base)),
        vec![state],
    ))
}

/// `FUN_142cf5630` (`0x142cf5630`): the variant-tag position dispatch.
fn mover_variant_position_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let variant = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg0 must be the variant object".into()),
    };
    let state = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && !b.is_empty() => b,
        _ => return Err("arg1 must be the state block".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg2 must be the state base".into()),
    };
    let mem = ow_sim::state::MemoryView::new(base, &state);
    Ok((
        position_bits(ow_sim::world::variant_position(variant, &mem, base)),
        vec![state],
    ))
}

/// `FUN_142cbcec0` (`0x142cbcec0`): the world-slot position dispatch.
fn mover_world_position_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 3 {
        return Err(format!("expected 3 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let slot = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg0 must be the world slot".into()),
    };
    let state = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && !b.is_empty() => b,
        _ => return Err("arg1 must be the state block".into()),
    };
    let base = match it.next() {
        Some(Arg::U64(v)) => v,
        _ => return Err("arg2 must be the state base".into()),
    };
    let mem = ow_sim::state::MemoryView::new(base, &state);
    let out = ow_sim::world::world_position(slot, &mem, base);
    Ok((position_bits(out), vec![state]))
}

/// The two closest-point sub-simplex bodies, `0x142cc8d80` (3-simplex) and
/// `0x142cc7740` (4-simplex): `(direction out, simplex block)`.
///
/// The simplex block is the client's own layout - four `0x50`-byte records and
/// the live count at `+0x140` - so both sides are compared byte for byte,
/// including the vertices the routine moves and the direction it writes.
fn gjk_simplex_entry(args: Vec<Arg>, which: u32) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 2 {
        return Err(format!("expected 2 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x40 => b,
        _ => return Err("arg0 must be the 0x40-byte direction out".into()),
    };
    let mut block = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x150 => b,
        _ => return Err("arg1 must be the 0x150-byte simplex".into()),
    };
    let mut simplex = ow_sim::collide::Simplex::from_bytes(&block);
    let mut direction: ow_sim::collide::Quad = [0.0; 4];
    for (lane, value) in direction.iter_mut().enumerate() {
        *value = f32::from_le_bytes(out[lane * 4..lane * 4 + 4].try_into().unwrap());
    }
    let accepted = if which == 3 {
        ow_sim::collide::simplex3(&mut direction, &mut simplex)
    } else {
        ow_sim::collide::simplex4(&mut direction, &mut simplex)
    };
    for (lane, value) in direction.iter().enumerate() {
        out[lane * 4..lane * 4 + 4].copy_from_slice(&value.to_le_bytes());
    }
    simplex.write_to(&mut block);
    let ret = if accepted {
        "1".to_string()
    } else {
        "0".to_string()
    };
    Ok((ret, vec![out, block]))
}

/// `0x142cc9460`: the closest-point GJK the type-3 triangle test falls into.
///
/// Args: the `0x40`-byte output, the descriptor, then the two point arrays.
/// The descriptor is the client's own block; its two pointer fields are
/// ignored because the arrays arrive as arguments (fixture plumbing only).
fn gjk_closest_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 4 {
        return Err(format!("expected 4 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut out = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0x40 => b,
        _ => return Err("arg0 must be the 0x40-byte output".into()),
    };
    let desc = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() >= 0xA4 => b,
        _ => return Err("arg1 must be the descriptor".into()),
    };
    let first = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg2 must be the first point array".into()),
    };
    let second = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg3 must be the second point array".into()),
    };
    let quad = |bytes: &[u8], at: usize| -> ow_sim::collide::Quad {
        let mut lane = [0.0f32; 4];
        for (slot, value) in lane.iter_mut().enumerate() {
            *value =
                f32::from_le_bytes(bytes[at + slot * 4..at + slot * 4 + 4].try_into().unwrap());
        }
        lane
    };
    let points = |bytes: &[u8], count: i32| -> Vec<ow_sim::collide::Quad> {
        (0..count.max(0) as usize)
            .map(|index| quad(bytes, index * 0x10))
            .collect()
    };
    let count_a = i32::from_le_bytes(desc[0x08..0x0C].try_into().unwrap());
    let count_b = i32::from_le_bytes(desc[0x28..0x2C].try_into().unwrap());
    let points_a = points(&first, count_a);
    let points_b = points(&second, count_b);
    let input = ow_sim::collide::GjkInput {
        a: &points_a,
        b: &points_b,
        shape_a: ow_sim::collide::GjkShape {
            radius: quad(&desc, 0x10),
            translation: quad(&desc, 0x40),
            rotation: quad(&desc, 0x50),
        },
        shape_b: ow_sim::collide::GjkShape {
            radius: quad(&desc, 0x30),
            translation: quad(&desc, 0x60),
            rotation: quad(&desc, 0x70),
        },
        direction: quad(&desc, 0x80),
        motion: quad(&desc, 0x90),
        flag0: desc[0xA0],
        flag1: desc[0xA1],
    };
    let mut result = ow_sim::collide::GjkOutput::default();
    let accepted = ow_sim::collide::closest_point(&input, &mut result);
    if accepted {
        for (at, value) in [
            (0x00, result.point),
            (0x10, result.normal),
            (0x20, result.residual),
        ] {
            for (lane, lane_value) in value.iter().enumerate() {
                out[at + lane * 4..at + lane * 4 + 4].copy_from_slice(&lane_value.to_le_bytes());
            }
        }
    }
    // The client stores the iteration count inside its loop, so a rejection
    // that happens after the first completed iteration still leaves it behind;
    // a rejection before any completed iteration leaves the caller's bytes.
    if accepted || result.iterations != 0 {
        out[0x30..0x34].copy_from_slice(&result.iterations.to_le_bytes());
    }
    let ret = if accepted {
        "1".to_string()
    } else {
        "0".to_string()
    };
    Ok((ret, vec![out, desc, first, second]))
}

fn handle_call(
    entry: &str,
    args: Vec<Arg>,
    state: &mut State,
) -> Result<(String, Vec<Vec<u8>>), String> {
    match entry {
        // crates/ow-sim/src/movement.rs
        "mover_ramp_vector" => mover_ramp_vector_entry(args),
        "mover_wish_forward" => mover_wish_forward_entry(args),
        "mover_wish_inverse" => mover_wish_inverse_entry(args),
        "mover_wish_copy" => mover_wish_copy_entry(args),
        "mover_default_settings" => mover_default_settings_entry(args),
        "mover_apply_settings" => mover_apply_settings_entry(args),
        "mover_apply_modifiers" => mover_apply_modifiers_entry(args),
        "mover_gate" => mover_gate_entry(args),
        "mover_property_records" => mover_property_records_entry(args),
        "mover_vector_records" => mover_vector_records_entry(args),
        "mover_resolve_vector" => mover_resolve_vector_entry(args),
        "mover_on_landing" => mover_flag_op_entry(args, FlagOp::Landing),
        "mover_enter_air" => mover_flag_op_entry(args, FlagOp::EnterAir),
        "mover_on_takeoff" => mover_flag_op_entry(args, FlagOp::Takeoff),
        "mover_on_ground" => mover_flag_op_entry(args, FlagOp::Ground),
        "mover_character_position" => mover_character_position_entry(args),
        "mover_world_position" => mover_world_position_entry(args),
        "mover_rigid_position" => mover_rigid_position_entry(args),
        "mover_move_character" => mover_move_character_entry(args, state),
        "mover_move_character_world" => mover_move_character_world_entry(args, state),
        "mover_apply_character_move" => mover_apply_character_move_entry(args, state),
        "mover_set_velocity" => mover_set_velocity_entry(args, state),

        // crates/ow-sim/src/camera.rs, the shipped camera basis fix-up
        "orthonormalize_camera_basis" => orthonormalize_camera_basis_entry(args, state),
        "shape_sphere" => shape_sphere_entry(args),
        "shape_capsule" => shape_capsule_entry(args),
        "shape_box" => shape_box_entry(args),
        "shape_points" => shape_points_entry(args),
        "shape_dispatch" => shape_dispatch_entry(args),
        "collision_sweep_bounds" => collision_sweep_bounds_entry(args),
        "collision_shape_head" => collision_shape_head_entry(args),
        "collision_mesh_triangle" => collision_mesh_triangle_entry(args),
        "collision_runtime_triangle" => collision_runtime_triangle_entry(args),
        "collision_capsule_narrowphase" => collision_capsule_narrowphase_entry(args),
        "collision_shape_box" => collision_shape_box_entry(args),
        "collision_sphere" => collision_sphere_entry(args),
        "collision_filter" => collision_filter_entry(args),
        "box_triangle_overlap" => box_triangle_overlap_entry(args),
        "collision_transform" => collision_transform_entry(args),
        "collision_narrowphase" => collision_narrowphase_entry(args),
        "query_driver" => query_driver_entry(args),
        "triangle_degenerate" => triangle_degenerate_entry(args),
        "float_to_q12" => float_to_q12_entry(args),
        // crates/ow-sim/src/aabb.rs, the segment-AABB transform
        "segment_aabb_transform" => segment_aabb_transform_entry(args),
        // crates/ow-sim/src/body.rs, the quaternion product
        "quat_mul" => quat_mul_entry(args),
        // crates/ow-sim/src/aabb.rs, the two shape bounds
        "shape_box_bounds" => shape_box_bounds_entry(args),
        "shape_capsule_bounds" => shape_capsule_bounds_entry(args),
        // crates/ow-sim/src/scope.rs, the profiling scope stack pop
        "scope_pop_guest" => scope_pop_guest_entry(args, state),
        "camera_chain_scale" => camera_chain_scale_entry(args, state),
        "keytable_find" => keytable_find_entry(args),
        "keytable_find_mask" => keytable_find_mask_entry(args),
        // crates/ow-sim/src/bits.rs, the bit-array scan
        "bit_scan" => bit_scan_entry(args),
        // crates/ow-sim/src/bits.rs, the three layer masks' cumulative counts
        "mask_layer_counts" => mask_layer_counts_entry(args),
        // crates/ow-sim/src/hierarchy.rs, the scene-node walks
        "scale_accumulate" => scale_accumulate_entry(args),
        "component_scale" => component_scale_entry(args),
        "kind_vec4" => kind_vec4_entry(args),
        "reset_record" => reset_record_entry(args),
        "byte_fill" => byte_fill_entry(args),
        "fill_bit_arrays" => fill_bit_arrays_entry(args),
        "scale_product" => scale_product_entry(args),
        "node_gate" => node_gate_entry(args),
        "layer_mask_fold" => layer_mask_fold_entry(args),
        "tree_reset" => tree_reset_entry(args),
        "tree_stamp" => tree_stamp_entry(args),
        "zero_fill" => zero_fill_entry(args),
        "bounded_copy" => bounded_copy_entry(args),
        // crates/ow-sim/src/value.rs, the two variant-node value accessors
        "node_as_f32" => node_as_f32_entry(args),
        "node_as_i32" => node_as_i32_entry(args),
        // crates/ow-sim/src/hierarchy.rs, the sibling-chain walks
        "set_depth" => set_depth_entry(args),
        "copy_bytes" => copy_bytes_entry(args),
        "fill_bytes" => fill_bytes_entry(args),
        "fill_raw" => fill_raw_entry(args),
        "descriptor_visit" => descriptor_visit_entry(args),
        // crates/ow-sim/src/domino.rs, the node-type registry's visited walk
        "node_type_mark" => node_type_mark_entry(args),
        "is_descendant" => is_descendant_entry(args),
        "relink_fc" => relink_fc_entry(args),
        "relink_f8" => relink_f8_entry(args),
        "promote" => promote_entry(args),
        "insert_fixup" => insert_fixup_entry(args),
        "read_bits" => read_bits_entry(args),
        "quant_float" => quant_float_entry(args),
        "quant_vec3" => quant_vec3_entry(args),
        "component_vec3" => component_vec3_entry(args),
        // crates/ow-sim/src/arena.rs, the four record appends
        "arena_append_kind_1" => arena_append_entry(args, ow_sim::arena::KIND_1),
        "arena_append_kind_2" => arena_append_entry(args, ow_sim::arena::KIND_2),
        "arena_append_kind_5" => arena_append_entry(args, ow_sim::arena::KIND_5),
        "arena_append_kind_4" => arena_append_entry(args, ow_sim::arena::KIND_4),
        "collision_capsule" => collision_capsule_entry(args),
        "collision_hull" => collision_hull_entry(args),
        "controller_step_stage" => controller_step_stage_entry(args),

        // crates/ow-sim/src/collide.rs, the closest-point GJK
        "gjk_simplex3" => gjk_simplex_entry(args, 3),
        "gjk_simplex4" => gjk_simplex_entry(args, 4),
        "gjk_closest" => gjk_closest_entry(args),
        "build_bvh" => build_bvh_entry(args),
        "mesh_sweep" => mesh_sweep_entry(args),
        "mesh_gather" => mesh_gather_entry(args),
        "mover_variant_position" => mover_variant_position_entry(args),
        "mover_state_transform" => mover_state_entry(args),
        "mover_state_vector" => mover_state_vector_entry(args),
        "mover_wish_spring" => mover_wish_spring_entry(args),
        "mover_ramp_scalar" => mover_ramp_scalar_entry(args),
        "mover_ramp_scalar_offset" => mover_ramp_scalar_offset_entry(args),
        "build_mover_command" => build_mover_command_entry(args),
        other => Err(format!("unknown-entry-{}", other)),
    }
}

fn main() {
    let stdin = io::stdin();
    let stdout = io::stdout();
    let mut out = stdout.lock();
    let mut state = State::new();

    for line in stdin.lock().lines() {
        let line = match line {
            Ok(l) => l,
            Err(_) => break,
        };
        if line.trim().is_empty() {
            continue;
        }
        let toks: Vec<&str> = line.split_whitespace().collect();
        if toks[0] == "ping" {
            let _ = writeln!(out, "pong");
            let _ = out.flush();
            continue;
        }
        if toks[0] == "state" {
            if toks.len() != 3 {
                let _ = writeln!(out, "err bad-state");
                let _ = out.flush();
                continue;
            }
            let base = match u64::from_str_radix(toks[1], 16) {
                Ok(b) => b,
                Err(_) => {
                    let _ = writeln!(out, "err bad-state-base");
                    let _ = out.flush();
                    continue;
                }
            };
            let bytes = match hex_decode(toks[2]) {
                Some(b) if !b.is_empty() => b,
                _ => {
                    let _ = writeln!(out, "err bad-state-bytes");
                    let _ = out.flush();
                    continue;
                }
            };
            state.base = base;
            state.buf = bytes.clone();
            state.snapshot = bytes;
            let _ = writeln!(out, "ok");
            let _ = out.flush();
            continue;
        }
        if toks[0] == "reset" {
            state.reset();
            let _ = writeln!(out, "ok");
            let _ = out.flush();
            continue;
        }
        if toks[0] == "persist" {
            // A steps unit keeps the state region between calls. The runner
            // sets this once per unit, before its first case.
            let persist_on = toks.get(1).is_some_and(|s| &**s == "on" || &**s == "1");
            state.persist = persist_on;
            let _ = writeln!(out, "ok");
            let _ = out.flush();
            continue;
        }
        if toks[0] != "call" || toks.len() < 3 {
            let _ = writeln!(out, "err bad-request");
            let _ = out.flush();
            continue;
        }
        let entry = toks[1];
        let nargs: usize = toks[2].parse().unwrap_or(0);
        let mut args = Vec::with_capacity(nargs);
        let mut i = 3;
        let mut bad = None;
        for _ in 0..nargs {
            if i >= toks.len() {
                bad = Some("truncated-args");
                break;
            }
            let kind = toks[i];
            i += 1;
            match kind {
                "ptr" => {
                    if i + 2 >= toks.len() {
                        bad = Some("truncated-ptr");
                        break;
                    }
                    let bytes = match hex_decode(toks[i]) {
                        Some(b) => b,
                        None => {
                            bad = Some("bad-ptr-hex");
                            break;
                        }
                    };
                    let relocs = if toks[i + 1] == "-" {
                        Vec::new()
                    } else {
                        toks[i + 1]
                            .split(',')
                            .filter_map(|o| o.parse::<usize>().ok())
                            .collect()
                    };
                    let guest = if toks[i + 2] == "-" {
                        None
                    } else {
                        match u64::from_str_radix(toks[i + 2], 16) {
                            Ok(g) => Some(g),
                            Err(_) => {
                                bad = Some("bad-guest-hex");
                                break;
                            }
                        }
                    };
                    args.push(Arg::Ptr(bytes, relocs, guest));
                    i += 3;
                }
                "f32" => {
                    if i >= toks.len() {
                        bad = Some("truncated-f32");
                        break;
                    }
                    match u32::from_str_radix(toks[i], 16) {
                        Ok(b) => args.push(Arg::F32(b)),
                        Err(_) => {
                            bad = Some("bad-f32-hex");
                            break;
                        }
                    }
                    i += 1;
                }
                "f64" => {
                    if i >= toks.len() {
                        bad = Some("truncated-f64");
                        break;
                    }
                    match u64::from_str_radix(toks[i], 16) {
                        Ok(b) => args.push(Arg::F64(b)),
                        Err(_) => {
                            bad = Some("bad-f64-hex");
                            break;
                        }
                    }
                    i += 1;
                }
                "u64" => {
                    if i >= toks.len() {
                        bad = Some("truncated-u64");
                        break;
                    }
                    match u64::from_str_radix(toks[i], 16) {
                        Ok(b) => args.push(Arg::U64(b)),
                        Err(_) => {
                            bad = Some("bad-u64-hex");
                            break;
                        }
                    }
                    i += 1;
                }
                _ => {
                    bad = Some("bad-kind");
                    break;
                }
            }
        }
        if let Some(e) = bad {
            let _ = writeln!(out, "err {}", e);
            let _ = out.flush();
            continue;
        }
        // A single-call unit answers from the snapshot every time: the runner
        // caches answers for identical args, so a call that inherited another
        // call's writes could not be reproduced. A steps unit (`persist on`)
        // keeps the region, which is what its next call reads.
        if state.loaded() && !state.persist {
            state.reset();
        }
        match handle_call(entry, args, &mut state) {
            Ok((ret, outs)) => {
                let mut resp = format!("ok {}", ret);
                for o in outs {
                    resp.push(' ');
                    resp.push_str(&hex_encode(&o));
                }
                if state.loaded() {
                    resp.push(' ');
                    resp.push_str(&hex_encode(&state.buf));
                }
                let _ = writeln!(out, "{}", resp);
            }
            Err(e) => {
                let msg: String = e.chars().filter(|c| !c.is_whitespace()).collect();
                let _ = writeln!(out, "err {}", msg);
            }
        }
        let _ = out.flush();
    }
}

/// `0x142ccb1b0` the BVH builder: `(state, faces, count, bins, prefix)`.
///
/// The candidate only needs the face array and the count; the two scratch
/// addresses and the state's node pointer are the caller's business. The
/// compared channels are the state (whose `+0x38` used count the builder
/// bumps) and the node array the state points at.
fn build_bvh_entry(args: Vec<Arg>) -> Result<(String, Vec<Vec<u8>>), String> {
    if args.len() != 6 {
        return Err(format!("expected 6 args, got {}", args.len()));
    }
    let mut it = args.into_iter();
    let mut state = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() && b.len() == 0x40 => b,
        _ => return Err("arg0 must be the 0x40-byte state".into()),
    };
    let faces_blob = match it.next() {
        Some(Arg::Ptr(b, r, g)) if r.is_empty() && g.is_none() => b,
        _ => return Err("arg1 must be the face array".into()),
    };
    let count = match it.next() {
        Some(Arg::U64(value)) => value as usize,
        _ => return Err("arg2 must be the face count".into()),
    };
    if faces_blob.len() < count * 0x60 {
        return Err("the face array is shorter than count".into());
    }
    // arg3/arg4 are the caller's bin and prefix scratch (raw addresses); arg5
    // is the node array the builder fills.
    match it.nth(2) {
        Some(Arg::Ptr(_, r, g)) if r.is_empty() && g.is_none() => {}
        _ => return Err("arg5 must be the node array".into()),
    }
    let mut faces = Vec::with_capacity(count);
    for slot in 0..count {
        let at = slot * 0x60;
        let face = &faces_blob[at..at + 0x60];
        let quad = |offset: usize| -> [f32; 4] {
            let mut out = [0.0f32; 4];
            for lane in 0..4 {
                out[lane] = f32::from_bits(u32::from_le_bytes([
                    face[offset + lane * 4],
                    face[offset + lane * 4 + 1],
                    face[offset + lane * 4 + 2],
                    face[offset + lane * 4 + 3],
                ]));
            }
            out
        };
        let index = |offset: usize| -> i32 {
            i32::from_le_bytes([
                face[offset],
                face[offset + 1],
                face[offset + 2],
                face[offset + 3],
            ])
        };
        faces.push(ow_sim::collider::Face {
            min: quad(0x00),
            max: quad(0x10),
            centroid: quad(0x20),
            marker: index(0x30),
            area: f32::from_bits(index(0x34) as u32),
            index: [index(0x40), index(0x44), index(0x48)],
            mode: u16::from_le_bytes([face[0x50], face[0x51]]),
            a: u16::from_le_bytes([face[0x52], face[0x53]]),
            b: u16::from_le_bytes([face[0x54], face[0x55]]),
            source: slot,
            bucket: index(0x30),
            id_bits: u16::from_le_bytes([face[0x54], face[0x55]]),
        });
    }
    let (built, ordering) = ow_sim::collider::build(&faces).map_err(|err| format!("{err:?}"))?;
    if built.len() > 2 * count - 1 {
        return Err("the builder emitted more nodes than a binary tree allows".into());
    }
    state[0x38..0x3c].copy_from_slice(&(built.len() as i32).to_le_bytes());
    // The builder writes each face's bin into the record at `+0x30`, and the
    // splits permute the array, so the returned face blob is the final one.
    let mut faces_blob = faces_blob;
    if ordering.len() == count {
        let original = faces_blob.clone();
        for (slot, face) in ordering.iter().enumerate() {
            let from = face.source * 0x60;
            faces_blob[slot * 0x60..slot * 0x60 + 0x60]
                .copy_from_slice(&original[from..from + 0x60]);
            let at = slot * 0x60 + 0x30;
            faces_blob[at..at + 4].copy_from_slice(&face.bucket.to_le_bytes());
        }
    }
    let mut out = vec![0xCDu8; (2 * count - 1) * 0x50];
    // The fixture pins the face array at `ARENA_BASE + 0x200`; the client keeps
    // an absolute pointer at each leaf node's `+0x28`.
    const FACE_ARENA_ADDRESS: u64 = 0x2_0000_0200;
    ow_sim::collider::write_build_nodes(&built, FACE_ARENA_ADDRESS, &mut out);
    Ok(("0".to_string(), vec![state, faces_blob, out]))
}
