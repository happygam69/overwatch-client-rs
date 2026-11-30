
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cced90(float *param_1,float *param_2,float *param_3)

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
  float fVar12;
  float fVar13;
  float fVar14;
  undefined1 auVar15 [16];
  undefined1 auVar16 [16];
  undefined1 auVar17 [16];
  undefined1 auVar18 [16];
  undefined1 auVar19 [16];
  undefined1 auVar20 [16];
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
  float fVar37;
  float fVar38;
  float fVar39;
  float fVar40;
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
  undefined8 uStack_118;
  undefined8 uStack_110;
  undefined4 uStack_108;
  undefined4 uStack_104;
  undefined4 uStack_100;
  undefined4 uStack_fc;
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
  auVar18 = *(undefined1 (*) [16])(param_3 + 0x14);
  auVar17._4_4_ = -(uint)(auVar18._4_4_ <= 0.005);
  auVar17._0_4_ = -(uint)(auVar18._0_4_ <= 0.005);
  auVar17._8_4_ = -(uint)(auVar18._8_4_ <= 0.005);
  auVar17._12_4_ = -(uint)(auVar18._12_4_ <= 0.005);
  iVar7 = movmskps((int)local_a8,auVar17);
  if (iVar7 == 0xf) {
    fVar12 = *param_3;
    fVar2 = param_3[1];
    fVar3 = param_3[2];
    fVar4 = param_3[3];
    fVar5 = param_3[7];
    fVar21 = param_1[8] - fVar12;
    fVar22 = param_1[9] - fVar2;
    fVar23 = param_1[10] - fVar3;
    fVar32 = *param_1;
    fVar33 = param_1[1];
    fVar34 = param_1[2];
    fVar35 = param_3[4] - fVar12;
    fVar36 = param_3[5] - fVar2;
    fVar37 = param_3[6] - fVar3;
    fVar38 = fVar32 - fVar12;
    fVar39 = fVar33 - fVar2;
    fVar40 = fVar34 - fVar3;
    fVar26 = param_1[4] - fVar12;
    fVar27 = param_1[5] - fVar2;
    fVar28 = param_1[6] - fVar3;
    fVar11 = (fVar22 * fVar28 - fVar23 * fVar27) * fVar35;
    fVar13 = (fVar23 * fVar26 - fVar21 * fVar28) * fVar36;
    fVar14 = (fVar21 * fVar27 - fVar22 * fVar26) * fVar37;
    fVar29 = fVar13 + fVar11 + fVar14;
    fVar30 = fVar13 + fVar11 + fVar14;
    fVar31 = fVar13 + fVar11 + fVar14;
    fVar14 = fVar13 + fVar11 + fVar14;
    fVar11 = (fVar39 * fVar23 - fVar40 * fVar22) * fVar35;
    fVar13 = (fVar40 * fVar21 - fVar38 * fVar23) * fVar36;
    fVar21 = (fVar38 * fVar22 - fVar39 * fVar21) * fVar37;
    fVar24 = (fVar40 * fVar27 - fVar39 * fVar28) * fVar35;
    fVar25 = (fVar38 * fVar28 - fVar40 * fVar26) * fVar36;
    fVar23 = (fVar39 * fVar26 - fVar38 * fVar27) * fVar37;
    fVar26 = fVar13 + fVar11 + fVar21;
    fVar27 = fVar13 + fVar11 + fVar21;
    fVar28 = fVar13 + fVar11 + fVar21;
    fVar21 = fVar13 + fVar11 + fVar21;
    fVar11 = fVar25 + fVar24 + fVar23;
    fVar13 = fVar25 + fVar24 + fVar23;
    fVar22 = fVar25 + fVar24 + fVar23;
    fVar23 = fVar25 + fVar24 + fVar23;
    auVar8._0_4_ = fVar11 * fVar26;
    auVar8._4_4_ = fVar13 * fVar27;
    auVar8._8_4_ = fVar22 * fVar28;
    auVar8._12_4_ = fVar23 * fVar21;
    auVar16._0_4_ = fVar26 * fVar29;
    auVar16._4_4_ = fVar27 * fVar30;
    auVar16._8_4_ = fVar28 * fVar31;
    auVar16._12_4_ = fVar21 * fVar14;
    auVar17 = minps(auVar16,auVar8);
    auVar18._4_4_ = fVar13 * fVar30;
    auVar18._0_4_ = fVar11 * fVar29;
    auVar18._8_4_ = fVar22 * fVar31;
    auVar18._12_4_ = fVar23 * fVar14;
    auVar18 = minps(auVar17,auVar18);
    auVar19._4_4_ = -(uint)(auVar18._4_4_ < 0.0);
    auVar19._0_4_ = -(uint)(auVar18._0_4_ < 0.0);
    auVar19._8_4_ = -(uint)(auVar18._8_4_ < 0.0);
    auVar19._12_4_ = -(uint)(auVar18._12_4_ < 0.0);
    iVar7 = movmskps(0xf,auVar19);
    if (iVar7 != 0xf) {
      fVar14 = param_1[8] - fVar32;
      fVar21 = param_1[9] - fVar33;
      fVar22 = param_1[10] - fVar34;
      fVar23 = param_1[0xb] - param_1[3];
      fVar32 = param_1[4] - fVar32;
      fVar33 = param_1[5] - fVar33;
      fVar34 = param_1[6] - fVar34;
      fVar13 = param_1[7] - param_1[3];
      fVar11 = fVar21 * fVar32 - fVar33 * fVar14;
      fVar33 = fVar22 * fVar33 - fVar34 * fVar21;
      fVar34 = fVar14 * fVar34 - fVar32 * fVar22;
      fVar32 = fVar33 * fVar35 + fVar34 * fVar36 + fVar11 * fVar37;
      auVar20._0_8_ = CONCAT44(fVar32,fVar32) ^ 0x8000000080000000;
      auVar20._8_4_ = -fVar32;
      auVar20._12_4_ = -fVar32;
      auVar9._4_4_ = -(uint)(ABS(-fVar32) < 1.1920929e-07);
      auVar9._0_4_ = -(uint)(ABS(-fVar32) < 1.1920929e-07);
      auVar9._8_4_ = -(uint)(ABS(auVar20._8_4_) < 1.1920929e-07);
      auVar9._12_4_ = -(uint)(ABS(auVar20._12_4_) < 1.1920929e-07);
      iVar7 = movmskps(iVar7,auVar9);
      if (iVar7 != 0xf) {
        fVar32 = fVar33 * fVar38 + fVar34 * fVar39 + fVar11 * fVar40;
        auVar15._0_8_ = CONCAT44(fVar32,fVar32) ^ 0x8000000080000000;
        auVar15._8_4_ = -fVar32;
        auVar15._12_4_ = -fVar32;
        auVar18 = divps(auVar15,auVar20);
        fVar32 = auVar18._0_4_;
        fVar14 = auVar18._4_4_;
        fVar21 = auVar18._8_4_;
        fVar22 = auVar18._12_4_;
        auVar1._4_4_ = -(uint)(0.0 <= fVar14);
        auVar1._0_4_ = -(uint)(0.0 <= fVar32);
        auVar1._8_4_ = -(uint)(0.0 <= fVar21);
        auVar1._12_4_ = -(uint)(0.0 <= fVar22);
        iVar7 = movmskps(iVar7,auVar1);
        if ((iVar7 == 0xf) &&
           (auVar10._4_4_ = -(uint)(fVar14 <= param_3[9]),
           auVar10._0_4_ = -(uint)(fVar32 <= param_3[8]),
           auVar10._8_4_ = -(uint)(fVar21 <= param_3[10]),
           auVar10._12_4_ = -(uint)(fVar22 <= param_3[0xb]), iVar7 = movmskps(0xf,auVar10),
           iVar7 == 0xf)) {
          *(undefined1 (*) [16])(param_2 + 8) = auVar18;
          *param_2 = fVar32 * fVar35 + fVar12;
          param_2[1] = fVar14 * fVar36 + fVar2;
          param_2[2] = fVar21 * fVar37 + fVar3;
          param_2[3] = fVar22 * (fVar5 - fVar4) + fVar4;
          fVar12 = 1.0 / SQRT(fVar33 * fVar33 + fVar34 * fVar34 + fVar11 * fVar11);
          param_2[4] = fVar12 * fVar33;
          param_2[5] = fVar12 * fVar34;
          param_2[6] = fVar12 * fVar11;
          param_2[7] = fVar12 * (fVar23 * fVar13 - fVar13 * fVar23);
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
    auStack_128 = maxps(_DAT_14311e0c0,auVar18);
    fStack_130 = param_3[0xe];
    uStack_b7 = 0;
    uStack_150 = 3;
    uStack_118 = 0;
    uStack_110 = 0;
    uStack_108 = 0;
    uStack_104 = 0;
    uStack_100 = 0;
    uStack_fc = 0x3f800000;
    if (fStack_130 == 0.0) {
      uStack_e8 = 0;
      uStack_e0 = 0x3f80000000000000;
      fStack_130 = 1.4013e-45;
      uStack_f8 = 0;
      uStack_f0 = 0;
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
    uStack_198 = 0;
    uStack_190 = 0;
    uStack_188 = 0;
    uStack_180 = 0;
    uStack_c8 = *(undefined8 *)(param_3 + 8);
    uStack_c0 = *(undefined8 *)(param_3 + 10);
    uStack_178 = 0x3f8000003f800000;
    uStack_170 = 0x3f8000003f800000;
    uStack_168 = 0;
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

