
undefined1 FUN_142cd38d0(float *param_1,float *param_2,float *param_3)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  undefined4 in_EAX;
  int iVar7;
  int iVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  
  fVar10 = *param_3;
  fVar3 = param_3[1];
  fVar4 = param_3[2];
  fVar11 = fVar10 * *param_1 + fVar3 * param_1[1] + fVar4 * param_1[2];
  fVar9 = param_1[4] * fVar10 + param_1[5] * fVar3 + param_1[6] * fVar4;
  auVar1._4_4_ = -(uint)(fVar11 < fVar9);
  auVar1._0_4_ = -(uint)(fVar11 < fVar9);
  auVar1._8_4_ = -(uint)(fVar11 < fVar9);
  auVar1._12_4_ = -(uint)(fVar11 < fVar9);
  iVar7 = movmskps(in_EAX,auVar1);
  fVar12 = *param_1;
  fVar13 = param_1[1];
  fVar14 = param_1[2];
  fVar15 = param_1[3];
  if (iVar7 == 0xf) {
    fVar11 = fVar9;
    fVar12 = param_1[4];
    fVar13 = param_1[5];
    fVar14 = param_1[6];
    fVar15 = param_1[7];
  }
  fVar9 = param_1[9];
  fVar5 = param_1[10];
  fVar6 = param_1[0xb];
  fVar10 = param_1[8] * fVar10 + fVar9 * fVar3 + fVar5 * fVar4;
  auVar2._4_4_ = -(uint)(fVar11 < fVar10);
  auVar2._0_4_ = -(uint)(fVar11 < fVar10);
  auVar2._8_4_ = -(uint)(fVar11 < fVar10);
  auVar2._12_4_ = -(uint)(fVar11 < fVar10);
  iVar8 = movmskps(iVar7,auVar2);
  if (iVar8 == 0xf) {
    *param_2 = param_1[8];
    param_2[1] = fVar9;
    param_2[2] = fVar5;
    param_2[3] = fVar6;
    return 2;
  }
  *param_2 = fVar12;
  param_2[1] = fVar13;
  param_2[2] = fVar14;
  param_2[3] = fVar15;
  return iVar7 == 0xf;
}

