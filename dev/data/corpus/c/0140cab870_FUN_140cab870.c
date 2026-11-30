
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_140cab870(longlong param_1,float *param_2,double param_3)

{
  double dVar1;
  int iVar2;
  double dVar3;
  double dVar4;
  int iVar5;
  float *pfVar6;
  uint uVar7;
  float *pfVar9;
  float *pfVar10;
  float *pfVar11;
  float *pfVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  float fStack_68;
  float fStack_64;
  float fStack_60;
  float fStack_5c;
  undefined8 uStack_58;
  undefined8 uStack_50;
  float fStack_48;
  float fStack_44;
  float fStack_40;
  float fStack_3c;
  float fStack_38;
  float fStack_34;
  float fStack_30;
  float fStack_2c;
  float *pfVar8;
  
  iVar2 = *(int *)(param_1 + 0x12c54);
  pfVar11 = (float *)0x0;
  dVar4 = param_3 - (double)_DAT_143871e08 * 1e-06;
  if ((iVar2 != 0) &&
     (pfVar8 = pfVar11, pfVar9 = pfVar11, pfVar10 = pfVar11, pfVar12 = pfVar11, 0 < iVar2)) {
    do {
      pfVar6 = pfVar11;
      if (iVar2 != 0) {
        iVar5 = *(int *)(param_1 + 0x12c50) - (int)pfVar8;
        if (iVar5 < 0) {
          if (iVar2 < *(int *)(param_1 + 0x12c40)) goto LAB_140cab919;
          iVar5 = iVar5 + *(int *)(param_1 + 0x12c40);
        }
        pfVar6 = (float *)((longlong)iVar5 * 0x30 + 0x12040 + param_1);
      }
LAB_140cab919:
      dVar1 = *(double *)(pfVar6 + 8);
      if (param_3 <= dVar1) {
        pfVar12 = pfVar6;
      }
      if ((dVar1 <= param_3) && (pfVar10 == (float *)0x0)) {
        pfVar10 = pfVar6;
      }
      if (dVar4 <= dVar1) {
        pfVar9 = pfVar6;
      }
    } while ((dVar4 < dVar1) &&
            (uVar7 = (int)pfVar8 + 1, pfVar8 = (float *)(ulonglong)uVar7, pfVar6 = pfVar11,
            (int)uVar7 < iVar2));
    if ((pfVar10 != (float *)0x0) && ((pfVar12 != (float *)0x0 && (pfVar10[10] != pfVar12[10])))) {
      pfVar12 = pfVar11;
    }
    if (((pfVar6 != (float *)0x0) && (pfVar9 != (float *)0x0)) && (pfVar6[10] != pfVar9[10])) {
      pfVar9 = pfVar11;
    }
    if (((pfVar10 != (float *)0x0) || (pfVar12 != (float *)0x0)) &&
       ((pfVar6 != (float *)0x0 || (pfVar9 != (float *)0x0)))) {
      pfVar11 = pfVar12;
      if ((pfVar10 != (float *)0x0) && (pfVar11 = pfVar10, pfVar12 == (float *)0x0)) {
        pfVar12 = pfVar10;
      }
      pfVar10 = pfVar9;
      if ((pfVar6 != (float *)0x0) && (pfVar10 = pfVar6, pfVar9 == (float *)0x0)) {
        pfVar9 = pfVar6;
      }
      fVar16 = 1.0;
      if (pfVar11 == pfVar12) {
        uStack_58 = *(undefined8 *)pfVar11;
        uStack_50 = *(undefined8 *)(pfVar11 + 2);
        fStack_68 = pfVar11[4];
        fStack_64 = pfVar11[5];
        fStack_60 = pfVar11[6];
        fStack_5c = pfVar11[7];
      }
      else {
        dVar1 = *(double *)(pfVar11 + 8);
        dVar3 = dVar1 - *(double *)(pfVar12 + 8);
        if (1.1920928955078125e-07 <= ABS(dVar3) && ABS(dVar3) != 1.1920928955078125e-07) {
          fVar13 = (float)((param_3 - dVar1) / (*(double *)(pfVar12 + 8) - dVar1));
        }
        else {
          fVar13 = 1.0;
        }
        uStack_58 = CONCAT44((pfVar12[1] - pfVar11[1]) * fVar13 + pfVar11[1],
                             (*pfVar12 - *pfVar11) * fVar13 + *pfVar11);
        uStack_50 = CONCAT44((pfVar12[3] - pfVar11[3]) * fVar13 + pfVar11[3],
                             (pfVar12[2] - pfVar11[2]) * fVar13 + pfVar11[2]);
        FUN_141c64a40(&fStack_68,pfVar8,pfVar11 + 4,pfVar12 + 4);
      }
      if (pfVar10 == pfVar9) {
        fStack_38 = *pfVar10;
        fStack_34 = pfVar10[1];
        fStack_30 = pfVar10[2];
        fStack_2c = pfVar10[3];
        fStack_48 = pfVar10[4];
        fStack_44 = pfVar10[5];
        fStack_40 = pfVar10[6];
        fStack_3c = pfVar10[7];
      }
      else {
        dVar1 = *(double *)(pfVar10 + 8);
        dVar3 = dVar1 - *(double *)(pfVar9 + 8);
        if (1.1920928955078125e-07 <= ABS(dVar3) && ABS(dVar3) != 1.1920928955078125e-07) {
          fVar16 = (float)((dVar4 - dVar1) / (*(double *)(pfVar9 + 8) - dVar1));
        }
        fStack_38 = (*pfVar9 - *pfVar10) * fVar16 + *pfVar10;
        fStack_34 = (pfVar9[1] - pfVar10[1]) * fVar16 + pfVar10[1];
        fStack_30 = (pfVar9[2] - pfVar10[2]) * fVar16 + pfVar10[2];
        fStack_2c = (pfVar9[3] - pfVar10[3]) * fVar16 + pfVar10[3];
        FUN_141c64a40(&fStack_48,fVar16,pfVar10 + 4,pfVar9 + 4);
      }
      fStack_38 = *param_2 - fStack_38;
      fStack_34 = param_2[1] - fStack_34;
      fStack_30 = param_2[2] - fStack_30;
      fStack_2c = param_2[3] - fStack_2c;
      fVar16 = (fStack_34 * fStack_40 - fStack_30 * fStack_44) + fStack_3c * fStack_38;
      fVar13 = (fStack_30 * fStack_48 - fStack_38 * fStack_40) + fStack_3c * fStack_34;
      fVar14 = (fStack_38 * fStack_44 - fStack_34 * fStack_48) + fStack_3c * fStack_30;
      fVar15 = (fStack_2c * fStack_3c - fStack_2c * fStack_3c) + fStack_3c * fStack_2c;
      fStack_38 = (fVar13 * fStack_40 - fVar14 * fStack_44) * 2.0 + fStack_38;
      fStack_34 = (fVar14 * fStack_48 - fVar16 * fStack_40) * 2.0 + fStack_34;
      fStack_30 = (fVar16 * fStack_44 - fVar13 * fStack_48) * 2.0 + fStack_30;
      fStack_2c = (fVar15 * fStack_3c - fVar15 * fStack_3c) * 2.0 + fStack_2c;
      *param_2 = fStack_38;
      param_2[1] = fStack_34;
      param_2[2] = fStack_30;
      param_2[3] = fStack_2c;
      fVar16 = (fStack_30 * fStack_64 - fStack_34 * fStack_60) + fStack_5c * fStack_38;
      fVar13 = (fStack_38 * fStack_60 - fStack_30 * fStack_68) + fStack_5c * fStack_34;
      fVar14 = (fStack_34 * fStack_68 - fStack_38 * fStack_64) + fStack_5c * fStack_30;
      fVar15 = (fStack_2c * fStack_5c - fStack_2c * fStack_5c) + fStack_5c * fStack_2c;
      *param_2 = (fVar14 * fStack_64 - fVar13 * fStack_60) * 2.0 + fStack_38 + (float)uStack_58;
      param_2[1] = (fVar16 * fStack_60 - fVar14 * fStack_68) * 2.0 + fStack_34 + uStack_58._4_4_;
      param_2[2] = (fVar13 * fStack_68 - fVar16 * fStack_64) * 2.0 + fStack_30 + (float)uStack_50;
      param_2[3] = (fVar15 * fStack_5c - fVar15 * fStack_5c) * 2.0 + fStack_2c + uStack_50._4_4_;
      return 1;
    }
  }
  return 0;
}

