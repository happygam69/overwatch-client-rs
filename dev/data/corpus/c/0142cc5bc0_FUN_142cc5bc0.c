
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc5bc0(float *param_1,float *param_2)

{
  int iVar1;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
  undefined1 auVar13 [16];
  undefined1 auVar14 [16];
  undefined1 auVar15 [16];
  undefined1 auVar16 [16];
  undefined1 auVar17 [16];
  undefined1 auVar18 [16];
  undefined1 auVar19 [16];
  float fVar20;
  float fVar22;
  float fVar23;
  undefined1 auVar21 [16];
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
  float fVar34;
  float fVar35;
  float fVar36;
  float fVar37;
  float fVar38;
  float fVar39;
  float fVar40;
  float fVar41;
  float fVar42;
  float fVar43;
  float fVar44;
  float fVar45;
  float fVar46;
  float fVar47;
  float fVar48;
  float fVar49;
  float fVar50;
  float fVar51;
  
  fVar48 = *param_2;
  fVar50 = param_2[1];
  fVar51 = param_2[2];
  fVar20 = *param_1 - fVar48;
  fVar22 = param_1[1] - fVar50;
  fVar23 = param_1[2] - fVar51;
  fVar35 = param_1[4] - fVar48;
  fVar36 = param_1[5] - fVar50;
  fVar37 = param_1[6] - fVar51;
  fVar48 = param_1[8] - fVar48;
  fVar50 = param_1[9] - fVar50;
  fVar51 = param_1[10] - fVar51;
  fVar32 = fVar35 - fVar20;
  fVar33 = fVar36 - fVar22;
  fVar34 = fVar37 - fVar23;
  fVar24 = fVar20 * fVar32 + fVar22 * fVar33 + fVar23 * fVar34;
  fVar46 = fVar35 * fVar32 + fVar36 * fVar33 + fVar37 * fVar34;
  fVar25 = -fVar24;
  fVar27 = -fVar24;
  fVar29 = -fVar24;
  fVar24 = -fVar24;
  fVar26 = fVar48 - fVar20;
  fVar28 = fVar50 - fVar22;
  fVar30 = fVar51 - fVar23;
  fVar38 = fVar20 * fVar26 + fVar22 * fVar28 + fVar23 * fVar30;
  fVar47 = fVar48 * fVar26 + fVar50 * fVar28 + fVar51 * fVar30;
  fVar39 = -fVar38;
  fVar40 = -fVar38;
  fVar41 = -fVar38;
  fVar38 = -fVar38;
  fVar42 = fVar35 * (fVar48 - fVar35) + fVar36 * (fVar50 - fVar36) + fVar37 * (fVar51 - fVar37);
  fVar43 = -fVar42;
  fVar44 = -fVar42;
  fVar45 = -fVar42;
  fVar42 = -fVar42;
  fVar49 = fVar48 * (fVar48 - fVar35) + fVar50 * (fVar50 - fVar36) + fVar51 * (fVar51 - fVar37);
  fVar31 = fVar28 * fVar32 - fVar33 * fVar26;
  fVar28 = fVar30 * fVar33 - fVar34 * fVar28;
  fVar30 = fVar26 * fVar34 - fVar32 * fVar30;
  fVar26 = (fVar36 * fVar51 - fVar50 * fVar37) * fVar28 +
           (fVar37 * fVar48 - fVar51 * fVar35) * fVar30 +
           (fVar35 * fVar50 - fVar48 * fVar36) * fVar31;
  fVar50 = (fVar50 * fVar23 - fVar22 * fVar51) * fVar28 +
           (fVar51 * fVar20 - fVar23 * fVar48) * fVar30 +
           (fVar48 * fVar22 - fVar20 * fVar50) * fVar31;
  auVar11._4_4_ = -(uint)(fVar27 <= 0.0);
  auVar11._0_4_ = -(uint)(fVar25 <= 0.0);
  auVar11._8_4_ = -(uint)(fVar29 <= 0.0);
  auVar11._12_4_ = -(uint)(fVar24 <= 0.0);
  fVar48 = (fVar22 * fVar37 - fVar36 * fVar23) * fVar28 +
           (fVar23 * fVar35 - fVar37 * fVar20) * fVar30 +
           (fVar20 * fVar36 - fVar35 * fVar22) * fVar31;
  iVar1 = movmskps((int)&stack0x00000000,auVar11);
  if ((((iVar1 != 0xf) ||
       (auVar12._4_4_ = -(uint)(fVar40 <= 0.0), auVar12._0_4_ = -(uint)(fVar39 <= 0.0),
       auVar12._8_4_ = -(uint)(fVar41 <= 0.0), auVar12._12_4_ = -(uint)(fVar38 <= 0.0),
       iVar1 = movmskps(0xf,auVar12), iVar1 != 0xf)) &&
      ((auVar13._4_4_ = -(uint)(fVar46 <= 0.0), auVar13._0_4_ = -(uint)(fVar46 <= 0.0),
       auVar13._8_4_ = -(uint)(fVar46 <= 0.0), auVar13._12_4_ = -(uint)(fVar46 <= 0.0),
       iVar1 = movmskps(iVar1,auVar13), iVar1 != 0xf ||
       (auVar14._4_4_ = -(uint)(fVar44 <= 0.0), auVar14._0_4_ = -(uint)(fVar43 <= 0.0),
       auVar14._8_4_ = -(uint)(fVar45 <= 0.0), auVar14._12_4_ = -(uint)(fVar42 <= 0.0),
       iVar1 = movmskps(0xf,auVar14), iVar1 != 0xf)))) &&
     ((auVar15._4_4_ = -(uint)(fVar47 <= 0.0), auVar15._0_4_ = -(uint)(fVar47 <= 0.0),
      auVar15._8_4_ = -(uint)(fVar47 <= 0.0), auVar15._12_4_ = -(uint)(fVar47 <= 0.0),
      iVar1 = movmskps(iVar1,auVar15), iVar1 != 0xf ||
      (auVar16._4_4_ = -(uint)(fVar49 <= 0.0), auVar16._0_4_ = -(uint)(fVar49 <= 0.0),
      auVar16._8_4_ = -(uint)(fVar49 <= 0.0), auVar16._12_4_ = -(uint)(fVar49 <= 0.0),
      iVar1 = movmskps(0xf,auVar16), iVar1 != 0xf)))) {
    auVar2._4_4_ = -(uint)(0.0 < fVar46);
    auVar2._0_4_ = -(uint)(0.0 < fVar46);
    auVar2._8_4_ = -(uint)(0.0 < fVar46);
    auVar2._12_4_ = -(uint)(0.0 < fVar46);
    iVar1 = movmskps(iVar1,auVar2);
    if ((iVar1 == 0xf) &&
       ((auVar3._4_4_ = -(uint)(0.0 < fVar27), auVar3._0_4_ = -(uint)(0.0 < fVar25),
        auVar3._8_4_ = -(uint)(0.0 < fVar29), auVar3._12_4_ = -(uint)(0.0 < fVar24),
        iVar1 = movmskps(0xf,auVar3), iVar1 == 0xf &&
        (auVar4._4_4_ = -(uint)(fVar48 <= 0.0), auVar4._0_4_ = -(uint)(fVar48 <= 0.0),
        auVar4._8_4_ = -(uint)(fVar48 <= 0.0), auVar4._12_4_ = -(uint)(fVar48 <= 0.0),
        iVar1 = movmskps(0xf,auVar4), iVar1 == 0xf)))) {
      auVar17._0_4_ = fVar25 + fVar46;
      auVar17._4_4_ = fVar27 + fVar46;
      auVar17._8_4_ = fVar29 + fVar46;
      auVar17._12_4_ = fVar24 + fVar46;
      divps(_DAT_142fa62f0,auVar17);
    }
    else {
      auVar5._4_4_ = -(uint)(0.0 < fVar47);
      auVar5._0_4_ = -(uint)(0.0 < fVar47);
      auVar5._8_4_ = -(uint)(0.0 < fVar47);
      auVar5._12_4_ = -(uint)(0.0 < fVar47);
      iVar1 = movmskps(iVar1,auVar5);
      if ((iVar1 == 0xf) &&
         ((auVar6._4_4_ = -(uint)(0.0 < fVar40), auVar6._0_4_ = -(uint)(0.0 < fVar39),
          auVar6._8_4_ = -(uint)(0.0 < fVar41), auVar6._12_4_ = -(uint)(0.0 < fVar38),
          iVar1 = movmskps(0xf,auVar6), iVar1 == 0xf &&
          (auVar7._4_4_ = -(uint)(fVar50 <= 0.0), auVar7._0_4_ = -(uint)(fVar50 <= 0.0),
          auVar7._8_4_ = -(uint)(fVar50 <= 0.0), auVar7._12_4_ = -(uint)(fVar50 <= 0.0),
          iVar1 = movmskps(0xf,auVar7), iVar1 == 0xf)))) {
        auVar18._0_4_ = fVar39 + fVar47;
        auVar18._4_4_ = fVar40 + fVar47;
        auVar18._8_4_ = fVar41 + fVar47;
        auVar18._12_4_ = fVar38 + fVar47;
        divps(_DAT_142fa62f0,auVar18);
      }
      else {
        auVar8._4_4_ = -(uint)(0.0 < fVar49);
        auVar8._0_4_ = -(uint)(0.0 < fVar49);
        auVar8._8_4_ = -(uint)(0.0 < fVar49);
        auVar8._12_4_ = -(uint)(0.0 < fVar49);
        iVar1 = movmskps(iVar1,auVar8);
        if ((iVar1 == 0xf) &&
           ((auVar9._4_4_ = -(uint)(0.0 < fVar44), auVar9._0_4_ = -(uint)(0.0 < fVar43),
            auVar9._8_4_ = -(uint)(0.0 < fVar45), auVar9._12_4_ = -(uint)(0.0 < fVar42),
            iVar1 = movmskps(0xf,auVar9), iVar1 == 0xf &&
            (auVar10._4_4_ = -(uint)(fVar26 <= 0.0), auVar10._0_4_ = -(uint)(fVar26 <= 0.0),
            auVar10._8_4_ = -(uint)(fVar26 <= 0.0), auVar10._12_4_ = -(uint)(fVar26 <= 0.0),
            iVar1 = movmskps(0xf,auVar10), iVar1 == 0xf)))) {
          auVar19._0_4_ = fVar43 + fVar49;
          auVar19._4_4_ = fVar44 + fVar49;
          auVar19._8_4_ = fVar45 + fVar49;
          auVar19._12_4_ = fVar42 + fVar49;
          divps(_DAT_142fa62f0,auVar19);
        }
        else {
          auVar21._0_4_ = fVar50 + fVar26 + fVar48;
          auVar21._4_4_ = fVar50 + fVar26 + fVar48;
          auVar21._8_4_ = fVar50 + fVar26 + fVar48;
          auVar21._12_4_ = fVar50 + fVar26 + fVar48;
          divps(_DAT_142fa62f0,auVar21);
        }
      }
    }
  }
  return;
}

