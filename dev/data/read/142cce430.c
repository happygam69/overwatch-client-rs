
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cce430(float *param_1,float *param_2,float *param_3)

{
  undefined1 auVar1 [16];
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  char cVar6;
  int iVar7;
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  float fVar11;
  undefined1 auVar12 [16];
  undefined1 auVar13 [16];
  float fVar14;
  float fVar19;
  float fVar20;
  undefined1 auVar15 [16];
  undefined1 auVar16 [16];
  undefined1 auVar17 [16];
  undefined1 auVar18 [16];
  float fVar21;
  float fVar22;
  float fVar23;
  float fVar24;
  float fVar25;
  float fVar26;
  float fVar27;
  float fVar28;
  float fVar29;
  float fVar30;
  float fVar31;
  float fVar32;
  float fVar33;
  float fVar34;
  float fVar35;
  float fVar36;
  undefined1 auStack_1b8 [32];
  undefined8 uStack_198;
  undefined8 uStack_190;
  undefined8 uStack_188;
  undefined8 uStack_180;
  undefined8 uStack_178;
  undefined8 uStack_170;
  undefined8 uStack_168;
  float *pfStack_158;
  undefined4 uStack_150;
  undefined1 auStack_148 [16];
  float *pfStack_138;
  float fStack_130;
  undefined1 auStack_128 [16];
  undefined4 uStack_118;
  undefined4 uStack_114;
  undefined4 uStack_110;
  undefined4 uStack_10c;
  undefined8 uStack_108;
  undefined8 uStack_100;
  undefined8 uStack_f8;
  undefined8 uStack_f0;
  undefined8 uStack_e8;
  undefined8 uStack_e0;
  float fStack_d8;
  float fStack_d4;
  float fStack_d0;
  float fStack_cc;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined1 local_b8;
  undefined1 uStack_b7;
  ulonglong local_a8;
  
  local_a8 = _DAT_143ac5f40 ^ (ulonglong)auStack_1b8;
  auVar16 = *(undefined1 (*) [16])(param_3 + 0x14);
  auVar8._4_4_ = -(uint)(auVar16._4_4_ <= 0.005);
  auVar8._0_4_ = -(uint)(auVar16._0_4_ <= 0.005);
  auVar8._8_4_ = -(uint)(auVar16._8_4_ <= 0.005);
  auVar8._12_4_ = -(uint)(auVar16._12_4_ <= 0.005);
  iVar7 = movmskps((int)local_a8,auVar8);
  if ((iVar7 == 0xf) && (param_3[0xe] == 0.0)) {
    fVar11 = *param_3;
    fVar2 = param_3[1];
    fVar3 = param_3[2];
    fVar4 = param_3[3];
    fVar28 = *param_1;
    fVar29 = param_1[1];
    fVar30 = param_1[2];
    fVar14 = param_1[8] - fVar11;
    fVar19 = param_1[9] - fVar2;
    fVar20 = param_1[10] - fVar3;
    fVar5 = param_3[7];
    fVar22 = param_1[4] - fVar11;
    fVar23 = param_1[5] - fVar2;
    fVar24 = param_1[6] - fVar3;
    fVar31 = param_3[4] - fVar11;
    fVar32 = param_3[5] - fVar2;
    fVar33 = param_3[6] - fVar3;
    fVar34 = fVar28 - fVar11;
    fVar35 = fVar29 - fVar2;
    fVar36 = fVar30 - fVar3;
    fVar25 = (fVar19 * fVar24 - fVar20 * fVar23) * fVar31;
    fVar26 = (fVar20 * fVar22 - fVar14 * fVar24) * fVar32;
    fVar27 = (fVar14 * fVar23 - fVar19 * fVar22) * fVar33;
    fVar21 = (fVar35 * fVar20 - fVar36 * fVar19) * fVar31;
    fVar20 = (fVar36 * fVar14 - fVar34 * fVar20) * fVar32;
    fVar14 = (fVar34 * fVar19 - fVar35 * fVar14) * fVar33;
    fVar19 = (fVar36 * fVar23 - fVar35 * fVar24) * fVar31;
    fVar24 = (fVar34 * fVar24 - fVar36 * fVar22) * fVar32;
    fVar22 = (fVar35 * fVar22 - fVar34 * fVar23) * fVar33;
    auVar15._0_4_ = fVar26 + fVar25 + fVar27;
    auVar15._4_4_ = fVar26 + fVar25 + fVar27;
    auVar15._8_4_ = fVar26 + fVar25 + fVar27;
    auVar15._12_4_ = fVar26 + fVar25 + fVar27;
    auVar12._0_4_ = fVar24 + fVar19 + fVar22;
    auVar12._4_4_ = fVar24 + fVar19 + fVar22;
    auVar12._8_4_ = fVar24 + fVar19 + fVar22;
    auVar12._12_4_ = fVar24 + fVar19 + fVar22;
    auVar16._4_4_ = fVar20 + fVar21 + fVar14;
    auVar16._0_4_ = fVar20 + fVar21 + fVar14;
    auVar16._8_4_ = fVar20 + fVar21 + fVar14;
    auVar16._12_4_ = fVar20 + fVar21 + fVar14;
    auVar16 = minps(auVar15,auVar16);
    auVar16 = minps(auVar16,auVar12);
    auVar17._4_4_ = -(uint)(auVar16._4_4_ < 0.0);
    auVar17._0_4_ = -(uint)(auVar16._0_4_ < 0.0);
    auVar17._8_4_ = -(uint)(auVar16._8_4_ < 0.0);
    auVar17._12_4_ = -(uint)(auVar16._12_4_ < 0.0);
    iVar7 = movmskps(0xf,auVar17);
    if (iVar7 != 0xf) {
      fVar20 = param_1[8] - fVar28;
      fVar21 = param_1[9] - fVar29;
      fVar22 = param_1[10] - fVar30;
      fVar23 = param_1[0xb] - param_1[3];
      fVar28 = param_1[4] - fVar28;
      fVar29 = param_1[5] - fVar29;
      fVar30 = param_1[6] - fVar30;
      fVar19 = param_1[7] - param_1[3];
      fVar14 = fVar21 * fVar28 - fVar29 * fVar20;
      fVar29 = fVar22 * fVar29 - fVar30 * fVar21;
      fVar30 = fVar20 * fVar30 - fVar28 * fVar22;
      fVar28 = fVar29 * fVar31 + fVar30 * fVar32 + fVar14 * fVar33;
      auVar18._0_8_ = CONCAT44(fVar28,fVar28) ^ 0x8000000080000000;
      auVar18._8_4_ = -fVar28;
      auVar18._12_4_ = -fVar28;
      auVar9._4_4_ = -(uint)(-fVar28 < 1.1920929e-07);
      auVar9._0_4_ = -(uint)(-fVar28 < 1.1920929e-07);
      auVar9._8_4_ = -(uint)(auVar18._8_4_ < 1.1920929e-07);
      auVar9._12_4_ = -(uint)(auVar18._12_4_ < 1.1920929e-07);
      iVar7 = movmskps(iVar7,auVar9);
      if (iVar7 != 0xf) {
        fVar28 = fVar29 * fVar34 + fVar30 * fVar35 + fVar14 * fVar36;
        auVar13._0_8_ = CONCAT44(fVar28,fVar28) ^ 0x8000000080000000;
        auVar13._8_4_ = -fVar28;
        auVar13._12_4_ = -fVar28;
        auVar16 = divps(auVar13,auVar18);
        fVar28 = auVar16._0_4_;
        fVar20 = auVar16._4_4_;
        fVar21 = auVar16._8_4_;
        fVar22 = auVar16._12_4_;
        auVar1._4_4_ = -(uint)(0.0 <= fVar20);
        auVar1._0_4_ = -(uint)(0.0 <= fVar28);
        auVar1._8_4_ = -(uint)(0.0 <= fVar21);
        auVar1._12_4_ = -(uint)(0.0 <= fVar22);
        iVar7 = movmskps(iVar7,auVar1);
        if ((iVar7 == 0xf) &&
           (auVar10._4_4_ = -(uint)(fVar20 <= param_3[9]),
           auVar10._0_4_ = -(uint)(fVar28 <= param_3[8]),
           auVar10._8_4_ = -(uint)(fVar21 <= param_3[10]),
           auVar10._12_4_ = -(uint)(fVar22 <= param_3[0xb]), iVar7 = movmskps(0xf,auVar10),
           iVar7 == 0xf)) {
          *(undefined1 (*) [16])(param_2 + 8) = auVar16;
          *param_2 = fVar28 * fVar31 + fVar11;
          param_2[1] = fVar20 * fVar32 + fVar2;
          param_2[2] = fVar21 * fVar33 + fVar3;
          param_2[3] = fVar22 * (fVar5 - fVar4) + fVar4;
          fVar11 = 1.0 / SQRT(fVar29 * fVar29 + fVar30 * fVar30 + fVar14 * fVar14);
          param_2[4] = fVar11 * fVar29;
          param_2[5] = fVar11 * fVar30;
          param_2[6] = fVar11 * fVar14;
          param_2[7] = fVar11 * (fVar23 * fVar19 - fVar19 * fVar23);
          *(undefined2 *)((longlong)param_2 + 0x36) = *(undefined2 *)((longlong)param_1 + 0x82);
          *(undefined2 *)(param_2 + 0xd) = *(undefined2 *)(param_1 + 0x20);
          param_2[0xc] = -NAN;
          *(undefined2 *)(param_2 + 0xe) = 0xffff;
          param_2[0xf] = 0.0;
          param_2[0x10] = 0.0;
        }
      }
    }
  }
  else {
    auStack_148 = _DAT_14311e0c0;
    auStack_128 = maxps(_DAT_14311e0c0,auVar16);
    fStack_130 = param_3[0xe];
    uStack_b7 = 0;
    uStack_150 = 3;
    uStack_118 = 0;
    uStack_114 = 0;
    uStack_110 = 0;
    uStack_10c = 0;
    uStack_108 = 0;
    uStack_100 = 0x3f80000000000000;
    if (fStack_130 == 0.0) {
      fStack_130 = 1.4013e-45;
      uStack_f8 = 0;
      uStack_f0 = 0;
      uStack_e8 = 0;
      uStack_e0 = 0x3f80000000000000;
      pfStack_138 = param_3;
    }
    else {
      pfStack_138 = *(float **)(param_3 + 0xc);
      uStack_f8 = *(undefined8 *)param_3;
      uStack_f0 = *(undefined8 *)(param_3 + 2);
      uStack_e8 = *(undefined8 *)(param_3 + 0x10);
      uStack_e0 = *(undefined8 *)(param_3 + 0x12);
    }
    fStack_d8 = param_3[4] - *param_3;
    fStack_d4 = param_3[5] - param_3[1];
    fStack_d0 = param_3[6] - param_3[2];
    fStack_cc = param_3[7] - param_3[3];
    local_b8 = *(undefined1 *)((longlong)param_3 + 0x72);
    uStack_168 = 0;
    uStack_c8 = *(undefined8 *)(param_3 + 8);
    uStack_c0 = *(undefined8 *)(param_3 + 10);
    uStack_198 = 0;
    uStack_190 = 0;
    uStack_188 = 0;
    uStack_180 = 0;
    uStack_178 = 0x3f8000003f800000;
    uStack_170 = 0x3f8000003f800000;
    pfStack_158 = param_1;
    cVar6 = FUN_142cc9460(&uStack_198,&pfStack_158);
    if (cVar6 != '\0') {
      *(undefined8 *)param_2 = uStack_198;
      *(undefined8 *)(param_2 + 2) = uStack_190;
      param_2[0xc] = -NAN;
      *(undefined2 *)(param_2 + 0xe) = 0xffff;
      *(undefined8 *)(param_2 + 8) = uStack_178;
      *(undefined8 *)(param_2 + 10) = uStack_170;
      *(undefined8 *)(param_2 + 4) = uStack_188;
      *(undefined8 *)(param_2 + 6) = uStack_180;
      param_2[0xd] = 0.0;
      param_2[0xf] = 0.0;
      param_2[0x10] = 0.0;
    }
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_a8 ^ (ulonglong)auStack_1b8);
}

