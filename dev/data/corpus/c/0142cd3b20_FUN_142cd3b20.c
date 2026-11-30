
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

float * FUN_142cd3b20(longlong param_1,float *param_2,float *param_3,float *param_4)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  float fVar3;
  float fVar4;
  longlong lVar5;
  float *pfVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  undefined1 auVar15 [16];
  undefined1 auVar16 [16];
  undefined1 auVar17 [16];
  
  lVar5 = (longlong)*(int *)(param_1 + 0x30);
  auVar17._0_8_ = (ulonglong)DAT_1435ecf10 ^ 0x8000000080000000;
  auVar17._8_4_ = DAT_1435ecf10._8_4_ ^ 0x80000000;
  auVar17._12_4_ = DAT_1435ecf10._12_4_ ^ 0x80000000;
  auVar16 = _DAT_1435ecf10;
  if (0 < lVar5) {
    pfVar6 = *(float **)(param_1 + 0x10);
    do {
      fVar14 = *pfVar6;
      fVar3 = pfVar6[1];
      fVar4 = pfVar6[2];
      pfVar6 = pfVar6 + 4;
      fVar7 = fVar14 * *param_3 + param_3[0xc] + fVar3 * param_3[4] + fVar4 * param_3[8];
      fVar8 = fVar14 * param_3[1] + param_3[0xd] + fVar3 * param_3[5] + fVar4 * param_3[9];
      fVar9 = fVar14 * param_3[2] + param_3[0xe] + fVar3 * param_3[6] + fVar4 * param_3[10];
      fVar10 = fVar14 * param_3[3] + param_3[0xf] + fVar3 * param_3[7] + fVar4 * param_3[0xb];
      fVar11 = fVar14 * *param_4 + param_4[0xc] + fVar3 * param_4[4] + fVar4 * param_4[8];
      fVar12 = fVar14 * param_4[1] + param_4[0xd] + fVar3 * param_4[5] + fVar4 * param_4[9];
      fVar13 = fVar14 * param_4[2] + param_4[0xe] + fVar3 * param_4[6] + fVar4 * param_4[10];
      fVar14 = fVar14 * param_4[3] + param_4[0xf] + fVar3 * param_4[7] + fVar4 * param_4[0xb];
      auVar15._4_4_ = fVar8;
      auVar15._0_4_ = fVar7;
      auVar15._8_4_ = fVar9;
      auVar15._12_4_ = fVar10;
      auVar15 = minps(auVar16,auVar15);
      auVar16._4_4_ = fVar8;
      auVar16._0_4_ = fVar7;
      auVar16._8_4_ = fVar9;
      auVar16._12_4_ = fVar10;
      auVar17 = maxps(auVar17,auVar16);
      auVar1._4_4_ = fVar12;
      auVar1._0_4_ = fVar11;
      auVar1._8_4_ = fVar13;
      auVar1._12_4_ = fVar14;
      auVar16 = minps(auVar15,auVar1);
      auVar2._4_4_ = fVar12;
      auVar2._0_4_ = fVar11;
      auVar2._8_4_ = fVar13;
      auVar2._12_4_ = fVar14;
      auVar17 = maxps(auVar17,auVar2);
      lVar5 = lVar5 + -1;
    } while (lVar5 != 0);
  }
  *param_2 = auVar16._0_4_ - 0.01;
  param_2[1] = auVar16._4_4_ - 0.01;
  param_2[2] = auVar16._8_4_ - 0.01;
  param_2[3] = auVar16._12_4_ - 0.01;
  param_2[4] = auVar17._0_4_ + 0.01;
  param_2[5] = auVar17._4_4_ + 0.01;
  param_2[6] = auVar17._8_4_ + 0.01;
  param_2[7] = auVar17._12_4_ + 0.01;
  return param_2;
}

