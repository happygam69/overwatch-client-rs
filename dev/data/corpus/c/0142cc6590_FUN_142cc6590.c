
undefined8 FUN_142cc6590(float *param_1,float *param_2,float *param_3,float *param_4)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  undefined4 in_EAX;
  int iVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  undefined1 auVar13 [16];
  undefined1 auVar14 [16];
  float fVar15;
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  float fVar21;
  float fVar22;
  float fVar23;
  
  fVar12 = *param_3;
  fVar9 = param_3[1];
  fVar22 = param_3[2];
  fVar23 = param_3[3];
  fVar4 = *param_4;
  fVar5 = param_4[1];
  fVar6 = param_4[2];
  fVar7 = param_4[3];
  fVar19 = param_3[4] - fVar12;
  fVar20 = param_3[5] - fVar9;
  fVar21 = param_3[6] - fVar22;
  auVar13._0_4_ = (fVar4 - fVar12) * fVar19 + (fVar5 - fVar9) * fVar20 + (fVar6 - fVar22) * fVar21;
  auVar13._4_4_ = auVar13._0_4_;
  auVar13._8_4_ = auVar13._0_4_;
  auVar13._12_4_ = auVar13._0_4_;
  auVar14._4_4_ = -(uint)(auVar13._0_4_ <= 0.0);
  auVar14._0_4_ = -(uint)(auVar13._0_4_ <= 0.0);
  auVar14._8_4_ = -(uint)(auVar13._0_4_ <= 0.0);
  auVar14._12_4_ = -(uint)(auVar13._0_4_ <= 0.0);
  iVar8 = movmskps(in_EAX,auVar14);
  fVar15 = fVar12;
  fVar16 = fVar9;
  fVar17 = fVar22;
  fVar18 = fVar23;
  if (iVar8 != 0xf) {
    fVar11 = fVar19 * fVar19 + fVar20 * fVar20 + fVar21 * fVar21;
    auVar1._4_4_ = -(uint)(fVar11 <= auVar13._0_4_);
    auVar1._0_4_ = -(uint)(fVar11 <= auVar13._0_4_);
    auVar1._8_4_ = -(uint)(fVar11 <= auVar13._0_4_);
    auVar1._12_4_ = -(uint)(fVar11 <= auVar13._0_4_);
    iVar8 = movmskps(iVar8,auVar1);
    fVar15 = param_3[4];
    fVar16 = param_3[5];
    fVar17 = param_3[6];
    fVar18 = param_3[7];
    if (iVar8 != 0xf) {
      auVar3._4_4_ = fVar11;
      auVar3._0_4_ = fVar11;
      auVar3._8_4_ = fVar11;
      auVar3._12_4_ = fVar11;
      auVar14 = divps(auVar13,auVar3);
      fVar15 = fVar12 + auVar14._0_4_ * fVar19;
      fVar16 = fVar9 + auVar14._4_4_ * fVar20;
      fVar17 = fVar22 + auVar14._8_4_ * fVar21;
      fVar18 = fVar23 + auVar14._12_4_ * (param_3[7] - fVar23);
    }
  }
  fVar12 = param_3[8];
  fVar22 = fVar4 - fVar15;
  fVar23 = fVar5 - fVar16;
  fVar19 = fVar6 - fVar17;
  fVar9 = param_4[4];
  fVar21 = param_4[4] + fVar12;
  fVar20 = fVar22 * fVar22 + fVar23 * fVar23 + fVar19 * fVar19;
  if (fVar20 <= 1.17549435e-35) {
    *param_1 = fVar15;
    param_1[1] = fVar16;
    param_1[2] = fVar17;
    param_1[3] = fVar18;
    *param_2 = fVar15;
    param_2[1] = fVar16;
    param_2[2] = fVar17;
    param_2[3] = fVar18;
  }
  else {
    fVar11 = SQRT(fVar20);
    fVar10 = 1.0 / fVar11;
    auVar2._4_4_ = -(uint)(fVar21 * fVar21 < fVar20);
    auVar2._0_4_ = -(uint)(fVar21 * fVar21 < fVar20);
    auVar2._8_4_ = -(uint)(fVar21 * fVar21 < fVar20);
    auVar2._12_4_ = -(uint)(fVar21 * fVar21 < fVar20);
    iVar8 = movmskps(iVar8,auVar2);
    fVar22 = fVar10 * fVar22;
    fVar23 = fVar10 * fVar23;
    fVar19 = fVar10 * fVar19;
    fVar10 = fVar10 * (fVar7 - fVar18);
    if (iVar8 == 0xf) {
      fVar20 = fVar11 - fVar21;
      fVar11 = fVar11 - fVar21;
      *param_1 = fVar22 * fVar12 + fVar15;
      param_1[1] = fVar23 * fVar12 + fVar16;
      param_1[2] = fVar19 * fVar12 + fVar17;
      param_1[3] = fVar10 * fVar12 + fVar18;
      *param_2 = fVar4 - fVar22 * fVar9;
      param_2[1] = fVar5 - fVar23 * fVar9;
      param_2[2] = fVar6 - fVar19 * fVar9;
      param_2[3] = fVar7 - fVar10 * fVar9;
      goto LAB_142cc6711;
    }
    fVar12 = fVar12 - param_4[4];
    fVar9 = (fVar12 * fVar22 + fVar4 + fVar15) * 0.5;
    fVar22 = (fVar12 * fVar23 + fVar5 + fVar16) * 0.5;
    fVar23 = (fVar12 * fVar19 + fVar6 + fVar17) * 0.5;
    fVar12 = (fVar12 * fVar10 + fVar7 + fVar18) * 0.5;
    *param_1 = fVar9;
    param_1[1] = fVar22;
    param_1[2] = fVar23;
    param_1[3] = fVar12;
    *param_2 = fVar9;
    param_2[1] = fVar22;
    param_2[2] = fVar23;
    param_2[3] = fVar12;
  }
  fVar20 = 0.0;
  fVar11 = 0.0;
LAB_142cc6711:
  return CONCAT44(fVar11,fVar20);
}

