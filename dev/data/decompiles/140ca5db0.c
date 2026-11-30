// ===== sub_140ca5db0 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_140ca5db0(longlong *param_1,longlong param_2,float param_3,char param_4)

{
  float fVar1;
  float fVar2;
  float *pfVar3;
  undefined2 *puVar4;
  longlong lVar5;
  ulonglong uVar6;
  undefined2 uVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  undefined1 auStack_188 [32];
  float local_168;
  float fStack_164;
  float fStack_160;
  float fStack_15c;
  undefined1 local_158 [16];
  undefined4 local_148 [2];
  undefined8 uStack_140;
  float local_138;
  float fStack_134;
  float fStack_130;
  float fStack_12c;
  float local_128;
  float fStack_124;
  float fStack_120;
  float fStack_11c;
  float local_118;
  float fStack_114;
  float fStack_110;
  float fStack_10c;
  undefined4 local_108;
  float local_104;
  undefined8 local_100;
  undefined4 local_f8;
  float fStack_f4;
  undefined4 uStack_f0;
  undefined4 uStack_ec;
  float local_e8;
  undefined4 local_e4;
  float local_d8;
  float fStack_d4;
  float fStack_d0;
  float fStack_cc;
  undefined2 local_c8;
  undefined2 local_c6;
  undefined2 local_c4;
  undefined2 local_c2;
  undefined4 local_c0;
  undefined2 local_bc;
  undefined2 local_ba;
  undefined2 local_b8;
  longlong local_b0;
  ulonglong local_a8;
  
  local_a8 = _DAT_143ac5f40 ^ (ulonglong)auStack_188;
  fVar1 = *(float *)((longlong)param_1 + 0x5a4);
  fVar2 = *(float *)(param_1 + 0xb5);
  fVar13 = _DAT_142f89420;
  if (_DAT_142f89420 <= fVar1) {
    fVar13 = fVar1;
  }
  param_1[0x48] = *(longlong *)(param_2 + 0x250);
  fVar8 = *(float *)(param_1 + 0xb4) - (fVar2 + fVar1 + fVar1);
  fVar12 = fVar13 * _DAT_142f8a554;
  if (fVar13 * _DAT_142f8a554 <= fVar8) {
    fVar12 = fVar8;
  }
  if (*(char *)((longlong)param_1 + 0x1a75) == '\0') {
    if ((int)param_1[0x34c] == 0) {
      uVar7 = 8;
    }
    else if ((int)param_1[0x34c] == 1) {
      uVar7 = 0x10;
    }
    else {
      uVar7 = 0x18;
    }
  }
  else {
    uVar7 = 2;
  }
  if (*(longlong *)(param_2 + 0x298) == 0) {
    local_168 = *(float *)(param_2 + 0xf0);
    fStack_164 = *(float *)(param_2 + 0xf4);
    fStack_110 = *(float *)(param_2 + 0xf8);
    fStack_10c = *(float *)(param_2 + 0xfc);
  }
  else {
    FUN_141ffab90(param_2,&local_138);
    local_128 = *(float *)(param_2 + 0xf0) * local_128;
    fStack_124 = *(float *)(param_2 + 0xf4) * fStack_124;
    fStack_120 = *(float *)(param_2 + 0xf8) * fStack_120;
    fStack_11c = *(float *)(param_2 + 0xfc) * fStack_11c;
    fVar8 = (fStack_120 * fStack_134 - fStack_124 * fStack_130) + fStack_12c * local_128;
    fVar9 = (local_128 * fStack_130 - fStack_120 * local_138) + fStack_12c * fStack_124;
    fVar10 = (fStack_124 * local_138 - local_128 * fStack_134) + fStack_12c * fStack_120;
    fVar11 = (fStack_11c * fStack_12c - fStack_11c * fStack_12c) + fStack_12c * fStack_11c;
    local_168 = (fVar10 * fStack_134 - fVar9 * fStack_130) * _DAT_14328cd80 + local_128 + local_118;
    fStack_164 = (fVar8 * fStack_130 - fVar10 * local_138) * _UNK_14328cd84 + fStack_124 +
                 fStack_114;
    fStack_110 = (fVar9 * local_138 - fVar8 * fStack_134) * _UNK_14328cd88 + fStack_120 + fStack_110
    ;
    fStack_10c = (fVar11 * fStack_12c - fVar11 * fStack_12c) * _UNK_14328cd8c + fStack_11c +
                 fStack_10c;
  }
  _fStack_160 = CONCAT44(fStack_10c,fStack_110);
  FUN_140ca2520(param_1 + 0x21a,&local_168);
  fVar8 = 0.0;
  pfVar3 = (float *)MoverWishWorldPoint(param_1 + 0x21a,local_148);
  if (param_4 == '\0') {
    local_168 = *pfVar3;
    fStack_160 = pfVar3[2];
    fStack_15c = pfVar3[3];
    fStack_164 = pfVar3[1] + *(float *)(param_1 + 0xb5);
  }
  else {
    local_168 = *pfVar3;
    fStack_164 = pfVar3[1];
    fStack_160 = pfVar3[2];
    fStack_15c = pfVar3[3];
    fVar9 = *(float *)(param_1 + 0xd1);
    param_3 = param_3 - (((fVar2 + fVar12 + fVar1 + fVar1) - *(float *)(param_1 + 0xb5)) *
                         _DAT_142f80ff8 + *(float *)(param_1 + 0xb5));
    if ((param_3 < fVar9) || (fVar9 = *(float *)((longlong)param_1 + 0x68c), fVar9 < param_3)) {
      fVar8 = param_3 - fVar9;
      param_3 = fVar9;
    }
    *(float *)((longlong)param_1 + 0x10fc) = param_3;
    local_168 = local_168 + 0.0;
    fStack_164 = fStack_164 + fVar8;
    fStack_160 = fStack_160 + 0.0;
    fStack_15c = fStack_15c + 0.0;
    FUN_140ca2520(param_1 + 0x21a,&local_168);
    fStack_164 = fStack_164 + param_3 + *(float *)(param_1 + 0xb5);
  }
  fStack_f4 = fVar12 + fVar13;
  local_148[0] = 0;
  uStack_140 = 0;
  local_f8 = 0;
  uStack_f0 = 0;
  uStack_ec = 0;
  local_d8 = local_168;
  fStack_d4 = fStack_164;
  fStack_d0 = fStack_160;
  fStack_cc = fStack_15c;
  local_e4 = 0xffffffff;
  local_108 = 0;
  local_100 = 0;
  local_104 = fVar13;
  local_e8 = fVar13;
  puVar4 = (undefined2 *)func_0x00014202f800(param_1[0x48],local_158);
  local_c2 = *puVar4;
  local_c6 = 0x10b9;
  if (*(char *)((longlong)param_1 + 0x1a7e) != '\0') {
    local_c6 = 0x10a1;
  }
  local_c4 = *(undefined2 *)((longlong)param_1 + 0x23c);
  local_b8 = 0;
  uVar6 = (param_1[1] + 0x1e2421a4798a328U >> 0x22 | (param_1[1] + 0x1e2421a4798a328U) * 0x40000000)
          ^ 0xe1379e3cb308170d;
  local_c8 = uVar7;
  local_bc = func_0x000140cb7700(uVar6 >> 0x2b | uVar6 << 0x15,(int)param_1[0x34c]);
  local_ba = *(undefined2 *)((longlong)param_1 + 0x1a64);
  local_c0 = 0x3fd55555;
  local_b0 = param_2;
  lVar5 = FUN_142cbcd40(&local_108);
  param_1[0x35b] = lVar5;
  func_0x000142cbd190(lVar5,(short)param_1[0xca]);
  (**(code **)(*param_1 + 0x98))(param_1);
  SubmitMoverPhysicsCommand(param_1);
  FUN_1426c3d40(local_a8 ^ (ulonglong)auStack_188);
  return;
}


