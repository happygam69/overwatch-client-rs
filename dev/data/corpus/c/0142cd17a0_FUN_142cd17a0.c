
undefined8
FUN_142cd17a0(float *param_1,float *param_2,float *param_3,float *param_4,float *param_5,
             undefined1 (*param_6) [16],undefined1 (*param_7) [16],float *param_8)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  int iVar14;
  int iVar15;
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
  float fVar30;
  float fVar31;
  float fVar32;
  float fVar33;
  undefined1 auVar29 [16];
  float fVar34;
  float fVar35;
  float fVar36;
  float fVar38;
  float fVar39;
  undefined1 auVar37 [16];
  float fVar40;
  float fVar41;
  float fVar42;
  float fVar43;
  float fVar44;
  float fVar45;
  float fVar46;
  float fVar47;
  
  fVar45 = *param_3;
  fVar46 = param_3[1];
  fVar47 = param_3[2];
  fVar22 = param_3[3];
  fVar27 = *param_4;
  fVar30 = param_4[1];
  fVar32 = param_4[2];
  fVar34 = param_4[3];
  auVar29 = *param_7;
  fVar19 = auVar29._0_4_;
  fVar24 = auVar29._12_4_;
  fVar6 = *param_2;
  fVar7 = param_2[1];
  fVar8 = param_2[2];
  fVar9 = param_2[3];
  auVar1 = *param_6;
  fVar21 = auVar1._0_4_;
  fVar18 = auVar1._12_4_;
  fVar16 = auVar1._4_4_;
  fVar17 = auVar1._8_4_;
  fVar41 = auVar29._4_4_;
  fVar42 = auVar29._8_4_;
  fVar28 = *param_8;
  fVar31 = param_8[1];
  fVar33 = param_8[2];
  fVar35 = param_8[3];
  auVar37._4_4_ = fVar16 - fVar41;
  auVar37._0_4_ = fVar21 - fVar19;
  auVar37._8_4_ = fVar17 - fVar42;
  auVar37._12_4_ = fVar18 - fVar24;
  auVar37 = divps(auVar1,auVar37);
  fVar10 = *param_5;
  fVar11 = param_5[1];
  fVar12 = param_5[2];
  fVar13 = param_5[3];
  auVar2._4_4_ = -(uint)(fVar16 < 0.0);
  auVar2._0_4_ = -(uint)(fVar21 < 0.0);
  auVar2._8_4_ = -(uint)(fVar17 < 0.0);
  auVar2._12_4_ = -(uint)(fVar18 < 0.0);
  iVar14 = movmskps((int)param_5,auVar2);
  fVar36 = auVar37._0_4_ * (fVar27 - fVar45) + fVar45;
  fVar38 = auVar37._4_4_ * (fVar30 - fVar46) + fVar46;
  fVar39 = auVar37._8_4_ * (fVar32 - fVar47) + fVar47;
  fVar40 = auVar37._12_4_ * (fVar34 - fVar22) + fVar22;
  auVar5._4_4_ = -(uint)(fVar31 < 0.0);
  auVar5._0_4_ = -(uint)(fVar28 < 0.0);
  auVar5._8_4_ = -(uint)(fVar33 < 0.0);
  auVar5._12_4_ = -(uint)(fVar35 < 0.0);
  iVar15 = movmskps(iVar14,auVar5);
  if (iVar14 == 0xf) {
    if (iVar15 == 0xf) {
      auVar3._4_4_ = fVar41 - fVar31;
      auVar3._0_4_ = fVar19 - fVar28;
      auVar3._8_4_ = fVar42 - fVar33;
      auVar3._12_4_ = fVar24 - fVar35;
      auVar29 = divps(auVar29,auVar3);
      fVar27 = auVar29._0_4_ * (fVar10 - fVar27) + fVar27;
      fVar30 = auVar29._4_4_ * (fVar11 - fVar30) + fVar30;
      fVar32 = auVar29._8_4_ * (fVar12 - fVar32) + fVar32;
      fVar34 = auVar29._12_4_ * (fVar13 - fVar34) + fVar34;
      fVar18 = ((fVar46 - fVar38) * (fVar32 - fVar39) - (fVar47 - fVar39) * (fVar30 - fVar38)) *
               (fVar6 - fVar36);
      fVar20 = ((fVar47 - fVar39) * (fVar27 - fVar36) - (fVar45 - fVar36) * (fVar32 - fVar39)) *
               (fVar7 - fVar38);
      fVar23 = ((fVar45 - fVar36) * (fVar30 - fVar38) - (fVar46 - fVar38) * (fVar27 - fVar36)) *
               (fVar8 - fVar39);
      fVar25 = (fVar20 + fVar18 + fVar23) * 0.16666667;
      fVar26 = (fVar20 + fVar18 + fVar23) * 0.16666667;
      fVar16 = fVar25 + 0.0;
      fVar17 = fVar26 + 0.0;
      fVar19 = ((fVar46 - fVar30) * (fVar12 - fVar32) - (fVar47 - fVar32) * (fVar11 - fVar30)) *
               (fVar6 - fVar27);
      fVar21 = ((fVar47 - fVar32) * (fVar10 - fVar27) - (fVar45 - fVar27) * (fVar12 - fVar32)) *
               (fVar7 - fVar30);
      fVar24 = ((fVar45 - fVar27) * (fVar11 - fVar30) - (fVar46 - fVar30) * (fVar10 - fVar27)) *
               (fVar8 - fVar32);
      fVar28 = fVar27 + fVar10 + fVar45;
      fVar31 = fVar30 + fVar11 + fVar46;
      fVar33 = fVar32 + fVar12 + fVar47;
      fVar35 = fVar34 + fVar13 + fVar22;
      fVar41 = (fVar21 + fVar19 + fVar24) * 0.16666667;
      fVar42 = (fVar21 + fVar19 + fVar24) * 0.16666667;
      fVar43 = (fVar21 + fVar19 + fVar24) * 0.16666667;
      fVar44 = (fVar21 + fVar19 + fVar24) * 0.16666667;
      fVar19 = (fVar27 + fVar36 + fVar45 + fVar6) * fVar25 * 0.25 + *param_1;
      fVar21 = (fVar30 + fVar38 + fVar46 + fVar7) * fVar26 * 0.25 + param_1[1];
      fVar24 = (fVar32 + fVar39 + fVar47 + fVar8) * (fVar20 + fVar18 + fVar23) * 0.16666667 * 0.25 +
               param_1[2];
      fVar18 = (fVar34 + fVar40 + fVar22 + fVar9) * (fVar20 + fVar18 + fVar23) * 0.16666667 * 0.25 +
               param_1[3];
      fVar45 = fVar41;
      fVar46 = fVar42;
      goto LAB_142cd1b55;
    }
    auVar4._4_4_ = fVar16 - fVar31;
    auVar4._0_4_ = fVar21 - fVar28;
    auVar4._8_4_ = fVar17 - fVar33;
    auVar4._12_4_ = fVar18 - fVar35;
    auVar29 = divps(auVar1,auVar4);
    fVar19 = auVar29._0_4_ * (fVar10 - fVar45) + fVar45;
    fVar24 = auVar29._4_4_ * (fVar11 - fVar46) + fVar46;
    fVar27 = auVar29._8_4_ * (fVar12 - fVar47) + fVar47;
    fVar34 = fVar19 - fVar36;
    fVar21 = fVar24 - fVar38;
    fVar18 = fVar27 - fVar39;
    fVar28 = fVar19 + fVar36 + fVar45;
    fVar31 = fVar24 + fVar38 + fVar46;
    fVar33 = fVar27 + fVar39 + fVar47;
    fVar35 = auVar29._12_4_ * (fVar13 - fVar22) + fVar22 + fVar40 + fVar22;
    fVar24 = fVar18 * (fVar46 - fVar38);
    fVar22 = fVar34 * (fVar47 - fVar39);
    fVar19 = fVar21 * (fVar45 - fVar36);
    fVar21 = fVar21 * (fVar47 - fVar39);
    fVar18 = fVar18 * (fVar45 - fVar36);
    fVar34 = fVar34 * (fVar46 - fVar38);
  }
  else {
    if (iVar15 == 0xf) {
      fVar41 = fVar10 - fVar36;
      fVar42 = fVar11 - fVar38;
      fVar43 = fVar12 - fVar39;
      auVar29._4_4_ = fVar16 - fVar31;
      auVar29._0_4_ = fVar21 - fVar28;
      auVar29._8_4_ = fVar17 - fVar33;
      auVar29._12_4_ = fVar18 - fVar35;
      auVar29 = divps(auVar1,auVar29);
      fVar45 = auVar29._0_4_ * (fVar10 - fVar45) + fVar45;
      fVar46 = auVar29._4_4_ * (fVar11 - fVar46) + fVar46;
      fVar47 = auVar29._8_4_ * (fVar12 - fVar47) + fVar47;
      fVar18 = ((fVar32 - fVar39) * fVar42 - (fVar30 - fVar38) * fVar43) * (fVar6 - fVar36);
      fVar28 = ((fVar27 - fVar36) * fVar43 - (fVar32 - fVar39) * fVar41) * (fVar7 - fVar38);
      fVar33 = ((fVar30 - fVar38) * fVar41 - (fVar27 - fVar36) * fVar42) * (fVar8 - fVar39);
      fVar19 = fVar45 - fVar36;
      fVar24 = fVar46 - fVar38;
      fVar31 = fVar47 - fVar39;
      fVar35 = (fVar28 + fVar18 + fVar33) * 0.16666667;
      fVar20 = (fVar28 + fVar18 + fVar33) * 0.16666667;
      fVar21 = (fVar24 * fVar43 - fVar31 * fVar42) * (fVar6 - fVar36);
      fVar31 = (fVar31 * fVar41 - fVar19 * fVar43) * (fVar7 - fVar38);
      fVar19 = (fVar19 * fVar42 - fVar24 * fVar41) * (fVar8 - fVar39);
      fVar16 = fVar35 + 0.0;
      fVar17 = fVar20 + 0.0;
      fVar41 = (fVar31 + fVar21 + fVar19) * 0.16666667;
      fVar42 = (fVar31 + fVar21 + fVar19) * 0.16666667;
      fVar43 = (fVar31 + fVar21 + fVar19) * 0.16666667;
      fVar44 = (fVar31 + fVar21 + fVar19) * 0.16666667;
      fVar19 = (fVar27 + fVar36 + fVar10 + fVar6) * fVar35 * 0.25 + *param_1;
      fVar21 = (fVar30 + fVar38 + fVar11 + fVar7) * fVar20 * 0.25 + param_1[1];
      fVar24 = (fVar32 + fVar39 + fVar12 + fVar8) * (fVar28 + fVar18 + fVar33) * 0.16666667 * 0.25 +
               param_1[2];
      fVar18 = (fVar34 + fVar40 + fVar13 + fVar9) * (fVar28 + fVar18 + fVar33) * 0.16666667 * 0.25 +
               param_1[3];
      fVar28 = fVar10 + fVar36 + fVar45;
      fVar31 = fVar11 + fVar38 + fVar46;
      fVar33 = fVar12 + fVar39 + fVar47;
      fVar35 = fVar13 + fVar40 + auVar29._12_4_ * (fVar13 - fVar22) + fVar22;
      fVar45 = fVar41;
      fVar46 = fVar42;
      goto LAB_142cd1b55;
    }
    auVar1._4_4_ = fVar41 - fVar31;
    auVar1._0_4_ = fVar19 - fVar28;
    auVar1._8_4_ = fVar42 - fVar33;
    auVar1._12_4_ = fVar24 - fVar35;
    auVar29 = divps(auVar29,auVar1);
    fVar28 = auVar29._0_4_ * (fVar10 - fVar27) + fVar27;
    fVar31 = auVar29._4_4_ * (fVar11 - fVar30) + fVar30;
    fVar33 = auVar29._8_4_ * (fVar12 - fVar32) + fVar32;
    fVar19 = fVar28 - fVar36;
    fVar24 = fVar31 - fVar38;
    fVar22 = fVar33 - fVar39;
    fVar28 = fVar27 + fVar36 + fVar28;
    fVar31 = fVar30 + fVar38 + fVar31;
    fVar33 = fVar32 + fVar39 + fVar33;
    fVar35 = fVar34 + fVar40 + auVar29._12_4_ * (fVar13 - fVar34) + fVar34;
    fVar21 = fVar22 * (fVar30 - fVar38);
    fVar18 = fVar19 * (fVar32 - fVar39);
    fVar34 = fVar24 * (fVar27 - fVar36);
    fVar24 = fVar24 * (fVar32 - fVar39);
    fVar22 = fVar22 * (fVar27 - fVar36);
    fVar19 = fVar19 * (fVar30 - fVar38);
  }
  fVar21 = (fVar24 - fVar21) * (fVar6 - fVar36);
  fVar24 = (fVar22 - fVar18) * (fVar7 - fVar38);
  fVar19 = (fVar19 - fVar34) * (fVar8 - fVar39);
  fVar16 = (fVar24 + fVar21 + fVar19) * 0.16666667;
  fVar17 = (fVar24 + fVar21 + fVar19) * 0.16666667;
  fVar43 = (fVar24 + fVar21 + fVar19) * 0.16666667;
  fVar44 = (fVar24 + fVar21 + fVar19) * 0.16666667;
  fVar19 = *param_1;
  fVar21 = param_1[1];
  fVar24 = param_1[2];
  fVar18 = param_1[3];
  fVar41 = fVar16;
  fVar42 = fVar17;
  fVar45 = 0.0;
  fVar46 = 0.0;
LAB_142cd1b55:
  *param_1 = fVar41 * 0.25 * (fVar28 + fVar6) + fVar19;
  param_1[1] = fVar42 * 0.25 * (fVar31 + fVar7) + fVar21;
  param_1[2] = fVar43 * 0.25 * (fVar33 + fVar8) + fVar24;
  param_1[3] = fVar44 * 0.25 * (fVar35 + fVar9) + fVar18;
  return CONCAT44(fVar46 + fVar17,fVar45 + fVar16);
}

