// ===== sub_140cb11d0 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_140cb11d0(longlong *param_1,longlong param_2,longlong param_3)

{
  ulonglong uVar1;
  undefined1 auStack_b38 [112];
  longlong *local_ac8;
  longlong local_aa8;
  undefined1 auStack_a98 [2608];
  ulonglong local_68;
  
  local_68 = _DAT_143ac5f40 ^ (ulonglong)auStack_b38;
  *(undefined4 *)((longlong)param_1 + 0xc) = 0x80000020;
  *param_1 = (longlong)(param_1 + 2);
  *(undefined4 *)(param_1 + 1) = 0;
  uVar1 = *(longlong *)(param_2 + 8) + 0x1e2421a4798a328;
  uVar1 = (uVar1 >> 0x22 | uVar1 * 0x40000000) ^ 0xe1379e3cb308170d;
  local_ac8 = param_1;
  local_aa8 = param_3;
  if ((*(char *)(param_3 + 0x20) != '\0') && (*(float *)(param_3 + 0x18) == 0.0)) {
    FUN_1426c3d40(local_68 ^ (ulonglong)auStack_b38);
    return;
  }
                    /* WARNING: Subroutine does not return */
  FUN_140c81de0(uVar1 >> 0x2b | uVar1 << 0x15,auStack_a98,0);
}


// ===== sub_140cc20c0 =====

/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Instruction at (ram,0x000140ce4950) overlaps instruction at (ram,0x000140ce494d)
    */
