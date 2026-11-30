
float * FUN_142697ac0(float *param_1,float *param_2,float *param_3)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  
  fVar8 = (param_3[4] + *param_3) * 0.5;
  fVar9 = (param_3[5] + param_3[1]) * 0.5;
  fVar10 = (param_3[6] + param_3[2]) * 0.5;
  fVar1 = (param_3[4] - *param_3) * 0.5;
  fVar2 = (param_3[5] - param_3[1]) * 0.5;
  fVar3 = (param_3[6] - param_3[2]) * 0.5;
  fVar4 = fVar2 * ABS(param_2[4]) + fVar1 * ABS(*param_2) + fVar3 * ABS(param_2[8]);
  fVar5 = fVar2 * ABS(param_2[5]) + fVar1 * ABS(param_2[1]) + fVar3 * ABS(param_2[9]);
  fVar6 = fVar2 * ABS(param_2[6]) + fVar1 * ABS(param_2[2]) + fVar3 * ABS(param_2[10]);
  fVar7 = fVar2 * ABS(param_2[7]) + fVar1 * ABS(param_2[3]) + fVar3 * ABS(param_2[0xb]);
  fVar1 = fVar8 * *param_2 + param_2[0xc] + fVar9 * param_2[4] + fVar10 * param_2[8];
  fVar2 = fVar8 * param_2[1] + param_2[0xd] + fVar9 * param_2[5] + fVar10 * param_2[9];
  fVar3 = fVar8 * param_2[2] + param_2[0xe] + fVar9 * param_2[6] + fVar10 * param_2[10];
  fVar8 = fVar8 * param_2[3] + param_2[0xf] + fVar9 * param_2[7] + fVar10 * param_2[0xb];
  param_1[4] = fVar1 + fVar4;
  param_1[5] = fVar2 + fVar5;
  param_1[6] = fVar3 + fVar6;
  param_1[7] = fVar8 + fVar7;
  *param_1 = fVar1 - fVar4;
  param_1[1] = fVar2 - fVar5;
  param_1[2] = fVar3 - fVar6;
  param_1[3] = fVar8 - fVar7;
  return param_1;
}

