// BoxTriangleOverlap @ 0x142cd58a0 (v2b 0x7ff7c79f58a0), extent 0x2cd58a0-0x2cd5c79
// signature: undefined FUN_142cd58a0(void)
// Fetched from the Ghidra bridge; do not hand-edit the body.


uint FUN_142cd58a0(float *param_1,float *param_2,float *param_3,float *param_4)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  uint uVar4;
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
  undefined1 auVar13 [16];
  float fVar14;
  float fVar15;
  float fVar17;
  float fVar18;
  float fVar19;
  undefined1 auVar16 [16];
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
  
  fVar31 = *param_3;
  fVar32 = param_3[1];
  fVar33 = param_3[2];
  fVar34 = param_3[3];
  fVar15 = *param_4;
  fVar20 = param_4[1];
  fVar21 = param_4[2];
  fVar22 = param_4[3];
  fVar14 = (param_1[4] + *param_1) * 0.5;
  fVar17 = (param_1[5] + param_1[1]) * 0.5;
  fVar18 = (param_1[6] + param_1[2]) * 0.5;
  fVar19 = (param_1[7] + param_1[3]) * 0.5;
  fVar23 = (param_1[4] - *param_1) * 0.5;
  fVar24 = (param_1[5] - param_1[1]) * 0.5;
  fVar25 = (param_1[6] - param_1[2]) * 0.5;
  fVar26 = (param_1[7] - param_1[3]) * 0.5;
  fVar35 = *param_2;
  fVar36 = param_2[1];
  fVar37 = param_2[2];
  fVar38 = param_2[3];
  fVar27 = fVar15 - fVar14;
  fVar28 = fVar20 - fVar17;
  fVar29 = fVar21 - fVar18;
  fVar30 = fVar22 - fVar19;
  fVar39 = fVar35 - fVar14;
  fVar40 = fVar36 - fVar17;
  fVar41 = fVar37 - fVar18;
  fVar42 = fVar38 - fVar19;
  fVar14 = fVar31 - fVar14;
  fVar17 = fVar32 - fVar17;
  fVar18 = fVar33 - fVar18;
  fVar19 = fVar34 - fVar19;
  auVar5._4_4_ = fVar40;
  auVar5._0_4_ = fVar39;
  auVar5._8_4_ = fVar41;
  auVar5._12_4_ = fVar42;
  auVar11._4_4_ = fVar40;
  auVar11._0_4_ = fVar39;
  auVar11._8_4_ = fVar41;
  auVar11._12_4_ = fVar42;
  auVar12._4_4_ = fVar17;
  auVar12._0_4_ = fVar14;
  auVar12._8_4_ = fVar18;
  auVar12._12_4_ = fVar19;
  auVar6 = maxps(auVar5,auVar12);
  auVar3._4_4_ = fVar17;
  auVar3._0_4_ = fVar14;
  auVar3._8_4_ = fVar18;
  auVar3._12_4_ = fVar19;
  auVar12 = minps(auVar11,auVar3);
  auVar7._4_4_ = fVar28;
  auVar7._0_4_ = fVar27;
  auVar7._8_4_ = fVar29;
  auVar7._12_4_ = fVar30;
  auVar7 = maxps(auVar6,auVar7);
  auVar6._4_4_ = fVar28;
  auVar6._0_4_ = fVar27;
  auVar6._8_4_ = fVar29;
  auVar6._12_4_ = fVar30;
  auVar6 = minps(auVar12,auVar6);
  auVar16._0_4_ = -fVar23 - auVar7._0_4_;
  auVar16._4_4_ = -fVar24 - auVar7._4_4_;
  auVar16._8_4_ = -fVar25 - auVar7._8_4_;
  auVar16._12_4_ = -fVar26 - auVar7._12_4_;
  auVar13._0_4_ = auVar6._0_4_ - fVar23;
  auVar13._4_4_ = auVar6._4_4_ - fVar24;
  auVar13._8_4_ = auVar6._8_4_ - fVar25;
  auVar13._12_4_ = auVar6._12_4_ - fVar26;
  auVar7 = maxps(auVar13,auVar16);
  auVar8._4_4_ = -(uint)(0.0 < auVar7._4_4_);
  auVar8._0_4_ = -(uint)(0.0 < auVar7._0_4_);
  auVar8._8_4_ = -(uint)(0.0 < auVar7._8_4_);
  auVar8._12_4_ = -(uint)(0.0 < auVar7._12_4_);
  uVar4 = movmskps((int)&stack0x00000000,auVar8);
  if ((uVar4 & 7) == 0) {
    fVar43 = fVar31 - fVar35;
    fVar44 = fVar32 - fVar36;
    fVar45 = fVar33 - fVar37;
    fVar46 = fVar34 - fVar38;
    fVar31 = fVar15 - fVar31;
    fVar32 = fVar20 - fVar32;
    fVar33 = fVar21 - fVar33;
    fVar34 = fVar22 - fVar34;
    fVar35 = fVar35 - fVar15;
    fVar36 = fVar36 - fVar20;
    fVar37 = fVar37 - fVar21;
    fVar38 = fVar38 - fVar22;
    fVar20 = fVar32 * fVar43 - fVar44 * fVar31;
    fVar21 = fVar33 * fVar44 - fVar45 * fVar32;
    fVar22 = fVar31 * fVar45 - fVar43 * fVar33;
    fVar15 = ABS(fVar21) * fVar23 + ABS(fVar22) * fVar24 + ABS(fVar20) * fVar25;
    fVar20 = fVar21 * fVar39 + fVar22 * fVar40 + fVar20 * fVar41;
    auVar1._4_4_ = -(uint)(0.0 < ABS(fVar20) - fVar15);
    auVar1._0_4_ = -(uint)(0.0 < ABS(fVar20) - fVar15);
    auVar1._8_4_ = -(uint)(0.0 < ABS(fVar20) - fVar15);
    auVar1._12_4_ = -(uint)(0.0 < ABS(fVar20) - fVar15);
    uVar4 = movmskps(uVar4,auVar1);
    if (uVar4 != 0xf) {
      fVar15 = 1.0 / SQRT(fVar43 * fVar43 + fVar44 * fVar44 + fVar45 * fVar45);
      fVar20 = fVar15 * fVar43;
      fVar21 = fVar15 * fVar44;
      fVar22 = fVar15 * fVar45;
      fVar15 = fVar15 * fVar46;
      auVar9._4_4_ = -(uint)(0.005 < (ABS((fVar27 + fVar39) * fVar22 - fVar20 * (fVar29 + fVar41)) *
                                      0.5 - ABS(fVar35 * fVar22 - fVar20 * fVar37) * 0.5) -
                                     (ABS(fVar20) * fVar25 + fVar23 * ABS(fVar22)));
      auVar9._0_4_ = -(uint)(0.005 < (ABS((fVar29 + fVar41) * fVar21 - fVar22 * (fVar28 + fVar40)) *
                                      0.5 - ABS(fVar37 * fVar21 - fVar22 * fVar36) * 0.5) -
                                     (ABS(fVar22) * fVar24 + fVar25 * ABS(fVar21)));
      auVar9._8_4_ = -(uint)(0.005 < (ABS((fVar28 + fVar40) * fVar20 - fVar21 * (fVar27 + fVar39)) *
                                      0.5 - ABS(fVar36 * fVar20 - fVar21 * fVar35) * 0.5) -
                                     (ABS(fVar21) * fVar23 + fVar24 * ABS(fVar20)));
      auVar9._12_4_ =
           -(uint)(0.005 < (ABS((fVar30 + fVar42) * fVar15 - fVar15 * (fVar30 + fVar42)) * 0.5 -
                           ABS(fVar38 * fVar15 - fVar15 * fVar38) * 0.5) -
                           (ABS(fVar15) * fVar26 + fVar26 * ABS(fVar15)));
      uVar4 = movmskps(uVar4,auVar9);
      if ((uVar4 & 7) == 0) {
        fVar15 = 1.0 / SQRT(fVar31 * fVar31 + fVar32 * fVar32 + fVar33 * fVar33);
        fVar20 = fVar15 * fVar31;
        fVar21 = fVar15 * fVar32;
        fVar22 = fVar15 * fVar33;
        fVar15 = fVar15 * fVar34;
        auVar10._4_4_ =
             -(uint)(0.005 < (ABS((fVar14 + fVar39) * fVar22 - fVar20 * (fVar18 + fVar41)) * 0.5 -
                             ABS(fVar22 * fVar43 - fVar20 * fVar45) * 0.5) -
                             (ABS(fVar20) * fVar25 + ABS(fVar22) * fVar23));
        auVar10._0_4_ =
             -(uint)(0.005 < (ABS((fVar18 + fVar41) * fVar21 - fVar22 * (fVar17 + fVar40)) * 0.5 -
                             ABS(fVar21 * fVar45 - fVar22 * fVar44) * 0.5) -
                             (ABS(fVar22) * fVar24 + ABS(fVar21) * fVar25));
        auVar10._8_4_ =
             -(uint)(0.005 < (ABS((fVar17 + fVar40) * fVar20 - fVar21 * (fVar14 + fVar39)) * 0.5 -
                             ABS(fVar20 * fVar44 - fVar21 * fVar43) * 0.5) -
                             (ABS(fVar21) * fVar23 + ABS(fVar20) * fVar24));
        auVar10._12_4_ =
             -(uint)(0.005 < (ABS((fVar19 + fVar42) * fVar15 - fVar15 * (fVar19 + fVar42)) * 0.5 -
                             ABS(fVar15 * fVar46 - fVar15 * fVar46) * 0.5) -
                             (ABS(fVar15) * fVar26 + ABS(fVar15) * fVar26));
        uVar4 = movmskps(uVar4,auVar10);
        if ((uVar4 & 7) == 0) {
          fVar15 = 1.0 / SQRT(fVar35 * fVar35 + fVar36 * fVar36 + fVar37 * fVar37);
          fVar35 = fVar15 * fVar35;
          fVar36 = fVar15 * fVar36;
          fVar37 = fVar15 * fVar37;
          fVar15 = fVar15 * fVar38;
          auVar2._4_4_ = -(uint)(0.005 < (ABS((fVar27 + fVar14) * fVar37 -
                                              fVar35 * (fVar29 + fVar18)) * 0.5 -
                                         ABS(fVar31 * fVar37 - fVar35 * fVar33) * 0.5) -
                                         (ABS(fVar35) * fVar25 + ABS(fVar37) * fVar23));
          auVar2._0_4_ = -(uint)(0.005 < (ABS((fVar29 + fVar18) * fVar36 -
                                              fVar37 * (fVar28 + fVar17)) * 0.5 -
                                         ABS(fVar33 * fVar36 - fVar37 * fVar32) * 0.5) -
                                         (ABS(fVar37) * fVar24 + ABS(fVar36) * fVar25));
          auVar2._8_4_ = -(uint)(0.005 < (ABS((fVar28 + fVar17) * fVar35 -
                                              fVar36 * (fVar27 + fVar14)) * 0.5 -
                                         ABS(fVar32 * fVar35 - fVar36 * fVar31) * 0.5) -
                                         (ABS(fVar36) * fVar23 + ABS(fVar35) * fVar24));
          auVar2._12_4_ =
               -(uint)(0.005 < (ABS((fVar30 + fVar19) * fVar15 - fVar15 * (fVar30 + fVar19)) * 0.5 -
                               ABS(fVar34 * fVar15 - fVar15 * fVar34) * 0.5) -
                               (ABS(fVar15) * fVar26 + ABS(fVar15) * fVar26));
          uVar4 = movmskps(uVar4,auVar2);
          return CONCAT31((int3)(uVar4 >> 8),(uVar4 & 7) == 0);
        }
      }
    }
  }
  return uVar4 & 0xffffff00;
}