/* WARNING: Removing unreachable block (ram,0x000140ce492d) */
/* WARNING: Removing unreachable block (ram,0x000140ce4927) */
/* WARNING: Removing unreachable block (ram,0x000140cfa1ab) */
/* WARNING: Removing unreachable block (ram,0x000140cfa1ad) */
/* WARNING: Removing unreachable block (ram,0x000140cfa1b6) */
/* WARNING: Removing unreachable block (ram,0x000140cfa1bb) */
/* WARNING: Removing unreachable block (ram,0x000140cfa1d6) */
/* WARNING: Removing unreachable block (ram,0x000140cfa1e9) */
/* WARNING: Removing unreachable block (ram,0x000140cfa1fe) */
/* WARNING: Removing unreachable block (ram,0x000140cfa218) */
/* WARNING: Removing unreachable block (ram,0x000140cfa0d0) */
/* WARNING: Removing unreachable block (ram,0x000140cfa0dc) */
/* WARNING: Removing unreachable block (ram,0x000140cfa0e4) */
/* WARNING: Removing unreachable block (ram,0x000140cfa101) */
/* WARNING: Removing unreachable block (ram,0x000140cfa114) */
/* WARNING: Removing unreachable block (ram,0x000140cfa12b) */
/* WARNING: Removing unreachable block (ram,0x000140cfa130) */
/* WARNING: Removing unreachable block (ram,0x000140cfa139) */
/* WARNING: Removing unreachable block (ram,0x000140cfa13e) */
/* WARNING: Removing unreachable block (ram,0x000140cfa155) */
/* WARNING: Removing unreachable block (ram,0x000140cfa161) */
/* WARNING: Removing unreachable block (ram,0x000140cfa166) */
/* WARNING: Removing unreachable block (ram,0x000140cfa17d) */
/* WARNING: Removing unreachable block (ram,0x000140cfa188) */
/* WARNING: Removing unreachable block (ram,0x000140cfa18d) */
/* WARNING: Removing unreachable block (ram,0x000140cfa1a3) */
/* WARNING: Removing unreachable block (ram,0x000140cdb30d) */
/* WARNING: Removing unreachable block (ram,0x000140ce6a6e) */
/* WARNING: Removing unreachable block (ram,0x000140cdb320) */
/* WARNING: Removing unreachable block (ram,0x000140ce5fc9) */
/* WARNING: Removing unreachable block (ram,0x000140ce628a) */
/* WARNING: Removing unreachable block (ram,0x000140ce6293) */
/* WARNING: Removing unreachable block (ram,0x000140ce5ffb) */
/* WARNING: Removing unreachable block (ram,0x000140ce6004) */
/* WARNING: Removing unreachable block (ram,0x000140ce6012) */
/* WARNING: Removing unreachable block (ram,0x000140ce602e) */
/* WARNING: Removing unreachable block (ram,0x000140ce603c) */
/* WARNING: Removing unreachable block (ram,0x000140ce62ca) */
/* WARNING: Removing unreachable block (ram,0x000140ce63c6) */
/* WARNING: Removing unreachable block (ram,0x000140ce63d8) */
/* WARNING: Removing unreachable block (ram,0x000140ce62a3) */
/* WARNING: Removing unreachable block (ram,0x000140ce670d) */
/* WARNING: Removing unreachable block (ram,0x000140ce671d) */
/* WARNING: Removing unreachable block (ram,0x000140ce672d) */
/* WARNING: Removing unreachable block (ram,0x000140ce673a) */
/* WARNING: Removing unreachable block (ram,0x000140ce6747) */
/* WARNING: Removing unreachable block (ram,0x000140ce67ad) */
/* WARNING: Removing unreachable block (ram,0x000140ce67d9) */
/* WARNING: Removing unreachable block (ram,0x000140ce675f) */
/* WARNING: Removing unreachable block (ram,0x000140ce67db) */
/* WARNING: Removing unreachable block (ram,0x000140ce6800) */
/* WARNING: Removing unreachable block (ram,0x000140ce680a) */
/* WARNING: Removing unreachable block (ram,0x000140ce683d) */
/* WARNING: Removing unreachable block (ram,0x000140ce6874) */
/* WARNING: Removing unreachable block (ram,0x000140ce6881) */
/* WARNING: Removing unreachable block (ram,0x000140ce68d2) */
/* WARNING: Removing unreachable block (ram,0x000140ce6901) */
/* WARNING: Removing unreachable block (ram,0x000140ce6905) */
/* WARNING: Removing unreachable block (ram,0x000140ce694a) */
/* WARNING: Removing unreachable block (ram,0x000140ce697e) */
/* WARNING: Removing unreachable block (ram,0x000140ce69bf) */
/* WARNING: Removing unreachable block (ram,0x000140ce6a0f) */
/* WARNING: Removing unreachable block (ram,0x000140ce6a4a) */
/* WARNING: Removing unreachable block (ram,0x000140ce6a58) */
/* WARNING: Removing unreachable block (ram,0x000140ce6aa8) */
/* WARNING: Removing unreachable block (ram,0x000140ce6adb) */
/* WARNING: Removing unreachable block (ram,0x000140ce6b25) */
/* WARNING: Removing unreachable block (ram,0x000140ce6b35) */
/* WARNING: Removing unreachable block (ram,0x000140ce6b56) */
/* WARNING: Removing unreachable block (ram,0x000140ce6b63) */
/* WARNING: Removing unreachable block (ram,0x000140ce6c4e) */
/* WARNING: Removing unreachable block (ram,0x000140ce6c57) */
/* WARNING: Removing unreachable block (ram,0x000140ce6c64) */
/* WARNING: Removing unreachable block (ram,0x000140ce6cc7) */
/* WARNING: Removing unreachable block (ram,0x000140ce6cf3) */
/* WARNING: Removing unreachable block (ram,0x000140ce6cf7) */
/* WARNING: Removing unreachable block (ram,0x000140ce6d49) */
/* WARNING: Removing unreachable block (ram,0x000140ce6d7a) */
/* WARNING: Removing unreachable block (ram,0x000140ce6d84) */
/* WARNING: Removing unreachable block (ram,0x000140ce6dcc) */
/* WARNING: Removing unreachable block (ram,0x000140ce6dff) */
/* WARNING: Removing unreachable block (ram,0x000140ce6e09) */
/* WARNING: Removing unreachable block (ram,0x000140ce6e59) */
/* WARNING: Removing unreachable block (ram,0x000140ce6e89) */
/* WARNING: Removing unreachable block (ram,0x000140ce6e95) */
/* WARNING: Removing unreachable block (ram,0x000140ce6ead) */
/* WARNING: Removing unreachable block (ram,0x000140ce6ebd) */
/* WARNING: Removing unreachable block (ram,0x000140ce6ec4) */
/* WARNING: Removing unreachable block (ram,0x000140ce6ed4) */
/* WARNING: Removing unreachable block (ram,0x000140ce6edf) */
/* WARNING: Removing unreachable block (ram,0x000140ce6ff7) */
/* WARNING: Removing unreachable block (ram,0x000140ce7046) */
/* WARNING: Removing unreachable block (ram,0x000140ce7022) */
/* WARNING: Removing unreachable block (ram,0x000140ce704e) */
/* WARNING: Removing unreachable block (ram,0x000140ce7050) */
/* WARNING: Removing unreachable block (ram,0x000140ce7058) */
/* WARNING: Removing unreachable block (ram,0x000140ce705a) */
/* WARNING: Removing unreachable block (ram,0x000140ce70a4) */
/* WARNING: Removing unreachable block (ram,0x000140ce705c) */
/* WARNING: Removing unreachable block (ram,0x000140ce7029) */
/* WARNING: Removing unreachable block (ram,0x000140d036f4) */
/* WARNING: Removing unreachable block (ram,0x000140d036f6) */
/* WARNING: Removing unreachable block (ram,0x000140d0371a) */
/* WARNING: Removing unreachable block (ram,0x000140d037cb) */
/* WARNING: Removing unreachable block (ram,0x000140d037fb) */
/* WARNING: Removing unreachable block (ram,0x000140d037cd) */
/* WARNING: Removing unreachable block (ram,0x000140d037c6) */
/* WARNING: Removing unreachable block (ram,0x000140d06642) */
/* WARNING: Removing unreachable block (ram,0x000140d037cf) */
/* WARNING: Removing unreachable block (ram,0x000140d037de) */
/* WARNING: Removing unreachable block (ram,0x000140d037b6) */
/* WARNING: Removing unreachable block (ram,0x000140d037ec) */
/* WARNING: Removing unreachable block (ram,0x000140d03805) */
/* WARNING: Removing unreachable block (ram,0x000140d03822) */
/* WARNING: Removing unreachable block (ram,0x000140d03828) */
/* WARNING: Removing unreachable block (ram,0x000140d0383a) */
/* WARNING: Removing unreachable block (ram,0x000140d03620) */
/* WARNING: Removing unreachable block (ram,0x000140d17ca3) */
/* WARNING: Removing unreachable block (ram,0x000140ce7034) */
/* WARNING: Removing unreachable block (ram,0x000140ce703a) */
/* WARNING: Removing unreachable block (ram,0x000140ce704a) */
/* WARNING: Removing unreachable block (ram,0x000140ce705b) */
/* WARNING: Removing unreachable block (ram,0x000140ce70c7) */
/* WARNING: Removing unreachable block (ram,0x000140ce70fe) */
/* WARNING: Removing unreachable block (ram,0x000140ce7130) */
/* WARNING: Removing unreachable block (ram,0x000140ce7137) */
/* WARNING: Removing unreachable block (ram,0x000140ce71a3) */
/* WARNING: Removing unreachable block (ram,0x000140cc223a) */
/* WARNING: Removing unreachable block (ram,0x000140cc2218) */
/* WARNING: Removing unreachable block (ram,0x000140cc221b) */
/* WARNING: Removing unreachable block (ram,0x000140cc2225) */
/* WARNING: Removing unreachable block (ram,0x000140cc2243) */
/* WARNING: Removing unreachable block (ram,0x000140cda52d) */
/* WARNING: Removing unreachable block (ram,0x000140cdcb85) */
/* WARNING: Removing unreachable block (ram,0x000140cee793) */
/* WARNING: Removing unreachable block (ram,0x000140cdcb8b) */
/* WARNING: Removing unreachable block (ram,0x000140cfa8d4) */
/* WARNING: Removing unreachable block (ram,0x000140cdcb9c) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a81) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a86) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a8a) */
/* WARNING: Removing unreachable block (ram,0x000140cf5aa7) */
/* WARNING: Removing unreachable block (ram,0x000140cf5ab2) */
/* WARNING: Removing unreachable block (ram,0x000140cf5aad) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a20) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a32) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a2d) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a35) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a4c) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a50) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a58) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a60) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a72) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a6d) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a76) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a97) */
/* WARNING: Removing unreachable block (ram,0x000140cf5aa2) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a9d) */
/* WARNING: Removing unreachable block (ram,0x000140cf5ab9) */
/* WARNING: Removing unreachable block (ram,0x000140cf5a7f) */
/* WARNING: Removing unreachable block (ram,0x000140cdcbac) */
/* WARNING: Removing unreachable block (ram,0x000140cdcbdb) */
/* WARNING: Removing unreachable block (ram,0x000140cdcbe8) */
/* WARNING: Removing unreachable block (ram,0x000140cdcbf8) */
/* WARNING: Removing unreachable block (ram,0x000140cdcc2b) */
/* WARNING: Removing unreachable block (ram,0x000140cdcc31) */
/* WARNING: Removing unreachable block (ram,0x000140cdcc64) */
/* WARNING: Removing unreachable block (ram,0x000140cdcca2) */
/* WARNING: Removing unreachable block (ram,0x000140cda3cb) */
/* WARNING: Removing unreachable block (ram,0x000140cda3d2) */
/* WARNING: Removing unreachable block (ram,0x000140cda3ea) */
/* WARNING: Removing unreachable block (ram,0x000140cda406) */
/* WARNING: Removing unreachable block (ram,0x000140cda421) */
/* WARNING: Removing unreachable block (ram,0x000140cda43a) */
/* WARNING: Removing unreachable block (ram,0x000140cda472) */
/* WARNING: Removing unreachable block (ram,0x000140cda4b3) */
/* WARNING: Removing unreachable block (ram,0x000140cda4c7) */
/* WARNING: Removing unreachable block (ram,0x000140cda509) */
/* WARNING: Removing unreachable block (ram,0x000140cda519) */
/* WARNING: Removing unreachable block (ram,0x000140cda4f3) */
/* WARNING: Removing unreachable block (ram,0x000140cda51d) */
/* WARNING: Removing unreachable block (ram,0x000140cda534) */
/* WARNING: Removing unreachable block (ram,0x000140cda53a) */
/* WARNING: Removing unreachable block (ram,0x000140cda543) */
/* WARNING: Removing unreachable block (ram,0x000140cda556) */
/* WARNING: Removing unreachable block (ram,0x000140cda568) */
/* WARNING: Removing unreachable block (ram,0x000140cda64b) */
/* WARNING: Removing unreachable block (ram,0x000140cda660) */
/* WARNING: Removing unreachable block (ram,0x000140cda671) */
/* WARNING: Removing unreachable block (ram,0x000140cda6a4) */
/* WARNING: Removing unreachable block (ram,0x000140cda678) */
/* WARNING: Removing unreachable block (ram,0x000140cda6a7) */
/* WARNING: Removing unreachable block (ram,0x000140cda6b2) */
/* WARNING: Removing unreachable block (ram,0x000140cda6bf) */
/* WARNING: Removing unreachable block (ram,0x000140cda6f7) */
/* WARNING: Removing unreachable block (ram,0x000140cda713) */
/* WARNING: Removing unreachable block (ram,0x000140cda738) */
/* WARNING: Removing unreachable block (ram,0x000140cda76d) */
/* WARNING: Removing unreachable block (ram,0x000140cda767) */
/* WARNING: Removing unreachable block (ram,0x000140cda7bc) */
/* WARNING: Removing unreachable block (ram,0x000140cda7c8) */
/* WARNING: Removing unreachable block (ram,0x000140cda7cd) */
/* WARNING: Removing unreachable block (ram,0x000140cda7e1) */
/* WARNING: Removing unreachable block (ram,0x000140cdab07) */
/* WARNING: Removing unreachable block (ram,0x000140cdab2e) */
/* WARNING: Removing unreachable block (ram,0x000140cdab3b) */
/* WARNING: Removing unreachable block (ram,0x000140cdab42) */
/* WARNING: Removing unreachable block (ram,0x000140cdabb7) */
/* WARNING: Removing unreachable block (ram,0x000140cdab88) */
/* WARNING: Removing unreachable block (ram,0x000140cdabc8) */
/* WARNING: Removing unreachable block (ram,0x000140cdabdd) */
/* WARNING: Removing unreachable block (ram,0x000140cdac0a) */
/* WARNING: Removing unreachable block (ram,0x000140cdac25) */
/* WARNING: Removing unreachable block (ram,0x000140cdac87) */
/* WARNING: Removing unreachable block (ram,0x000140cdac2a) */
/* WARNING: Removing unreachable block (ram,0x000140cdac9c) */
/* WARNING: Removing unreachable block (ram,0x000140cdacb4) */
/* WARNING: Removing unreachable block (ram,0x000140cdacc2) */
/* WARNING: Removing unreachable block (ram,0x000140cdaccb) */
/* WARNING: Removing unreachable block (ram,0x000140cdacd8) */
/* WARNING: Removing unreachable block (ram,0x000140cdace2) */
/* WARNING: Removing unreachable block (ram,0x000140cdad52) */
/* WARNING: Removing unreachable block (ram,0x000140cdad62) */
/* WARNING: Removing unreachable block (ram,0x000140cdad79) */
/* WARNING: Removing unreachable block (ram,0x000140cdadaa) */
/* WARNING: Removing unreachable block (ram,0x000140cdadc9) */
/* WARNING: Removing unreachable block (ram,0x000140cdae1d) */
/* WARNING: Removing unreachable block (ram,0x000140cdae22) */
/* WARNING: Removing unreachable block (ram,0x000140cdae2f) */
/* WARNING: Removing unreachable block (ram,0x000140cdae3e) */
/* WARNING: Removing unreachable block (ram,0x000140cdae4c) */
/* WARNING: Removing unreachable block (ram,0x000140cdaeef) */
/* WARNING: Removing unreachable block (ram,0x000140cdae96) */
/* WARNING: Removing unreachable block (ram,0x000140cdaea9) */
/* WARNING: Removing unreachable block (ram,0x000140cdaebb) */
/* WARNING: Removing unreachable block (ram,0x000140cdaefc) */
/* WARNING: Removing unreachable block (ram,0x000140cdaf6d) */
/* WARNING: Removing unreachable block (ram,0x000140cdaf7d) */
/* WARNING: Removing unreachable block (ram,0x000140cdaf94) */
/* WARNING: Removing unreachable block (ram,0x000140cdafc5) */
/* WARNING: Removing unreachable block (ram,0x000140cdafe4) */
/* WARNING: Removing unreachable block (ram,0x000140cdb03a) */
/* WARNING: Removing unreachable block (ram,0x000140cdb05b) */
/* WARNING: Removing unreachable block (ram,0x000140cdb067) */
/* WARNING: Removing unreachable block (ram,0x000140cdb084) */
/* WARNING: Removing unreachable block (ram,0x000140cdb08a) */
/* WARNING: Removing unreachable block (ram,0x000140cdb097) */
/* WARNING: Removing unreachable block (ram,0x000140cdb0a6) */
/* WARNING: Removing unreachable block (ram,0x000140cdb0b4) */
/* WARNING: Removing unreachable block (ram,0x000140cdb141) */
/* WARNING: Removing unreachable block (ram,0x000140cdb151) */
/* WARNING: Removing unreachable block (ram,0x000140cdb168) */
/* WARNING: Removing unreachable block (ram,0x000140cdb195) */
/* WARNING: Removing unreachable block (ram,0x000140cdb20a) */
/* WARNING: Removing unreachable block (ram,0x000140cdb1b4) */
/* WARNING: Removing unreachable block (ram,0x000140cdb20e) */
/* WARNING: Removing unreachable block (ram,0x000140cdb21a) */
/* WARNING: Removing unreachable block (ram,0x000140cdb22a) */
/* WARNING: Removing unreachable block (ram,0x000140cdb5ee) */
/* WARNING: Removing unreachable block (ram,0x000140cdb237) */
/* WARNING: Removing unreachable block (ram,0x000140cdb310) */
/* WARNING: Removing unreachable block (ram,0x000140cdb312) */
/* WARNING: Removing unreachable block (ram,0x000140cdb302) */
/* WARNING: Removing unreachable block (ram,0x000140cdb306) */
/* WARNING: Removing unreachable block (ram,0x000140cdb32b) */
/* WARNING: Removing unreachable block (ram,0x000140cdb32d) */
/* WARNING: Removing unreachable block (ram,0x000140cdb323) */
/* WARNING: Removing unreachable block (ram,0x000140cdb33b) */
/* WARNING: Removing unreachable block (ram,0x000140cdb32f) */
/* WARNING: Removing unreachable block (ram,0x000140cdb32c) */
/* WARNING: Removing unreachable block (ram,0x000140cdb33f) */
/* WARNING: Removing unreachable block (ram,0x000140cdb35a) */
/* WARNING: Removing unreachable block (ram,0x000140cdb35f) */
/* WARNING: Removing unreachable block (ram,0x000140cdb381) */
/* WARNING: Removing unreachable block (ram,0x000140cdb38b) */
/* WARNING: Removing unreachable block (ram,0x000140cdb40a) */
/* WARNING: Removing unreachable block (ram,0x000140cdb375) */
/* WARNING: Removing unreachable block (ram,0x000140cdb418) */
/* WARNING: Removing unreachable block (ram,0x000140cdb4d4) */
/* WARNING: Removing unreachable block (ram,0x000140cdb423) */
/* WARNING: Removing unreachable block (ram,0x000140cdb45f) */
/* WARNING: Removing unreachable block (ram,0x000140cdb459) */
/* WARNING: Removing unreachable block (ram,0x000140cdb496) */
/* WARNING: Removing unreachable block (ram,0x000140cdb4bb) */
/* WARNING: Removing unreachable block (ram,0x000140cdb4b1) */
/* WARNING: Removing unreachable block (ram,0x000140cdb4c3) */
/* WARNING: Removing unreachable block (ram,0x000140cdb4cf) */
/* WARNING: Removing unreachable block (ram,0x000140cdb4d9) */
/* WARNING: Removing unreachable block (ram,0x000140cdb4de) */
/* WARNING: Removing unreachable block (ram,0x000140cdb4cb) */
/* WARNING: Removing unreachable block (ram,0x000140cdb4e1) */
/* WARNING: Removing unreachable block (ram,0x000140cdb52c) */
/* WARNING: Removing unreachable block (ram,0x000140cdb539) */
/* WARNING: Removing unreachable block (ram,0x000140cdb540) */
/* WARNING: Removing unreachable block (ram,0x000140cdb5f3) */
/* WARNING: Removing unreachable block (ram,0x000140cdb5c1) */
/* WARNING: Removing unreachable block (ram,0x000140cdb5fc) */
/* WARNING: Removing unreachable block (ram,0x000140cdb615) */
/* WARNING: Removing unreachable block (ram,0x000140cdb6ba) */
/* WARNING: Removing unreachable block (ram,0x000140cdb6c3) */
/* WARNING: Removing unreachable block (ram,0x000140cdb6d2) */
/* WARNING: Removing unreachable block (ram,0x000140cdb6da) */
/* WARNING: Removing unreachable block (ram,0x000140cdb6e5) */
/* WARNING: Removing unreachable block (ram,0x000140cdb712) */
/* WARNING: Removing unreachable block (ram,0x000140cdb89d) */
/* WARNING: Removing unreachable block (ram,0x000140cdb8b8) */
/* WARNING: Removing unreachable block (ram,0x000140cdb952) */
/* WARNING: Removing unreachable block (ram,0x000140cdb962) */
/* WARNING: Removing unreachable block (ram,0x000140cdb968) */
/* WARNING: Removing unreachable block (ram,0x000140cdb98c) */
/* WARNING: Removing unreachable block (ram,0x000140cdb991) */
/* WARNING: Removing unreachable block (ram,0x000140cdb9a8) */
/* WARNING: Removing unreachable block (ram,0x000140cdb9b8) */
/* WARNING: Removing unreachable block (ram,0x000140cdb9be) */
/* WARNING: Removing unreachable block (ram,0x000140cdb9da) */
/* WARNING: Removing unreachable block (ram,0x000140cdb9fd) */
/* WARNING: Removing unreachable block (ram,0x000140cdba02) */
/* WARNING: Removing unreachable block (ram,0x000140cdba0b) */
/* WARNING: Removing unreachable block (ram,0x000140cdba1d) */
/* WARNING: Removing unreachable block (ram,0x000140cdba18) */
/* WARNING: Removing unreachable block (ram,0x000140cdba20) */
/* WARNING: Removing unreachable block (ram,0x000140cdba50) */
/* WARNING: Removing unreachable block (ram,0x000140cdba73) */
/* WARNING: Removing unreachable block (ram,0x000140cdba80) */
/* WARNING: Removing unreachable block (ram,0x000140cdba87) */
/* WARNING: Removing unreachable block (ram,0x000140cdba93) */
/* WARNING: Removing unreachable block (ram,0x000140cdbab6) */
/* WARNING: Removing unreachable block (ram,0x000140cdbadd) */
/* WARNING: Removing unreachable block (ram,0x000140cdbb14) */
/* WARNING: Removing unreachable block (ram,0x000140cdbb37) */
/* WARNING: Removing unreachable block (ram,0x000140cdbb5e) */
/* WARNING: Removing unreachable block (ram,0x000140cdbb63) */
/* WARNING: Removing unreachable block (ram,0x000140cdbbbe) */
/* WARNING: Removing unreachable block (ram,0x000140cdbbee) */
/* WARNING: Removing unreachable block (ram,0x000140cdbc00) */
/* WARNING: Removing unreachable block (ram,0x000140cdbc10) */
/* WARNING: Removing unreachable block (ram,0x000140cdbc17) */
/* WARNING: Removing unreachable block (ram,0x000140cdbc41) */
/* WARNING: Removing unreachable block (ram,0x000140cdbc66) */
/* WARNING: Removing unreachable block (ram,0x000140cdbc76) */
/* WARNING: Removing unreachable block (ram,0x000140cdbc83) */
/* WARNING: Removing unreachable block (ram,0x000140cdbc9a) */
/* WARNING: Removing unreachable block (ram,0x000140cdbcb1) */
/* WARNING: Removing unreachable block (ram,0x000140cdbcc1) */
/* WARNING: Removing unreachable block (ram,0x000140cdbcc7) */
/* WARNING: Removing unreachable block (ram,0x000140cdbce5) */
/* WARNING: Removing unreachable block (ram,0x000140cdbd1d) */
/* WARNING: Removing unreachable block (ram,0x000140cdbd39) */
/* WARNING: Removing unreachable block (ram,0x000140cdbd78) */
/* WARNING: Removing unreachable block (ram,0x000140cdbdfb) */
/* WARNING: Removing unreachable block (ram,0x000140cdbdc1) */
/* WARNING: Removing unreachable block (ram,0x000140cdbdff) */
/* WARNING: Removing unreachable block (ram,0x000140cdbe11) */
/* WARNING: Removing unreachable block (ram,0x000140cdbe46) */
/* WARNING: Removing unreachable block (ram,0x000140cdbe50) */
/* WARNING: Removing unreachable block (ram,0x000140cdbe77) */
/* WARNING: Removing unreachable block (ram,0x000140cdbe7d) */
/* WARNING: Removing unreachable block (ram,0x000140cdbe87) */
/* WARNING: Removing unreachable block (ram,0x000140cdbea8) */
/* WARNING: Removing unreachable block (ram,0x000140cdbeb3) */
/* WARNING: Removing unreachable block (ram,0x000140cdbeba) */
/* WARNING: Removing unreachable block (ram,0x000140cdbec4) */
/* WARNING: Removing unreachable block (ram,0x000140cdbecd) */
/* WARNING: Removing unreachable block (ram,0x000140cdbed6) */
/* WARNING: Removing unreachable block (ram,0x000140cdbedb) */
/* WARNING: Removing unreachable block (ram,0x000140cdbee7) */
/* WARNING: Removing unreachable block (ram,0x000140cdbef3) */
/* WARNING: Removing unreachable block (ram,0x000140cdbf17) */
/* WARNING: Removing unreachable block (ram,0x000140cdbf27) */
/* WARNING: Removing unreachable block (ram,0x000140cdbf37) */
/* WARNING: Removing unreachable block (ram,0x000140cdbf4a) */
/* WARNING: Removing unreachable block (ram,0x000140cdbf60) */
/* WARNING: Removing unreachable block (ram,0x000140cdbf6b) */
/* WARNING: Removing unreachable block (ram,0x000140cdbf7b) */
/* WARNING: Removing unreachable block (ram,0x000140cdc4c5) */
/* WARNING: Removing unreachable block (ram,0x000140cdbf9a) */
/* WARNING: Removing unreachable block (ram,0x000140cdc088) */
/* WARNING: Removing unreachable block (ram,0x000140cdc092) */
/* WARNING: Removing unreachable block (ram,0x000140cdc09b) */
/* WARNING: Removing unreachable block (ram,0x000140cdc0a9) */
/* WARNING: Removing unreachable block (ram,0x000140cdc0a4) */
/* WARNING: Removing unreachable block (ram,0x000140cdc0ac) */
/* WARNING: Removing unreachable block (ram,0x000140cdc111) */
/* WARNING: Removing unreachable block (ram,0x000140cdc138) */
/* WARNING: Removing unreachable block (ram,0x000140cdc433) */
/* WARNING: Removing unreachable block (ram,0x000140cdc443) */
/* WARNING: Removing unreachable block (ram,0x000140cdc162) */
/* WARNING: Removing unreachable block (ram,0x000140cdc167) */
/* WARNING: Removing unreachable block (ram,0x000140cdc1a9) */
/* WARNING: Removing unreachable block (ram,0x000140cdc3b0) */
/* WARNING: Removing unreachable block (ram,0x000140cdc3b5) */
/* WARNING: Removing unreachable block (ram,0x000140cdc20f) */
/* WARNING: Removing unreachable block (ram,0x000140cdc2ae) */
/* WARNING: Removing unreachable block (ram,0x000140cdc427) */
/* WARNING: Removing unreachable block (ram,0x000140cdc2b7) */
/* WARNING: Removing unreachable block (ram,0x000140cdc224) */
/* WARNING: Removing unreachable block (ram,0x000140cdc229) */
/* WARNING: Removing unreachable block (ram,0x000140cdc296) */
/* WARNING: Removing unreachable block (ram,0x000140cdc4c9) */
/* WARNING: Removing unreachable block (ram,0x000140cdc552) */
/* WARNING: Removing unreachable block (ram,0x000140cdc558) */
/* WARNING: Removing unreachable block (ram,0x000140cdc562) */
/* WARNING: Removing unreachable block (ram,0x000140cdc575) */
/* WARNING: Removing unreachable block (ram,0x000140cdc588) */
/* WARNING: Removing unreachable block (ram,0x000140cdc58f) */
/* WARNING: Removing unreachable block (ram,0x000140cdc5a3) */
/* WARNING: Removing unreachable block (ram,0x000140cdc5ac) */
/* WARNING: Removing unreachable block (ram,0x000140cdc5b4) */
/* WARNING: Removing unreachable block (ram,0x000140cdc5cc) */
/* WARNING: Removing unreachable block (ram,0x000140cdc712) */
/* WARNING: Removing unreachable block (ram,0x000140cdc8d2) */
/* WARNING: Removing unreachable block (ram,0x000140cdc71b) */
/* WARNING: Removing unreachable block (ram,0x000140cdc778) */
/* WARNING: Removing unreachable block (ram,0x000140cdc759) */
/* WARNING: Removing unreachable block (ram,0x000140cdc77e) */
/* WARNING: Removing unreachable block (ram,0x000140cdc7c7) */
/* WARNING: Removing unreachable block (ram,0x000140cdc7d6) */
/* WARNING: Removing unreachable block (ram,0x000140cdc876) */
/* WARNING: Removing unreachable block (ram,0x000140cdc883) */
/* WARNING: Removing unreachable block (ram,0x000140cdc888) */
/* WARNING: Removing unreachable block (ram,0x000140cdc8a0) */
/* WARNING: Removing unreachable block (ram,0x000140cdc894) */
/* WARNING: Removing unreachable block (ram,0x000140cdc8a4) */
/* WARNING: Removing unreachable block (ram,0x000140cdc8a9) */
/* WARNING: Removing unreachable block (ram,0x000140cdc8b3) */
/* WARNING: Removing unreachable block (ram,0x000140cdc8c9) */
/* WARNING: Removing unreachable block (ram,0x000140cdc8d5) */
/* WARNING: Removing unreachable block (ram,0x000140cdc8de) */
/* WARNING: Removing unreachable block (ram,0x000140cdc8e5) */
/* WARNING: Removing unreachable block (ram,0x000140cdc8f8) */
/* WARNING: Removing unreachable block (ram,0x000140cdc904) */
/* WARNING: Removing unreachable block (ram,0x000140cdc93c) */
/* WARNING: Removing unreachable block (ram,0x000140cdc936) */
/* WARNING: Removing unreachable block (ram,0x000140cdc973) */
/* WARNING: Removing unreachable block (ram,0x000140cdd63e) */
/* WARNING: Removing unreachable block (ram,0x000140cdc9be) */
/* WARNING: Removing unreachable block (ram,0x000140cdc9cf) */
/* WARNING: Removing unreachable block (ram,0x000140cdccaa) */
/* WARNING: Removing unreachable block (ram,0x000140cdccbe) */
/* WARNING: Removing unreachable block (ram,0x000140cdccce) */
/* WARNING: Removing unreachable block (ram,0x000140cdd018) */
/* WARNING: Removing unreachable block (ram,0x000140cdc9de) */
/* WARNING: Removing unreachable block (ram,0x000140cdc9e8) */
/* WARNING: Removing unreachable block (ram,0x000140cdc9fe) */
/* WARNING: Removing unreachable block (ram,0x000140cdd01c) */
/* WARNING: Removing unreachable block (ram,0x000140cdd02a) */
/* WARNING: Removing unreachable block (ram,0x000140cdd037) */
/* WARNING: Removing unreachable block (ram,0x000140cdd044) */
/* WARNING: Removing unreachable block (ram,0x000140cdd04e) */
/* WARNING: Removing unreachable block (ram,0x000140cdd056) */
/* WARNING: Removing unreachable block (ram,0x000140cdd06e) */
/* WARNING: Removing unreachable block (ram,0x000140cdd07e) */
/* WARNING: Removing unreachable block (ram,0x000140cdd087) */
/* WARNING: Removing unreachable block (ram,0x000140cdd094) */
/* WARNING: Removing unreachable block (ram,0x000140cdd09e) */
/* WARNING: Removing unreachable block (ram,0x000140cdd0a8) */
/* WARNING: Removing unreachable block (ram,0x000140cdd0c0) */
/* WARNING: Removing unreachable block (ram,0x000140cdd0d1) */
/* WARNING: Removing unreachable block (ram,0x000140cdd0e1) */
/* WARNING: Removing unreachable block (ram,0x000140cdd0ee) */
/* WARNING: Removing unreachable block (ram,0x000140cdd0fb) */
/* WARNING: Removing unreachable block (ram,0x000140cdd11e) */
/* WARNING: Removing unreachable block (ram,0x000140cdd21c) */
/* WARNING: Removing unreachable block (ram,0x000140cdd1e5) */
/* WARNING: Removing unreachable block (ram,0x000140cdd1f9) */
/* WARNING: Removing unreachable block (ram,0x000140cdd21e) */
/* WARNING: Removing unreachable block (ram,0x000140cdd1fb) */
/* WARNING: Removing unreachable block (ram,0x000140cdd1e9) */
/* WARNING: Removing unreachable block (ram,0x000140cdf576) */
/* WARNING: Removing unreachable block (ram,0x000140cdf671) */
/* WARNING: Removing unreachable block (ram,0x000140cdf68b) */
/* WARNING: Removing unreachable block (ram,0x000140cdf68d) */
/* WARNING: Removing unreachable block (ram,0x000140cdf68f) */
/* WARNING: Removing unreachable block (ram,0x000140cdf691) */
/* WARNING: Removing unreachable block (ram,0x000140cdf6a9) */
/* WARNING: Removing unreachable block (ram,0x000140cdf682) */
/* WARNING: Removing unreachable block (ram,0x000140cdf684) */
/* WARNING: Removing unreachable block (ram,0x000140cdf679) */
/* WARNING: Removing unreachable block (ram,0x000140cdf69a) */
/* WARNING: Removing unreachable block (ram,0x000140cdf6ab) */
/* WARNING: Removing unreachable block (ram,0x000140cdf716) */
/* WARNING: Removing unreachable block (ram,0x000140cdf6cb) */
/* WARNING: Removing unreachable block (ram,0x000140cdf6df) */
/* WARNING: Removing unreachable block (ram,0x000140cdf6f3) */
/* WARNING: Removing unreachable block (ram,0x000140cdf706) */
/* WARNING: Removing unreachable block (ram,0x000140cdf72d) */
/* WARNING: Removing unreachable block (ram,0x000140cdf6f9) */
/* WARNING: Removing unreachable block (ram,0x000140cdf739) */
/* WARNING: Removing unreachable block (ram,0x000140cdf767) */
/* WARNING: Removing unreachable block (ram,0x000140cdf75f) */
/* WARNING: Removing unreachable block (ram,0x000140cdf76d) */
/* WARNING: Removing unreachable block (ram,0x000140cdf788) */
/* WARNING: Removing unreachable block (ram,0x000140cdf7bd) */
/* WARNING: Removing unreachable block (ram,0x000140cdf7ef) */
/* WARNING: Removing unreachable block (ram,0x000140cdf7fc) */
/* WARNING: Removing unreachable block (ram,0x000140cdf81a) */
/* WARNING: Removing unreachable block (ram,0x000140cdf823) */
/* WARNING: Removing unreachable block (ram,0x000140cdf833) */
/* WARNING: Removing unreachable block (ram,0x000140cdf840) */
/* WARNING: Removing unreachable block (ram,0x000140cdf84c) */
/* WARNING: Removing unreachable block (ram,0x000140cdf858) */
/* WARNING: Removing unreachable block (ram,0x000140cdf876) */
/* WARNING: Removing unreachable block (ram,0x000140cdf887) */
/* WARNING: Removing unreachable block (ram,0x000140cdf895) */
/* WARNING: Removing unreachable block (ram,0x000140cdf8ab) */
/* WARNING: Removing unreachable block (ram,0x000140cdf936) */
/* WARNING: Removing unreachable block (ram,0x000140cdf8b8) */
/* WARNING: Removing unreachable block (ram,0x000140cdf8c6) */
/* WARNING: Removing unreachable block (ram,0x000140cdf8cf) */
/* WARNING: Removing unreachable block (ram,0x000140cdf938) */
/* WARNING: Removing unreachable block (ram,0x000140cdf952) */
/* WARNING: Removing unreachable block (ram,0x000140cdf9b0) */
/* WARNING: Removing unreachable block (ram,0x000140cdf95b) */
/* WARNING: Removing unreachable block (ram,0x000140cdf8d5) */
/* WARNING: Removing unreachable block (ram,0x000140cdf9b8) */
/* WARNING: Removing unreachable block (ram,0x000140cdf9ce) */
/* WARNING: Removing unreachable block (ram,0x000140cdf9c7) */
/* WARNING: Removing unreachable block (ram,0x000140cdf9e3) */
/* WARNING: Removing unreachable block (ram,0x000140cdfa1e) */
/* WARNING: Removing unreachable block (ram,0x000140cdfa25) */
/* WARNING: Removing unreachable block (ram,0x000140cdfaf5) */
/* WARNING: Removing unreachable block (ram,0x000140cdfafb) */
/* WARNING: Removing unreachable block (ram,0x000140cdfb22) */
/* WARNING: Removing unreachable block (ram,0x000140cdfb26) */
/* WARNING: Removing unreachable block (ram,0x000140cdfb2f) */
/* WARNING: Removing unreachable block (ram,0x000140cdfb54) */
/* WARNING: Removing unreachable block (ram,0x000140cdfb3d) */
/* WARNING: Removing unreachable block (ram,0x000140cdfa55) */
/* WARNING: Removing unreachable block (ram,0x000140cdfa5f) */
/* WARNING: Removing unreachable block (ram,0x000140cdfa7f) */
/* WARNING: Removing unreachable block (ram,0x000140cdfa83) */
/* WARNING: Removing unreachable block (ram,0x000140cdfab2) */
/* WARNING: Removing unreachable block (ram,0x000140cdf66b) */
/* WARNING: Removing unreachable block (ram,0x000140cdd1fd) */
/* WARNING: Removing unreachable block (ram,0x000140ce48d9) */
/* WARNING: Removing unreachable block (ram,0x000140ce4951) */
/* WARNING: Removing unreachable block (ram,0x000140ce4954) */
/* WARNING: Removing unreachable block (ram,0x000140ce4956) */
/* WARNING: Removing unreachable block (ram,0x000140ce4953) */
/* WARNING: Removing unreachable block (ram,0x000140ce495c) */
/* WARNING: Removing unreachable block (ram,0x000140ce4961) */
/* WARNING: Removing unreachable block (ram,0x000140ce4981) */
/* WARNING: Removing unreachable block (ram,0x000140ce498d) */
/* WARNING: Removing unreachable block (ram,0x000140ce49c9) */
/* WARNING: Removing unreachable block (ram,0x000140ce49e0) */
/* WARNING: Removing unreachable block (ram,0x000140ce49ea) */
/* WARNING: Removing unreachable block (ram,0x000140cdd209) */
/* WARNING: Removing unreachable block (ram,0x000140cf37dd) */
/* WARNING: Removing unreachable block (ram,0x000140cf38f2) */
/* WARNING: Removing unreachable block (ram,0x000140cf38f5) */
/* WARNING: Removing unreachable block (ram,0x000140cdd214) */
/* WARNING: Removing unreachable block (ram,0x000140cdd23d) */
/* WARNING: Removing unreachable block (ram,0x000140cdd242) */
/* WARNING: Removing unreachable block (ram,0x000140cdd258) */
/* WARNING: Removing unreachable block (ram,0x000140cdd264) */
/* WARNING: Removing unreachable block (ram,0x000140cdd272) */
/* WARNING: Removing unreachable block (ram,0x000140cdd2f1) */
/* WARNING: Removing unreachable block (ram,0x000140cdd2ff) */
/* WARNING: Removing unreachable block (ram,0x000140cdd338) */
/* WARNING: Removing unreachable block (ram,0x000140cdd356) */
/* WARNING: Removing unreachable block (ram,0x000140cdd36b) */
/* WARNING: Removing unreachable block (ram,0x000140cdd374) */
/* WARNING: Removing unreachable block (ram,0x000140cdd34b) */
/* WARNING: Removing unreachable block (ram,0x000140cdd37c) */
/* WARNING: Removing unreachable block (ram,0x000140cdd4f9) */
/* WARNING: Removing unreachable block (ram,0x000140cdd4fd) */
/* WARNING: Removing unreachable block (ram,0x000140cdd5d9) */
/* WARNING: Removing unreachable block (ram,0x000140cdd5dd) */
/* WARNING: Removing unreachable block (ram,0x000140cdd5ea) */
/* WARNING: Removing unreachable block (ram,0x000140cdd66a) */
/* WARNING: Removing unreachable block (ram,0x000140cdd5f5) */
/* WARNING: Removing unreachable block (ram,0x000140cdd66e) */
/* WARNING: Removing unreachable block (ram,0x000140cdd68a) */
/* WARNING: Removing unreachable block (ram,0x000140cddb28) */
/* WARNING: Removing unreachable block (ram,0x000140cdd697) */
/* WARNING: Removing unreachable block (ram,0x000140cdd7c5) */
/* WARNING: Removing unreachable block (ram,0x000140cdd7db) */
/* WARNING: Removing unreachable block (ram,0x000140cdd7c7) */
/* WARNING: Removing unreachable block (ram,0x000140cdd7a5) */
/* WARNING: Removing unreachable block (ram,0x000140cdd7a8) */
/* WARNING: Removing unreachable block (ram,0x000140cf489a) */
/* WARNING: Removing unreachable block (ram,0x000140cf4890) */
/* WARNING: Removing unreachable block (ram,0x000140cf48a5) */
/* WARNING: Removing unreachable block (ram,0x000140cf4895) */
/* WARNING: Removing unreachable block (ram,0x000140cf48a3) */
/* WARNING: Removing unreachable block (ram,0x000140cf48ae) */
/* WARNING: Removing unreachable block (ram,0x000140cf48c2) */
/* WARNING: Removing unreachable block (ram,0x000140cf496e) */
/* WARNING: Removing unreachable block (ram,0x000140cf49d2) */
/* WARNING: Removing unreachable block (ram,0x000140cf49d6) */
/* WARNING: Removing unreachable block (ram,0x000140cf785c) */
/* WARNING: Removing unreachable block (ram,0x000140cf7864) */
/* WARNING: Removing unreachable block (ram,0x000140cf786d) */
/* WARNING: Removing unreachable block (ram,0x000140cf787c) */
/* WARNING: Removing unreachable block (ram,0x000140cf7897) */
/* WARNING: Removing unreachable block (ram,0x000140cf789b) */
/* WARNING: Removing unreachable block (ram,0x000140cf78a4) */
/* WARNING: Removing unreachable block (ram,0x000140cf78a8) */
/* WARNING: Removing unreachable block (ram,0x000140cf78d0) */
/* WARNING: Removing unreachable block (ram,0x000140cf78b7) */
/* WARNING: Removing unreachable block (ram,0x000140cf78d5) */
/* WARNING: Removing unreachable block (ram,0x000140cf78de) */
/* WARNING: Removing unreachable block (ram,0x000140cf790b) */
/* WARNING: Removing unreachable block (ram,0x000140cf78e6) */
/* WARNING: Removing unreachable block (ram,0x000140cf78eb) */
/* WARNING: Removing unreachable block (ram,0x000140cf78fd) */
/* WARNING: Removing unreachable block (ram,0x000140cf7902) */
/* WARNING: Removing unreachable block (ram,0x000140cf78da) */
/* WARNING: Removing unreachable block (ram,0x000140cf7922) */
/* WARNING: Removing unreachable block (ram,0x000140cf49f3) */
/* WARNING: Removing unreachable block (ram,0x000140cf4a09) */
/* WARNING: Removing unreachable block (ram,0x000140cf49db) */
/* WARNING: Removing unreachable block (ram,0x000140cf4a0b) */
/* WARNING: Removing unreachable block (ram,0x000140cf49dd) */
/* WARNING: Removing unreachable block (ram,0x000140cf49df) */
/* WARNING: Removing unreachable block (ram,0x000140cf49e1) */
/* WARNING: Removing unreachable block (ram,0x000140cf49f7) */
/* WARNING: Removing unreachable block (ram,0x000140cf4a3c) */
/* WARNING: Removing unreachable block (ram,0x000140cf4a50) */
/* WARNING: Removing unreachable block (ram,0x000140cf4a55) */
/* WARNING: Removing unreachable block (ram,0x000140cf4a64) */
/* WARNING: Removing unreachable block (ram,0x000140cf4a6a) */
/* WARNING: Removing unreachable block (ram,0x000140cf4a99) */
/* WARNING: Removing unreachable block (ram,0x000140cf4aaa) */
/* WARNING: Removing unreachable block (ram,0x000140cf4ab7) */
/* WARNING: Removing unreachable block (ram,0x000140cf4acc) */
/* WARNING: Removing unreachable block (ram,0x000140cf4ae3) */
/* WARNING: Removing unreachable block (ram,0x000140cf4ce3) */
/* WARNING: Removing unreachable block (ram,0x000140cf4ce9) */
/* WARNING: Removing unreachable block (ram,0x000140cf4b1f) */
/* WARNING: Removing unreachable block (ram,0x000140cf4c26) */
/* WARNING: Removing unreachable block (ram,0x000140cf4c28) */
/* WARNING: Removing unreachable block (ram,0x000140cf4c4b) */
/* WARNING: Removing unreachable block (ram,0x000140cf4c17) */
/* WARNING: Removing unreachable block (ram,0x000140cf6fa0) */
/* WARNING: Removing unreachable block (ram,0x000140cf6fe7) */
/* WARNING: Removing unreachable block (ram,0x000140cf6fec) */
/* WARNING: Removing unreachable block (ram,0x000140cf7018) */
/* WARNING: Removing unreachable block (ram,0x000140cf6fd7) */
/* WARNING: Removing unreachable block (ram,0x000140cf6fe1) */
/* WARNING: Removing unreachable block (ram,0x000140cf6fe9) */
/* WARNING: Removing unreachable block (ram,0x000140cf6fee) */
/* WARNING: Removing unreachable block (ram,0x000140cf6f81) */
/* WARNING: Removing unreachable block (ram,0x000140d06f8c) */
/* WARNING: Removing unreachable block (ram,0x000140cf6f8c) */
/* WARNING: Removing unreachable block (ram,0x000140d14790) */
/* WARNING: Removing unreachable block (ram,0x000140cf6f97) */
/* WARNING: Removing unreachable block (ram,0x000140cf6ff5) */
/* WARNING: Removing unreachable block (ram,0x000140cf7010) */
/* WARNING: Removing unreachable block (ram,0x000140cf7314) */
/* WARNING: Removing unreachable block (ram,0x000140cf7317) */
/* WARNING: Removing unreachable block (ram,0x000140cf7327) */
/* WARNING: Removing unreachable block (ram,0x000140cf7334) */
/* WARNING: Removing unreachable block (ram,0x000140cf73be) */
/* WARNING: Removing unreachable block (ram,0x000140cf7341) */
/* WARNING: Removing unreachable block (ram,0x000140cf7351) */
/* WARNING: Removing unreachable block (ram,0x000140cf735e) */
/* WARNING: Removing unreachable block (ram,0x000140cf73c5) */
/* WARNING: Removing unreachable block (ram,0x000140cf73d5) */
/* WARNING: Removing unreachable block (ram,0x000140cf73e5) */
/* WARNING: Removing unreachable block (ram,0x000140cf73ea) */
/* WARNING: Removing unreachable block (ram,0x000140cf745e) */
/* WARNING: Removing unreachable block (ram,0x000140cf74db) */
/* WARNING: Removing unreachable block (ram,0x000140cf74e5) */
/* WARNING: Removing unreachable block (ram,0x000140cf74f0) */
/* WARNING: Removing unreachable block (ram,0x000140cf7513) */
/* WARNING: Removing unreachable block (ram,0x000140cf754e) */
/* WARNING: Removing unreachable block (ram,0x000140cf751e) */
/* WARNING: Removing unreachable block (ram,0x000140cf753a) */
/* WARNING: Removing unreachable block (ram,0x000140cf7527) */
/* WARNING: Removing unreachable block (ram,0x000140cf7553) */
/* WARNING: Removing unreachable block (ram,0x000140cf74f5) */
/* WARNING: Removing unreachable block (ram,0x000140cf74ff) */
/* WARNING: Removing unreachable block (ram,0x000140cf75cb) */
/* WARNING: Removing unreachable block (ram,0x000140cf7509) */
/* WARNING: Removing unreachable block (ram,0x000140cf75d1) */
/* WARNING: Removing unreachable block (ram,0x000140cf75e4) */
/* WARNING: Removing unreachable block (ram,0x000140cf7467) */
/* WARNING: Removing unreachable block (ram,0x000140cf7471) */
/* WARNING: Removing unreachable block (ram,0x000140cf73a1) */
/* WARNING: Removing unreachable block (ram,0x000140cf73a6) */
/* WARNING: Removing unreachable block (ram,0x000140cf4c2a) */
/* WARNING: Removing unreachable block (ram,0x000140d06c60) */
/* WARNING: Removing unreachable block (ram,0x000140cf4c30) */
/* WARNING: Removing unreachable block (ram,0x000140cf4c31) */
/* WARNING: Removing unreachable block (ram,0x000140cf4c41) */
/* WARNING: Removing unreachable block (ram,0x000140cf4c52) */
/* WARNING: Removing unreachable block (ram,0x000140cf4c6c) */
/* WARNING: Removing unreachable block (ram,0x000140cf4c7f) */
/* WARNING: Removing unreachable block (ram,0x000140cf4c82) */
/* WARNING: Removing unreachable block (ram,0x000140cf4cb6) */
/* WARNING: Removing unreachable block (ram,0x000140cf4c9c) */
/* WARNING: Removing unreachable block (ram,0x000140cf4cb4) */
/* WARNING: Removing unreachable block (ram,0x000140cf4cfc) */
/* WARNING: Removing unreachable block (ram,0x000140cf4d1e) */
/* WARNING: Removing unreachable block (ram,0x000140cf4d0b) */
/* WARNING: Removing unreachable block (ram,0x000140cf4d2a) */
/* WARNING: Removing unreachable block (ram,0x000140cf4d39) */
/* WARNING: Removing unreachable block (ram,0x000140cf4d4b) */
/* WARNING: Removing unreachable block (ram,0x000140cf4d6e) */
/* WARNING: Removing unreachable block (ram,0x000140cf4d85) */
/* WARNING: Removing unreachable block (ram,0x000140cf4d93) */
/* WARNING: Removing unreachable block (ram,0x000140cf4d97) */
/* WARNING: Removing unreachable block (ram,0x000140cf4da0) */
/* WARNING: Removing unreachable block (ram,0x000140cf4dad) */
/* WARNING: Removing unreachable block (ram,0x000140cf4db1) */
/* WARNING: Removing unreachable block (ram,0x000140cf4dc0) */
/* WARNING: Removing unreachable block (ram,0x000140cf4dd0) */
/* WARNING: Removing unreachable block (ram,0x000140cf4dd4) */
/* WARNING: Removing unreachable block (ram,0x000140cf4df9) */
/* WARNING: Removing unreachable block (ram,0x000140cf4dfd) */
/* WARNING: Removing unreachable block (ram,0x000140cf4e21) */
/* WARNING: Removing unreachable block (ram,0x000140cf4e31) */
/* WARNING: Removing unreachable block (ram,0x000140cf4e3b) */
/* WARNING: Removing unreachable block (ram,0x000140cf4e3f) */
/* WARNING: Removing unreachable block (ram,0x000140cf4e4f) */
/* WARNING: Removing unreachable block (ram,0x000140cf4e58) */
/* WARNING: Removing unreachable block (ram,0x000140cf4e65) */
/* WARNING: Removing unreachable block (ram,0x000140cf4e61) */
/* WARNING: Removing unreachable block (ram,0x000140cf4e67) */
/* WARNING: Removing unreachable block (ram,0x000140cf4ec0) */
/* WARNING: Removing unreachable block (ram,0x000140cf4ed0) */
/* WARNING: Removing unreachable block (ram,0x000140cf4ee3) */
/* WARNING: Removing unreachable block (ram,0x000140cf4ee9) */
/* WARNING: Removing unreachable block (ram,0x000140cf4ed6) */
/* WARNING: Removing unreachable block (ram,0x000140cf4ef4) */
/* WARNING: Removing unreachable block (ram,0x000140cf4efa) */
/* WARNING: Removing unreachable block (ram,0x000140cf4f0d) */
/* WARNING: Removing unreachable block (ram,0x000140cf4f14) */
/* WARNING: Removing unreachable block (ram,0x000140cf4f23) */
/* WARNING: Removing unreachable block (ram,0x000140cf4f3a) */
/* WARNING: Removing unreachable block (ram,0x000140cf4f3f) */
/* WARNING: Removing unreachable block (ram,0x000140cf4abc) */
/* WARNING: Removing unreachable block (ram,0x000140cf4aca) */
/* WARNING: Removing unreachable block (ram,0x000140cf4ad1) */
/* WARNING: Removing unreachable block (ram,0x000140cf4f47) */
/* WARNING: Removing unreachable block (ram,0x000140cf4f5f) */
/* WARNING: Removing unreachable block (ram,0x000140cdd7b4) */
/* WARNING: Removing unreachable block (ram,0x000140ce8b8b) */
/* WARNING: Removing unreachable block (ram,0x000140cdd7ba) */
/* WARNING: Removing unreachable block (ram,0x000140cdd7f8) */
/* WARNING: Removing unreachable block (ram,0x000140cdd7fc) */
/* WARNING: Removing unreachable block (ram,0x000140cdd801) */
/* WARNING: Removing unreachable block (ram,0x000140cdd818) */
/* WARNING: Removing unreachable block (ram,0x000140cdd82a) */
/* WARNING: Removing unreachable block (ram,0x000140cdd9f4) */
/* WARNING: Removing unreachable block (ram,0x000140cdda19) */
/* WARNING: Removing unreachable block (ram,0x000140cddb4f) */
/* WARNING: Removing unreachable block (ram,0x000140cddb53) */
/* WARNING: Removing unreachable block (ram,0x000140cddbc1) */
/* WARNING: Removing unreachable block (ram,0x000140cddbd6) */
/* WARNING: Removing unreachable block (ram,0x000140cddbe6) */
/* WARNING: Removing unreachable block (ram,0x000140cddbf4) */
/* WARNING: Removing unreachable block (ram,0x000140cddbcc) */
/* WARNING: Removing unreachable block (ram,0x000140cddbb9) */
/* WARNING: Removing unreachable block (ram,0x000140cddbf9) */
/* WARNING: Removing unreachable block (ram,0x000140cdd50b) */
/* WARNING: Removing unreachable block (ram,0x000140cdd549) */
/* WARNING: Removing unreachable block (ram,0x000140cda500) */
/* WARNING: Removing unreachable block (ram,0x000140cdca12) */
/* WARNING: Removing unreachable block (ram,0x000140cdca1f) */
/* WARNING: Removing unreachable block (ram,0x000140cdca30) */
/* WARNING: Removing unreachable block (ram,0x000140cdca35) */
/* WARNING: Removing unreachable block (ram,0x000140cdca43) */
/* WARNING: Removing unreachable block (ram,0x000140cdca48) */
/* WARNING: Removing unreachable block (ram,0x000140cdcbbb) */
/* WARNING: Removing unreachable block (ram,0x000140d17ca6) */
/* WARNING: Removing unreachable block (ram,0x000140d17cd1) */
/* WARNING: Removing unreachable block (ram,0x000140d17cd7) */
/* WARNING: Removing unreachable block (ram,0x000140d17ce3) */
/* WARNING: Removing unreachable block (ram,0x000140d17d2d) */
/* WARNING: Removing unreachable block (ram,0x000140d17ce7) */
/* WARNING: Removing unreachable block (ram,0x000140d17cf0) */
/* WARNING: Removing unreachable block (ram,0x000140d17cf3) */
/* WARNING: Removing unreachable block (ram,0x000140d17cfa) */
/* WARNING: Removing unreachable block (ram,0x000140d17d0c) */
/* WARNING: Removing unreachable block (ram,0x000140d17d10) */
/* WARNING: Removing unreachable block (ram,0x000140d17d13) */
/* WARNING: Removing unreachable block (ram,0x000140d17d18) */
/* WARNING: Removing unreachable block (ram,0x000140d17d33) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulonglong FUN_140cc20c0(longlong param_1,longlong param_2)

{
  ulonglong in_RAX;
  ulonglong uVar1;
  ulonglong uVar2;
  ulonglong uVar3;
  uint auStackX_8 [4];
  byte abStackX_18 [8];
  ulonglong uStackX_20;
  ulonglong uStack_28;
  ulonglong uStack_20;
  
  if ((param_1 != 0) && (*(int *)(param_1 + 0x1b14) < 1)) {
    uVar2 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
    uVar2 = (uVar2 >> 0x22 | uVar2 * 0x40000000) ^ 0xe1379e3cb308170d;
    uVar3 = uVar2 >> 0x2b | uVar2 << 0x15;
    func_0x000140cac960(&uStack_28,&uStack_20,abStackX_18,auStackX_8);
    uVar2 = *(ulonglong *)(uVar3 + 0x110 + (ulonglong)auStackX_8[0] * 8);
    uStack_20 = uVar2 & uStack_20;
    uStack_20 = uStack_20 - (uStack_20 >> 1 & 0x5555555555555555);
    uVar1 = (uStack_20 >> 2 & 0x3333333333333333) + (uStack_20 & 0x3333333333333333);
    uVar1 = *(ulonglong *)
             (*(longlong *)(uVar3 + 0x80) +
             ((((uVar1 >> 4) + uVar1 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
             (ulonglong)*(byte *)((ulonglong)auStackX_8[0] + 0x130 + uVar3)) * 8);
    uStackX_20 = ((uVar1 >> 0x38 | uVar1 << 8) + 0x4d79452d486f9431 ^
                  *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91
                 ^ (ulonglong)DAT_1438480f3;
    DecodeKeyInPlace(&uStackX_20);
    in_RAX = (uStackX_20 << 0x2b | uStackX_20 >> 0x15) &
             (longlong)-(int)((uVar2 & uStack_28) >> (abStackX_18[0] & 0x3f));
    if ((in_RAX != 0) && ((*(byte *)(in_RAX + 0x58) & 0x10) != 0)) {
      *(undefined2 *)(param_2 + 8) = 0;
      *(undefined4 *)(param_2 + 0xc) = 0;
      *(undefined1 *)(param_2 + 0x10) = 0;
    }
  }
  return in_RAX;
}


// ===== sub_140cbf950 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_140cbf950(longlong *param_1,undefined1 *param_2,float param_3,char *param_4)

{
  uint *puVar1;
  longlong lVar2;
  longlong *plVar3;
  code *pcVar4;
  undefined1 auVar5 [16];
  undefined4 uVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  bool bVar9;
  char cVar10;
  byte bVar11;
  undefined4 *puVar12;
  undefined1 (*pauVar13) [16];
  float *pfVar14;
  char cVar15;
  longlong *plVar16;
  char *pcVar17;
  longlong *plVar18;
  byte bVar19;
  uint uVar20;
  longlong *plVar21;
  float fVar22;
  float fVar24;
  float fVar25;
  undefined1 auVar23 [16];
  float fVar26;
  float fVar27;
  float fVar28;
  float fVar29;
  float fVar30;
  float fVar31;
  undefined1 auVar32 [16];
  float fVar33;
  float fVar34;
  float fVar35;
  float fVar36;
  float fVar37;
  undefined1 auStack_e68 [32];
  float *pfStack_e48;
  char *pcStack_e40;
  undefined1 *puStack_e38;
  char *pcStack_e30;
  char cStack_e28;
  char acStack_e27 [15];
  undefined1 auStack_e18 [8];
  float fStack_e10;
  float fStack_e0c;
  float fStack_e08;
  float fStack_e04;
  float fStack_e00;
  float fStack_dfc;
  undefined8 uStack_df8;
  float fStack_df0;
  float fStack_dec;
  float fStack_de8;
  float fStack_de4;
  float fStack_de0;
  float fStack_ddc;
  float fStack_dd8;
  float fStack_dd4;
  float fStack_dd0;
  float fStack_dcc;
  float fStack_dc8;
  float fStack_dc4;
  float fStack_dc0;
  float fStack_dbc;
  undefined1 auStack_db8 [16];
  float fStack_da8;
  float fStack_da4;
  float fStack_da0;
  float fStack_d9c;
  undefined1 auStack_d98 [16];
  char acStack_d88 [512];
  char *pcStack_b88;
  undefined8 uStack_b80;
  undefined1 auStack_b78 [1024];
  undefined1 *puStack_778;
  undefined8 uStack_770;
  undefined4 uStack_768;
  undefined4 uStack_764;
  undefined4 uStack_760;
  undefined4 uStack_75c;
  undefined4 uStack_758;
  undefined4 uStack_754;
  undefined4 uStack_750;
  undefined4 uStack_74c;
  undefined8 uStack_748;
  char acStack_738 [512];
  char *pcStack_538;
  undefined8 uStack_530;
  undefined1 auStack_528 [1024];
  undefined1 *puStack_128;
  undefined8 uStack_120;
  undefined4 uStack_118;
  undefined4 uStack_114;
  undefined4 uStack_110;
  undefined4 uStack_10c;
  undefined4 uStack_108;
  undefined4 uStack_104;
  undefined4 uStack_100;
  undefined4 uStack_fc;
  undefined8 uStack_f8;
  ulonglong local_e8;
  
  fVar33 = _DAT_142f85140;
  local_e8 = _DAT_143ac5f40 ^ (ulonglong)auStack_e68;
  puVar1 = (uint *)(param_1 + 0x21a);
  *(undefined4 *)(param_1 + 0x337) = 0x3f800000;
  *puVar1 = *puVar1 | 0x8000000;
  fVar22 = _DAT_142f85130;
  fVar37 = *(float *)(param_2 + 0x84) * _DAT_142f85130;
  if (_DAT_142f85130 <= *(float *)(param_2 + 0x84) * _DAT_142f85130) {
    fVar37 = _DAT_142f85130;
  }
  if (fVar37 <= fVar33) {
    fVar37 = fVar33;
  }
  cVar10 = (char)(int)fVar37;
  *(char *)((longlong)param_1 + 0x10f1) = cVar10;
  fVar37 = *(float *)(param_2 + 0x80) * fVar22;
  if (fVar22 <= *(float *)(param_2 + 0x80) * fVar22) {
    fVar37 = fVar22;
  }
  if (fVar37 <= fVar33) {
    fVar37 = fVar33;
  }
  cVar15 = (char)(int)fVar37;
  *(char *)(param_1 + 0x21e) = cVar15;
  if ((cVar10 != '\0') || (cVar15 != '\0')) {
    *(undefined4 *)((longlong)param_1 + 0x10f4) = *(undefined4 *)((longlong)param_1 + 0xe4);
    *(char *)((longlong)param_1 + 0x10f2) = cVar15;
    *(char *)((longlong)param_1 + 0x10f3) = cVar10;
  }
  cStack_e28 = '\0';
  acStack_e27[0] = '\0';
  uStack_df8 = param_4;
  MoverWishWorldPoint(puVar1,&fStack_dd8);
  fStack_de8 = fStack_dd8;
  fStack_de4 = fStack_dd4;
  fStack_de0 = fStack_dd0;
  fStack_ddc = fStack_dcc;
  FUN_140c9f300(puVar1,auStack_db8);
  plVar18 = (longlong *)0x0;
  plVar16 = plVar18;
  plVar21 = plVar18;
  if (0 < (int)param_1[0x1f]) {
    do {
      lVar2 = param_1[0x1e];
      pcStack_e30 = acStack_e27;
      puStack_e38 = auStack_db8;
      pcStack_e40 = &cStack_e28;
      plVar3 = *(longlong **)(lVar2 + 0x28 + (longlong)plVar16);
      pfStack_e48 = &fStack_de8;
      cVar10 = (**(code **)(*plVar3 + 0x80))
                         (plVar3,param_1 + 0x1a,*(undefined4 *)(param_2 + 0x90),param_1 + 0x1a);
      if (cVar10 != '\0') {
        cVar10 = (**(code **)(**(longlong **)(lVar2 + 0x28 + (longlong)plVar16) + 8))();
        bVar9 = true;
        goto LAB_140cbfafc;
      }
      uVar20 = (int)plVar21 + 1;
      plVar16 = plVar16 + 6;
      plVar21 = (longlong *)(ulonglong)uVar20;
    } while ((int)uVar20 < (int)param_1[0x1f]);
  }
  cVar10 = '\x01';
  bVar9 = false;
LAB_140cbfafc:
  fVar37 = _DAT_142f7aae4;
  pcStack_538 = acStack_738;
  puStack_128 = auStack_528;
  uStack_530 = 0x10;
  pcVar17 = acStack_738;
  if (uStack_df8 != (char *)0x0) {
    pcVar17 = uStack_df8;
  }
  uStack_120 = 0x20;
  uStack_118 = _DAT_142f84a00;
  uStack_114 = _UNK_142f84a04;
  uStack_110 = _UNK_142f84a08;
  uStack_10c = _UNK_142f84a0c;
  uStack_108 = _DAT_142f84a00;
  uStack_104 = _UNK_142f84a04;
  uStack_100 = _UNK_142f84a08;
  uStack_fc = _UNK_142f84a0c;
  uStack_f8 = 0;
  uStack_df8 = pcVar17;
  if (bVar9) {
    if (cStack_e28 == '\0') {
      pcStack_e40 = (char *)CONCAT44(pcStack_e40._4_4_,_DAT_142f7aae4);
      auStack_e18._4_4_ = fStack_de4 - fStack_dd4;
      auStack_e18._0_4_ = fStack_de8 - fStack_dd8;
      fStack_e10 = fStack_de0 - fStack_dd0;
      fStack_e0c = fStack_ddc - fStack_dcc;
      pfStack_e48 = (float *)CONCAT44(pfStack_e48._4_4_,
                                      param_3 * *(float *)((longlong)param_1 + 0x110c));
      puStack_e38 = param_2;
      pcStack_e30 = pcVar17;
      (**(code **)(*param_1 + 0x78))(param_1,&fStack_e08,auStack_e18,&DAT_14328cd40);
    }
    else {
      fVar22 = (float)MoverRampScalar();
      auStack_e18._0_4_ = fStack_de8;
      auStack_e18._4_4_ = fStack_de4;
      fStack_e10 = fStack_de0;
      fStack_e0c = fStack_ddc;
      if (cVar10 != '\0') {
        auStack_e18._0_4_ = fVar22 * *(float *)(param_1 + 0x18) + fStack_de8;
        auStack_e18._4_4_ = fVar22 * *(float *)((longlong)param_1 + 0xc4) + fStack_de4;
        fStack_e10 = fVar22 * *(float *)(param_1 + 0x19) + fStack_de0;
        fStack_e0c = fVar22 * *(float *)((longlong)param_1 + 0xcc) + fStack_ddc;
      }
      SetCharacterControllerVelocity(param_1[0x35b],auStack_e18);
      (**(code **)(*param_1 + 0x98))(param_1);
      puVar12 = (undefined4 *)FUN_140ca7650(param_1,&fStack_e08,&fStack_de8);
      uVar6 = puVar12[1];
      uVar7 = puVar12[2];
      uVar8 = puVar12[3];
      *(undefined4 *)(param_1 + 0x228) = *puVar12;
      *(undefined4 *)((longlong)param_1 + 0x1144) = uVar6;
      *(undefined4 *)(param_1 + 0x229) = uVar7;
      *(undefined4 *)((longlong)param_1 + 0x114c) = uVar8;
    }
    if (acStack_e27[0] != '\0') {
      FUN_140ca2740(puVar1,auStack_db8);
    }
    goto LAB_140cc0112;
  }
  plVar16 = param_1 + 0x23e;
  if ((*puVar1 & 0x80) == 0) {
    plVar16 = plVar18;
  }
  if (plVar16 == (longlong *)0x0) {
LAB_140cbfcaa:
    bVar9 = false;
  }
  else {
    plVar16 = param_1 + 0x242;
    if ((*puVar1 & 0x80) == 0) {
      plVar16 = (longlong *)&DAT_00000020;
    }
    cVar10 = (char)*plVar16;
    if ((cVar10 != '\x04') && (((cVar10 - 2U & 0xfc) != 0 || (cVar10 == '\x04'))))
    goto LAB_140cbfcaa;
    bVar9 = true;
  }
  FUN_140c9f300(puVar1,auStack_e18);
  fVar22 = _DAT_142f7aad0;
  if (((*puVar1 & 0x80000c) == 0) && (!bVar9)) {
    if (_DAT_142f7aad0 <=
        (float)auStack_e18._4_4_ * (float)auStack_e18._4_4_ +
        (float)auStack_e18._0_4_ * (float)auStack_e18._0_4_ + fStack_e10 * fStack_e10) {
                    /* WARNING: Subroutine does not return */
      FUN_140c9e260(puVar1,&fStack_dc8);
    }
  }
  pcStack_e40 = (char *)CONCAT44(pcStack_e40._4_4_,param_3 * *(float *)(param_1 + 0xcd));
  pfStack_e48 = (float *)CONCAT44(pfStack_e48._4_4_,*(undefined4 *)((longlong)param_1 + 0x110c));
  puStack_e38 = param_2;
  pcStack_e30 = pcVar17;
  pauVar13 = (undefined1 (*) [16])
             (**(code **)(*param_1 + 0x78))(param_1,auStack_d98,auStack_e18,param_2 + 0x70);
  fVar33 = *(float *)*pauVar13;
  fVar34 = *(float *)(*pauVar13 + 4);
  fVar35 = *(float *)(*pauVar13 + 8);
  _auStack_e18 = *pauVar13;
  if ((((*puVar1 & 0x80000c) == 0) && (!bVar9)) &&
     (fVar22 <= fVar34 * fVar34 + fVar33 * fVar33 + fVar35 * fVar35)) {
    fVar36 = 0.0;
    fVar27 = fVar34 * fVar34 + fVar33 * fVar33 + fVar35 * fVar35;
    if (fVar22 < fVar27) {
      auVar32 = rsqrtss(ZEXT416((uint)fVar27),ZEXT416((uint)fVar27));
      fVar36 = auVar32._0_4_;
      fVar36 = fVar27 * (_DAT_1431107e0 - fVar27 * fVar36 * fVar36) * fVar36 * _DAT_143110800;
    }
    fVar27 = *(float *)(param_1 + 0x18) * fVar33 + *(float *)((longlong)param_1 + 0xc4) * fVar34 +
             *(float *)(param_1 + 0x19) * fVar35;
    fVar33 = fVar33 - fVar27 * *(float *)(param_1 + 0x18);
    fVar34 = fVar34 - fVar27 * *(float *)((longlong)param_1 + 0xc4);
    fVar35 = fVar35 - fVar27 * *(float *)(param_1 + 0x19);
    if (fVar22 <= fVar34 * fVar34 + fVar33 * fVar33 + fVar35 * fVar35) {
      fVar22 = fVar33 * fVar33;
      fVar24 = fVar34 * fVar34;
      auVar23._8_4_ = fVar35 * fVar35;
      auVar23._4_4_ = auVar23._8_4_;
      auVar23._0_4_ = auVar23._8_4_;
      auVar23._12_4_ = auVar23._8_4_;
      fVar28 = fVar24 + fVar22 + auVar23._8_4_;
      fVar29 = fVar24 + fVar22 + auVar23._8_4_;
      fVar30 = fVar24 + fVar22 + auVar23._8_4_;
      fVar31 = fVar24 + fVar22 + auVar23._8_4_;
      auVar32._4_4_ = fVar29;
      auVar32._0_4_ = fVar28;
      auVar32._8_4_ = fVar30;
      auVar32._12_4_ = fVar31;
      auVar32 = rsqrtps(auVar23,auVar32);
      fVar22 = auVar32._0_4_;
      fVar24 = auVar32._4_4_;
      fVar25 = auVar32._8_4_;
      fVar26 = auVar32._12_4_;
      auStack_e18._4_4_ =
           (_UNK_1431107e4 - fVar24 * fVar24 * fVar29) * fVar24 * _UNK_143110804 * fVar34 * fVar36;
      auStack_e18._0_4_ =
           (_DAT_1431107e0 - fVar22 * fVar22 * fVar28) * fVar22 * _DAT_143110800 * fVar33 * fVar36;
      fStack_e10 = (_UNK_1431107e8 - fVar25 * fVar25 * fVar30) * fVar25 * _UNK_143110808 * fVar35 *
                   fVar36;
      fStack_e0c = (_UNK_1431107ec - fVar26 * fVar26 * fVar31) * fVar26 * _UNK_14311080c *
                   (*(float *)(*pauVar13 + 0xc) - fVar27 * *(float *)((longlong)param_1 + 0xcc)) *
                   fVar36;
    }
  }
  FUN_140ca2740(puVar1,auStack_e18);
