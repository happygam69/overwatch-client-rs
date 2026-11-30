
undefined8 FUN_142cd26e0(float *param_1)

{
  float *pfVar1;
  float *pfVar2;
  float *pfVar3;
  float *pfVar4;
  uint uVar5;
  longlong lVar6;
  float *pfVar7;
  ulonglong uVar8;
  int iVar9;
  longlong lVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  
  fVar12 = param_1[0xd];
  lVar6 = 0;
  iVar9 = 0;
  fVar11 = 3.4028235e+38;
  fVar13 = 0.0;
  if ((int)fVar12 < 4) {
    if ((int)fVar12 < 1) goto LAB_142cd285e;
    fVar14 = *param_1;
    fVar15 = param_1[1];
    fVar16 = param_1[2];
    lVar10 = *(longlong *)(param_1 + 6);
  }
  else {
    lVar10 = *(longlong *)(param_1 + 6);
    fVar14 = *param_1;
    fVar15 = param_1[1];
    fVar16 = param_1[2];
    uVar5 = ((int)fVar12 - 4U >> 2) + 1;
    uVar8 = (ulonglong)uVar5;
    pfVar7 = (float *)(lVar10 + 0x20);
    iVar9 = uVar5 * 4;
    lVar6 = (ulonglong)uVar5 * 4;
    do {
      fVar13 = pfVar7[-5] - (pfVar7[-7] * fVar15 + pfVar7[-8] * fVar14 + pfVar7[-6] * fVar16);
      if (fVar11 <= fVar13) {
        fVar13 = fVar11;
      }
      fVar11 = pfVar7[-1] - (pfVar7[-3] * fVar15 + pfVar7[-4] * fVar14 + pfVar7[-2] * fVar16);
      if (fVar13 <= fVar11) {
        fVar11 = fVar13;
      }
      fVar13 = pfVar7[3] - (pfVar7[1] * fVar15 + *pfVar7 * fVar14 + pfVar7[2] * fVar16);
      if (fVar11 <= fVar13) {
        fVar13 = fVar11;
      }
      pfVar1 = pfVar7 + 4;
      pfVar2 = pfVar7 + 5;
      pfVar3 = pfVar7 + 6;
      pfVar4 = pfVar7 + 7;
      pfVar7 = pfVar7 + 0x10;
      fVar11 = *pfVar4 - (*pfVar2 * fVar15 + *pfVar1 * fVar14 + *pfVar3 * fVar16);
      if (fVar13 <= fVar11) {
        fVar11 = fVar13;
      }
      uVar8 = uVar8 - 1;
    } while (uVar8 != 0);
    if ((int)fVar12 <= iVar9) {
      return CONCAT44(*pfVar4,fVar11);
    }
  }
  pfVar7 = (float *)(lVar6 * 0x10 + lVar10);
  uVar8 = (ulonglong)(uint)((int)fVar12 - iVar9);
  fVar12 = fVar11;
  do {
    fVar11 = *pfVar7;
    pfVar1 = pfVar7 + 1;
    pfVar2 = pfVar7 + 2;
    fVar13 = pfVar7[3];
    pfVar7 = pfVar7 + 4;
    fVar11 = fVar13 - (*pfVar1 * fVar15 + fVar11 * fVar14 + *pfVar2 * fVar16);
    if (fVar12 <= fVar11) {
      fVar11 = fVar12;
    }
    uVar8 = uVar8 - 1;
    fVar12 = fVar11;
  } while (uVar8 != 0);
LAB_142cd285e:
  return CONCAT44(fVar13,fVar11);
}

