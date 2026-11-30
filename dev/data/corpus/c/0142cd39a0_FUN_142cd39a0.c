
int FUN_142cd39a0(longlong param_1,float *param_2,float *param_3)

{
  float *pfVar1;
  undefined1 auVar2 [16];
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  int in_EAX;
  int iVar7;
  int iVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  
  pfVar1 = *(float **)(param_1 + 0x10);
  iVar8 = 0;
  fVar14 = 0.0;
  fVar15 = 0.0;
  fVar16 = 0.0;
  fVar17 = 0.0;
  iVar7 = 1;
  fVar3 = *pfVar1;
  fVar4 = pfVar1[1];
  fVar5 = pfVar1[2];
  fVar13 = pfVar1[3];
  if (1 < *(int *)(param_1 + 0x30)) {
    fVar10 = fVar3;
    fVar11 = fVar4;
    fVar12 = fVar5;
    do {
      fVar6 = pfVar1[4];
      fVar9 = (fVar6 - fVar3) * *param_3 + (pfVar1[5] - fVar4) * param_3[1] +
              (pfVar1[6] - fVar5) * param_3[2];
      auVar2._4_4_ = -(uint)(fVar15 < fVar9);
      auVar2._0_4_ = -(uint)(fVar14 < fVar9);
      auVar2._8_4_ = -(uint)(fVar16 < fVar9);
      auVar2._12_4_ = -(uint)(fVar17 < fVar9);
      in_EAX = movmskps(in_EAX,auVar2);
      if (in_EAX == 0xf) {
        fVar10 = fVar6;
        fVar11 = pfVar1[5];
        fVar12 = pfVar1[6];
        fVar13 = pfVar1[7];
        fVar14 = fVar9;
        fVar15 = fVar9;
        fVar16 = fVar9;
        fVar17 = fVar9;
        iVar8 = iVar7;
      }
      iVar7 = iVar7 + 1;
      pfVar1 = pfVar1 + 4;
    } while (iVar7 < *(int *)(param_1 + 0x30));
    *param_2 = fVar10;
    param_2[1] = fVar11;
    param_2[2] = fVar12;
    param_2[3] = fVar13;
    return iVar8;
  }
  *param_2 = fVar3;
  param_2[1] = fVar4;
  param_2[2] = fVar5;
  param_2[3] = fVar13;
  return 0;
}

