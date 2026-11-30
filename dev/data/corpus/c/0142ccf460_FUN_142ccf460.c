
undefined1 (*) [16] FUN_142ccf460(longlong param_1,undefined1 (*param_2) [16],float *param_3)

{
  undefined1 auVar1 [16];
  float fVar2;
  float fVar3;
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  undefined1 auVar10 [16];
  
  fVar9 = *(float *)(param_1 + 0x10);
  fVar2 = *(float *)(param_1 + 0x14);
  fVar3 = *(float *)(param_1 + 0x18);
  auVar10._0_8_ =
       CONCAT44(fVar9 * param_3[1] + param_3[0xd] + fVar2 * param_3[5] + fVar3 * param_3[9],
                fVar9 * *param_3 + param_3[0xc] + fVar2 * param_3[4] + fVar3 * param_3[8]);
  auVar10._8_4_ = fVar9 * param_3[2] + param_3[0xe] + fVar2 * param_3[6] + fVar3 * param_3[10];
  auVar10._12_4_ = fVar9 * param_3[3] + param_3[0xf] + fVar2 * param_3[7] + fVar3 * param_3[0xb];
  fVar9 = *(float *)(param_1 + 0x20);
  fVar2 = *(float *)(param_1 + 0x24);
  fVar3 = *(float *)(param_1 + 0x28);
  auVar4._8_4_ = auVar10._8_4_;
  auVar4._0_8_ = auVar10._0_8_;
  auVar4._12_4_ = auVar10._12_4_;
  fVar6 = fVar9 * *param_3 + param_3[0xc] + fVar2 * param_3[4] + fVar3 * param_3[8];
  fVar7 = fVar9 * param_3[1] + param_3[0xd] + fVar2 * param_3[5] + fVar3 * param_3[9];
  fVar8 = fVar9 * param_3[2] + param_3[0xe] + fVar2 * param_3[6] + fVar3 * param_3[10];
  fVar9 = fVar9 * param_3[3] + param_3[0xf] + fVar2 * param_3[7] + fVar3 * param_3[0xb];
  auVar5._4_4_ = fVar7;
  auVar5._0_4_ = fVar6;
  auVar5._8_4_ = fVar8;
  auVar5._12_4_ = fVar9;
  auVar10 = maxps(auVar10,auVar5);
  auVar1._4_4_ = fVar7;
  auVar1._0_4_ = fVar6;
  auVar1._8_4_ = fVar8;
  auVar1._12_4_ = fVar9;
  auVar5 = minps(auVar4,auVar1);
  param_2[1] = auVar10;
  *param_2 = auVar5;
  return param_2;
}

