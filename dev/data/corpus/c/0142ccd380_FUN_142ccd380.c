
float * FUN_142ccd380(float *param_1,float *param_2,float *param_3)

{
  float fVar1;
  undefined1 auVar2 [16];
  float fVar3;
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  undefined1 auVar10 [16];
  
  fVar1 = *param_1;
  fVar9 = param_1[1];
  fVar3 = param_1[2];
  auVar10._0_8_ =
       CONCAT44(fVar1 * param_3[1] + param_3[0xd] + fVar9 * param_3[5] + fVar3 * param_3[9],
                fVar1 * *param_3 + param_3[0xc] + fVar9 * param_3[4] + fVar3 * param_3[8]);
  auVar10._8_4_ = fVar1 * param_3[2] + param_3[0xe] + fVar9 * param_3[6] + fVar3 * param_3[10];
  auVar10._12_4_ = fVar1 * param_3[3] + param_3[0xf] + fVar9 * param_3[7] + fVar3 * param_3[0xb];
  fVar1 = param_1[4];
  fVar9 = param_1[5];
  fVar3 = param_1[6];
  auVar4._8_4_ = auVar10._8_4_;
  auVar4._0_8_ = auVar10._0_8_;
  auVar4._12_4_ = auVar10._12_4_;
  fVar6 = fVar1 * *param_3 + param_3[0xc] + fVar9 * param_3[4] + fVar3 * param_3[8];
  fVar7 = fVar1 * param_3[1] + param_3[0xd] + fVar9 * param_3[5] + fVar3 * param_3[9];
  fVar8 = fVar1 * param_3[2] + param_3[0xe] + fVar9 * param_3[6] + fVar3 * param_3[10];
  fVar9 = fVar1 * param_3[3] + param_3[0xf] + fVar9 * param_3[7] + fVar3 * param_3[0xb];
  fVar1 = param_1[8];
  auVar5._4_4_ = fVar7;
  auVar5._0_4_ = fVar6;
  auVar5._8_4_ = fVar8;
  auVar5._12_4_ = fVar9;
  auVar10 = maxps(auVar10,auVar5);
  auVar2._4_4_ = fVar7;
  auVar2._0_4_ = fVar6;
  auVar2._8_4_ = fVar8;
  auVar2._12_4_ = fVar9;
  auVar5 = minps(auVar4,auVar2);
  param_2[4] = auVar10._0_4_ + fVar1;
  param_2[5] = auVar10._4_4_ + fVar1;
  param_2[6] = auVar10._8_4_ + fVar1;
  param_2[7] = auVar10._12_4_ + fVar1;
  *param_2 = auVar5._0_4_ - fVar1;
  param_2[1] = auVar5._4_4_ - fVar1;
  param_2[2] = auVar5._8_4_ - fVar1;
  param_2[3] = auVar5._12_4_ - fVar1;
  return param_2;
}

