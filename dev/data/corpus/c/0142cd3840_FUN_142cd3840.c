
float * FUN_142cd3840(longlong param_1,float *param_2,float *param_3)

{
  undefined1 auVar1 [16];
  float fVar2;
  int in_EAX;
  float *pfVar3;
  longlong lVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  
  lVar4 = (longlong)*(int *)(param_1 + 0x34);
  fVar6 = -3.4028235e+38;
  fVar7 = -3.4028235e+38;
  fVar8 = -3.4028235e+38;
  fVar9 = -3.4028235e+38;
  fVar10 = 0.0;
  fVar11 = 0.0;
  fVar12 = 0.0;
  fVar13 = 0.0;
  if (0 < lVar4) {
    pfVar3 = *(float **)(param_1 + 0x18);
    do {
      fVar2 = pfVar3[3];
      fVar5 = *pfVar3 * *param_3 + pfVar3[1] * param_3[1] + pfVar3[2] * param_3[2];
      auVar1._4_4_ = -(uint)(fVar7 < fVar5 - fVar2);
      auVar1._0_4_ = -(uint)(fVar6 < fVar5 - fVar2);
      auVar1._8_4_ = -(uint)(fVar8 < fVar5 - fVar2);
      auVar1._12_4_ = -(uint)(fVar9 < fVar5 - fVar2);
      in_EAX = movmskps(in_EAX,auVar1);
      if (in_EAX == 0xf) {
        fVar10 = *pfVar3;
        fVar11 = pfVar3[1];
        fVar12 = pfVar3[2];
        fVar13 = fVar2;
        fVar6 = fVar5 - fVar2;
        fVar7 = fVar5 - fVar2;
        fVar8 = fVar5 - fVar2;
        fVar9 = fVar5 - fVar2;
      }
      pfVar3 = pfVar3 + 4;
      lVar4 = lVar4 + -1;
    } while (lVar4 != 0);
  }
  *param_2 = fVar10;
  param_2[1] = fVar11;
  param_2[2] = fVar12;
  param_2[3] = fVar13;
  return param_2;
}

