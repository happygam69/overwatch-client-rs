
// ---------------------------------------------------------------------------
// The client's `inflate` (`0x1425233d0`).
// ---------------------------------------------------------------------------

/// `inflate(strm, flush)` (`0x1425233d0`): the client's own state machine.
///
/// The mode dispatch is the client's 32-entry table at `0x142524c8c`; the mode
/// values are `0x3f34 + index`. The `strm+0x50` skip-checksum bit suppresses
/// the adler/crc work exactly as the client's BLTE constructor leaves it.
pub unsafe fn inflate(strm: *mut ZStream, flush: i32) -> i32 {
    if strm.is_null() {
        return Z_STREAM_ERROR;
    }
    if (*strm).zalloc.is_null() || (*strm).zfree.is_null() {
        return Z_STREAM_ERROR;
    }
    let state = (*strm).state;
    if state.is_null() {
        return Z_STREAM_ERROR;
    }
    if (*state).strm != strm {
        return Z_STREAM_ERROR;
    }
    if (*state).mode.wrapping_sub(MODE_BASE) > 31 {
        return Z_STREAM_ERROR;
    }
    if (*strm).next_out.is_null() {
        return Z_STREAM_ERROR;
    }
    if (*strm).next_in.is_null() && (*strm).avail_in != 0 {
        return Z_STREAM_ERROR;
    }
    if (*state).mode == MODE_COPY_ {
        (*state).mode = MODE_COPY;
    }

    let mut next = (*strm).next_in;
    let mut put = (*strm).next_out;
    let mut have = (*strm).avail_in;
    let mut left = (*strm).avail_out;
    let mut hold = (*state).hold;
    let mut bits = (*state).bits;
    let mut in_ = have;
    let mut out = left;
    let mut ret = Z_OK;

    macro_rules! needbits {
        ($n:expr) => {
            while bits < ($n as u32) {
                if have == 0 {
                    break 'main;
                }
                have -= 1;
                hold |= (*next as u32) << bits;
                next = next.add(1);
                bits += 8;
            }
        };
    }

    'main: loop {
        match (*state).mode {
            MODE_HEAD => {
                if (*state).wrap == 0 {
                    (*state).mode = MODE_TYPEDO;
                    continue;
                }
                needbits!(16);
                if (*state).wrap & 2 != 0 && hold == 0x8b1f {
                    if (*state).wbits == 0 {
                        (*state).wbits = 15;
                    }
                    if (*strm).flags & Z_SKIP_CHECK == 0 {
                        (*state).check = crc32(0, ptr::null(), 0);
                        (*state).check =
                            crc32((*state).check, &hold as *const u32 as *const u8, 2);
                    }
                    hold = 0;
                    bits = 0;
                    (*state).mode = MODE_FLAGS;
                    continue;
                }
                if !(*state).head.is_null() {
                    *((*state).head as *mut u32).add(16) = u32::MAX;
                }
                if (*state).wrap & 1 == 0
                    || (((hold & 0xff) << 8) + (hold >> 8)) % 31 != 0
                {
                    (*strm).msg = b"incorrect header check\0".as_ptr();
                    (*state).mode = MODE_BAD;
                    continue;
                }
                if hold & 0xf != 8 {
                    (*strm).msg = b"unknown compression method\0".as_ptr();
                    (*state).mode = MODE_BAD;
                    continue;
                }
                hold >>= 4;
                bits -= 4;
                let len = (hold & 0xf) + 8;
                if (*state).wbits == 0 {
                    (*state).wbits = len;
                }
                if len > 15 || len > (*state).wbits {
                    (*strm).msg = b"invalid window size\0".as_ptr();
                    (*state).mode = MODE_BAD;
                    continue;
                }
                (*state).dmax = 1u32 << len;
                (*state).flags = 0;
                if (*strm).flags & Z_SKIP_CHECK == 0 {
                    (*state).check = adler32(0, ptr::null(), 0);
                    (*strm).adler = (*state).check;
                }
                hold >>= 8;
                (*state).mode = MODE_DICTID | (!hold & 2);
                hold = 0;
                bits = 0;
            }
            MODE_FLAGS => {
                needbits!(16);
                (*state).flags = hold;
                if hold & 0xff != 8 {
                    (*strm).msg = b"unknown compression method\0".as_ptr();
                    (*state).mode = MODE_BAD;
                    continue;
                }
                if hold & 0xe000 != 0 {
                    (*strm).msg = b"unknown header flags set\0".as_ptr();
                    (*state).mode = MODE_BAD;
                    continue;
                }
                if !(*state).head.is_null() {
                    *((*state).head as *mut u32).add(0) = (hold >> 8) & 1;
                }
                if (*strm).flags & Z_SKIP_CHECK == 0
                    && hold & 0x200 != 0
                    && (*state).wrap & 4 != 0
                {
                    (*state).check = crc32((*state).check, &hold as *const u32 as *const u8, 2);
                }
                hold = 0;
                bits = 0;
                (*state).mode = MODE_TIME;
            }
            MODE_TIME => {
                needbits!(32);
                if !(*state).head.is_null() {
                    *((*state).head as *mut u32).add(1) = hold;
                }
                if (*strm).flags & Z_SKIP_CHECK == 0
                    && (*state).flags & 0x200 != 0
                    && (*state).wrap & 4 != 0
                {
                    (*state).check = crc32((*state).check, &hold as *const u32 as *const u8, 4);
                }
                hold = 0;
                bits = 0;
                (*state).mode = MODE_OS;
            }
            MODE_OS => {
                needbits!(16);
                if !(*state).head.is_null() {
                    *((*state).head as *mut u32).add(2) = hold & 0xff;
                    *((*state).head as *mut u32).add(3) = (hold >> 8) & 0xff;
                }
                if (*strm).flags & Z_SKIP_CHECK == 0
                    && (*state).flags & 0x200 != 0
                    && (*state).wrap & 4 != 0
                {
                    (*state).check = crc32((*state).check, &hold as *const u32 as *const u8, 2);
                }
                hold = 0;
                bits = 0;
                (*state).mode = MODE_EXLENGTH;
            }
            MODE_EXLENGTH => {
                if (*state).flags & 0x400 != 0 {
                    needbits!(16);
                    (*state).length = hold;
                    if !(*state).head.is_null() {
                        *((*state).head as *mut u32).add(6) = hold;
                    }
                    if (*strm).flags & Z_SKIP_CHECK == 0
                        && (*state).flags & 0x200 != 0
                        && (*state).wrap & 4 != 0
                    {
                        (*state).check =
                            crc32((*state).check, &hold as *const u32 as *const u8, 2);
                    }
                    hold = 0;
                    bits = 0;
                } else if !(*state).head.is_null() {
                    *((*state).head as *mut *mut u8).add(4) = ptr::null_mut();
                }
                (*state).mode = MODE_EXTRA;
            }
            MODE_EXTRA => {
                if (*state).flags & 0x400 != 0 {
                    let mut copy = (*state).length;
                    if copy > have {
                        copy = have;
                    }
                    if copy != 0 {
                        if !(*state).head.is_null() {
                            let extra = *((*state).head as *mut *mut u8).add(4);
                            if !extra.is_null() {
                                let extra_len = *((*state).head as *mut u32).add(6);
                                let extra_max = *((*state).head as *mut u32).add(7);
                                let off = extra_len.wrapping_sub((*state).length);
                                if off < extra_max {
                                    let n = std::cmp::min(extra_max - off, copy);
                                    ptr::copy_nonoverlapping(
                                        next,
                                        extra.add(off as usize),
                                        n as usize,
                                    );
                                }
                            }
                        }
                        if (*strm).flags & Z_SKIP_CHECK == 0
                            && (*state).flags & 0x200 != 0
                            && (*state).wrap & 4 != 0
                        {
                            (*state).check = crc32((*state).check, next, copy as usize);
                        }
                        have -= copy;
                        next = next.add(copy as usize);
                        (*state).length -= copy;
                    }
                    if (*state).length != 0 {
                        break 'main;
                    }
                }
                (*state).length = 0;
                (*state).mode = MODE_NAME;
            }
            MODE_NAME => {
                if (*state).flags & 0x800 != 0 {
                    if have == 0 {
                        break 'main;
                    }
                    let mut copy = 0u32;
                    let byte;
                    loop {
                        byte = *next.add(copy as usize);
                        if !(*state).head.is_null() {
                            let name = *((*state).head as *mut *mut u8).add(8);
                            if !name.is_null() {
                                let off = (*state).length;
                                if off < *((*state).head as *mut u32).add(10) {
                                    *name.add(off as usize) = byte;
                                    (*state).length += 1;
                                }
                            }
                        }
                        copy += 1;
                        if byte == 0 || copy >= have {
                            break;
                        }
                    }
                    if (*strm).flags & Z_SKIP_CHECK == 0
                        && (*state).flags & 0x200 != 0
                        && (*state).wrap & 4 != 0
                    {
                        (*state).check = crc32((*state).check, next, copy as usize);
                    }
                    have -= copy;
                    next = next.add(copy as usize);
                    if byte != 0 {
                        break 'main;
                    }
                    (*state).length = 0;
                } else if !(*state).head.is_null() {
                    *((*state).head as *mut *mut u8).add(8) = ptr::null_mut();
                }
                (*state).mode = MODE_COMMENT;
            }
            MODE_COMMENT => {
                if (*state).flags & 0x1000 != 0 {
                    if have == 0 {
                        break 'main;
                    }
                    let mut copy = 0u32;
                    let byte;
                    loop {
                        byte = *next.add(copy as usize);
                        if !(*state).head.is_null() {
                            let comment = *((*state).head as *mut *mut u8).add(12);
                            if !comment.is_null() {
                                let off = (*state).length;
                                if off < *((*state).head as *mut u32).add(14) {
                                    *comment.add(off as usize) = byte;
                                    (*state).length += 1;
                                }
                            }
                        }
                        copy += 1;
                        if byte == 0 || copy >= have {
                            break;
                        }
                    }
                    if (*strm).flags & Z_SKIP_CHECK == 0
                        && (*state).flags & 0x200 != 0
                        && (*state).wrap & 4 != 0
                    {
                        (*state).check = crc32((*state).check, next, copy as usize);
                    }
                    have -= copy;
                    next = next.add(copy as usize);
                    if byte != 0 {
                        break 'main;
                    }
                    (*state).length = 0;
                } else if !(*state).head.is_null() {
                    *((*state).head as *mut *mut u8).add(12) = ptr::null_mut();
                }
                (*state).mode = MODE_HCRC;
            }
            MODE_HCRC => {
                if (*state).flags & 0x200 != 0 {
                    needbits!(16);
                    if (*strm).flags & Z_SKIP_CHECK == 0
                        && (*state).wrap & 4 != 0
                        && hold != (*state).check & 0xffff
                    {
                        (*strm).msg = b"header crc mismatch\0".as_ptr();
                        (*state).mode = MODE_BAD;
                        continue;
                    }
                    hold = 0;
                    bits = 0;
                }
                if !(*state).head.is_null() {
                    *((*state).head as *mut u32).add(15) = ((*state).flags >> 9) & 1;
                    *((*state).head as *mut u32).add(16) = 1;
                }
                if (*strm).flags & Z_SKIP_CHECK == 0 {
                    (*state).check = crc32(0, ptr::null(), 0);
                    (*strm).adler = (*state).check;
                }
                (*state).mode = MODE_TYPE;
            }
            MODE_DICTID => {
                needbits!(32);
                if (*strm).flags & Z_SKIP_CHECK == 0 {
                    (*strm).adler = (*state).check;
                    (*state).check = hold.swap_bytes();
                    (*strm).adler = (*state).check;
                }
                hold = 0;
                bits = 0;
                (*state).mode = MODE_DICT;
            }
            MODE_DICT => {
                if (*state).havedict == 0 {
                    (*strm).next_out = put;
                    (*strm).avail_out = left;
                    (*strm).next_in = next;
                    (*strm).avail_in = have;
                    (*state).hold = hold;
                    (*state).bits = bits;
                    return Z_NEED_DICT;
                }
                if (*strm).flags & Z_SKIP_CHECK == 0 {
                    (*state).check = adler32(0, ptr::null(), 0);
                    (*strm).adler = (*state).check;
                }
                (*state).mode = MODE_TYPE;
            }
            MODE_TYPE | MODE_TYPEDO => {
                if (*state).mode == MODE_TYPE && (flush == Z_BLOCK || flush == Z_TREES) {
                    break 'main;
                }
                if (*state).last != 0 {
                    let n = bits & 7;
                    hold >>= n;
                    bits -= n;
                    (*state).mode = MODE_CHECK;
                    continue;
                }
                needbits!(3);
                (*state).last = hold & 1;
                let type_ = (hold >> 1) & 3;
                hold >>= 3;
                bits -= 3;
                match type_ {
                    0 => {
                        (*state).mode = MODE_STORED;
                    }
                    1 => {
                        (*state).lenbits = 9;
                        (*state).distbits = 5;
                        (*state).lencode = FIXED_LCODE.as_ptr();
                        (*state).distcode = FIXED_DCODE.as_ptr();
                        (*state).mode = MODE_LEN_;
                        if flush == Z_TREES {
                            break 'main;
                        }
                    }
                    2 => {
                        (*state).mode = MODE_TABLE;
                    }
                    _ => {
                        (*strm).msg = b"invalid block type\0".as_ptr();
                        (*state).mode = MODE_BAD;
                    }
                }
            }
            MODE_STORED => {
                let n = bits & 7;
                hold >>= n;
                bits -= n;
                needbits!(32);
                let length = hold & 0xffff;
                let compl = (!hold >> 16) & 0xffff;
                if length != compl {
                    (*strm).msg = b"invalid stored block lengths\0".as_ptr();
                    (*state).mode = MODE_BAD;
                    continue;
                }
                (*state).length = length;
                hold = 0;
                bits = 0;
                (*state).mode = MODE_COPY_;
                if flush == Z_TREES {
                    break 'main;
                }
            }
            MODE_COPY_ | MODE_COPY => {
                (*state).mode = MODE_COPY;
                let mut copy = (*state).length;
                if copy == 0 {
                    (*state).mode = MODE_TYPE;
                    continue;
                }
                if copy > have {
                    copy = have;
                }
                if copy > left {
                    copy = left;
                }
                if copy == 0 {
                    break 'main;
                }
                ptr::copy_nonoverlapping(next, put, copy as usize);
                have -= copy;
                next = next.add(copy as usize);
                left -= copy;
                put = put.add(copy as usize);
                (*state).length -= copy;
            }
            MODE_TABLE => {
                needbits!(14);
                (*state).nlen = (hold & 0x1f) + 257;
                hold >>= 5;
                bits -= 5;
                (*state).ndist = (hold & 0x1f) + 1;
                hold >>= 5;
                bits -= 5;
                (*state).ncode = (hold & 0xf) + 4;
                hold >>= 4;
                bits -= 4;
                if (*state).nlen > 286 || (*state).ndist > 30 {
                    (*strm).msg = b"too many length or distance symbols\0".as_ptr();
                    (*state).mode = MODE_BAD;
                    continue;
                }
                (*state).have = 0;
                (*state).mode = MODE_LENLENS;
            }
            MODE_LENLENS => {
                while (*state).have < (*state).ncode {
                    needbits!(3);
                    let order = ORDER[(*state).have as usize];
                    (*state).lens[order as usize] = (hold & 7) as u16;
                    hold >>= 3;
                    bits -= 3;
                    (*state).have += 1;
                }
                while (*state).have < 19 {
                    let order = ORDER[(*state).have as usize];
                    (*state).lens[order as usize] = 0;
                    (*state).have += 1;
                }
                (*state).lencode = (*state).codes.as_ptr();
                (*state).lenbits = 7;
                (*state).next = (*state).codes.as_mut_ptr();
                let ret = inflate_table(
                    0,
                    (*state).lens.as_ptr(),
                    19,
                    &mut (*state).next,
                    &mut (*state).lenbits,
                    (*state).work.as_mut_ptr(),
                );
                if ret != 0 {
                    (*strm).msg = b"invalid code lengths set\0".as_ptr();
                    (*state).mode = MODE_BAD;
                    continue;
                }
                (*state).have = 0;
                (*state).mode = MODE_CODELENS;
            }
            MODE_CODELENS => {
                while (*state).have < (*state).nlen + (*state).ndist {
                    let here = *(*state).lencode.add(
                        (hold & ((1u32 << (*state).lenbits) - 1)) as usize,
                    );
                    needbits!(here.bits as u32);
                    let val = here.val as u32;
                    let op = here.op as u32;
                    if val < 16 {
                        (*state).lens[(*state).have as usize] = val as u16;
                        (*state).have += 1;
                    } else if val == 16 {
                        needbits!(2);
                        let len = (*state).lens[(*state).have as usize - 1];
                        let rep = (hold & 3) + 3;
                        hold >>= 2;
                        bits -= 2;
                        if (*state).have + rep > (*state).nlen + (*state).ndist {
                            (*strm).msg = b"invalid bit length repeat\0".as_ptr();
                            (*state).mode = MODE_BAD;
                            continue;
                        }
                        for _ in 0..rep {
                            (*state).lens[(*state).have as usize] = len;
                            (*state).have += 1;
                        }
                    } else if val == 17 {
                        needbits!(3);
                        let rep = (hold & 7) + 3;
                        hold >>= 3;
                        bits -= 3;
                        if (*state).have + rep > (*state).nlen + (*state).ndist {
                            (*strm).msg = b"invalid bit length repeat\0".as_ptr();
                            (*state).mode = MODE_BAD;
                            continue;
                        }
                        for _ in 0..rep {
                            (*state).lens[(*state).have as usize] = 0;
                            (*state).have += 1;
                        }
                    } else {
                        needbits!(7);
                        let rep = (hold & 0x7f) + 11;
                        hold >>= 7;
                        bits -= 7;
                        if (*state).have + rep > (*state).nlen + (*state).ndist {
                            (*strm).msg = b"invalid bit length repeat\0".as_ptr();
                            (*state).mode = MODE_BAD;
                            continue;
                        }
                        for _ in 0..rep {
                            (*state).lens[(*state).have as usize] = 0;
                            (*state).have += 1;
                        }
                    }
                    let _ = op;
                }
                if (*state).lens[256] == 0 {
                    (*strm).msg = b"invalid code -- missing end-of-block\0".as_ptr();
                    (*state).mode = MODE_BAD;
                    continue;
                }
                (*state).lencode = (*state).codes.as_ptr();
                (*state).lenbits = 9;
                (*state).next = (*state).codes.as_mut_ptr();
                let ret = inflate_table(
                    1,
                    (*state).lens.as_ptr(),
                    (*state).nlen,
                    &mut (*state).next,
                    &mut (*state).lenbits,
                    (*state).work.as_mut_ptr(),
                );
                if ret != 0 {
                    (*strm).msg = b"invalid literal/lengths set\0".as_ptr();
                    (*state).mode = MODE_BAD;
                    continue;
                }
                (*state).distcode = (*state).next;
                (*state).distbits = 6;
                let ret = inflate_table(
                    2,
                    (*state).lens.as_ptr().add((*state).nlen as usize),
                    (*state).ndist,
                    &mut (*state).next,
                    &mut (*state).distbits,
                    (*state).work.as_mut_ptr(),
                );
                if ret != 0 {
                    (*strm).msg = b"invalid distances set\0".as_ptr();
                    (*state).mode = MODE_BAD;
                    continue;
                }
                (*state).mode = MODE_LEN_;
                if flush == Z_TREES {
                    break 'main;
                }
            }
            MODE_LEN_ => {
                (*state).mode = MODE_LEN;
            }
            MODE_LEN => {
                if have >= 6 && left >= 258 {
                    (*strm).next_in = next;
                    (*strm).avail_in = have;
                    (*strm).next_out = put;
                    (*strm).avail_out = left;
                    (*state).hold = hold;
                    (*state).bits = bits;
                    inflate_fast(strm, out);
                    next = (*strm).next_in;
                    have = (*strm).avail_in;
                    put = (*strm).next_out;
                    left = (*strm).avail_out;
                    hold = (*state).hold;
                    bits = (*state).bits;
                    if (*state).mode != MODE_TYPE {
                        continue;
                    }
                    (*state).back = u32::MAX;
                    continue;
                }
                (*state).back = 0;
                let mut here = *(*state)
                    .lencode
                    .add((hold & ((1u32 << (*state).lenbits) - 1)) as usize);
                needbits!(here.bits as u32);
                let mut op = here.op as u32;
                if op != 0 && op < 16 {
                    let bits0 = here.bits as u32;
                    let mask = (1u32 << (bits0 + op)) - 1;
                    let idx = here.val as u32 + ((hold & mask) >> bits0);
                    here = *(*state).lencode.add(idx as usize);
                    needbits!(here.bits as u32 + bits0);
                    hold >>= bits0;
                    bits -= bits0;
                    (*state).back = bits0;
                    op = here.op as u32;
                }
                (*state).back = (*state).back.wrapping_add(here.bits as u32);
                hold >>= here.bits;
                bits -= here.bits;
                (*state).length = here.val as u32;
                if op == 0 {
                    (*state).mode = MODE_LIT;
                    continue;
                }
                if op & 0x20 != 0 {
                    (*state).back = u32::MAX;
                    (*state).mode = MODE_TYPE;
                    continue;
                }
                if op & 0x40 != 0 {
                    (*strm).msg = b"invalid literal/length code\0".as_ptr();
                    (*state).mode = MODE_BAD;
                    continue;
                }
                (*state).extra = op & 0xf;
                (*state).mode = MODE_LENEXT;
            }
            MODE_LENEXT => {
                let extra = (*state).extra;
                if extra != 0 {
                    needbits!(extra);
                    (*state).length += hold & ((1u32 << extra) - 1);
                    hold >>= extra;
                    bits -= extra;
                    (*state).back = (*state).back.wrapping_add(extra);
                }
                (*state).was = (*state).length;
                (*state).mode = MODE_DIST;
            }
            MODE_DIST => {
                let mut here = *(*state)
                    .distcode
                    .add((hold & ((1u32 << (*state).distbits) - 1)) as usize);
                needbits!(here.bits as u32);
                let mut op = here.op as u32;
                if op != 0 && op < 16 {
                    let bits0 = here.bits as u32;
                    let mask = (1u32 << (bits0 + op)) - 1;
                    let idx = here.val as u32 + ((hold & mask) >> bits0);
                    here = *(*state).distcode.add(idx as usize);
                    needbits!(here.bits as u32 + bits0);
                    hold >>= bits0;
                    bits -= bits0;
                    (*state).back = (*state).back.wrapping_add(bits0);
                    op = here.op as u32;
                }
                (*state).back = (*state).back.wrapping_add(here.bits as u32);
                hold >>= here.bits;
                bits -= here.bits;
                (*state).offset = here.val as u32;
                if op & 0x40 != 0 {
                    (*strm).msg = b"invalid distance code\0".as_ptr();
                    (*state).mode = MODE_BAD;
                    continue;
                }
                (*state).extra = op & 0xf;
                (*state).mode = MODE_DISTEXT;
            }
            MODE_DISTEXT => {
                let extra = (*state).extra;
                if extra != 0 {
                    needbits!(extra);
                    (*state).offset += hold & ((1u32 << extra) - 1);
                    hold >>= extra;
                    bits -= extra;
                    (*state).back = (*state).back.wrapping_add(extra);
                }
                (*state).mode = MODE_MATCH;
            }
            MODE_MATCH => {
                if left == 0 {
                    break 'main;
                }
                let produced = out.wrapping_sub(left);
                let dist = (*state).offset;
                let from;
                if dist <= produced {
                    from = put.offset(-(dist as isize));
                } else {
                    let mut op = dist - produced;
                    if op > (*state).whave {
                        if (*state).sane != 0 {
                            (*strm).msg = b"invalid distance too far back\0".as_ptr();
                            (*state).mode = MODE_BAD;
                            continue;
                        }
                        (*strm).msg = b"invalid distance too far back\0".as_ptr();
                        (*state).mode = MODE_BAD;
                        continue;
                    }
                    let wnext = (*state).wnext;
                    let delta;
                    if op > wnext {
                        let wsize = (*state).wsize;
                        op -= wnext;
                        delta = wsize.wrapping_sub(op);
                    } else {
                        delta = wnext - op;
                    }
                    from = (*state).window.add(delta as usize);
                }
                let copy = std::cmp::min(std::cmp::min((*state).length, left), {
                    if dist <= produced {
                        (*state).length
                    } else {
                        dist - produced
                    }
                });
                for i in 0..copy as usize {
                    *put.add(i) = *from.add(i);
                }
                put = put.add(copy as usize);
                left -= copy;
                (*state).length -= copy;
                if (*state).length != 0 {
                    continue;
                }
                (*state).mode = MODE_LEN;
            }
            MODE_LIT => {
                if left == 0 {
                    break 'main;
                }
                *put = (*state).length as u8;
                put = put.add(1);
                left -= 1;
                (*state).mode = MODE_LEN;
            }
            MODE_CHECK => {
                if (*state).wrap != 0 {
                    needbits!(32);
                    let produced = out.wrapping_sub(left);
                    (*strm).total_out = (*strm).total_out.wrapping_add(produced);
                    (*state).total = (*state).total.wrapping_add(produced);
                    if (*state).wrap & 4 != 0
                        && produced != 0
                        && (*strm).flags & Z_SKIP_CHECK == 0
                    {
                        let from = put.offset(-(produced as isize));
                        let check = if (*state).flags == 0 {
                            adler32((*state).check, from, produced as usize)
                        } else {
                            crc32((*state).check, from, produced as usize)
                        };
                        (*state).check = check;
                        (*strm).adler = check;
                    }
                    out = left;
                    if (*state).wrap & 4 != 0 && (*strm).flags & Z_SKIP_CHECK == 0 {
                        let expected = if (*state).flags == 0 {
                            hold.swap_bytes()
                        } else {
                            hold
                        };
                        if expected != (*state).check {
                            (*strm).msg = b"incorrect data check\0".as_ptr();
                            (*state).mode = MODE_BAD;
                            continue;
                        }
                    }
                    hold = 0;
                    bits = 0;
                }
                (*state).mode = MODE_LENGTH;
            }
            MODE_LENGTH => {
                if (*state).wrap != 0 && (*state).flags != 0 {
                    needbits!(32);
                    if (*state).wrap & 4 != 0 && hold != (*state).total {
                        (*strm).msg = b"incorrect length check\0".as_ptr();
                        (*state).mode = MODE_BAD;
                        continue;
                    }
                    hold = 0;
                    bits = 0;
                }
                (*state).mode = MODE_DONE;
            }
            MODE_DONE => {
                ret = Z_STREAM_END;
                break 'main;
            }
            MODE_BAD => {
                ret = Z_DATA_ERROR;
                break 'main;
            }
            MODE_MEM => {
                ret = Z_MEM_ERROR;
                break 'main;
            }
            _ => {
                ret = Z_STREAM_ERROR;
                break 'main;
            }
        }
    }

    // ---- inf_leave --------------------------------------------------------
    (*strm).next_out = put;
    (*strm).avail_out = left;
    (*strm).next_in = next;
    (*strm).avail_in = have;
    (*state).hold = hold;
    (*state).bits = bits;
    let mode = (*state).mode;
    if (*state).wsize != 0
        || (out != left
            && mode < MODE_BAD
            && (mode < MODE_CHECK || flush != Z_FINISH))
    {
        if updatewindow(strm, put, out.wrapping_sub(left)) != 0 {
            (*state).mode = MODE_MEM;
            return Z_MEM_ERROR;
        }
    }
    let in_consumed = in_.wrapping_sub(have);
    let out_produced = out.wrapping_sub(left);
    (*strm).total_in = (*strm).total_in.wrapping_add(in_consumed);
    (*strm).total_out = (*strm).total_out.wrapping_add(out_produced);
    (*state).total = (*state).total.wrapping_add(out_produced);
    if (*state).wrap & 4 != 0
        && out_produced != 0
        && (*strm).flags & Z_SKIP_CHECK == 0
    {
        let from = put.offset(-(out_produced as isize));
        let check = if (*state).flags == 0 {
            adler32((*state).check, from, out_produced as usize)
        } else {
            crc32((*state).check, from, out_produced as usize)
        };
        (*state).check = check;
        (*strm).adler = check;
    }
    let data_type = bits
        .wrapping_add(if (*state).last != 0 { 64 } else { 0 })
        .wrapping_add(if mode == MODE_TYPE { 128 } else { 0 })
        .wrapping_add(if mode == MODE_LEN_ || mode == MODE_COPY_ { 256 } else { 0 });
    (*strm).data_type = data_type;
    if (in_consumed == 0 && out_produced == 0 || flush == Z_FINISH) && ret == Z_OK {
        ret = Z_BUF_ERROR;
    }
    ret
}