LAB_140cc0112:
  MoverWishWorldPoint(puVar1,&fStack_da8);
  pcVar17 = uStack_df8;
  bVar19 = 0;
  plVar16 = plVar18;
  plVar21 = plVar18;
  if (0 < (int)param_1[0x1f]) {
    do {
      plVar3 = *(longlong **)(param_1[0x1e] + 0x28 + (longlong)plVar16);
      pcVar4 = *(code **)(*plVar3 + 0x88);
      pfStack_e48 = (float *)CONCAT71(pfStack_e48._1_7_,cStack_e28);
      bVar11 = (*pcVar4)(plVar3,pcVar4,&fStack_da8,pcVar17);
      bVar19 = bVar19 | bVar11;
      uVar20 = (int)plVar21 + 1;
      plVar16 = plVar16 + 6;
      plVar21 = (longlong *)(ulonglong)uVar20;
    } while ((int)uVar20 < (int)param_1[0x1f]);
    if (bVar19 != 0) {
      fStack_e08 = *(float *)(param_1 + 0x228);
      fStack_e04 = *(float *)((longlong)param_1 + 0x1144);
      fStack_e00 = *(float *)(param_1 + 0x229);
      fStack_dfc = *(float *)((longlong)param_1 + 0x114c);
      pfVar14 = (float *)FUN_140ca7700(param_1,auStack_d98,&fStack_e08);
      fVar22 = _DAT_142fb8a20;
      param_3 = param_3 * *(float *)(param_1 + 0xcd);
      fStack_dd8 = *pfVar14;
      fStack_dd4 = pfVar14[1];
      fStack_dd0 = pfVar14[2];
      fStack_dcc = pfVar14[3];
      auStack_e18._0_4_ = fStack_da8 - fStack_dd8;
      auStack_e18._4_4_ = fStack_da4 - fStack_dd4;
      fStack_e10 = fStack_da0 - fStack_dd0;
      fStack_e0c = fStack_d9c - fStack_dcc;
      if (_DAT_142fb8a20 < param_3) {
        auVar5._4_4_ = param_3;
        auVar5._0_4_ = param_3;
        auVar5._8_4_ = param_3;
        auVar5._12_4_ = param_3;
        _auStack_e18 = divps(_auStack_e18,auVar5);
      }
      pcStack_b88 = acStack_d88;
      uStack_b80 = 0x10;
      puStack_778 = auStack_b78;
      uStack_770 = 0x20;
      uStack_748 = 0;
      uStack_768 = _DAT_142f84a00;
      uStack_764 = _UNK_142f84a04;
      uStack_760 = _UNK_142f84a08;
      uStack_75c = _UNK_142f84a0c;
      uStack_758 = _DAT_142f84a00;
      uStack_754 = 