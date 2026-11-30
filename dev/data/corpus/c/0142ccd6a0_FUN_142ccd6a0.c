
float * FUN_142ccd6a0(float *param_1,float *param_2,float *param_3,float *param_4)

{
  float fVar1;
  float fVar2;
  float fVar3;
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  
  fVar11 = *param_1;
  fVar2 = param_1[1];
  fVar3 = param_1[2];
  fVar1 = param_1[4];
  auVar6._0_8_ = CONCAT44(fVar11 * param_3[1] + param_3[0xd] + fVar2 * param_3[5] +
                          fVar3 * param_3[9],
                          fVar11 * *param_3 + param_3[0xc] + fVar2 * param_3[4] + fVar3 * param_3[8]
                         );
  auVar6._8_4_ = fVar11 * param_3[2] + param_3[0xe] + fVar2 * param_3[6] + fVar3 * param_3[10];
  auVar6._12_4_ = fVar11 * param_3[3] + param_3[0xf] + fVar2 * param_3[7] + fVar3 * param_3[0xb];
  fVar8 = fVar11 * *param_4 + param_4[0xc] + fVar2 * param_4[4] + fVar3 * param_4[8];
  fVar9 = fVar11 * param_4[1] + param_4[0xd] + fVar2 * param_4[5] + fVar3 * param_4[9];
  fVar10 = fVar11 * param_4[2] + param_4[0xe] + fVar2 * param_4[6] + fVar3 * param_4[10];
  fVar11 = fVar11 * param_4[3] + param_4[0xf] + fVar2 * param_4[7] + fVar3 * param_4[0xb];
  auVar4._8_4_ = auVar6._8_4_;
  auVar4._0_8_ = auVar6._0_8_;
  auVar4._12_4_ = auVar6._12_4_;
  auVar5._4_4_ = fVar9;
  auVar5._0_4_ = fVar8;
  auVar5._8_4_ = fVar10;
  auVar5._12_4_ = fVar11;
  auVar5 = minps(auVar4,auVar5);
  auVar7._4_4_ = fVar9;
  auVar7._0_4_ = fVar8;
  auVar7._8_4_ = fVar10;
  auVar7._12_4_ = fVar11;
  auVar7 = maxps(auVar6,auVar7);
  *param_2 = auVar5._0_4_ - fVar1;
  param_2[1] = auVar5._4_4_ - fVar1;
  param_2[2] = auVar5._8_4_ - fVar1;
  param_2[3] = auVar5._12_4_ - fVar1;
  param_2[4] = auVar7._0_4_ + fVar1;
  param_2[5] = auVar7._4_4_ + fVar1;
  param_2[6] = auVar7._8_4_ + fVar1;
  param_2[7] = auVar7._12_4_ + fVar1;
  return param_2;
}

