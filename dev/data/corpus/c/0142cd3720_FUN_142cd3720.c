
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

float * FUN_142cd3720(longlong param_1,float *param_2,float *param_3)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  float fVar3;
  float fVar4;
  ulonglong uVar5;
  float *pfVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
  
  pfVar6 = *(float **)(param_1 + 0x10);
  auVar12._0_8_ = (ulonglong)DAT_1435ecf10 ^ 0x8000000080000000;
  auVar12._8_4_ = DAT_1435ecf10._8_4_ ^ 0x80000000;
  auVar12._12_4_ = DAT_1435ecf10._12_4_ ^ 0x80000000;
  auVar11 = _DAT_1435ecf10;
  if (0 < (int)*(uint *)(param_1 + 0x30)) {
    uVar5 = (ulonglong)*(uint *)(param_1 + 0x30);
    do {
      fVar10 = *pfVar6;
      fVar3 = pfVar6[1];
      fVar4 = pfVar6[2];
      pfVar6 = pfVar6 + 4;
      fVar7 = fVar3 * param_3[4] + fVar10 * *param_3 + fVar4 * param_3[8];
      fVar8 = fVar3 * param_3[5] + fVar10 * param_3[1] + fVar4 * param_3[9];
      fVar9 = fVar3 * param_3[6] + fVar10 * param_3[2] + fVar4 * param_3[10];
      fVar10 = fVar3 * param_3[7] + fVar10 * param_3[3] + fVar4 * param_3[0xb];
      auVar1._4_4_ = fVar8;
      auVar1._0_4_ = fVar7;
      auVar1._8_4_ = fVar9;
      auVar1._12_4_ = fVar10;
      auVar11 = minps(auVar11,auVar1);
      auVar2._4_4_ = fVar8;
      auVar2._0_4_ = fVar7;
      auVar2._8_4_ = fVar9;
      auVar2._12_4_ = fVar10;
      auVar12 = maxps(auVar12,auVar2);
      uVar5 = uVar5 - 1;
    } while (uVar5 != 0);
  }
  fVar10 = param_3[0xc];
  fVar3 = param_3[0xd];
  fVar4 = param_3[0xe];
  fVar7 = param_3[0xf];
  *param_2 = (auVar11._0_4_ - 0.01) + fVar10;
  param_2[1] = (auVar11._4_4_ - 0.01) + fVar3;
  param_2[2] = (auVar11._8_4_ - 0.01) + fVar4;
  param_2[3] = (auVar11._12_4_ - 0.01) + fVar7;
  param_2[4] = fVar10 + auVar12._0_4_ + 0.01;
  param_2[5] = fVar3 + auVar12._4_4_ + 0.01;
  param_2[6] = fVar4 + auVar12._8_4_ + 0.01;
  param_2[7] = fVar7 + auVar12._12_4_ + 0.01;
  return param_2;
}

