
float * FUN_142cd5c80(float *param_1,float *param_2,float *param_3)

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
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  
  fVar19 = param_2[4];
  fVar20 = param_2[5];
  fVar18 = param_2[6];
  fVar1 = param_2[7];
  fVar8 = fVar20 + fVar20;
  fVar10 = fVar18 + fVar18;
  fVar6 = (fVar19 + fVar19) * fVar19;
  fVar11 = (fVar19 + fVar19) * fVar1;
  fVar7 = (param_3[4] + *param_3) * 0.5;
  fVar9 = (param_3[5] + param_3[1]) * 0.5;
  fVar12 = (param_3[6] + param_3[2]) * 0.5;
  fVar13 = (param_3[7] + param_3[3]) * 0.5;
  fVar15 = (param_3[4] - *param_3) * 0.5;
  fVar16 = (param_3[5] - param_3[1]) * 0.5;
  fVar17 = (param_3[6] - param_3[2]) * 0.5;
  fVar2 = (fVar12 * fVar20 - fVar18 * fVar9) + fVar7 * fVar1;
  fVar3 = (fVar7 * fVar18 - fVar19 * fVar12) + fVar9 * fVar1;
  fVar4 = (fVar9 * fVar19 - fVar20 * fVar7) + fVar12 * fVar1;
  fVar5 = (fVar13 * fVar1 - fVar1 * fVar13) + fVar13 * fVar1;
  fVar14 = fVar3 * fVar19 - fVar2 * fVar20;
  fVar3 = fVar4 * fVar20 - fVar3 * fVar18;
  fVar4 = fVar2 * fVar18 - fVar4 * fVar19;
  fVar5 = fVar5 * fVar1 - fVar5 * fVar1;
  fVar2 = fVar3 + fVar3 + fVar7 + *param_2;
  fVar3 = fVar4 + fVar4 + fVar9 + param_2[1];
  fVar4 = fVar14 + fVar14 + fVar12 + param_2[2];
  fVar5 = fVar5 + fVar5 + fVar13 + param_2[3];
  fVar7 = ABS(fVar8 * fVar19 - fVar10 * fVar1) * fVar16 +
          ABS((1.0 - fVar8 * fVar20) - fVar10 * fVar18) * fVar15 +
          ABS(fVar8 * fVar1 + fVar10 * fVar19) * fVar17;
  fVar18 = ABS((1.0 - fVar6) - fVar10 * fVar18) * fVar16 +
           ABS(fVar10 * fVar1 + fVar8 * fVar19) * fVar15 + ABS(fVar10 * fVar20 - fVar11) * fVar17;
  fVar19 = ABS(fVar11 + fVar10 * fVar20) * fVar16 + ABS(fVar10 * fVar19 - fVar8 * fVar1) * fVar15 +
           ABS((1.0 - fVar6) - fVar8 * fVar20) * fVar17;
  fVar20 = fVar16 * 0.0 + fVar15 * 0.0 + fVar17 * 0.0;
  *param_1 = fVar2 - fVar7;
  param_1[1] = fVar3 - fVar18;
  param_1[2] = fVar4 - fVar19;
  param_1[3] = fVar5 - fVar20;
  param_1[4] = fVar7 + fVar2;
  param_1[5] = fVar18 + fVar3;
  param_1[6] = fVar19 + fVar4;
  param_1[7] = fVar20 + fVar5;
  return param_1;
}

