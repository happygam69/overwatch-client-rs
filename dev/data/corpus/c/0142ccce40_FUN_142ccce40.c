
float FUN_142ccce40(float *param_1,undefined1 (*param_2) [16],float *param_3,float *param_4,
                   float param_5)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  float fVar18;
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  float fVar19;
  float fVar20;
  float fVar21;
  float fVar22;
  float fVar23;
  float fVar24;
  float fVar25;
  float fVar26;
  float fVar27;
  float fVar28;
  float fVar29;
  float fVar30;
  
  fVar21 = *param_1;
  fVar22 = param_1[1];
  fVar23 = param_1[2];
  fVar8 = param_1[3];
  fVar16 = param_3[4];
  fVar13 = param_3[5];
  fVar19 = param_3[6];
  fVar1 = param_3[7];
  fVar20 = param_1[8];
  fVar28 = fVar20 + fVar20;
  fVar27 = 0.0;
  fVar25 = 0.0;
  fVar26 = 0.0;
  fVar7 = 0.0;
  fVar4 = (fVar23 * fVar13 - fVar22 * fVar19) + fVar21 * fVar1;
  fVar11 = (fVar21 * fVar19 - fVar23 * fVar16) + fVar22 * fVar1;
  fVar14 = (fVar22 * fVar16 - fVar21 * fVar13) + fVar23 * fVar1;
  fVar17 = (fVar8 * fVar1 - fVar8 * fVar1) + fVar8 * fVar1;
  fVar29 = fVar11 * fVar16 - fVar4 * fVar13;
  fVar11 = fVar14 * fVar13 - fVar11 * fVar19;
  fVar4 = fVar4 * fVar19 - fVar14 * fVar16;
  fVar30 = fVar17 * fVar1 - fVar17 * fVar1;
  fVar11 = fVar11 + fVar11 + fVar21 + *param_3;
  fVar14 = fVar4 + fVar4 + fVar22 + param_3[1];
  fVar17 = fVar29 + fVar29 + fVar23 + param_3[2];
  fVar4 = (fVar14 * param_4[1] + fVar11 * *param_4 + fVar17 * param_4[2]) - param_5;
  if (fVar20 <= fVar4) {
    fVar29 = 0.0;
    fVar4 = fVar27;
    fVar11 = fVar25;
    fVar14 = fVar26;
    fVar17 = fVar7;
  }
  else {
    fVar4 = fVar20 - fVar4;
    if (fVar28 <= fVar4) {
      fVar4 = fVar28;
    }
    fVar29 = fVar20 * 3.0 - fVar4;
    fVar5 = ((fVar28 - fVar4) * 0.75 * (fVar28 - fVar4)) / fVar29;
    fVar29 = fVar29 * fVar4 * fVar4 * 1.0471976;
    fVar4 = fVar11 - fVar5 * *param_4;
    fVar11 = fVar14 - fVar5 * param_4[1];
    fVar14 = fVar17 - fVar5 * param_4[2];
    fVar17 = (fVar30 + fVar30 + fVar8 + param_3[3]) - fVar5 * param_4[3];
  }
  fVar30 = param_1[4];
  fVar5 = param_1[5];
  fVar2 = param_1[6];
  fVar3 = param_1[7];
  fVar6 = (fVar2 * fVar13 - fVar19 * fVar5) + fVar1 * fVar30;
  fVar12 = (fVar30 * fVar19 - fVar16 * fVar2) + fVar1 * fVar5;
  fVar15 = (fVar5 * fVar16 - fVar13 * fVar30) + fVar1 * fVar2;
  fVar18 = (fVar3 * fVar1 - fVar1 * fVar3) + fVar1 * fVar3;
  fVar24 = fVar12 * param_3[4] - fVar13 * fVar6;
  fVar12 = fVar15 * param_3[5] - fVar19 * fVar12;
  fVar15 = fVar6 * param_3[6] - fVar16 * fVar15;
  fVar18 = fVar18 * param_3[7] - fVar1 * fVar18;
  fVar6 = fVar12 + fVar12 + fVar30 + *param_3;
  fVar12 = fVar15 + fVar15 + fVar5 + param_3[1];
  fVar15 = fVar24 + fVar24 + fVar2 + param_3[2];
  param_5 = (param_4[1] * fVar12 + *param_4 * fVar6 + param_4[2] * fVar15) - param_5;
  if (fVar20 <= param_5) {
    fVar28 = 0.0;
  }
  else {
    param_5 = fVar20 - param_5;
    if (fVar28 <= param_5) {
      param_5 = fVar28;
    }
    fVar27 = fVar20 * 3.0 - param_5;
    fVar7 = ((fVar28 - param_5) * 0.75 * (fVar28 - param_5)) / fVar27;
    fVar28 = fVar27 * param_5 * param_5 * 1.0471976;
    fVar27 = fVar6 - fVar7 * *param_4;
    fVar25 = fVar12 - fVar7 * param_4[1];
    fVar26 = fVar15 - fVar7 * param_4[2];
    fVar7 = (fVar18 + fVar18 + fVar3 + param_3[3]) - fVar7 * param_4[3];
  }
  fVar6 = fVar28 + fVar29;
  if (fVar6 <= 0.0) {
    fVar25 = (fVar21 + fVar30) * 0.5;
    fVar26 = (fVar22 + fVar5) * 0.5;
    fVar7 = (fVar23 + fVar2) * 0.5;
    fVar4 = (fVar8 + fVar3) * 0.5;
    fVar23 = 0.0;
    fVar20 = (fVar7 * param_3[5] - fVar19 * fVar26) + fVar1 * fVar25;
    fVar21 = (fVar25 * param_3[6] - fVar16 * fVar7) + fVar1 * fVar26;
    fVar22 = (fVar26 * param_3[4] - fVar13 * fVar25) + fVar1 * fVar7;
    fVar27 = (fVar4 * param_3[7] - fVar1 * fVar4) + fVar1 * fVar4;
    fVar8 = fVar21 * param_3[4] - fVar13 * fVar20;
    fVar13 = fVar22 * param_3[5] - fVar19 * fVar21;
    fVar16 = fVar20 * param_3[6] - fVar16 * fVar22;
    fVar19 = fVar27 * param_3[7] - fVar1 * fVar27;
    fVar20 = param_3[1];
    fVar21 = param_3[2];
    fVar22 = param_3[3];
    *(float *)*param_2 = fVar13 + fVar13 + fVar25 + *param_3;
    *(float *)(*param_2 + 4) = fVar16 + fVar16 + fVar26 + fVar20;
    *(float *)(*param_2 + 8) = fVar8 + fVar8 + fVar7 + fVar21;
    *(float *)(*param_2 + 0xc) = fVar19 + fVar19 + fVar4 + fVar22;
  }
  else {
    auVar9._0_4_ = fVar28 * fVar27 + fVar29 * fVar4;
    auVar9._4_4_ = fVar28 * fVar25 + fVar29 * fVar11;
    auVar9._8_4_ = fVar28 * fVar26 + fVar29 * fVar14;
    auVar9._12_4_ = fVar28 * fVar7 + fVar29 * fVar17;
    auVar10._4_4_ = fVar6;
    auVar10._0_4_ = fVar6;
    auVar10._8_4_ = fVar6;
    auVar10._12_4_ = fVar6;
    auVar10 = divps(auVar9,auVar10);
    *param_2 = auVar10;
    fVar21 = param_1[8];
    fVar23 = (fVar21 * fVar21 * fVar21 * 4.1887903 +
             fVar21 * SQRT((param_1[4] - *param_1) * (param_1[4] - *param_1) +
                           (param_1[5] - param_1[1]) * (param_1[5] - param_1[1]) +
                           (param_1[6] - param_1[2]) * (param_1[6] - param_1[2])) *
             fVar21 * 3.1415927) *
             (((fVar29 + fVar28) * 0.5) / (fVar20 * fVar20 * fVar20 * 4.1887903));
  }
  return fVar23;
}

