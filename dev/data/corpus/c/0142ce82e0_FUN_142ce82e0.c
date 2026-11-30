
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142ce82e0(longlong *param_1)

{
  float *pfVar1;
  float *pfVar2;
  float *pfVar3;
  float *pfVar4;
  float *pfVar5;
  float *pfVar6;
  float *pfVar7;
  float *pfVar8;
  float *pfVar9;
  float *pfVar10;
  float *pfVar11;
  float *pfVar12;
  float *pfVar13;
  float *pfVar14;
  float *pfVar15;
  float *pfVar16;
  float *pfVar17;
  float fVar18;
  short sVar19;
  longlong lVar20;
  longlong lVar21;
  undefined1 auVar22 [16];
  undefined1 auVar23 [16];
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
  longlong lVar47;
  longlong lVar48;
  longlong lVar49;
  longlong lVar50;
  uint uVar51;
  ulonglong uVar52;
  longlong lVar53;
  longlong lVar54;
  longlong lVar55;
  longlong lVar56;
  float fVar57;
  float fVar59;
  float fVar60;
  undefined1 auVar58 [16];
  float fVar61;
  float fVar62;
  float fVar63;
  undefined1 auVar64 [16];
  undefined1 auVar65 [16];
  float fVar66;
  float fVar67;
  float fVar68;
  undefined1 auStack_128 [8];
  float fStack_120;
  float fStack_11c;
  
  fVar18 = *(float *)((longlong)param_1 + 0x2d4);
  if ((1.1920929e-07 <= fVar18) || ((short)param_1[0x1f] < 1)) {
    sVar19 = *(short *)((longlong)param_1 + 0xea);
    uVar52 = (ulonglong)sVar19;
    auVar58._4_4_ = fVar18;
    auVar58._0_4_ = fVar18;
    auVar58._8_4_ = fVar18;
    auVar58._12_4_ = fVar18;
    auVar58 = minps(auVar58,_DAT_14306ad20);
    auVar58 = maxps(_DAT_142f84a00,auVar58);
    _auStack_128 = _DAT_142f84a00;
    if (*(short *)((longlong)param_1 + 0xfa) < 1) {
      if (sVar19 < *(short *)((longlong)param_1 + 0xe4)) {
        lVar55 = uVar52 * 2;
        lVar50 = uVar52 * 4;
        lVar56 = uVar52 << 4;
        auVar65 = _DAT_142f84a00;
        do {
          if (*(float *)(lVar50 + param_1[2]) != 0.0) {
            lVar49 = param_1[0x22];
            pfVar1 = (float *)(lVar49 + lVar56);
            pfVar2 = (float *)(lVar56 + *param_1);
            fVar24 = *pfVar2;
            fVar25 = pfVar2[1];
            fVar26 = pfVar2[2];
            fVar27 = pfVar2[3];
            pfVar2 = (float *)(lVar56 + param_1[4]);
            fVar28 = *pfVar2;
            fVar29 = pfVar2[1];
            fVar30 = pfVar2[2];
            fVar31 = pfVar2[3];
            fVar63 = (*pfVar1 - fVar24) * fVar28 + (pfVar1[1] - fVar25) * fVar29 +
                     (pfVar1[2] - fVar26) * fVar30;
            fVar18 = *(float *)(param_1[0x32] + (longlong)*(short *)(param_1[6] + lVar55) * 4);
            auVar23._4_4_ = (fVar63 - fVar18) * -auVar58._4_4_;
            auVar23._0_4_ = (fVar63 - fVar18) * -auVar58._0_4_;
            auVar23._8_4_ = (fVar63 - fVar18) * -auVar58._8_4_;
            auVar23._12_4_ = (fVar63 - fVar18) * -auVar58._12_4_;
            auVar65 = maxps(auVar65,auVar23);
            pfVar1 = (float *)(lVar49 + lVar56);
            fVar18 = pfVar1[1];
            fVar63 = pfVar1[2];
            fVar32 = pfVar1[3];
            pfVar2 = (float *)(lVar49 + lVar56);
            *pfVar2 = auVar65._0_4_ * fVar28 + *pfVar1;
            pfVar2[1] = auVar65._4_4_ * fVar29 + fVar18;
            pfVar2[2] = auVar65._8_4_ * fVar30 + fVar63;
            pfVar2[3] = auVar65._12_4_ * fVar31 + fVar32;
            pfVar1 = (float *)(lVar56 + param_1[0x33]);
            *pfVar1 = fVar24;
            pfVar1[1] = fVar25;
            pfVar1[2] = fVar26;
            pfVar1[3] = fVar27;
            pfVar1 = (float *)(lVar56 + param_1[0x34]);
            *pfVar1 = fVar28;
            pfVar1[1] = fVar29;
            pfVar1[2] = fVar30;
            pfVar1[3] = fVar31;
            auVar65 = _DAT_142f84a00;
          }
          uVar51 = (int)uVar52 + 1;
          uVar52 = (ulonglong)uVar51;
          lVar50 = lVar50 + 4;
          lVar55 = lVar55 + 2;
          lVar56 = lVar56 + 0x10;
        } while ((int)uVar51 < (int)*(short *)((longlong)param_1 + 0xe4));
      }
    }
    else if (sVar19 < *(short *)((longlong)param_1 + 0xe4)) {
      lVar50 = uVar52 * 4;
      lVar55 = uVar52 * 8;
      lVar56 = uVar52 * 2;
      lVar49 = uVar52 << 4;
      do {
        if (*(float *)(lVar50 + param_1[2]) != 0.0) {
          lVar20 = param_1[0x2f];
          lVar47 = param_1[0xc];
          lVar21 = param_1[0x22];
          pfVar1 = (float *)(param_1[0xb] + lVar49);
          fVar24 = *pfVar1;
          fVar25 = pfVar1[1];
          fVar26 = pfVar1[2];
          fVar27 = pfVar1[3];
          pfVar1 = (float *)(*param_1 + lVar49);
          fVar28 = *pfVar1;
          fVar29 = pfVar1[1];
          fVar30 = pfVar1[2];
          lVar54 = (longlong)*(short *)(lVar47 + 6 + lVar55) * 0x40;
          lVar53 = (longlong)*(short *)(lVar47 + 4 + lVar55) * 0x40;
          lVar48 = (longlong)*(short *)(lVar47 + 2 + lVar55) * 0x40;
          lVar47 = (longlong)*(short *)(lVar47 + lVar55) * 0x40;
          pfVar6 = (float *)(lVar47 + 0x10 + lVar20);
          fVar31 = pfVar6[3];
          pfVar1 = (float *)(lVar47 + lVar20);
          fVar63 = pfVar1[3];
          pfVar7 = (float *)(lVar47 + 0x30 + lVar20);
          fVar32 = pfVar7[3];
          pfVar8 = (float *)(lVar47 + 0x20 + lVar20);
          fVar33 = pfVar8[3];
          pfVar9 = (float *)(lVar48 + 0x20 + lVar20);
          fVar34 = pfVar9[3];
          pfVar2 = (float *)(lVar48 + lVar20);
          fVar35 = pfVar2[3];
          pfVar10 = (float *)(lVar48 + 0x30 + lVar20);
          fVar36 = pfVar10[3];
          pfVar11 = (float *)(lVar48 + 0x10 + lVar20);
          fVar37 = pfVar11[3];
          pfVar12 = (float *)(lVar53 + 0x20 + lVar20);
          fVar38 = pfVar12[3];
          pfVar13 = (float *)(lVar54 + 0x20 + lVar20);
          fVar39 = pfVar13[3];
          pfVar3 = (float *)(lVar53 + lVar20);
          fVar40 = pfVar3[3];
          pfVar4 = (float *)(lVar54 + lVar20);
          fVar41 = pfVar4[3];
          pfVar14 = (float *)(lVar53 + 0x30 + lVar20);
          fVar42 = pfVar14[3];
          pfVar15 = (float *)(lVar54 + 0x30 + lVar20);
          fVar43 = pfVar15[3];
          pfVar16 = (float *)(lVar53 + 0x10 + lVar20);
          fVar44 = pfVar16[3];
          pfVar17 = (float *)(lVar54 + 0x10 + lVar20);
          fVar45 = pfVar17[3];
          pfVar5 = (float *)(param_1[4] + lVar49);
          fVar18 = *pfVar5;
          fVar62 = pfVar5[1];
          fVar46 = pfVar5[2];
          fVar57 = (fVar28 * *pfVar1 + *pfVar7 + fVar29 * *pfVar6 + fVar30 * *pfVar8) * fVar24 +
                   (float)auStack_128._0_4_ +
                   (fVar28 * *pfVar2 + *pfVar10 + fVar29 * *pfVar11 + fVar30 * *pfVar9) * fVar25 +
                   (fVar28 * *pfVar3 + *pfVar14 + fVar29 * *pfVar16 + fVar30 * *pfVar12) * fVar26 +
                   (fVar28 * *pfVar4 + *pfVar15 + fVar29 * *pfVar17 + fVar30 * *pfVar13) * fVar27;
          fVar59 = (fVar28 * pfVar1[1] + pfVar7[1] + fVar29 * pfVar6[1] + fVar30 * pfVar8[1]) *
                   fVar24 + (float)auStack_128._4_4_ +
                   (fVar28 * pfVar2[1] + pfVar10[1] + fVar29 * pfVar11[1] + fVar30 * pfVar9[1]) *
                   fVar25 + (fVar28 * pfVar3[1] + pfVar14[1] + fVar29 * pfVar16[1] +
                            fVar30 * pfVar12[1]) * fVar26 +
                   (fVar28 * pfVar4[1] + pfVar15[1] + fVar29 * pfVar17[1] + fVar30 * pfVar13[1]) *
                   fVar27;
          fVar60 = (fVar28 * pfVar1[2] + pfVar7[2] + fVar29 * pfVar6[2] + fVar30 * pfVar8[2]) *
                   fVar24 + fStack_120 +
                   (fVar28 * pfVar2[2] + pfVar10[2] + fVar29 * pfVar11[2] + fVar30 * pfVar9[2]) *
                   fVar25 + (fVar28 * pfVar3[2] + pfVar14[2] + fVar29 * pfVar16[2] +
                            fVar30 * pfVar12[2]) * fVar26 +
                   (fVar28 * pfVar4[2] + pfVar15[2] + fVar29 * pfVar17[2] + fVar30 * pfVar13[2]) *
                   fVar27;
          pfVar1 = (float *)(lVar47 + lVar20);
          pfVar2 = (float *)(lVar48 + lVar20);
          pfVar5 = (float *)(lVar47 + 0x20 + lVar20);
          pfVar6 = (float *)(lVar47 + 0x10 + lVar20);
          pfVar7 = (float *)(lVar48 + 0x10 + lVar20);
          pfVar3 = (float *)(lVar53 + lVar20);
          pfVar4 = (float *)(lVar54 + lVar20);
          pfVar8 = (float *)(lVar48 + 0x20 + lVar20);
          pfVar9 = (float *)(lVar53 + 0x10 + lVar20);
          pfVar10 = (float *)(lVar54 + 0x10 + lVar20);
          pfVar11 = (float *)(lVar53 + 0x20 + lVar20);
          pfVar12 = (float *)(lVar54 + 0x20 + lVar20);
          auVar64._0_4_ = (fVar18 * *pfVar3 + fVar62 * *pfVar9 + fVar46 * *pfVar11) * fVar26;
          auVar64._4_4_ = (fVar18 * pfVar3[1] + fVar62 * pfVar9[1] + fVar46 * pfVar11[1]) * fVar26;
          auVar64._8_4_ = (fVar18 * pfVar3[2] + fVar62 * pfVar9[2] + fVar46 * pfVar11[2]) * fVar26;
          auVar64._12_4_ = (fVar18 * pfVar3[3] + fVar62 * pfVar9[3] + fVar46 * pfVar11[3]) * fVar26;
          fVar66 = (fVar18 * *pfVar1 + fVar62 * *pfVar6 + fVar46 * *pfVar5) * fVar24 +
                   (float)auStack_128._0_4_ +
                   (fVar18 * *pfVar2 + fVar62 * *pfVar7 + fVar46 * *pfVar8) * fVar25 + auVar64._0_4_
                   + (fVar18 * *pfVar4 + fVar62 * *pfVar10 + fVar46 * *pfVar12) * fVar27;
          fVar67 = (fVar18 * pfVar1[1] + fVar62 * pfVar6[1] + fVar46 * pfVar5[1]) * fVar24 +
                   (float)auStack_128._4_4_ +
                   (fVar18 * pfVar2[1] + fVar62 * pfVar7[1] + fVar46 * pfVar8[1]) * fVar25 +
                   auVar64._4_4_ +
                   (fVar18 * pfVar4[1] + fVar62 * pfVar10[1] + fVar46 * pfVar12[1]) * fVar27;
          fVar68 = (fVar18 * pfVar1[2] + fVar62 * pfVar6[2] + fVar46 * pfVar5[2]) * fVar24 +
                   fStack_120 +
                   (fVar18 * pfVar2[2] + fVar62 * pfVar7[2] + fVar46 * pfVar8[2]) * fVar25 +
                   auVar64._8_4_ +
                   (fVar18 * pfVar4[2] + fVar62 * pfVar10[2] + fVar46 * pfVar12[2]) * fVar27;
          fVar61 = fVar66 * fVar66 + fVar67 * fVar67 + fVar68 * fVar68;
          auVar65._4_4_ = fVar61 + 1.1920929e-07;
          auVar65._0_4_ = fVar61 + 1.1920929e-07;
          auVar65._8_4_ = fVar61 + 1.1920929e-07;
          auVar65._12_4_ = fVar61 + 1.1920929e-07;
          auVar65 = rsqrtps(auVar64,auVar65);
          pfVar3 = (float *)(lVar21 + lVar49);
          fVar66 = auVar65._0_4_ * fVar66;
          fVar67 = auVar65._4_4_ * fVar67;
          fVar68 = auVar65._8_4_ * fVar68;
          fVar61 = auVar65._12_4_ *
                   ((fVar18 * pfVar1[3] + fVar62 * pfVar6[3] + fVar46 * pfVar5[3]) * fVar24 +
                    fStack_11c +
                    (fVar18 * pfVar2[3] + fVar62 * pfVar7[3] + fVar46 * pfVar8[3]) * fVar25 +
                    auVar64._12_4_ +
                   (fVar18 * pfVar4[3] + fVar62 * pfVar10[3] + fVar46 * pfVar12[3]) * fVar27);
          fVar62 = (*pfVar3 - fVar57) * fVar66 + (pfVar3[1] - fVar59) * fVar67 +
                   (pfVar3[2] - fVar60) * fVar68;
          fVar18 = *(float *)(param_1[0x32] + (longlong)*(short *)(param_1[6] + lVar56) * 4);
          auVar22._4_4_ = (fVar62 - fVar18) * -auVar58._4_4_;
          auVar22._0_4_ = (fVar62 - fVar18) * -auVar58._0_4_;
          auVar22._8_4_ = (fVar62 - fVar18) * -auVar58._8_4_;
          auVar22._12_4_ = (fVar62 - fVar18) * -auVar58._12_4_;
          auVar65 = maxps(_auStack_128,auVar22);
          pfVar1 = (float *)(lVar21 + lVar49);
          fVar18 = pfVar1[1];
          fVar62 = pfVar1[2];
          fVar46 = pfVar1[3];
          pfVar2 = (float *)(lVar21 + lVar49);
          *pfVar2 = auVar65._0_4_ * fVar66 + *pfVar1;
          pfVar2[1] = auVar65._4_4_ * fVar67 + fVar18;
          pfVar2[2] = auVar65._8_4_ * fVar68 + fVar62;
          pfVar2[3] = auVar65._12_4_ * fVar61 + fVar46;
          pfVar1 = (float *)(param_1[0x33] + lVar49);
          *pfVar1 = fVar57;
          pfVar1[1] = fVar59;
          pfVar1[2] = fVar60;
          pfVar1[3] = (fVar28 * fVar63 + fVar32 + fVar29 * fVar31 + fVar30 * fVar33) * fVar24 +
                      fStack_11c +
                      (fVar28 * fVar35 + fVar36 + fVar29 * fVar37 + fVar30 * fVar34) * fVar25 +
                      (fVar28 * fVar40 + fVar42 + fVar29 * fVar44 + fVar30 * fVar38) * fVar26 +
                      (fVar28 * fVar41 + fVar43 + fVar29 * fVar45 + fVar30 * fVar39) * fVar27;
          pfVar1 = (float *)(param_1[0x34] + lVar49);
          *pfVar1 = fVar66;
          pfVar1[1] = fVar67;
          pfVar1[2] = fVar68;
          pfVar1[3] = fVar61;
          _auStack_128 = ZEXT816(0);
        }
        uVar51 = (int)uVar52 + 1;
        uVar52 = (ulonglong)uVar51;
        lVar50 = lVar50 + 4;
        lVar55 = lVar55 + 8;
        lVar56 = lVar56 + 2;
        lVar49 = lVar49 + 0x10;
      } while ((int)uVar51 < (int)*(short *)((longlong)param_1 + 0xe4));
    }
  }
  return;
}

