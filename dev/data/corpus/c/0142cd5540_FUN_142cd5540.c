
float * FUN_142cd5540(float *param_1,float *param_2,float *param_3,float *param_4)

{
  float *pfVar1;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  longlong lVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar12;
  float fVar13;
  undefined1 auVar11 [16];
  float fVar15;
  undefined1 auVar14 [16];
  float fVar16;
  float fVar17;
  float fVar18;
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
  float fVar31;
  float fVar32;
  float fVar33;
  
  fVar10 = param_1[0xe];
  fVar19 = *param_1;
  fVar20 = param_1[1];
  fVar21 = param_1[2];
  fVar22 = param_1[3];
  fVar23 = param_1[4];
  fVar24 = param_1[5];
  fVar25 = param_1[6];
  fVar26 = param_1[7];
  fVar30 = param_1[0x14];
  fVar31 = param_1[0x15];
  fVar32 = param_1[0x16];
  fVar33 = param_1[0x17];
  if (0 < (int)fVar10) {
    fVar5 = param_1[0x10];
    fVar6 = param_1[0x11];
    fVar9 = param_1[0x12];
    fVar7 = param_1[0x13];
    pfVar1 = *(float **)(param_1 + 0xc);
    fVar12 = fVar6 + fVar6;
    fVar13 = fVar9 + fVar9;
    fVar8 = (fVar5 + fVar5) * fVar5;
    fVar16 = (1.0 - fVar12 * fVar6) - fVar13 * fVar9;
    fVar17 = (1.0 - fVar8) - fVar13 * fVar9;
    fVar18 = (1.0 - fVar8) - fVar12 * fVar6;
    fVar15 = fVar7 * (fVar5 + fVar5);
    fVar27 = fVar7 * fVar12 + fVar13 * fVar5;
    fVar28 = fVar7 * fVar13 + fVar12 * fVar5;
    fVar29 = fVar15 + fVar13 * fVar6;
    fVar8 = fVar13 * fVar5 - fVar7 * fVar12;
    fVar7 = fVar12 * fVar5 - fVar7 * fVar13;
    fVar15 = fVar13 * fVar6 - fVar15;
    fVar5 = *pfVar1;
    fVar6 = pfVar1[1];
    fVar9 = pfVar1[2];
    auVar14._0_8_ =
         CONCAT44(fVar5 * fVar28 + fVar6 * fVar17 + fVar9 * fVar15,
                  fVar5 * fVar16 + fVar6 * fVar7 + fVar9 * fVar27);
    auVar14._8_4_ = fVar5 * fVar8 + fVar6 * fVar29 + fVar9 * fVar18;
    auVar14._12_4_ = fVar5 * 0.0 + fVar6 * 0.0 + fVar9 * 0.0;
    auVar11._8_4_ = auVar14._8_4_;
    auVar11._0_8_ = auVar14._0_8_;
    auVar11._12_4_ = auVar14._12_4_;
    if (1 < (longlong)(int)fVar10) {
      lVar4 = (longlong)(int)fVar10 + -1;
      do {
        fVar10 = pfVar1[4];
        fVar5 = pfVar1[5];
        fVar6 = pfVar1[6];
        fVar9 = fVar10 * fVar16 + fVar5 * fVar7 + fVar6 * fVar27;
        fVar12 = fVar10 * fVar28 + fVar5 * fVar17 + fVar6 * fVar15;
        fVar13 = fVar10 * fVar8 + fVar5 * fVar29 + fVar6 * fVar18;
        fVar10 = fVar10 * 0.0 + fVar5 * 0.0 + fVar6 * 0.0;
        auVar2._4_4_ = fVar12;
        auVar2._0_4_ = fVar9;
        auVar2._8_4_ = fVar13;
        auVar2._12_4_ = fVar10;
        auVar14 = minps(auVar14,auVar2);
        auVar3._4_4_ = fVar12;
        auVar3._0_4_ = fVar9;
        auVar3._8_4_ = fVar13;
        auVar3._12_4_ = fVar10;
        auVar11 = maxps(auVar11,auVar3);
        lVar4 = lVar4 + -1;
        pfVar1 = pfVar1 + 4;
      } while (lVar4 != 0);
    }
    fVar10 = (auVar11._0_4_ + auVar14._0_4_) * 0.5;
    fVar5 = (auVar11._4_4_ + auVar14._4_4_) * 0.5;
    fVar6 = (auVar11._8_4_ + auVar14._8_4_) * 0.5;
    fVar9 = (auVar11._12_4_ + auVar14._12_4_) * 0.5;
    fVar19 = fVar19 + fVar10;
    fVar20 = fVar20 + fVar5;
    fVar21 = fVar21 + fVar6;
    fVar22 = fVar22 + fVar9;
    fVar23 = fVar23 + fVar10;
    fVar24 = fVar24 + fVar5;
    fVar25 = fVar25 + fVar6;
    fVar26 = fVar26 + fVar9;
    fVar30 = fVar30 + (auVar11._0_4_ - auVar14._0_4_) * 0.5;
    fVar31 = fVar31 + (auVar11._4_4_ - auVar14._4_4_) * 0.5;
    fVar32 = fVar32 + (auVar11._8_4_ - auVar14._8_4_) * 0.5;
    fVar33 = fVar33 + (auVar11._12_4_ - auVar14._12_4_) * 0.5;
  }
  *param_3 = fVar19;
  param_3[1] = fVar20;
  param_3[2] = fVar21;
  param_3[3] = fVar22;
  *param_4 = fVar23;
  param_4[1] = fVar24;
  param_4[2] = fVar25;
  param_4[3] = fVar26;
  *param_2 = fVar30;
  param_2[1] = fVar31;
  param_2[2] = fVar32;
  param_2[3] = fVar33;
  return param_2;
}

