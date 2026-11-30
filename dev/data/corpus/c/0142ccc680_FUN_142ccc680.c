
void FUN_142ccc680(float *param_1,float *param_2,float *param_3,float *param_4)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  undefined4 in_EAX;
  int iVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar14;
  float fVar15;
  undefined1 in_XMM2 [16];
  undefined1 auVar13 [16];
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  float fVar21;
  
  fVar6 = *param_4 - *param_3;
  fVar8 = param_4[1] - param_3[1];
  fVar10 = param_4[2] - param_3[2];
  fVar11 = param_4[3] - param_3[3];
  fVar9 = param_3[4];
  fVar12 = param_3[5];
  fVar4 = param_3[6];
  fVar5 = param_3[7];
  fVar7 = param_1[4];
  fVar17 = (fVar4 * fVar8 - fVar10 * fVar12) + fVar5 * fVar6;
  fVar19 = (fVar9 * fVar10 - fVar6 * fVar4) + fVar5 * fVar8;
  fVar20 = (fVar12 * fVar6 - fVar8 * fVar9) + fVar5 * fVar10;
  fVar21 = (fVar5 * fVar11 - fVar11 * fVar5) + fVar5 * fVar11;
  fVar18 = fVar17 * fVar12 - fVar19 * fVar9;
  fVar19 = fVar19 * fVar4 - fVar20 * fVar12;
  fVar17 = fVar20 * fVar9 - fVar17 * fVar4;
  fVar20 = fVar21 * fVar5 - fVar21 * fVar5;
  fVar6 = (fVar19 + fVar19 + fVar6) - *param_1;
  fVar8 = (fVar17 + fVar17 + fVar8) - param_1[1];
  fVar10 = (fVar18 + fVar18 + fVar10) - param_1[2];
  fVar17 = fVar6 * fVar6 + fVar8 * fVar8 + fVar10 * fVar10;
  auVar13._4_4_ = -(uint)(1.17549435e-35 < fVar17);
  auVar13._0_4_ = -(uint)(1.17549435e-35 < fVar17);
  auVar13._8_4_ = -(uint)(1.17549435e-35 < fVar17);
  auVar13._12_4_ = -(uint)(1.17549435e-35 < fVar17);
  iVar3 = movmskps(in_EAX,auVar13);
  if (iVar3 == 0xf) {
    auVar1._4_4_ = fVar17;
    auVar1._0_4_ = fVar17;
    auVar1._8_4_ = fVar17;
    auVar1._12_4_ = fVar17;
    auVar13 = rsqrtps(in_XMM2,auVar1);
    fVar18 = auVar13._0_4_;
    fVar19 = auVar13._4_4_;
    fVar21 = auVar13._8_4_;
    fVar14 = auVar13._12_4_;
    fVar6 = ((0.5 - fVar18 * fVar18 * fVar17 * 0.5) * fVar18 + fVar18) * fVar6;
    fVar8 = ((0.5 - fVar19 * fVar19 * fVar17 * 0.5) * fVar19 + fVar19) * fVar8;
    fVar10 = ((0.5 - fVar21 * fVar21 * fVar17 * 0.5) * fVar21 + fVar21) * fVar10;
    fVar11 = ((0.5 - fVar14 * fVar14 * fVar17 * 0.5) * fVar14 + fVar14) *
             ((fVar20 + fVar20 + fVar11) - param_1[3]);
  }
  else {
    fVar6 = 1.0;
    fVar8 = 0.0;
    fVar10 = 0.0;
    fVar11 = 0.0;
  }
  fVar21 = fVar6 * fVar7 + *param_1;
  fVar14 = fVar8 * fVar7 + param_1[1];
  fVar15 = fVar10 * fVar7 + param_1[2];
  fVar16 = fVar11 * fVar7 + param_1[3];
  auVar2._4_4_ = -(uint)(fVar17 <= fVar7 * fVar7);
  auVar2._0_4_ = -(uint)(fVar17 <= fVar7 * fVar7);
  auVar2._8_4_ = -(uint)(fVar17 <= fVar7 * fVar7);
  auVar2._12_4_ = -(uint)(fVar17 <= fVar7 * fVar7);
  iVar3 = movmskps(iVar3,auVar2);
  fVar7 = (fVar15 * fVar12 - fVar14 * fVar4) + fVar21 * fVar5;
  fVar18 = (fVar21 * fVar4 - fVar15 * fVar9) + fVar14 * fVar5;
  fVar19 = (fVar14 * fVar9 - fVar21 * fVar12) + fVar15 * fVar5;
  fVar20 = (fVar16 * fVar5 - fVar16 * fVar5) + fVar16 * fVar5;
  fVar17 = fVar18 * fVar9 - fVar7 * fVar12;
  fVar18 = fVar19 * fVar12 - fVar18 * fVar4;
  fVar4 = fVar7 * fVar4 - fVar19 * fVar9;
  fVar5 = fVar20 * fVar5 - fVar20 * fVar5;
  fVar7 = param_3[1];
  fVar9 = param_3[2];
  fVar12 = param_3[3];
  *param_2 = fVar18 + fVar18 + fVar21 + *param_3;
  param_2[1] = fVar4 + fVar4 + fVar14 + fVar7;
  param_2[2] = fVar17 + fVar17 + fVar15 + fVar9;
  param_2[3] = fVar5 + fVar5 + fVar16 + fVar12;
  fVar7 = param_3[4];
  fVar9 = param_3[5];
  fVar12 = param_3[6];
  fVar4 = param_3[7];
  *(bool *)(param_2 + 8) = iVar3 == 0xf;
  fVar5 = fVar4 * fVar6 + (fVar10 * fVar9 - fVar12 * fVar8);
  fVar17 = fVar4 * fVar8 + (fVar6 * fVar12 - fVar7 * fVar10);
  fVar18 = fVar4 * fVar10 + (fVar8 * fVar7 - fVar9 * fVar6);
  fVar19 = fVar4 * fVar11 + (fVar11 * fVar4 - fVar4 * fVar11);
  fVar20 = fVar17 * fVar7 - fVar5 * fVar9;
  fVar9 = fVar18 * fVar9 - fVar17 * fVar12;
  fVar7 = fVar5 * fVar12 - fVar18 * fVar7;
  fVar12 = fVar19 * fVar4 - fVar19 * fVar4;
  param_2[4] = fVar9 + fVar9 + fVar6;
  param_2[5] = fVar7 + fVar7 + fVar8;
  param_2[6] = fVar20 + fVar20 + fVar10;
  param_2[7] = fVar12 + fVar12 + fVar11;
  return;
}

