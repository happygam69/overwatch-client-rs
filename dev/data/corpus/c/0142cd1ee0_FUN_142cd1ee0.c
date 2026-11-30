
void FUN_142cd1ee0(longlong param_1,float *param_2,float param_3,float *param_4)

{
  float *pfVar1;
  byte bVar2;
  byte bVar3;
  float *pfVar4;
  longlong lVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  int iVar9;
  ulonglong uVar10;
  longlong lVar11;
  float fVar12;
  undefined1 auVar13 [16];
  float fVar14;
  float fVar15;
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
  float fVar34;
  float fVar35;
  float fVar36;
  float fVar37;
  float fVar38;
  float fVar41;
  float fVar42;
  float fVar43;
  undefined1 auVar39 [16];
  undefined1 auVar40 [16];
  float fVar44;
  float fVar45;
  float fVar46;
  float fVar47;
  float fVar48;
  float fVar49;
  float fStack_138;
  float fStack_134;
  float fStack_130;
  float fStack_12c;
  
  fStack_138 = 0.0;
  fStack_134 = 0.0;
  fStack_130 = 0.0;
  fStack_12c = 0.0;
  pfVar4 = *(float **)(param_1 + 0x10);
  fVar12 = *pfVar4;
  fVar6 = pfVar4[1];
  fVar7 = pfVar4[2];
  fVar8 = pfVar4[3];
  fVar44 = fStack_138;
  fVar45 = fStack_134;
  fVar46 = fStack_130;
  fVar47 = fStack_138;
  fVar48 = fStack_134;
  fVar49 = fStack_130;
  fVar38 = fStack_138;
  fVar41 = fStack_134;
  fVar42 = fStack_130;
  fVar43 = fStack_12c;
  if (0 < (longlong)*(int *)(param_1 + 0x34)) {
    lVar5 = *(longlong *)(param_1 + 0x28);
    lVar11 = 0;
    fStack_138 = 0.0;
    fStack_134 = 0.0;
    fStack_130 = 0.0;
    fStack_12c = 0.0;
    do {
      bVar2 = *(byte *)(lVar11 + *(longlong *)(param_1 + 0x20));
      uVar10 = (ulonglong)*(byte *)(lVar5 + 3 + (ulonglong)bVar2 * 4);
      pfVar1 = pfVar4 + (ulonglong)*(byte *)(lVar5 + 1 + (ulonglong)bVar2 * 4) * 4;
      fVar34 = *pfVar1 - fVar12;
      fVar35 = pfVar1[1] - fVar6;
      fVar36 = pfVar1[2] - fVar7;
      fVar37 = pfVar1[3] - fVar8;
      pfVar1 = pfVar4 + (ulonglong)*(byte *)(lVar5 + 1 + uVar10 * 4) * 4;
      register0x00000020 = (BADSPACEBASE *)(ulonglong)*(byte *)(lVar5 + 3 + uVar10 * 4);
      fVar32 = *pfVar1 - fVar12;
      fVar30 = pfVar1[1] - fVar6;
      fVar31 = pfVar1[2] - fVar7;
      fVar33 = pfVar1[3] - fVar8;
      do {
        pfVar1 = pfVar4 + (ulonglong)*(byte *)(lVar5 + 1 + (longlong)register0x00000020 * 4) * 4;
        fVar26 = *pfVar1 - fVar12;
        fVar27 = pfVar1[1] - fVar6;
        fVar28 = pfVar1[2] - fVar7;
        fVar29 = pfVar1[3] - fVar8;
        fVar20 = fVar26 + fVar32 + fVar34;
        fVar21 = fVar27 + fVar30 + fVar35;
        fVar22 = fVar28 + fVar31 + fVar36;
        fVar14 = (fVar32 + fVar34) * fVar32 + fVar34 * fVar34;
        fVar15 = (fVar30 + fVar35) * fVar30 + fVar35 * fVar35;
        fVar16 = (fVar31 + fVar36) * fVar31 + fVar36 * fVar36;
        fVar23 = (fVar27 - fVar35) * (fVar32 - fVar34) - (fVar30 - fVar35) * (fVar26 - fVar34);
        fVar24 = (fVar28 - fVar36) * (fVar30 - fVar35) - (fVar31 - fVar36) * (fVar27 - fVar35);
        fVar25 = (fVar26 - fVar34) * (fVar31 - fVar36) - (fVar32 - fVar34) * (fVar28 - fVar36);
        fVar17 = fVar26 * fVar20 + fVar14;
        fVar18 = fVar27 * fVar21 + fVar15;
        fVar19 = fVar28 * fVar22 + fVar16;
        fVar38 = fVar38 + fVar20 * fVar24;
        fVar41 = fVar41 + fVar20 * fVar24;
        fVar42 = fVar42 + fVar20 * fVar24;
        fVar43 = fVar43 + fVar20 * fVar24;
        fStack_138 = fStack_138 + fVar17 * fVar24;
        fStack_134 = fStack_134 + fVar18 * fVar25;
        fStack_130 = fStack_130 + fVar19 * fVar23;
        fStack_12c = fStack_12c +
                     (fVar29 * (fVar29 + fVar33 + fVar37) +
                     (fVar33 + fVar37) * fVar33 + fVar37 * fVar37) *
                     ((fVar29 - fVar37) * (fVar33 - fVar37) - (fVar33 - fVar37) * (fVar29 - fVar37))
        ;
        fVar47 = fVar47 + (fVar14 * fVar32 + fVar34 * fVar34 * fVar34 + fVar26 * fVar17) * fVar24;
        fVar48 = fVar48 + (fVar15 * fVar30 + fVar35 * fVar35 * fVar35 + fVar27 * fVar18) * fVar25;
        fVar49 = fVar49 + (fVar16 * fVar31 + fVar36 * fVar36 * fVar36 + fVar28 * fVar19) * fVar23;
        bVar3 = *(byte *)(lVar5 + 3 + (longlong)register0x00000020 * 4);
        register0x00000020 = (BADSPACEBASE *)(ulonglong)bVar3;
        fVar44 = fVar44 + (((fVar20 + fVar32) * fVar32 + fVar17) * fVar30 +
                           ((fVar20 + fVar34) * fVar34 + fVar17) * fVar35 +
                          ((fVar26 + fVar20) * fVar26 + fVar17) * fVar27) * fVar24;
        fVar45 = fVar45 + (((fVar21 + fVar30) * fVar30 + fVar18) * fVar31 +
                           ((fVar21 + fVar35) * fVar35 + fVar18) * fVar36 +
                          ((fVar27 + fVar21) * fVar27 + fVar18) * fVar28) * fVar25;
        fVar46 = fVar46 + (((fVar22 + fVar31) * fVar31 + fVar19) * fVar32 +
                           ((fVar22 + fVar36) * fVar36 + fVar19) * fVar34 +
                          ((fVar28 + fVar22) * fVar28 + fVar19) * fVar26) * fVar23;
        fVar32 = fVar26;
        fVar30 = fVar27;
        fVar31 = fVar28;
        fVar33 = fVar29;
      } while (bVar3 != bVar2);
      lVar11 = lVar11 + 1;
    } while (lVar11 < *(int *)(param_1 + 0x34));
  }
  auVar13._0_4_ = fVar38 * 0.16666667;
  auVar13._4_4_ = fVar41 * 0.16666667;
  auVar13._8_4_ = fVar42 * 0.16666667;
  auVar13._12_4_ = fVar43 * 0.16666667;
  fVar12 = auVar13._0_4_ * param_3;
  auVar40._4_4_ = -(uint)(0.0 < auVar13._4_4_);
  auVar40._0_4_ = -(uint)(0.0 < auVar13._0_4_);
  auVar40._8_4_ = -(uint)(0.0 < auVar13._8_4_);
  auVar40._12_4_ = -(uint)(0.0 < auVar13._12_4_);
  iVar9 = movmskps((int)register0x00000020,auVar40);
  if (iVar9 == 0xf) {
    auVar39._0_4_ = fStack_138 * 0.041666668;
    auVar39._4_4_ = fStack_134 * 0.041666668;
    auVar39._8_4_ = fStack_130 * 0.041666668;
    auVar39._12_4_ = fStack_12c * 0.041666668;
    auVar40 = divps(auVar39,auVar13);
  }
  else {
    auVar40 = ZEXT816(0);
  }
  fVar30 = auVar40._0_4_;
  fVar31 = auVar40._4_4_;
  fVar33 = auVar40._8_4_;
  fVar41 = -fVar12;
  fVar6 = *pfVar4;
  fVar7 = pfVar4[1];
  fVar8 = pfVar4[2];
  fVar38 = pfVar4[3];
  fVar42 = (fVar30 + fVar6) - *param_4;
  fVar43 = (fVar31 + fVar7) - param_4[1];
  fVar32 = (fVar33 + fVar8) - param_4[2];
  fVar44 = (param_3 * -(fVar44 * 0.008333334) - fVar31 * fVar30 * fVar41) - fVar43 * fVar42 * fVar12
  ;
  fVar46 = (param_3 * -(fVar46 * 0.008333334) - fVar33 * fVar30 * fVar41) - fVar32 * fVar42 * fVar12
  ;
  fVar45 = (param_3 * -(fVar45 * 0.008333334) - fVar31 * fVar41 * fVar33) - fVar43 * fVar12 * fVar32
  ;
  *param_2 = (fVar32 * fVar32 + fVar43 * fVar43) * fVar12 +
             (fVar33 * fVar33 + fVar31 * fVar31) * fVar41 +
             param_3 * (fVar49 * 0.016666668 + fVar48 * 0.016666668);
  param_2[1] = fVar44;
  param_2[2] = fVar46;
  param_2[3] = 0.0;
  param_2[0x14] = fVar12;
  param_2[0x10] = fVar30 + fVar6;
  param_2[0x11] = fVar31 + fVar7;
  param_2[0x12] = fVar33 + fVar8;
  param_2[0x13] = auVar40._12_4_ + fVar38;
  param_2[4] = fVar44;
  param_2[5] = (fVar42 * fVar42 + fVar32 * fVar32) * fVar12 +
               (fVar30 * fVar30 + fVar33 * fVar33) * fVar41 +
               param_3 * (fVar49 * 0.016666668 + fVar47 * 0.016666668);
  param_2[6] = fVar45;
  param_2[7] = 0.0;
  param_2[8] = fVar46;
  param_2[9] = fVar45;
  param_2[10] = (fVar42 * fVar42 + fVar43 * fVar43) * fVar12 +
                (fVar30 * fVar30 + fVar31 * fVar31) * fVar41 +
                param_3 * (fVar48 * 0.016666668 + fVar47 * 0.016666668);
  param_2[0xb] = 0.0;
  param_2[0xc] = 0.0;
  param_2[0xd] = 0.0;
  param_2[0xe] = 0.0;
  param_2[0xf] = 0.0;
  return;
}

