
float FUN_142ccd220(float *param_1,float *param_2,float *param_3,float *param_4,float param_5)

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
  
  fVar1 = param_3[4];
  fVar15 = param_3[5];
  fVar16 = param_3[6];
  fVar17 = param_3[7];
  fVar12 = *param_1;
  fVar13 = param_1[1];
  fVar2 = param_1[2];
  fVar3 = param_1[3];
  fVar4 = param_4[1];
  fVar5 = param_4[2];
  fVar6 = param_4[3];
  fVar7 = fVar17 * fVar12 + (fVar2 * fVar15 - fVar16 * fVar13);
  fVar9 = fVar17 * fVar13 + (fVar12 * fVar16 - fVar1 * fVar2);
  fVar10 = fVar17 * fVar2 + (fVar13 * fVar1 - fVar15 * fVar12);
  fVar11 = fVar17 * fVar3 + (fVar3 * fVar17 - fVar17 * fVar3);
  fVar8 = param_1[4];
  fVar14 = fVar9 * fVar1 - fVar7 * fVar15;
  fVar15 = fVar10 * fVar15 - fVar9 * fVar16;
  fVar16 = fVar7 * fVar16 - fVar10 * fVar1;
  fVar7 = fVar11 * fVar17 - fVar11 * fVar17;
  fVar1 = param_3[3];
  fVar15 = fVar15 + fVar15 + fVar12 + *param_3;
  fVar16 = fVar16 + fVar16 + fVar13 + param_3[1];
  fVar17 = fVar14 + fVar14 + fVar2 + param_3[2];
  param_5 = (fVar4 * fVar16 + *param_4 * fVar15 + fVar5 * fVar17) - param_5;
  if (param_5 < fVar8) {
    fVar12 = fVar8 + fVar8;
    param_5 = fVar8 - param_5;
    if (fVar12 <= param_5) {
      param_5 = fVar12;
    }
    fVar13 = fVar8 * 3.0 - param_5;
    fVar8 = ((fVar12 - param_5) * 0.75 * (fVar12 - param_5)) / fVar13;
    *param_2 = fVar15 - fVar8 * *param_4;
    param_2[1] = fVar16 - fVar8 * fVar4;
    param_2[2] = fVar17 - fVar8 * fVar5;
    param_2[3] = (fVar7 + fVar7 + fVar3 + fVar1) - fVar8 * fVar6;
    return fVar13 * param_5 * param_5 * 1.0471976;
  }
  param_2[0] = 0.0;
  param_2[1] = 0.0;
  param_2[2] = 0.0;
  param_2[3] = 0.0;
  return 0.0;
}

