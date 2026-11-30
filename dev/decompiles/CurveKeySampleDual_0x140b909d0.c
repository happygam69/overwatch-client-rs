// ===== sub_140b909d0 =====

static uint bitcast_u32(float f)
{
  union { float f; uint u; } v;
  v.f = f;
  return v.u;
}

void FUN_140b909d0(longlong *param_1,float *param_2,float *param_3,float param_4)

{
  float *pfVar1;
  undefined8 *puVar2;
  ushort uVar3;
  longlong lVar4;
  undefined8 uVar5;
  uint uVar6;
  ulonglong uVar7;
  ulonglong uVar8;
  ulonglong uVar9;
  ulonglong uVar10;
  ulonglong uVar11;
  ulonglong uVar12;
  float *pfVar13;
  float *pfVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  float fVar18;
  
  uVar3 = *(ushort *)(param_1 + 2);
  uVar11 = (ulonglong)uVar3;
  pfVar14 = (float *)param_1[1];
  uVar12 = 0;
  lVar4 = *param_1;
  pfVar13 = pfVar14 + uVar11 * 2;
  if (uVar3 == 1) {
    pfVar14 = (float *)(lVar4 + (ulonglong)bitcast_u32(pfVar14[1]) * 0x10);
    fVar15 = *pfVar14;
    fVar16 = pfVar14[1];
    fVar17 = pfVar14[2];
    fVar18 = pfVar14[3];
  }
  else {
    fVar15 = *pfVar14;
    uVar6 = uVar3 - 1;
    uVar9 = (ulonglong)uVar6;
    if (fVar15 < param_4) {
      if (param_4 < pfVar14[(ulonglong)uVar6 * 2] || param_4 == pfVar14[(ulonglong)uVar6 * 2]) {
        uVar10 = uVar12;
        if (0x3f < uVar3) {
          do {
            uVar7 = uVar10 + uVar9 >> 1;
            uVar8 = uVar7;
            if (pfVar14[uVar7 * 2] <= param_4 && param_4 != pfVar14[uVar7 * 2]) {
              uVar8 = uVar9;
              uVar10 = uVar7;
            }
            uVar9 = uVar8;
          } while (0x3f < uVar8 - uVar10);
          fVar15 = pfVar14[uVar10 * 2];
          pfVar14 = pfVar14 + uVar10 * 2;
        }
        while (fVar15 < param_4) {
          pfVar1 = pfVar14 + 2;
          pfVar14 = pfVar14 + 2;
          fVar15 = *pfVar1;
        }
        pfVar1 = (float *)(lVar4 + (ulonglong)bitcast_u32(pfVar14[-1]) * 0x10);
        fVar18 = (param_4 - pfVar14[-2]) / (fVar15 - pfVar14[-2]);
        pfVar14 = (float *)(lVar4 + (ulonglong)bitcast_u32(pfVar14[1]) * 0x10);
        fVar15 = fVar18 * (*pfVar14 - *pfVar1) + *pfVar1;
        fVar16 = fVar18 * (pfVar14[1] - pfVar1[1]) + pfVar1[1];
        fVar17 = fVar18 * (pfVar14[2] - pfVar1[2]) + pfVar1[2];
        fVar18 = fVar18 * (pfVar14[3] - pfVar1[3]) + pfVar1[3];
      }
      else {
        pfVar14 = (float *)(lVar4 + (ulonglong)bitcast_u32(pfVar14[(ulonglong)uVar6 * 2 + 1]) * 0x10);
        fVar15 = *pfVar14;
        fVar16 = pfVar14[1];
        fVar17 = pfVar14[2];
        fVar18 = pfVar14[3];
      }
    }
    else {
      pfVar14 = (float *)(lVar4 + (ulonglong)bitcast_u32(pfVar14[1]) * 0x10);
      fVar15 = *pfVar14;
      fVar16 = pfVar14[1];
      fVar17 = pfVar14[2];
      fVar18 = pfVar14[3];
    }
  }
  *param_2 = fVar15;
  param_2[1] = fVar16;
  param_2[2] = fVar17;
  param_2[3] = fVar18;
  uVar3 = *(ushort *)((longlong)param_1 + 0x12);
  if (uVar3 == 1) {
    puVar2 = (undefined8 *)(lVar4 + (bitcast_u32(pfVar13[1]) + uVar11) * 0x10);
    uVar5 = puVar2[1];
    *(undefined8 *)param_3 = *puVar2;
    *(undefined8 *)(param_3 + 2) = uVar5;
  }
  else {
    fVar15 = *pfVar13;
    uVar6 = uVar3 - 1;
    if (fVar15 < param_4) {
      if (param_4 < pfVar13[(ulonglong)uVar6 * 2] || param_4 == pfVar13[(ulonglong)uVar6 * 2]) {
        uVar9 = (ulonglong)uVar6;
        if (0x3f < uVar3) {
          do {
            uVar8 = uVar9 + uVar12 >> 1;
            uVar10 = uVar8;
            if (pfVar13[uVar8 * 2] <= param_4 && param_4 != pfVar13[uVar8 * 2]) {
              uVar10 = uVar9;
              uVar12 = uVar8;
            }
            uVar9 = uVar10;
          } while (0x3f < uVar10 - uVar12);
          fVar15 = pfVar13[uVar12 * 2];
          pfVar13 = pfVar13 + uVar12 * 2;
        }
        while (fVar15 < param_4) {
          pfVar14 = pfVar13 + 2;
          pfVar13 = pfVar13 + 2;
          fVar15 = *pfVar14;
        }
        fVar18 = (param_4 - pfVar13[-2]) / (fVar15 - pfVar13[-2]);
        pfVar14 = (float *)(lVar4 + (bitcast_u32(pfVar13[-1]) + uVar11) * 0x10);
        pfVar13 = (float *)(lVar4 + (bitcast_u32(pfVar13[1]) + uVar11) * 0x10);
        fVar15 = fVar18 * (*pfVar13 - *pfVar14) + *pfVar14;
        fVar16 = fVar18 * (pfVar13[1] - pfVar14[1]) + pfVar14[1];
        fVar17 = fVar18 * (pfVar13[2] - pfVar14[2]) + pfVar14[2];
        fVar18 = fVar18 * (pfVar13[3] - pfVar14[3]) + pfVar14[3];
      }
      else {
        pfVar13 = (float *)(lVar4 + (bitcast_u32(pfVar13[(ulonglong)uVar6 * 2 + 1]) + uVar11) * 0x10);
        fVar15 = *pfVar13;
        fVar16 = pfVar13[1];
        fVar17 = pfVar13[2];
        fVar18 = pfVar13[3];
      }
    }
    else {
      pfVar13 = (float *)(lVar4 + (bitcast_u32(pfVar13[1]) + uVar11) * 0x10);
      fVar15 = *pfVar13;
      fVar16 = pfVar13[1];
      fVar17 = pfVar13[2];
      fVar18 = pfVar13[3];
    }
    *param_3 = fVar15;
    param_3[1] = fVar16;
    param_3[2] = fVar17;
    param_3[3] = fVar18;
  }
  return;
}

