
float * FUN_142ccf1a0(float *param_1,float *param_2,float *param_3,float param_4)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  
  fVar2 = param_2[5];
  fVar3 = *param_3;
  fVar4 = param_3[1];
  fVar5 = param_3[2];
  fVar6 = param_2[1] - fVar4 * fVar3 * param_4;
  fVar8 = param_2[2] - fVar5 * fVar3 * param_4;
  fVar7 = param_2[6] - fVar4 * param_4 * fVar5;
  fVar1 = param_2[10];
  *param_1 = *param_2 + (fVar5 * fVar5 + fVar4 * fVar4) * param_4;
  param_1[1] = fVar6;
  param_1[2] = fVar8;
  param_1[3] = 0.0;
  param_1[4] = fVar6;
  param_1[5] = fVar2 + (fVar3 * fVar3 + fVar5 * fVar5) * param_4;
  param_1[6] = fVar7;
  param_1[7] = 0.0;
  param_1[8] = fVar8;
  param_1[9] = fVar7;
  param_1[10] = (fVar3 * fVar3 + fVar4 * fVar4) * param_4 + fVar1;
  param_1[0xb] = 0.0;
  param_1[0xc] = 0.0;
  param_1[0xd] = 0.0;
  param_1[0xe] = 0.0;
  param_1[0xf] = 0.0;
  return param_1;
}

