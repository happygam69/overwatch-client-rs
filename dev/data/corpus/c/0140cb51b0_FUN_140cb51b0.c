
void FUN_140cb51b0(longlong param_1,longlong param_2,float *param_3,float *param_4)

{
  undefined1 auVar1 [16];
  longlong lVar2;
  longlong lVar3;
  uint uVar4;
  float fVar5;
  float fVar8;
  float fVar9;
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  
  fVar5 = *(float *)(param_2 + 0x84);
  uVar4 = *(uint *)(param_1 + 0x10d0) & 2;
  if (*(char *)(param_2 + 0x9b) == '\0') {
    if (fVar5 <= 0.0) {
      lVar2 = 0x5e0;
      lVar3 = 0x5d4;
    }
    else {
      lVar2 = 0x5dc;
      lVar3 = 0x5d0;
    }
    fVar15 = 0.0;
    fVar13 = 0.0;
    if (uVar4 == 0) {
      lVar2 = lVar3;
    }
    lVar3 = 0x5e4;
    if (uVar4 == 0) {
      lVar3 = 0x5d8;
    }
    fVar16 = fVar5 * *(float *)(lVar2 + param_1);
    fVar14 = *(float *)(lVar3 + param_1) * *(float *)(param_2 + 0x80);
  }
  else {
    if (fVar5 <= 0.0) {
      lVar2 = 0x5e0;
      lVar3 = 0x5d4;
    }
    else {
      lVar2 = 0x5dc;
      lVar3 = 0x5d0;
    }
    if (uVar4 == 0) {
      lVar2 = lVar3;
    }
    lVar3 = 0x5e4;
    if (uVar4 == 0) {
      lVar3 = 0x5d8;
    }
    fVar5 = fVar5 * *(float *)(lVar2 + param_1);
    fVar13 = *(float *)(lVar3 + param_1) * *(float *)(param_2 + 0x80);
    fVar14 = fVar13 * *(float *)(param_2 + 0x50) + fVar5 * *(float *)(param_2 + 0x40);
    fVar15 = fVar13 * *(float *)(param_2 + 0x54) + fVar5 * *(float *)(param_2 + 0x44);
    fVar16 = fVar13 * *(float *)(param_2 + 0x58) + fVar5 * *(float *)(param_2 + 0x48);
    fVar13 = fVar13 * *(float *)(param_2 + 0x5c) + fVar5 * *(float *)(param_2 + 0x4c);
  }
  *param_3 = fVar14;
  param_3[1] = fVar15;
  param_3[2] = fVar16;
  param_3[3] = fVar13;
  auVar7._4_4_ = fVar16;
  auVar7._0_4_ = fVar16;
  auVar7._8_4_ = fVar16;
  auVar7._12_4_ = fVar16;
  auVar6._4_12_ = auVar7._4_12_;
  auVar6._0_4_ = fVar16 * fVar16;
  fVar5 = fVar15 * fVar15 + fVar14 * fVar14 + auVar6._0_4_;
  if (fVar5 < 1.17549435e-36) {
    *param_4 = -1.0;
    return;
  }
  auVar1._4_4_ = fVar5;
  auVar1._0_4_ = fVar5;
  auVar1._8_4_ = fVar5;
  auVar1._12_4_ = fVar5;
  auVar7 = rsqrtps(auVar6,auVar1);
  fVar11 = auVar7._0_4_;
  fVar8 = auVar7._4_4_;
  fVar9 = auVar7._8_4_;
  fVar10 = auVar7._12_4_;
  fVar11 = (3.0 - fVar11 * fVar11 * fVar5) * fVar11 * 0.5;
  fVar12 = fVar11 * fVar5;
  *param_3 = fVar11 * fVar14;
  param_3[1] = (3.0 - fVar8 * fVar8 * fVar5) * fVar8 * 0.5 * fVar15;
  param_3[2] = (3.0 - fVar9 * fVar9 * fVar5) * fVar9 * 0.5 * fVar16;
  param_3[3] = (3.0 - fVar10 * fVar10 * fVar5) * fVar10 * 0.5 * fVar13;
  *param_4 = fVar12;
  if (0.0 < fVar12) {
    fVar15 = (float)func_0x000140ca74e0(param_1,param_2,param_3,0x3f800000);
    fVar5 = *param_4;
    if (fVar15 <= *param_4) {
      fVar5 = fVar15;
    }
    *param_4 = fVar5;
  }
  return;
}

