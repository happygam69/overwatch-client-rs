
undefined8 FUN_140cabd40(longlong param_1,double param_2,float *param_3)

{
  double dVar1;
  int iVar2;
  double dVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  int iVar13;
  float *pfVar14;
  float *pfVar15;
  float *pfVar16;
  float *pfVar17;
  uint uVar18;
  bool bVar20;
  float fVar21;
  float *pfVar19;
  
  iVar2 = *(int *)(param_1 + 0x12c54);
  pfVar17 = (float *)0x0;
  if ((iVar2 != 0) && (pfVar15 = pfVar17, pfVar19 = pfVar17, 0 < iVar2)) {
    do {
      pfVar14 = pfVar17;
      if (iVar2 != 0) {
        iVar13 = *(int *)(param_1 + 0x12c50) - (int)pfVar19;
        if (iVar13 < 0) {
          if (iVar2 < *(int *)(param_1 + 0x12c40)) goto LAB_140cabdad;
          iVar13 = iVar13 + *(int *)(param_1 + 0x12c40);
        }
        pfVar14 = (float *)((longlong)iVar13 * 0x30 + 0x12040 + param_1);
      }
LAB_140cabdad:
      if (param_2 <= *(double *)(pfVar14 + 8)) {
        pfVar15 = pfVar14;
      }
      pfVar16 = pfVar15;
      if (*(double *)(pfVar14 + 8) <= param_2) {
        bVar20 = pfVar15 == (float *)0x0;
        if (!bVar20) {
          if (pfVar14[10] != pfVar15[10]) {
            pfVar16 = pfVar17;
          }
          bVar20 = pfVar16 == (float *)0x0;
        }
        pfVar15 = pfVar14;
        if (bVar20) {
          pfVar16 = pfVar14;
        }
        goto LAB_140cabde4;
      }
      uVar18 = (int)pfVar19 + 1;
      pfVar19 = (float *)(ulonglong)uVar18;
    } while ((int)uVar18 < iVar2);
    if (pfVar15 != (float *)0x0) {
LAB_140cabde4:
      dVar1 = *(double *)(pfVar15 + 8);
      dVar3 = dVar1 - *(double *)(pfVar16 + 8);
      if (1.1920928955078125e-07 <= ABS(dVar3) && ABS(dVar3) != 1.1920928955078125e-07) {
        fVar21 = (float)((param_2 - dVar1) / (*(double *)(pfVar16 + 8) - dVar1));
      }
      else {
        fVar21 = 1.0;
      }
      fVar4 = pfVar16[1];
      fVar5 = pfVar16[2];
      fVar6 = pfVar16[3];
      fVar7 = pfVar15[1];
      fVar8 = pfVar15[2];
      fVar9 = pfVar15[3];
      fVar10 = pfVar15[1];
      fVar11 = pfVar15[2];
      fVar12 = pfVar15[3];
      *param_3 = (*pfVar16 - *pfVar15) * fVar21 + *pfVar15;
      param_3[1] = (fVar4 - fVar7) * fVar21 + fVar10;
      param_3[2] = (fVar5 - fVar8) * fVar21 + fVar11;
      param_3[3] = (fVar6 - fVar9) * fVar21 + fVar12;
      return 1;
    }
  }
  param_3[0] = 0.0;
  param_3[1] = 0.0;
  param_3[2] = 0.0;
  param_3[3] = 0.0;
  return 0;
}

