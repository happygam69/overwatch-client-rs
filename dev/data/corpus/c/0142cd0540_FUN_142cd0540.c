
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cd0540(int *param_1,undefined8 *param_2,float *param_3,float *param_4,uint param_5,
                  uint param_6)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  longlong lVar6;
  undefined1 auVar7 [16];
  char cVar8;
  undefined2 uVar9;
  uint uVar10;
  int iVar11;
  longlong lVar12;
  bool bVar13;
  undefined1 auVar14 [16];
  undefined1 auVar15 [16];
  undefined1 auVar16 [16];
  undefined1 auVar17 [16];
  undefined1 auVar18 [16];
  float fVar19;
  float fVar21;
  float fVar22;
  undefined1 auVar20 [16];
  float fVar23;
  float fVar24;
  float fVar25;
  float fVar28;
  float fVar29;
  undefined1 auVar26 [16];
  undefined1 auVar27 [16];
  float fVar30;
  float fVar31;
  float fVar34;
  float fVar35;
  undefined1 auVar32 [16];
  undefined1 auVar33 [16];
  float fVar36;
  float fVar37;
  float fVar38;
  float fVar39;
  undefined1 auStack_278 [32];
  undefined8 local_258;
  undefined4 uStack_23c;
  undefined4 uStack_22c;
  undefined4 uStack_21c;
  undefined4 uStack_20c;
  undefined8 uStack_208;
  undefined8 uStack_200;
  undefined8 uStack_1f8;
  undefined8 uStack_1f0;
  undefined8 uStack_1e8;
  undefined8 uStack_1e0;
  undefined4 uStack_1d8;
  undefined4 uStack_1d4;
  undefined2 uStack_1d0;
  undefined2 uStack_1ce;
  undefined4 uStack_1cc;
  undefined4 uStack_1c8;
  undefined4 uStack_1c4;
  undefined8 uStack_1c0;
  float fStack_1b8;
  float fStack_1b4;
  undefined4 uStack_1b0;
  undefined4 uStack_1ac;
  float fStack_1a8;
  float fStack_1a4;
  undefined4 uStack_1a0;
  undefined4 uStack_19c;
  float fStack_198;
  float fStack_194;
  undefined4 uStack_190;
  undefined4 uStack_18c;
  undefined8 uStack_188;
  undefined8 uStack_180;
  undefined8 local_178;
  undefined8 uStack_170;
  undefined8 uStack_168;
  undefined8 uStack_160;
  undefined8 uStack_158;
  undefined8 uStack_150;
  undefined8 uStack_148;
  undefined2 uStack_140;
  undefined1 uStack_13e;
  undefined4 uStack_13c;
  undefined4 uStack_138;
  undefined2 uStack_134;
  undefined8 uStack_128;
  undefined8 uStack_120;
  undefined8 uStack_118;
  undefined8 uStack_110;
  undefined8 uStack_108;
  undefined8 uStack_100;
  undefined8 uStack_f8;
  undefined8 uStack_f0;
  undefined8 uStack_e8;
  undefined8 uStack_e0;
  undefined8 uStack_d8;
  undefined8 uStack_d0;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined8 uStack_b8;
  undefined8 uStack_b0;
  ulonglong local_a8;
  
  local_a8 = _DAT_143ac5f40 ^ (ulonglong)auStack_278;
  if (((((int)param_5 < 0) || (*param_1 <= (int)param_5)) || ((int)param_6 < 0)) ||
     (iVar11 = param_1[1], iVar11 <= (int)param_6)) goto LAB_142cd0a9b;
  lVar6 = *(longlong *)(param_1 + 0xe);
  lVar12 = (longlong)(int)(iVar11 * param_5 + param_6);
  local_258 = *(undefined8 *)(lVar6 + lVar12 * 8);
  cVar8 = (char)((ulonglong)local_258 >> 0x38);
  if (cVar8 == '\x04') goto LAB_142cd0a9b;
  fVar38 = (float)param_1[2];
  uVar2 = *(undefined4 *)(lVar6 + lVar12 * 8);
  uStack_21c = 0;
  uStack_23c = 0;
  uStack_20c = 0;
  uStack_22c = 0;
  uVar3 = *(undefined4 *)(lVar6 + (longlong)(int)(param_6 + 1 + iVar11 * param_5) * 8);
  fVar39 = (float)(int)param_5 * fVar38;
  iVar11 = (param_5 + 1) * iVar11;
  fVar37 = (float)(int)param_6 * fVar38;
  fVar24 = fVar39 + fVar38;
  iVar1 = iVar11 + param_6 + 1;
  fVar38 = fVar37 + fVar38;
  uVar4 = *(undefined4 *)(lVar6 + (longlong)(int)(iVar11 + param_6) * 8);
  uVar5 = *(undefined4 *)(lVar6 + (longlong)iVar1 * 8);
  auVar14._4_4_ = fVar37;
  auVar14._0_4_ = fVar24;
  auVar14._8_4_ = uVar4;
  auVar14._12_4_ = 0;
  auVar26._4_4_ = fVar37;
  auVar26._0_4_ = fVar39;
  auVar26._8_4_ = uVar2;
  auVar26._12_4_ = 0;
  auVar15._4_4_ = fVar38;
  auVar15._0_4_ = fVar24;
  auVar15._8_4_ = uVar5;
  auVar15._12_4_ = 0;
  auVar15 = minps(auVar14,auVar15);
  auVar32._4_4_ = fVar37;
  auVar32._0_4_ = fVar39;
  auVar32._8_4_ = uVar2;
  auVar32._12_4_ = 0;
  auVar27._4_4_ = fVar38;
  auVar27._0_4_ = fVar39;
  auVar27._8_4_ = uVar3;
  auVar27._12_4_ = 0;
  auVar27 = minps(auVar26,auVar27);
  auVar33._4_4_ = fVar38;
  auVar33._0_4_ = fVar39;
  auVar33._8_4_ = uVar3;
  auVar33._12_4_ = 0;
  auVar33 = maxps(auVar32,auVar33);
  auVar27 = minps(auVar27,auVar15);
  auVar16._4_4_ = fVar37;
  auVar16._0_4_ = fVar24;
  auVar16._8_4_ = uVar4;
  auVar16._12_4_ = 0;
  fVar25 = auVar27._0_4_ - param_4[0x10];
  fVar28 = auVar27._4_4_ - param_4[0x11];
  fVar29 = auVar27._8_4_ - param_4[0x12];
  fVar30 = auVar27._12_4_ - param_4[0x13];
  auVar7._4_4_ = fVar38;
  auVar7._0_4_ = fVar24;
  auVar7._8_4_ = uVar5;
  auVar7._12_4_ = 0;
  auVar27 = maxps(auVar16,auVar7);
  auVar20._0_4_ = param_4[4] - fVar25;
  auVar20._4_4_ = param_4[5] - fVar28;
  auVar20._8_4_ = param_4[6] - fVar29;
  auVar20._12_4_ = param_4[7] - fVar30;
  auVar27 = maxps(auVar33,auVar27);
  fVar31 = auVar27._0_4_ + param_4[0x10];
  fVar34 = auVar27._4_4_ + param_4[0x11];
  fVar35 = auVar27._8_4_ + param_4[0x12];
  fVar36 = auVar27._12_4_ + param_4[0x13];
  auVar17._0_4_ = fVar31 - *param_4;
  auVar17._4_4_ = fVar34 - param_4[1];
  auVar17._8_4_ = fVar35 - param_4[2];
  auVar17._12_4_ = fVar36 - param_4[3];
  uVar10 = movmskps(iVar1,auVar20 | auVar17);
  if (((uVar10 & 7) != 0) ||
     (fVar19 = (fVar31 - fVar25) * 0.5, fVar21 = (fVar34 - fVar28) * 0.5,
     fVar22 = (fVar35 - fVar29) * 0.5, fVar23 = (fVar36 - fVar30) * 0.5,
     fVar25 = *param_3 - (fVar31 + fVar25) * 0.5, fVar28 = param_3[1] - (fVar34 + fVar28) * 0.5,
     fVar29 = param_3[2] - (fVar35 + fVar29) * 0.5, fVar30 = param_3[3] - (fVar36 + fVar30) * 0.5,
     auVar18._4_4_ =
          -(uint)(0.0 < ABS(param_4[8] * fVar29 - fVar25 * param_4[10]) -
                        (param_4[0xc] * fVar22 + fVar19 * param_4[0xe])),
     auVar18._0_4_ =
          -(uint)(0.0 < ABS(param_4[10] * fVar28 - fVar29 * param_4[9]) -
                        (param_4[0xe] * fVar21 + fVar22 * param_4[0xd])),
     auVar18._8_4_ =
          -(uint)(0.0 < ABS(param_4[9] * fVar25 - fVar28 * param_4[8]) -
                        (param_4[0xd] * fVar19 + fVar21 * param_4[0xc])),
     auVar18._12_4_ =
          -(uint)(0.0 < ABS(param_4[0xb] * fVar30 - fVar30 * param_4[0xb]) -
                        (param_4[0xf] * fVar23 + fVar23 * param_4[0xf])),
     uVar10 = movmskps(uVar10,auVar18), (uVar10 & 7) != 0)) goto LAB_142cd0a9b;
  uStack_128 = *(undefined8 *)param_3;
  uStack_120 = *(undefined8 *)(param_3 + 2);
  iVar11 = 0;
  uStack_118 = *(undefined8 *)(param_3 + 4);
  uStack_110 = *(undefined8 *)(param_3 + 6);
  uStack_108 = *(undefined8 *)(param_3 + 8);
  uStack_100 = *(undefined8 *)(param_3 + 10);
  uStack_f8 = *(undefined8 *)(param_3 + 0xc);
  uStack_f0 = *(undefined8 *)(param_3 + 0xe);
  uStack_e8 = *(undefined8 *)(param_3 + 0x10);
  uStack_e0 = *(undefined8 *)(param_3 + 0x12);
  uStack_d8 = *(undefined8 *)(param_3 + 0x14);
  uStack_d0 = *(undefined8 *)(param_3 + 0x16);
  uStack_c8 = *(undefined8 *)(param_3 + 0x18);
  uStack_c0 = *(undefined8 *)(param_3 + 0x1a);
  uStack_b8 = *(undefined8 *)(param_3 + 0x1c);
  uStack_b0 = *(undefined8 *)(param_3 + 0x1e);
  if (cVar8 == '\0') {
    bVar13 = (param_5 & 1) == (param_6 & 1);
  }
  else {
    bVar13 = cVar8 == '\x01';
  }
  uStack_140 = 0;
  uStack_13e = 0;
  uStack_138 = 0;
  uStack_1d4 = 0;
  uStack_1cc = 0;
  uStack_1c8 = 0;
  uStack_13c = 0xffffffff;
  uStack_1d8 = 0xffffffff;
  uStack_1d0 = 0xffff;
  uStack_134 = 0xffff;
  uStack_158 = 0xffffffffffffffff;
  uStack_150 = 0xffffffffffffffff;
  uStack_188 = 0;
  uStack_180 = 0;
  local_178 = 0;
  uStack_170 = 0;
  uStack_168 = 0;
  uStack_160 = 0;
  uStack_148 = 0xffffffffffffffff;
  uStack_1ac = 0;
  uStack_19c = 0;
  uStack_208 = 0;
  uStack_200 = 0;
  uStack_1f8 = 0;
  uStack_1f0 = 0;
  uStack_1e8 = 0;
  uStack_1e0 = 0;
  fStack_1b8 = fVar39;
  fStack_1b4 = fVar37;
  uStack_1b0 = uVar2;
  fStack_1a8 = fVar24;
  fStack_1a4 = fVar37;
  uStack_1a0 = uVar4;
  fStack_194 = fVar38;
  if (bVar13) {
    uStack_18c = 0;
    fStack_198 = fVar24;
    uStack_190 = uVar5;
    cVar8 = FUN_142cce430(&fStack_1b8,&uStack_208,&uStack_128);
    bVar13 = cVar8 == '\0';
    fStack_1b8 = fVar39;
    uStack_1b0 = uVar2;
    if (!bVar13) {
      *param_2 = uStack_208;
      param_2[1] = uStack_200;
      param_2[2] = uStack_1f8;
      param_2[3] = uStack_1f0;
      param_2[4] = uStack_1e8;
      param_2[5] = uStack_1e0;
      param_2[6] = CONCAT44(uStack_1d4,uStack_1d8);
      param_2[7] = CONCAT44(uStack_1cc,CONCAT22(uStack_1ce,uStack_1d0));
      param_2[8] = CONCAT44(uStack_1c4,uStack_1c8);
      param_2[9] = uStack_1c0;
      uStack_108 = uStack_1e8;
      uStack_100 = uStack_1e0;
      iVar11 = ((param_1[1] + -1) * param_5 + param_6) * 2;
    }
  }
  else {
    uStack_18c = 0;
    fStack_198 = fVar39;
    uStack_190 = uVar3;
    cVar8 = FUN_142cce430(&fStack_1b8,&uStack_208,&uStack_128);
    bVar13 = cVar8 == '\0';
    fStack_1b8 = fVar24;
    uStack_1b0 = uVar4;
    if (!bVar13) {
      *param_2 = uStack_208;
      param_2[1] = uStack_200;
      param_2[2] = uStack_1f8;
      param_2[3] = uStack_1f0;
      param_2[4] = uStack_1e8;
      param_2[5] = uStack_1e0;
      param_2[6] = CONCAT44(uStack_1d4,uStack_1d8);
      param_2[7] = CONCAT44(uStack_1cc,CONCAT22(uStack_1ce,uStack_1d0));
      param_2[8] = CONCAT44(uStack_1c4,uStack_1c8);
      param_2[9] = uStack_1c0;
      uStack_108 = uStack_1e8;
      uStack_100 = uStack_1e0;
      iVar11 = ((param_1[1] + -1) * param_5 + param_6) * 2;
    }
  }
  uStack_1ac = 0;
  uStack_148 = 0xffffffffffffffff;
  uStack_138 = 0;
  uStack_13e = 0;
  uStack_140 = 0;
  uStack_1d4 = 0;
  uStack_1cc = 0;
  uStack_1c8 = 0;
  uStack_134 = 0xffff;
  uStack_168 = 0;
  uStack_160 = 0;
  local_178 = 0;
  uStack_170 = 0;
  uStack_188 = 0;
  uStack_180 = 0;
  uStack_150 = 0xffffffffffffffff;
  uStack_158 = 0xffffffffffffffff;
  uStack_13c = 0xffffffff;
  uStack_19c = 0;
  uStack_18c = 0;
  uStack_208 = 0;
  uStack_200 = 0;
  uStack_1f8 = 0;
  uStack_1f0 = 0;
  uStack_1e8 = 0;
  uStack_1e0 = 0;
  uStack_1d8 = 0xffffffff;
  uStack_1d0 = 0xffff;
  fStack_1b4 = fVar37;
  fStack_1a8 = fVar24;
  fStack_1a4 = fVar38;
  uStack_1a0 = uVar5;
  fStack_198 = fVar39;
  fStack_194 = fVar38;
  uStack_190 = uVar3;
  cVar8 = FUN_142cce430(&fStack_1b8,&uStack_208,&uStack_128);
  if (cVar8 == '\0') {
    if (!bVar13) goto LAB_142cd0a4c;
  }
  else {
    *param_2 = uStack_208;
    param_2[1] = uStack_200;
    param_2[2] = uStack_1f8;
    param_2[3] = uStack_1f0;
    param_2[4] = uStack_1e8;
    param_2[5] = uStack_1e0;
    param_2[6] = CONCAT44(uStack_1d4,uStack_1d8);
    param_2[7] = CONCAT44(uStack_1cc,CONCAT22(uStack_1ce,uStack_1d0));
    param_2[8] = CONCAT44(uStack_1c4,uStack_1c8);
    param_2[9] = uStack_1c0;
    uStack_108 = uStack_1e8;
    uStack_100 = uStack_1e0;
    iVar11 = ((param_1[1] + -1) * param_5 + param_6) * 2 + 1;
LAB_142cd0a4c:
    *(undefined2 *)((longlong)param_2 + 0x34) = local_258._4_2_;
    *(int *)(param_2 + 6) = iVar11;
    if (*(code **)(param_1 + 0x10) == (code *)0x0) {
      uVar9 = (undefined2)param_1[0xc];
    }
    else {
      uVar9 = (**(code **)(param_1 + 0x10))(param_1,iVar11,local_258._6_1_);
    }
    *(undefined2 *)((longlong)param_2 + 0x36) = uVar9;
    *(undefined2 *)(param_2 + 7) = 0xffff;
  }
  *(undefined4 *)(param_2 + 8) = 1;
  *(undefined4 *)((longlong)param_2 + 0x3c) = 0;
LAB_142cd0a9b:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_a8 ^ (ulonglong)auStack_278);
}

