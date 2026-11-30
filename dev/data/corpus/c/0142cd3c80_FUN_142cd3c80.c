
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cd3c80(longlong param_1,float *param_2,float *param_3,float *param_4)

{
  float fVar1;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  float fVar9;
  float fVar10;
  float fVar11;
  char cVar12;
  int iVar13;
  int iVar14;
  uint uVar15;
  ulonglong uVar17;
  ulonglong uVar18;
  float *pfVar19;
  int iVar20;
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
  undefined1 auVar35 [16];
  undefined1 auVar36 [16];
  undefined1 auVar37 [16];
  undefined1 auVar38 [16];
  float fVar39;
  float fVar40;
  float fVar41;
  float fVar42;
  float fVar43;
  float fVar44;
  float fVar45;
  float fVar46;
  float fVar47;
  undefined1 auStack_1b8 [32];
  undefined8 uStack_198;
  undefined8 uStack_190;
  undefined8 uStack_188;
  undefined8 uStack_180;
  float fStack_178;
  float fStack_174;
  float fStack_170;
  float fStack_16c;
  undefined8 uStack_168;
  undefined8 uStack_158;
  undefined4 uStack_150;
  undefined1 auStack_148 [16];
  float *pfStack_138;
  float fStack_130;
  undefined1 auStack_128 [16];
  undefined8 uStack_118;
  undefined8 uStack_110;
  undefined8 uStack_108;
  undefined8 uStack_100;
  float fStack_f8;
  float fStack_f4;
  float fStack_f0;
  float fStack_ec;
  float fStack_e8;
  float fStack_e4;
  float fStack_e0;
  float fStack_dc;
  float fStack_d8;
  float fStack_d4;
  float fStack_d0;
  float fStack_cc;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined1 local_b8;
  undefined1 uStack_b7;
  ulonglong local_a8;
  ulonglong uVar16;
  
  local_a8 = _DAT_143ac5f40 ^ (ulonglong)auStack_1b8;
  auVar38 = *(undefined1 (*) [16])(param_3 + 0x14);
  auVar36._4_4_ = -(uint)(auVar38._4_4_ <= 0.005);
  auVar36._0_4_ = -(uint)(auVar38._0_4_ <= 0.005);
  auVar36._8_4_ = -(uint)(auVar38._8_4_ <= 0.005);
  auVar36._12_4_ = -(uint)(auVar38._12_4_ <= 0.005);
  iVar13 = movmskps((int)local_a8,auVar36);
  if ((iVar13 != 0xf) || (param_3[0xe] != 0.0)) {
    uStack_158 = *(undefined8 *)(param_1 + 0x10);
    uStack_118 = *(undefined8 *)param_4;
    uStack_110 = *(undefined8 *)(param_4 + 2);
    uStack_108 = *(undefined8 *)(param_4 + 4);
    uStack_100 = *(undefined8 *)(param_4 + 6);
    fStack_130 = param_3[0xe];
    auStack_148 = _DAT_14311e0c0;
    uStack_150 = *(undefined4 *)(param_1 + 0x30);
    uStack_b7 = 0;
    auStack_128 = maxps(_DAT_14311e0c0,auVar38);
    if (fStack_130 == 0.0) {
      fStack_f8 = 0.0;
      fStack_f4 = 0.0;
      fStack_f0 = 0.0;
      fStack_ec = 0.0;
      fStack_e8 = 0.0;
      fStack_e4 = 0.0;
      fStack_e0 = 0.0;
      fStack_dc = 1.0;
      fStack_130 = 1.4013e-45;
      pfStack_138 = param_3;
    }
    else {
      pfStack_138 = *(float **)(param_3 + 0xc);
      fStack_f8 = *param_3;
      fStack_f4 = param_3[1];
      fStack_f0 = param_3[2];
      fStack_ec = param_3[3];
      fStack_e8 = param_3[0x10];
      fStack_e4 = param_3[0x11];
      fStack_e0 = param_3[0x12];
      fStack_dc = param_3[0x13];
    }
    local_b8 = *(undefined1 *)((longlong)param_3 + 0x72);
    fStack_d8 = param_3[4] - *param_3;
    fStack_d4 = param_3[5] - param_3[1];
    fStack_d0 = param_3[6] - param_3[2];
    fStack_cc = param_3[7] - param_3[3];
    uStack_168 = 0;
    uStack_c8 = *(undefined8 *)(param_3 + 8);
    uStack_c0 = *(undefined8 *)(param_3 + 10);
    uStack_198 = 0;
    uStack_190 = 0;
    uStack_188 = 0;
    uStack_180 = 0;
    fStack_178 = 1.0;
    fStack_174 = 1.0;
    fStack_170 = 1.0;
    fStack_16c = 1.0;
    cVar12 = FUN_142cc9460(&uStack_198,&uStack_158);
    if (cVar12 != '\0') {
      *(undefined8 *)param_2 = uStack_198;
      *(undefined8 *)(param_2 + 2) = uStack_190;
      param_2[8] = fStack_178;
      param_2[9] = fStack_174;
      param_2[10] = fStack_170;
      param_2[0xb] = fStack_16c;
      *(undefined8 *)(param_2 + 4) = uStack_188;
      *(undefined8 *)(param_2 + 6) = uStack_180;
      param_2[0xd] = 0.0;
      param_2[0xc] = -NAN;
      *(undefined2 *)(param_2 + 0xe) = 0xffff;
      param_2[0xf] = 0.0;
      param_2[0x10] = 0.0;
    }
    goto LAB_142cd3ec6;
  }
  fVar43 = param_4[4];
  fVar41 = param_4[5];
  fVar34 = param_4[6];
  fVar39 = param_4[7];
  uVar17 = 0;
  iVar13 = *(int *)(param_1 + 0x34);
  auVar38 = *(undefined1 (*) [16])(param_3 + 8);
  fVar30 = (float)DAT_142f84a00;
  fVar28 = DAT_142f84a00._4_4_;
  fVar31 = DAT_142f84a00._8_4_;
  fVar1 = DAT_142f84a00._12_4_;
  fVar21 = param_3[4];
  fVar22 = param_3[5];
  fVar23 = param_3[6];
  fVar24 = param_3[7];
  fVar26 = *param_3;
  fVar9 = param_3[1];
  fVar10 = param_3[2];
  fVar11 = param_3[3];
  iVar20 = -1;
  fVar25 = fVar26 - *param_4;
  fVar27 = fVar9 - param_4[1];
  fVar29 = fVar10 - param_4[2];
  fVar44 = (fVar34 * fVar27 - fVar29 * fVar41) + fVar39 * fVar25;
  fVar46 = (fVar43 * fVar29 - fVar25 * fVar34) + fVar39 * fVar27;
  fVar47 = (fVar41 * fVar25 - fVar27 * fVar43) + fVar39 * fVar29;
  fVar45 = fVar44 * fVar41 - fVar46 * fVar43;
  fVar46 = fVar46 * fVar34 - fVar47 * fVar41;
  fVar44 = fVar47 * fVar43 - fVar44 * fVar34;
  fVar25 = fVar46 + fVar46 + fVar25;
  fVar27 = fVar44 + fVar44 + fVar27;
  fVar29 = fVar45 + fVar45 + fVar29;
  fVar44 = fVar21 - *param_4;
  fVar45 = fVar22 - param_4[1];
  fVar46 = fVar23 - param_4[2];
  fVar47 = (fVar45 * fVar34 - fVar46 * fVar41) + fVar44 * fVar39;
  fVar40 = (fVar46 * fVar43 - fVar44 * fVar34) + fVar45 * fVar39;
  fVar42 = (fVar44 * fVar41 - fVar45 * fVar43) + fVar46 * fVar39;
  fVar39 = fVar47 * fVar41 - fVar40 * fVar43;
  fVar41 = fVar40 * fVar34 - fVar42 * fVar41;
  fVar43 = fVar42 * fVar43 - fVar47 * fVar34;
  if (iVar13 < 1) {
LAB_142cd3fd6:
    if (*(char *)((longlong)param_3 + 0x72) == '\0') goto LAB_142cd3ec6;
    fVar21 = fVar26 - fVar21;
    fVar22 = fVar9 - fVar22;
    fVar23 = fVar10 - fVar23;
    fVar24 = fVar11 - fVar24;
    fVar30 = fVar21 * fVar21 + fVar22 * fVar22 + fVar23 * fVar23;
    if (1.17549435e-35 < fVar30) {
      fVar30 = 1.0 / SQRT(fVar30);
      fVar21 = fVar21 * fVar30;
      fVar22 = fVar22 * fVar30;
      fVar23 = fVar23 * fVar30;
      fVar24 = fVar24 * fVar30;
    }
    *param_2 = fVar26;
    param_2[1] = fVar9;
    param_2[2] = fVar10;
    param_2[3] = fVar11;
    param_2[4] = fVar21;
    param_2[5] = fVar22;
    param_2[6] = fVar23;
    param_2[7] = fVar24;
    param_2[8] = 0.0;
    param_2[9] = 0.0;
    param_2[10] = 0.0;
    param_2[0xb] = 0.0;
  }
  else {
    pfVar19 = *(float **)(param_1 + 0x18);
    uVar16 = (longlong)iVar13;
    uVar18 = uVar17;
    auVar36 = _DAT_142f84a00;
    do {
      fVar34 = pfVar19[3];
      fVar47 = *pfVar19 * fVar25 + pfVar19[1] * fVar27 + pfVar19[2] * fVar29;
      fVar40 = *pfVar19 * ((fVar41 + fVar41 + fVar44) - fVar25) +
               pfVar19[1] * ((fVar43 + fVar43 + fVar45) - fVar27) +
               pfVar19[2] * ((fVar39 + fVar39 + fVar46) - fVar29);
      fVar42 = fVar34 - fVar47;
      fVar32 = fVar34 - fVar47;
      fVar33 = fVar34 - fVar47;
      fVar34 = fVar34 - fVar47;
      if (1.17549435e-35 < fVar40 * fVar40 + fVar40 * fVar40 + fVar40 * fVar40) {
        auVar3._4_4_ = -(uint)(fVar40 < fVar28);
        auVar3._0_4_ = -(uint)(fVar40 < fVar30);
        auVar3._8_4_ = -(uint)(fVar40 < fVar31);
        auVar3._12_4_ = -(uint)(fVar40 < fVar1);
        iVar14 = movmskps((int)uVar16,auVar3);
        if ((iVar14 == 0xf) &&
           (auVar4._4_4_ = -(uint)(fVar32 < fVar40 * auVar36._4_4_),
           auVar4._0_4_ = -(uint)(fVar42 < fVar40 * auVar36._0_4_),
           auVar4._8_4_ = -(uint)(fVar33 < fVar40 * auVar36._8_4_),
           auVar4._12_4_ = -(uint)(fVar34 < fVar40 * auVar36._12_4_), iVar14 = movmskps(0xf,auVar4),
           iVar14 == 0xf)) {
          auVar35._4_4_ = fVar32;
          auVar35._0_4_ = fVar42;
          auVar35._8_4_ = fVar33;
          auVar35._12_4_ = fVar34;
          auVar7._4_4_ = fVar40;
          auVar7._0_4_ = fVar40;
          auVar7._8_4_ = fVar40;
          auVar7._12_4_ = fVar40;
          auVar36 = divps(auVar35,auVar7);
          iVar14 = 0xf;
          iVar20 = (int)uVar18;
        }
        else {
          auVar5._4_4_ = -(uint)(fVar28 < fVar40);
          auVar5._0_4_ = -(uint)(fVar30 < fVar40);
          auVar5._8_4_ = -(uint)(fVar31 < fVar40);
          auVar5._12_4_ = -(uint)(fVar1 < fVar40);
          iVar14 = movmskps(iVar14,auVar5);
          if ((iVar14 == 0xf) &&
             (auVar6._4_4_ = -(uint)(fVar32 < fVar40 * auVar38._4_4_),
             auVar6._0_4_ = -(uint)(fVar42 < fVar40 * auVar38._0_4_),
             auVar6._8_4_ = -(uint)(fVar33 < fVar40 * auVar38._8_4_),
             auVar6._12_4_ = -(uint)(fVar34 < fVar40 * auVar38._12_4_),
             iVar14 = movmskps(0xf,auVar6), iVar14 == 0xf)) {
            auVar37._4_4_ = fVar32;
            auVar37._0_4_ = fVar42;
            auVar37._8_4_ = fVar33;
            auVar37._12_4_ = fVar34;
            auVar38._4_4_ = fVar40;
            auVar38._0_4_ = fVar40;
            auVar38._8_4_ = fVar40;
            auVar38._12_4_ = fVar40;
            auVar38 = divps(auVar37,auVar38);
          }
        }
      }
      else {
        auVar8._4_4_ = -(uint)(fVar32 < fVar28);
        auVar8._0_4_ = -(uint)(fVar42 < fVar30);
        auVar8._8_4_ = -(uint)(fVar33 < fVar31);
        auVar8._12_4_ = -(uint)(fVar34 < fVar1);
        iVar14 = movmskps((int)uVar16,auVar8);
        if (iVar14 == 0xf) goto LAB_142cd3ec6;
      }
      auVar2._4_4_ = -(uint)(auVar38._4_4_ < auVar36._4_4_);
      auVar2._0_4_ = -(uint)(auVar38._0_4_ < auVar36._0_4_);
      auVar2._8_4_ = -(uint)(auVar38._8_4_ < auVar36._8_4_);
      auVar2._12_4_ = -(uint)(auVar38._12_4_ < auVar36._12_4_);
      uVar15 = movmskps(iVar14,auVar2);
      uVar16 = (ulonglong)uVar15;
      if (uVar15 == 0xf) goto LAB_142cd3ec6;
      uVar18 = (ulonglong)((int)uVar18 + 1);
      uVar17 = uVar17 + 1;
      pfVar19 = pfVar19 + 4;
    } while ((longlong)uVar17 < (longlong)iVar13);
    if (iVar20 < 0) goto LAB_142cd3fd6;
    *(undefined1 (*) [16])(param_2 + 8) = auVar36;
    *param_2 = (fVar21 - fVar26) * auVar36._0_4_ + fVar26;
    param_2[1] = (fVar22 - fVar9) * auVar36._4_4_ + fVar9;
    param_2[2] = (fVar23 - fVar10) * auVar36._8_4_ + fVar10;
    param_2[3] = (fVar24 - fVar11) * auVar36._12_4_ + fVar11;
    fVar30 = param_4[4];
    fVar28 = param_4[5];
    fVar31 = param_4[6];
    fVar1 = param_4[7];
    pfVar19 = (float *)(*(longlong *)(param_1 + 0x18) + (longlong)iVar20 * 0x10);
    fVar43 = *pfVar19;
    fVar41 = pfVar19[1];
    fVar34 = pfVar19[2];
    fVar39 = pfVar19[3];
    fVar21 = fVar1 * fVar43 + (fVar34 * fVar28 - fVar31 * fVar41);
    fVar22 = fVar1 * fVar41 + (fVar43 * fVar31 - fVar30 * fVar34);
    fVar23 = fVar1 * fVar34 + (fVar41 * fVar30 - fVar28 * fVar43);
    fVar24 = fVar1 * fVar39 + (fVar39 * fVar1 - fVar1 * fVar39);
    fVar26 = fVar22 * fVar30 - fVar21 * fVar28;
    fVar28 = fVar23 * fVar28 - fVar22 * fVar31;
    fVar30 = fVar21 * fVar31 - fVar23 * fVar30;
    fVar31 = fVar24 * fVar1 - fVar24 * fVar1;
    param_2[4] = fVar28 + fVar28 + fVar43;
    param_2[5] = fVar30 + fVar30 + fVar41;
    param_2[6] = fVar26 + fVar26 + fVar34;
    param_2[7] = fVar31 + fVar31 + fVar39;
  }
  param_2[0xd] = 0.0;
  param_2[0xc] = -NAN;
  *(undefined2 *)(param_2 + 0xe) = 0xffff;
  param_2[0xf] = 0.0;
  param_2[0x10] = 0.0;
LAB_142cd3ec6:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_a8 ^ (ulonglong)auStack_1b8);
}

