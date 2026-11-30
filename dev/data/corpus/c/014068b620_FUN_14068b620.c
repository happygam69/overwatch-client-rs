
void FUN_14068b620(undefined8 param_1,float *param_2,longlong param_3,float param_4)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float *pfVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  
  if (*(char *)(param_3 + 0xde1) == '\0') {
    fVar7 = *param_2;
    fVar9 = param_2[1];
    fVar10 = param_2[2];
    fVar11 = param_2[3];
    *(undefined4 *)(param_3 + 0x1360) = *(undefined4 *)(param_3 + 0x1350);
    *(undefined4 *)(param_3 + 0x1364) = *(undefined4 *)(param_3 + 0x1354);
    *(undefined4 *)(param_3 + 0x1368) = *(undefined4 *)(param_3 + 0x1358);
    *(undefined4 *)(param_3 + 0x136c) = *(undefined4 *)(param_3 + 0x135c);
    pfVar5 = (float *)FUN_140787b50(param_3);
    if (pfVar5 != (float *)0x0) {
      fVar8 = pfVar5[4];
      if (fVar8 <= 0.0) {
        if (fVar8 < 0.0) {
          fVar1 = *(float *)(param_3 + 0x1350);
          fVar2 = *(float *)(param_3 + 0x1354);
          fVar3 = *(float *)(param_3 + 0x1358);
          fVar4 = *(float *)(param_3 + 0x135c);
          fVar7 = fVar7 - fVar1;
          fVar9 = fVar9 - fVar2;
          fVar10 = fVar10 - fVar3;
          fVar11 = fVar11 - fVar4;
          fVar8 = -fVar8;
          fVar6 = fVar8 * param_4;
          fVar12 = (fVar7 * fVar8 + *pfVar5) * param_4;
          fVar13 = (fVar9 * fVar8 + pfVar5[1]) * param_4;
          fVar14 = (fVar10 * fVar8 + pfVar5[2]) * param_4;
          fVar15 = (fVar11 * fVar8 + pfVar5[3]) * param_4;
          fVar6 = 1.0 / (fVar6 * fVar6 * 0.235 * fVar6 + 1.0 + fVar6 * fVar6 * 0.48 + fVar6);
          fVar7 = (fVar12 + fVar7) * fVar6 + fVar1;
          fVar9 = (fVar13 + fVar9) * fVar6 + fVar2;
          fVar10 = (fVar14 + fVar10) * fVar6 + fVar3;
          *pfVar5 = (*pfVar5 - fVar12 * fVar8) * fVar6;
          pfVar5[1] = (pfVar5[1] - fVar13 * fVar8) * fVar6;
          pfVar5[2] = (pfVar5[2] - fVar14 * fVar8) * fVar6;
          pfVar5[3] = (pfVar5[3] - fVar15 * fVar8) * fVar6;
          *(float *)(param_3 + 0x1350) = fVar7;
          *(float *)(param_3 + 0x1354) = fVar9;
          *(float *)(param_3 + 0x1358) = fVar10;
          *(float *)(param_3 + 0x135c) = (fVar15 + fVar11) * fVar6 + fVar4;
          if (((0.004 < ABS(fVar7 - fVar1)) || (0.004 < ABS(fVar9 - fVar2))) ||
             (0.004 < ABS(fVar10 - fVar3))) {
            pfVar5[4] = pfVar5[4] - param_4 * 600.0;
          }
          else {
            pfVar5[4] = 0.0;
            pfVar5[0] = 0.0;
            pfVar5[1] = 0.0;
            pfVar5[2] = 0.0;
            pfVar5[3] = 0.0;
          }
        }
      }
      else {
        fVar1 = *pfVar5;
        fVar2 = pfVar5[1];
        fVar3 = pfVar5[2];
        fVar4 = pfVar5[3];
        fVar6 = fVar8 * param_4;
        fVar6 = 1.0 / (fVar6 * fVar6 * 0.235 * fVar6 + 1.0 + fVar6 * fVar6 * 0.48 + fVar6);
        if (*(char *)(pfVar5 + 5) == '\0') {
          fVar7 = fVar7 - *(float *)(param_3 + 0x1350);
          fVar9 = fVar9 - *(float *)(param_3 + 0x1354);
          fVar10 = fVar10 - *(float *)(param_3 + 0x1358);
          fVar11 = fVar11 - *(float *)(param_3 + 0x135c);
          fVar12 = (fVar7 * fVar8 + fVar1) * param_4;
          fVar13 = (fVar9 * fVar8 + fVar2) * param_4;
          fVar14 = (fVar10 * fVar8 + fVar3) * param_4;
          param_4 = (fVar11 * fVar8 + fVar4) * param_4;
          fVar7 = fVar12 + fVar7;
          fVar9 = fVar13 + fVar9;
          fVar10 = fVar14 + fVar10;
          fVar11 = param_4 + fVar11;
        }
        else {
          fVar7 = *(float *)(param_3 + 0x1350) - *(float *)(param_3 + 0x1350);
          fVar9 = param_2[1] - *(float *)(param_3 + 0x1354);
          fVar10 = *(float *)(param_3 + 0x1358) - *(float *)(param_3 + 0x1358);
          fVar11 = *(float *)(param_3 + 0x135c) - *(float *)(param_3 + 0x135c);
          fVar12 = (fVar7 * fVar8 + fVar1) * param_4;
          fVar13 = (fVar9 * fVar8 + fVar2) * param_4;
          fVar14 = (fVar10 * fVar8 + fVar3) * param_4;
          param_4 = (fVar11 * fVar8 + fVar4) * param_4;
          fVar7 = fVar12 + fVar7;
          fVar9 = fVar13 + fVar9;
          fVar10 = fVar14 + fVar10;
          fVar11 = param_4 + fVar11;
        }
        *pfVar5 = (fVar1 - fVar12 * fVar8) * fVar6;
        pfVar5[1] = (fVar2 - fVar13 * fVar8) * fVar6;
        pfVar5[2] = (fVar3 - fVar14 * fVar8) * fVar6;
        pfVar5[3] = (fVar4 - param_4 * fVar8) * fVar6;
        *(float *)(param_3 + 0x1350) = fVar7 * fVar6 + *(float *)(param_3 + 0x1350);
        *(float *)(param_3 + 0x1354) = fVar9 * fVar6 + *(float *)(param_3 + 0x1354);
        *(float *)(param_3 + 0x1358) = fVar10 * fVar6 + *(float *)(param_3 + 0x1358);
        *(float *)(param_3 + 0x135c) = fVar11 * fVar6 + *(float *)(param_3 + 0x135c);
      }
    }
  }
  return;
}

