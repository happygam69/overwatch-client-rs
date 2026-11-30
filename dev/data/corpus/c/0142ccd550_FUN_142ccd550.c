
float * FUN_142ccd550(float *param_1,float *param_2,float *param_3,float *param_4)

{
  float fVar1;
  undefined1 auVar2 [16];
  float fVar3;
  float fVar4;
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  undefined1 auVar16 [16];
  undefined1 auVar17 [16];
  undefined1 auVar18 [16];
  undefined1 auVar19 [16];
  
  fVar1 = param_1[8];
  fVar15 = param_1[4];
  fVar3 = param_1[5];
  fVar4 = param_1[6];
  fVar8 = *param_1;
  fVar9 = param_1[1];
  fVar10 = param_1[2];
  auVar16._0_8_ =
       CONCAT44(fVar8 * param_3[1] + param_3[0xd] + fVar9 * param_3[5] + fVar10 * param_3[9],
                fVar8 * *param_3 + param_3[0xc] + fVar9 * param_3[4] + fVar10 * param_3[8]);
  auVar16._8_4_ = fVar8 * param_3[2] + param_3[0xe] + fVar9 * param_3[6] + fVar10 * param_3[10];
  auVar16._12_4_ = fVar8 * param_3[3] + param_3[0xf] + fVar9 * param_3[7] + fVar10 * param_3[0xb];
  auVar18._0_8_ =
       CONCAT44(fVar8 * param_4[1] + param_4[0xd] + fVar9 * param_4[5] + fVar10 * param_4[9],
                fVar8 * *param_4 + param_4[0xc] + fVar9 * param_4[4] + fVar10 * param_4[8]);
  auVar18._8_4_ = fVar8 * param_4[2] + param_4[0xe] + fVar9 * param_4[6] + fVar10 * param_4[10];
  auVar18._12_4_ = fVar8 * param_4[3] + param_4[0xf] + fVar9 * param_4[7] + fVar10 * param_4[0xb];
  fVar8 = fVar15 * *param_3 + param_3[0xc] + fVar3 * param_3[4] + fVar4 * param_3[8];
  fVar9 = fVar15 * param_3[1] + param_3[0xd] + fVar3 * param_3[5] + fVar4 * param_3[9];
  fVar10 = fVar15 * param_3[2] + param_3[0xe] + fVar3 * param_3[6] + fVar4 * param_3[10];
  fVar11 = fVar15 * param_3[3] + param_3[0xf] + fVar3 * param_3[7] + fVar4 * param_3[0xb];
  auVar6._8_4_ = auVar16._8_4_;
  auVar6._0_8_ = auVar16._0_8_;
  auVar6._12_4_ = auVar16._12_4_;
  fVar12 = fVar15 * *param_4 + param_4[0xc] + fVar3 * param_4[4] + fVar4 * param_4[8];
  fVar13 = fVar15 * param_4[1] + param_4[0xd] + fVar3 * param_4[5] + fVar4 * param_4[9];
  fVar14 = fVar15 * param_4[2] + param_4[0xe] + fVar3 * param_4[6] + fVar4 * param_4[10];
  fVar15 = fVar15 * param_4[3] + param_4[0xf] + fVar3 * param_4[7] + fVar4 * param_4[0xb];
  auVar5._8_4_ = auVar18._8_4_;
  auVar5._0_8_ = auVar18._0_8_;
  auVar5._12_4_ = auVar18._12_4_;
  auVar17._4_4_ = fVar9;
  auVar17._0_4_ = fVar8;
  auVar17._8_4_ = fVar10;
  auVar17._12_4_ = fVar11;
  auVar17 = maxps(auVar16,auVar17);
  auVar19._4_4_ = fVar13;
  auVar19._0_4_ = fVar12;
  auVar19._8_4_ = fVar14;
  auVar19._12_4_ = fVar15;
  auVar19 = maxps(auVar18,auVar19);
  auVar7._4_4_ = fVar9;
  auVar7._0_4_ = fVar8;
  auVar7._8_4_ = fVar10;
  auVar7._12_4_ = fVar11;
  auVar7 = minps(auVar6,auVar7);
  auVar19 = maxps(auVar17,auVar19);
  auVar2._4_4_ = fVar13;
  auVar2._0_4_ = fVar12;
  auVar2._8_4_ = fVar14;
  auVar2._12_4_ = fVar15;
  auVar17 = minps(auVar5,auVar2);
  auVar17 = minps(auVar7,auVar17);
  param_2[4] = auVar19._0_4_ + fVar1;
  param_2[5] = auVar19._4_4_ + fVar1;
  param_2[6] = auVar19._8_4_ + fVar1;
  param_2[7] = auVar19._12_4_ + fVar1;
  *param_2 = auVar17._0_4_ - fVar1;
  param_2[1] = auVar17._4_4_ - fVar1;
  param_2[2] = auVar17._8_4_ - fVar1;
  param_2[3] = auVar17._12_4_ - fVar1;
  return param_2;
}

