
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc6090(float *param_1,float *param_2,float *param_3,float *param_4)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  bool bVar6;
  int iVar7;
  float fVar8;
  float fVar15;
  float fVar16;
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
  undefined1 auVar13 [16];
  undefined1 auVar14 [16];
  undefined1 auVar17 [16];
  float fVar18;
  undefined1 auVar19 [16];
  float fVar20;
  undefined1 auVar21 [16];
  float fVar22;
  float fVar25;
  float fVar26;
  float fVar27;
  undefined1 auVar23 [16];
  undefined1 auVar24 [16];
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
  
  fVar33 = param_3[8];
  fVar15 = *param_4;
  fVar16 = param_4[1];
  fVar27 = param_4[2];
  fVar28 = param_4[3];
  fVar22 = param_4[4] - fVar15;
  fVar25 = param_4[5] - fVar16;
  fVar26 = param_4[6] - fVar27;
  fVar29 = *param_3;
  fVar30 = param_3[1];
  fVar31 = param_3[2];
  fVar32 = param_3[3];
  fVar8 = param_4[8];
  fVar36 = param_3[4] - fVar29;
  fVar37 = param_3[5] - fVar30;
  fVar38 = param_3[6] - fVar31;
  fVar35 = fVar36 * fVar36 + fVar37 * fVar37 + fVar38 * fVar38;
  fVar34 = fVar22 * fVar22 + fVar25 * fVar25 + fVar26 * fVar26;
  fVar18 = fVar35 * fVar35 + fVar35 * fVar35 + fVar35 * fVar35;
  bVar6 = 1.17549435e-35 < fVar34 * fVar34 + fVar34 * fVar34 + fVar34 * fVar34;
  iVar7 = (int)CONCAT71((int7)((ulonglong)&stack0x00000000 >> 8),bVar6);
  if ((1.17549435e-35 < fVar18) || (bVar6)) {
    auVar19._0_4_ =
         (fVar29 - fVar15) * fVar22 + (fVar30 - fVar16) * fVar25 + (fVar31 - fVar27) * fVar26;
    auVar19._4_4_ = auVar19._0_4_;
    auVar19._8_4_ = auVar19._0_4_;
    auVar19._12_4_ = auVar19._0_4_;
    auVar10 = _DAT_142f84a00;
    if (1.17549435e-35 < fVar18) {
      fVar18 = (fVar29 - fVar15) * fVar36 + (fVar30 - fVar16) * fVar37 + (fVar31 - fVar27) * fVar38;
      if (bVar6) {
        fVar20 = fVar22 * fVar36 + fVar25 * fVar37 + fVar26 * fVar38;
        auVar23._0_4_ = fVar34 * fVar35 - fVar20 * fVar20;
        auVar23._4_4_ = fVar34 * fVar35 - fVar20 * fVar20;
        auVar23._8_4_ = fVar34 * fVar35 - fVar20 * fVar20;
        auVar23._12_4_ = fVar34 * fVar35 - fVar20 * fVar20;
        if (1.17549435e-35 <
            auVar23._0_4_ * auVar23._0_4_ + auVar23._4_4_ * auVar23._4_4_ +
            auVar23._8_4_ * auVar23._8_4_) {
          auVar17._0_4_ = fVar20 * auVar19._0_4_ - fVar18 * fVar34;
          auVar17._4_4_ = fVar20 * auVar19._0_4_ - fVar18 * fVar34;
          auVar17._8_4_ = fVar20 * auVar19._0_4_ - fVar18 * fVar34;
          auVar17._12_4_ = fVar20 * auVar19._0_4_ - fVar18 * fVar34;
          auVar10 = divps(auVar17,auVar23);
          auVar10 = minps(auVar10,_DAT_14306ad20);
          auVar10 = maxps(_DAT_142f84a00,auVar10);
        }
        auVar24._0_4_ = fVar20 * auVar10._0_4_ + auVar19._0_4_;
        auVar24._4_4_ = fVar20 * auVar10._4_4_ + auVar19._0_4_;
        auVar24._8_4_ = fVar20 * auVar10._8_4_ + auVar19._0_4_;
        auVar24._12_4_ = fVar20 * auVar10._12_4_ + auVar19._0_4_;
        auVar2._4_4_ = fVar34;
        auVar2._0_4_ = fVar34;
        auVar2._8_4_ = fVar34;
        auVar2._12_4_ = fVar34;
        auVar19 = divps(auVar24,auVar2);
        auVar11._4_4_ = -(uint)(auVar19._4_4_ < DAT_142f84a00._4_4_);
        auVar11._0_4_ = -(uint)(auVar19._0_4_ < (float)DAT_142f84a00);
        auVar11._8_4_ = -(uint)(auVar19._8_4_ < DAT_142f84a00._8_4_);
        auVar11._12_4_ = -(uint)(auVar19._12_4_ < DAT_142f84a00._12_4_);
        iVar7 = movmskps(iVar7,auVar11);
        if (iVar7 == 0xf) {
          auVar12._0_8_ = CONCAT44(fVar18,fVar18) ^ 0x8000000080000000;
          auVar12._8_4_ = -fVar18;
          auVar12._12_4_ = -fVar18;
          auVar4._4_4_ = fVar35;
          auVar4._0_4_ = fVar35;
          auVar4._8_4_ = fVar35;
          auVar4._12_4_ = fVar35;
          auVar10 = divps(auVar12,auVar4);
          auVar10 = minps(auVar10,_DAT_14306ad20);
          auVar10 = maxps(_DAT_142f84a00,auVar10);
          iVar7 = 0xf;
          auVar19 = _DAT_142f84a00;
        }
        else {
          auVar13._4_4_ = -(uint)(DAT_14306ad20._4_4_ < auVar19._4_4_);
          auVar13._0_4_ = -(uint)((float)DAT_14306ad20 < auVar19._0_4_);
          auVar13._8_4_ = -(uint)(DAT_14306ad20._8_4_ < auVar19._8_4_);
          auVar13._12_4_ = -(uint)(DAT_14306ad20._12_4_ < auVar19._12_4_);
          iVar7 = movmskps(iVar7,auVar13);
          if (iVar7 == 0xf) {
            auVar21._0_4_ = fVar20 - fVar18;
            auVar21._4_4_ = fVar20 - fVar18;
            auVar21._8_4_ = fVar20 - fVar18;
            auVar21._12_4_ = fVar20 - fVar18;
            auVar5._4_4_ = fVar35;
            auVar5._0_4_ = fVar35;
            auVar5._8_4_ = fVar35;
            auVar5._12_4_ = fVar35;
            auVar10 = divps(auVar21,auVar5);
            auVar10 = minps(auVar10,_DAT_14306ad20);
            auVar10 = maxps(_DAT_142f84a00,auVar10);
            auVar19 = _DAT_14306ad20;
          }
        }
      }
      else {
        auVar9._0_8_ = CONCAT44(fVar18,fVar18) ^ 0x8000000080000000;
        auVar9._8_4_ = -fVar18;
        auVar9._12_4_ = -fVar18;
        auVar3._4_4_ = fVar35;
        auVar3._0_4_ = fVar35;
        auVar3._8_4_ = fVar35;
        auVar3._12_4_ = fVar35;
        auVar10 = divps(auVar9,auVar3);
        auVar10 = minps(auVar10,_DAT_14306ad20);
        auVar10 = maxps(_DAT_142f84a00,auVar10);
        auVar19 = _DAT_142f84a00;
      }
    }
    else {
      auVar1._4_4_ = fVar34;
      auVar1._0_4_ = fVar34;
      auVar1._8_4_ = fVar34;
      auVar1._12_4_ = fVar34;
      auVar19 = divps(auVar19,auVar1);
      auVar19 = minps(auVar19,_DAT_14306ad20);
      auVar19 = maxps(_DAT_142f84a00,auVar19);
    }
    fVar15 = auVar19._0_4_ * fVar22 + fVar15;
    fVar16 = auVar19._4_4_ * fVar25 + fVar16;
    fVar27 = auVar19._8_4_ * fVar26 + fVar27;
    fVar28 = auVar19._12_4_ * (param_4[7] - fVar28) + fVar28;
    fVar29 = auVar10._0_4_ * fVar36 + fVar29;
    fVar30 = auVar10._4_4_ * fVar37 + fVar30;
    fVar31 = auVar10._8_4_ * fVar38 + fVar31;
    fVar32 = auVar10._12_4_ * (param_3[7] - fVar32) + fVar32;
    fVar34 = fVar33 + fVar8;
    fVar18 = fVar15 - fVar29;
    fVar22 = fVar16 - fVar30;
    fVar25 = fVar27 - fVar31;
    fVar26 = fVar18 * fVar18 + fVar22 * fVar22 + fVar25 * fVar25;
    if (fVar26 <= 1.17549435e-35) {
      *param_1 = fVar29;
      param_1[1] = fVar30;
      param_1[2] = fVar31;
      param_1[3] = fVar32;
      *param_2 = fVar29;
      param_2[1] = fVar30;
      param_2[2] = fVar31;
      param_2[3] = fVar32;
    }
    else {
      fVar35 = 1.0 / SQRT(fVar26);
      auVar14._4_4_ = -(uint)(fVar34 * fVar34 < fVar26);
      auVar14._0_4_ = -(uint)(fVar34 * fVar34 < fVar26);
      auVar14._8_4_ = -(uint)(fVar34 * fVar34 < fVar26);
      auVar14._12_4_ = -(uint)(fVar34 * fVar34 < fVar26);
      iVar7 = movmskps(iVar7,auVar14);
      fVar18 = fVar35 * fVar18;
      fVar22 = fVar35 * fVar22;
      fVar25 = fVar35 * fVar25;
      fVar35 = fVar35 * (fVar28 - fVar32);
      if (iVar7 == 0xf) {
        *param_1 = fVar18 * fVar33 + fVar29;
        param_1[1] = fVar22 * fVar33 + fVar30;
        param_1[2] = fVar25 * fVar33 + fVar31;
        param_1[3] = fVar35 * fVar33 + fVar32;
        *param_2 = fVar15 - fVar18 * fVar8;
        param_2[1] = fVar16 - fVar22 * fVar8;
        param_2[2] = fVar27 - fVar25 * fVar8;
        param_2[3] = fVar28 - fVar35 * fVar8;
      }
      else {
        fVar33 = fVar33 - fVar8;
        fVar8 = (fVar33 * fVar18 + fVar15 + fVar29) * 0.5;
        fVar15 = (fVar33 * fVar22 + fVar16 + fVar30) * 0.5;
        fVar16 = (fVar33 * fVar25 + fVar27 + fVar31) * 0.5;
        fVar33 = (fVar33 * fVar35 + fVar28 + fVar32) * 0.5;
        *param_1 = fVar8;
        param_1[1] = fVar15;
        param_1[2] = fVar16;
        param_1[3] = fVar33;
        *param_2 = fVar8;
        param_2[1] = fVar15;
        param_2[2] = fVar16;
        param_2[3] = fVar33;
      }
    }
  }
  else {
    fVar18 = fVar15 - fVar29;
    fVar22 = fVar16 - fVar30;
    fVar25 = fVar27 - fVar31;
    fVar34 = fVar33 + fVar8;
    fVar26 = fVar18 * fVar18 + fVar22 * fVar22 + fVar25 * fVar25;
    if (fVar26 <= 1.17549435e-35) {
      *param_1 = fVar29;
      param_1[1] = fVar30;
      param_1[2] = fVar31;
      param_1[3] = fVar32;
      *param_2 = fVar29;
      param_2[1] = fVar30;
      param_2[2] = fVar31;
      param_2[3] = fVar32;
    }
    else {
      fVar35 = 1.0 / SQRT(fVar26);
      auVar10._4_4_ = -(uint)(fVar34 * fVar34 < fVar26);
      auVar10._0_4_ = -(uint)(fVar34 * fVar34 < fVar26);
      auVar10._8_4_ = -(uint)(fVar34 * fVar34 < fVar26);
      auVar10._12_4_ = -(uint)(fVar34 * fVar34 < fVar26);
      iVar7 = movmskps(iVar7,auVar10);
      fVar18 = fVar35 * fVar18;
      fVar22 = fVar35 * fVar22;
      fVar25 = fVar35 * fVar25;
      fVar35 = fVar35 * (fVar28 - fVar32);
      if (iVar7 == 0xf) {
        *param_1 = fVar18 * fVar33 + fVar29;
        param_1[1] = fVar22 * fVar33 + fVar30;
        param_1[2] = fVar25 * fVar33 + fVar31;
        param_1[3] = fVar35 * fVar33 + fVar32;
        *param_2 = fVar15 - fVar18 * fVar8;
        param_2[1] = fVar16 - fVar22 * fVar8;
        param_2[2] = fVar27 - fVar25 * fVar8;
        param_2[3] = fVar28 - fVar35 * fVar8;
      }
      else {
        fVar33 = fVar33 - fVar8;
        fVar8 = (fVar33 * fVar18 + fVar15 + fVar29) * 0.5;
        fVar15 = (fVar33 * fVar22 + fVar16 + fVar30) * 0.5;
        fVar16 = (fVar33 * fVar25 + fVar27 + fVar31) * 0.5;
        fVar33 = (fVar33 * fVar35 + fVar28 + fVar32) * 0.5;
        *param_1 = fVar8;
        param_1[1] = fVar15;
        param_1[2] = fVar16;
        param_1[3] = fVar33;
        *param_2 = fVar8;
        param_2[1] = fVar15;
        param_2[2] = fVar16;
        param_2[3] = fVar33;
      }
    }
  }
  return;
}

