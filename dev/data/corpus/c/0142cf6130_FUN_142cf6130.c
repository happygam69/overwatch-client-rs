
ulonglong FUN_142cf6130(undefined8 *param_1,float *param_2,int param_3,int param_4,float *param_5)

{
  float *pfVar1;
  int iVar2;
  undefined1 auVar3 [16];
  longlong *plVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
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
  
  fVar22 = *(float *)(param_1 + 10);
  fVar24 = *(float *)((longlong)param_1 + 0x54);
  fVar25 = *(float *)(param_1 + 0xb);
  fVar26 = *(float *)((longlong)param_1 + 0x5c);
  fVar10 = *(float *)(param_1 + 4);
  fVar12 = *(float *)((longlong)param_1 + 0x24);
  fVar16 = *(float *)(param_1 + 5);
  fVar27 = *(float *)((longlong)param_1 + 0x2c);
  fVar9 = fVar24 * fVar12 + fVar22 * fVar10;
  fVar11 = fVar22 * fVar10 + fVar24 * fVar12;
  fVar14 = fVar26 * fVar27 + fVar25 * fVar16;
  fVar18 = fVar25 * fVar16 + fVar26 * fVar27;
  fVar29 = *param_5;
  fVar30 = param_5[1];
  fVar32 = param_5[2];
  uVar5 = -(uint)(0.0 < fVar14 + fVar9);
  uVar6 = -(uint)(0.0 < fVar18 + fVar11);
  uVar7 = -(uint)(0.0 < fVar9 + fVar14);
  uVar8 = -(uint)(0.0 < fVar11 + fVar18);
  fVar22 = ((float)(~uVar5 & (uint)-fVar10 | (uint)fVar10 & uVar5) - fVar22) * fVar29 + fVar22;
  fVar24 = ((float)(~uVar6 & (uint)-fVar12 | (uint)fVar12 & uVar6) - fVar24) * fVar30 + fVar24;
  fVar25 = ((float)(~uVar7 & (uint)-fVar16 | (uint)fVar16 & uVar7) - fVar25) * fVar32 + fVar25;
  fVar26 = ((float)(~uVar8 & (uint)-fVar27 | (uint)fVar27 & uVar8) - fVar26) * param_5[3] + fVar26;
  fVar10 = *(float *)(param_1 + 6);
  fVar12 = *(float *)((longlong)param_1 + 0x34);
  fVar16 = *(float *)(param_1 + 7);
  fVar35 = 1.0 / SQRT(fVar26 * fVar26 + fVar25 * fVar25 + fVar24 * fVar24 + fVar22 * fVar22);
  fVar22 = fVar35 * fVar22;
  fVar24 = fVar35 * fVar24;
  fVar25 = fVar35 * fVar25;
  fVar35 = fVar35 * fVar26;
  fVar26 = *(float *)(param_1 + 0x16);
  fVar27 = *(float *)((longlong)param_1 + 0xb4);
  fVar9 = *(float *)(param_1 + 0x17);
  fVar11 = *(float *)((longlong)param_1 + 0xbc);
  fVar14 = (fVar16 * fVar24 - fVar12 * fVar25) + fVar10 * fVar35;
  fVar18 = (fVar10 * fVar25 - fVar16 * fVar22) + fVar12 * fVar35;
  fVar15 = (fVar12 * fVar22 - fVar10 * fVar24) + fVar16 * fVar35;
  fVar19 = fVar18 * fVar22 - fVar14 * fVar24;
  fVar20 = fVar15 * fVar24 - fVar18 * fVar25;
  fVar21 = fVar14 * fVar25 - fVar15 * fVar22;
  fVar14 = *(float *)(param_1 + 0x10);
  fVar18 = *(float *)((longlong)param_1 + 0x84);
  fVar15 = *(float *)(param_1 + 0x11);
  fVar36 = *(float *)((longlong)param_1 + 0x8c);
  fVar20 = ((*(float *)(param_1 + 2) - *(float *)(param_1 + 8)) * fVar29 + *(float *)(param_1 + 8))
           - (fVar20 + fVar20 + fVar10);
  fVar21 = ((*(float *)((longlong)param_1 + 0x14) - *(float *)((longlong)param_1 + 0x44)) * fVar30 +
           *(float *)((longlong)param_1 + 0x44)) - (fVar21 + fVar21 + fVar12);
  fVar37 = ((*(float *)(param_1 + 3) - *(float *)(param_1 + 9)) * fVar32 + *(float *)(param_1 + 9))
           - (fVar19 + fVar19 + fVar16);
  fVar10 = fVar27 * fVar18 + fVar26 * fVar14;
  fVar12 = fVar26 * fVar14 + fVar27 * fVar18;
  fVar16 = fVar11 * fVar36 + fVar9 * fVar15;
  fVar19 = fVar9 * fVar15 + fVar11 * fVar36;
  uVar5 = -(uint)(0.0 < fVar16 + fVar10);
  uVar6 = -(uint)(0.0 < fVar19 + fVar12);
  uVar7 = -(uint)(0.0 < fVar10 + fVar16);
  uVar8 = -(uint)(0.0 < fVar12 + fVar19);
  fVar10 = *(float *)(param_1 + 0x12);
  fVar12 = *(float *)((longlong)param_1 + 0x94);
  fVar16 = *(float *)(param_1 + 0x13);
  fVar26 = ((float)(~uVar5 & (uint)-fVar14 | (uint)fVar14 & uVar5) - fVar26) * fVar29 + fVar26;
  fVar27 = ((float)(~uVar6 & (uint)-fVar18 | (uint)fVar18 & uVar6) - fVar27) * fVar30 + fVar27;
  fVar9 = ((float)(~uVar7 & (uint)-fVar15 | (uint)fVar15 & uVar7) - fVar9) * fVar32 + fVar9;
  fVar11 = ((float)(~uVar8 & (uint)-fVar36 | (uint)fVar36 & uVar8) - fVar11) * param_5[3] + fVar11;
  fVar36 = 1.0 / SQRT(fVar11 * fVar11 + fVar9 * fVar9 + fVar27 * fVar27 + fVar26 * fVar26);
  fVar26 = fVar36 * fVar26;
  fVar27 = fVar36 * fVar27;
  fVar9 = fVar36 * fVar9;
  fVar36 = fVar36 * fVar11;
  fVar11 = (fVar16 * fVar27 - fVar12 * fVar9) + fVar10 * fVar36;
  fVar14 = (fVar10 * fVar9 - fVar16 * fVar26) + fVar12 * fVar36;
  fVar18 = (fVar12 * fVar26 - fVar10 * fVar27) + fVar16 * fVar36;
  fVar15 = fVar14 * fVar26 - fVar11 * fVar27;
  fVar14 = fVar18 * fVar27 - fVar14 * fVar9;
  fVar11 = fVar11 * fVar9 - fVar18 * fVar26;
  iVar2 = *(int *)(param_1 + 0x1a);
  fVar10 = ((*(float *)(param_1 + 0xe) - *(float *)(param_1 + 0x14)) * fVar29 +
           *(float *)(param_1 + 0x14)) - (fVar14 + fVar14 + fVar10);
  fVar12 = ((*(float *)((longlong)param_1 + 0x74) - *(float *)((longlong)param_1 + 0xa4)) * fVar30 +
           *(float *)((longlong)param_1 + 0xa4)) - (fVar11 + fVar11 + fVar12);
  fVar16 = ((*(float *)(param_1 + 0xf) - *(float *)(param_1 + 0x15)) * fVar32 +
           *(float *)(param_1 + 0x15)) - (fVar15 + fVar15 + fVar16);
  if (iVar2 == 0) {
    plVar4 = (longlong *)param_1[1];
    pfVar1 = (float *)(*(longlong *)*param_1 + (longlong)param_3 * 0x10);
    fVar29 = *pfVar1;
    fVar30 = pfVar1[1];
    fVar32 = pfVar1[2];
    pfVar1 = (float *)(*plVar4 + (longlong)param_4 * 0x10);
    fVar11 = *pfVar1;
    fVar14 = pfVar1[1];
    fVar18 = pfVar1[2];
    fVar15 = (fVar32 * fVar24 - fVar30 * fVar25) + fVar29 * fVar35;
    fVar19 = (fVar29 * fVar25 - fVar32 * fVar22) + fVar30 * fVar35;
    fVar35 = (fVar30 * fVar22 - fVar29 * fVar24) + fVar32 * fVar35;
    fVar17 = fVar19 * fVar22 - fVar15 * fVar24;
    fVar19 = fVar35 * fVar24 - fVar19 * fVar25;
    fVar35 = fVar15 * fVar25 - fVar35 * fVar22;
    fVar22 = (fVar18 * fVar27 - fVar9 * fVar14) + fVar11 * fVar36;
    fVar24 = (fVar11 * fVar9 - fVar26 * fVar18) + fVar14 * fVar36;
    fVar25 = (fVar14 * fVar26 - fVar27 * fVar11) + fVar18 * fVar36;
    fVar15 = fVar24 * fVar26 - fVar22 * fVar27;
    fVar24 = fVar25 * fVar27 - fVar24 * fVar9;
    fVar25 = fVar22 * fVar9 - fVar25 * fVar26;
    fVar22 = ((fVar24 + fVar24 + fVar11 + fVar10) - (fVar19 + fVar19 + fVar29 + fVar20)) *
             *(float *)(param_1 + 0x1e);
    fVar25 = ((fVar25 + fVar25 + fVar14 + fVar12) - (fVar35 + fVar35 + fVar30 + fVar21)) *
             *(float *)((longlong)param_1 + 0xf4);
    fVar24 = ((fVar15 + fVar15 + fVar18 + fVar16) - (fVar17 + fVar17 + fVar32 + fVar37)) *
             *(float *)(param_1 + 0x1f);
  }
  else if (iVar2 == 1) {
    fVar29 = *(float *)(param_1 + 0x1e);
    fVar30 = *(float *)((longlong)param_1 + 0xf4);
    fVar32 = *(float *)(param_1 + 0x1f);
    fVar11 = *(float *)(param_1 + 0x1c);
    fVar14 = *(float *)((longlong)param_1 + 0xe4);
    fVar18 = *(float *)(param_1 + 0x1d);
    plVar4 = (longlong *)param_1[1];
    pfVar1 = (float *)(*plVar4 + (longlong)param_4 * 0x10);
    fVar15 = *pfVar1;
    fVar19 = pfVar1[1];
    fVar17 = pfVar1[2];
    fVar28 = (fVar32 * fVar24 - fVar30 * fVar25) + fVar29 * fVar35;
    fVar13 = (fVar29 * fVar25 - fVar32 * fVar22) + fVar30 * fVar35;
    fVar23 = (fVar30 * fVar22 - fVar29 * fVar24) + fVar32 * fVar35;
    fVar34 = fVar13 * fVar22 - fVar28 * fVar24;
    fVar31 = fVar23 * fVar24 - fVar13 * fVar25;
    fVar33 = fVar28 * fVar25 - fVar23 * fVar22;
    fVar28 = (fVar18 * fVar24 - fVar14 * fVar25) + fVar11 * fVar35;
    fVar13 = (fVar11 * fVar25 - fVar18 * fVar22) + fVar14 * fVar35;
    fVar35 = (fVar14 * fVar22 - fVar11 * fVar24) + fVar18 * fVar35;
    fVar23 = fVar13 * fVar22 - fVar28 * fVar24;
    fVar13 = fVar35 * fVar24 - fVar13 * fVar25;
    fVar35 = fVar28 * fVar25 - fVar35 * fVar22;
    fVar22 = (fVar17 * fVar27 - fVar9 * fVar19) + fVar15 * fVar36;
    fVar24 = (fVar15 * fVar9 - fVar26 * fVar17) + fVar19 * fVar36;
    fVar25 = (fVar19 * fVar26 - fVar27 * fVar15) + fVar17 * fVar36;
    fVar36 = fVar24 * fVar26 - fVar27 * fVar22;
    fVar24 = fVar25 * fVar27 - fVar9 * fVar24;
    fVar25 = fVar22 * fVar9 - fVar26 * fVar25;
    fVar22 = ((fVar24 + fVar24 + fVar15 + fVar10) - (fVar13 + fVar13 + fVar11 + fVar20)) *
             (fVar31 + fVar31 + fVar29);
    fVar25 = ((fVar25 + fVar25 + fVar19 + fVar12) - (fVar35 + fVar35 + fVar14 + fVar21)) *
             (fVar33 + fVar33 + fVar30);
    fVar24 = ((fVar36 + fVar36 + fVar17 + fVar16) - (fVar23 + fVar23 + fVar18 + fVar37)) *
             (fVar34 + fVar34 + fVar32);
  }
  else {
    if (iVar2 != 2) {
      if (iVar2 == 3) {
        fVar29 = *(float *)(param_1 + 0x22);
        fVar30 = *(float *)((longlong)param_1 + 0x114);
        fVar32 = *(float *)(param_1 + 0x23);
        fVar11 = *(float *)(param_1 + 0x20);
        fVar14 = *(float *)((longlong)param_1 + 0x104);
        fVar18 = *(float *)(param_1 + 0x21);
        fVar15 = (fVar32 * fVar27 - fVar9 * fVar30) + fVar36 * fVar29;
        fVar19 = (fVar29 * fVar9 - fVar26 * fVar32) + fVar36 * fVar30;
        fVar17 = (fVar30 * fVar26 - fVar27 * fVar29) + fVar36 * fVar32;
        fVar28 = fVar19 * fVar26 - fVar27 * fVar15;
        fVar19 = fVar17 * fVar27 - fVar9 * fVar19;
        fVar15 = fVar15 * fVar9 - fVar26 * fVar17;
        fVar29 = fVar19 + fVar19 + fVar29;
        fVar30 = fVar15 + fVar15 + fVar30;
        fVar32 = fVar28 + fVar28 + fVar32;
        fVar15 = (fVar18 * fVar24 - fVar14 * fVar25) + fVar11 * fVar35;
        fVar19 = (fVar11 * fVar25 - fVar18 * fVar22) + fVar14 * fVar35;
        fVar17 = (fVar14 * fVar22 - fVar11 * fVar24) + fVar18 * fVar35;
        fVar28 = fVar19 * fVar22 - fVar15 * fVar24;
        fVar19 = fVar17 * fVar24 - fVar19 * fVar25;
        fVar15 = fVar15 * fVar25 - fVar17 * fVar22;
        fVar11 = fVar19 + fVar19 + fVar11;
        fVar14 = fVar15 + fVar15 + fVar14;
        fVar18 = fVar28 + fVar28 + fVar18;
        fVar15 = fVar30 * fVar11 - fVar14 * fVar29;
        fVar30 = fVar32 * fVar14 - fVar18 * fVar30;
        fVar32 = fVar29 * fVar18 - fVar11 * fVar32;
        fVar29 = *(float *)(param_1 + 0x1e) * fVar30 + *(float *)((longlong)param_1 + 0xf4) * fVar32
                 + *(float *)(param_1 + 0x1f) * fVar15;
        auVar3._4_4_ = -(uint)(fVar29 <= 0.0);
        auVar3._0_4_ = -(uint)(fVar29 <= 0.0);
        auVar3._8_4_ = -(uint)(fVar29 <= 0.0);
        auVar3._12_4_ = -(uint)(fVar29 <= 0.0);
        uVar5 = movmskps((int)param_5,auVar3);
        param_5 = (float *)(ulonglong)uVar5;
        if ((uVar5 != 0xf) &&
           (fVar29 = fVar30 * fVar30 + fVar32 * fVar32 + fVar15 * fVar15, 1.17549435e-35 < fVar29))
        {
          plVar4 = (longlong *)param_1[1];
          pfVar1 = (float *)(*(longlong *)*param_1 + (longlong)param_3 * 0x10);
          fVar11 = *pfVar1;
          fVar14 = pfVar1[1];
          fVar18 = pfVar1[2];
          fVar34 = 1.0 / SQRT(fVar29);
          pfVar1 = (float *)(*plVar4 + (longlong)param_4 * 0x10);
          fVar29 = *pfVar1;
          fVar19 = pfVar1[1];
          fVar17 = pfVar1[2];
          fVar28 = (fVar18 * fVar24 - fVar14 * fVar25) + fVar11 * fVar35;
          fVar13 = (fVar11 * fVar25 - fVar18 * fVar22) + fVar14 * fVar35;
          fVar35 = (fVar14 * fVar22 - fVar11 * fVar24) + fVar18 * fVar35;
          fVar23 = fVar13 * fVar22 - fVar28 * fVar24;
          fVar13 = fVar35 * fVar24 - fVar13 * fVar25;
          fVar35 = fVar28 * fVar25 - fVar35 * fVar22;
          fVar22 = (fVar17 * fVar27 - fVar9 * fVar19) + fVar29 * fVar36;
          fVar24 = (fVar29 * fVar9 - fVar26 * fVar17) + fVar19 * fVar36;
          fVar25 = (fVar19 * fVar26 - fVar27 * fVar29) + fVar17 * fVar36;
          fVar36 = fVar24 * fVar26 - fVar27 * fVar22;
          fVar24 = fVar25 * fVar27 - fVar9 * fVar24;
          fVar25 = fVar22 * fVar9 - fVar26 * fVar25;
          fVar22 = ((fVar24 + fVar24 + fVar29 + fVar10) - (fVar13 + fVar13 + fVar11 + fVar20)) *
                   fVar34 * fVar30;
          fVar25 = ((fVar25 + fVar25 + fVar19 + fVar12) - (fVar35 + fVar35 + fVar14 + fVar21)) *
                   fVar34 * fVar32;
          fVar24 = ((fVar36 + fVar36 + fVar17 + fVar16) - (fVar23 + fVar23 + fVar18 + fVar37)) *
                   fVar34 * fVar15;
          goto LAB_142cf67fb;
        }
      }
      *param_2 = 0.0;
      param_2[1] = 0.0;
      param_2[2] = 0.0;
      param_2[3] = 0.0;
      return (ulonglong)param_5 & 0xffffffffffffff00;
    }
    fVar29 = *(float *)(param_1 + 0x1e);
    fVar30 = *(float *)((longlong)param_1 + 0xf4);
    fVar32 = *(float *)(param_1 + 0x1f);
    fVar11 = *(float *)(param_1 + 0x1c);
    fVar14 = *(float *)((longlong)param_1 + 0xe4);
    fVar18 = *(float *)(param_1 + 0x1d);
    plVar4 = (longlong *)*param_1;
    pfVar1 = (float *)(*plVar4 + (longlong)param_3 * 0x10);
    fVar15 = *pfVar1;
    fVar19 = pfVar1[1];
    fVar17 = pfVar1[2];
    fVar28 = (fVar32 * fVar27 - fVar9 * fVar30) + fVar36 * fVar29;
    fVar13 = (fVar29 * fVar9 - fVar26 * fVar32) + fVar36 * fVar30;
    fVar23 = (fVar30 * fVar26 - fVar27 * fVar29) + fVar36 * fVar32;
    fVar34 = fVar13 * fVar26 - fVar27 * fVar28;
    fVar31 = fVar23 * fVar27 - fVar9 * fVar13;
    fVar33 = fVar28 * fVar9 - fVar26 * fVar23;
    fVar28 = (fVar18 * fVar27 - fVar9 * fVar14) + fVar11 * fVar36;
    fVar13 = (fVar11 * fVar9 - fVar26 * fVar18) + fVar14 * fVar36;
    fVar36 = (fVar14 * fVar26 - fVar27 * fVar11) + fVar18 * fVar36;
    fVar23 = fVar13 * fVar26 - fVar27 * fVar28;
    fVar13 = fVar36 * fVar27 - fVar9 * fVar13;
    fVar28 = fVar28 * fVar9 - fVar26 * fVar36;
    fVar26 = (fVar17 * fVar24 - fVar19 * fVar25) + fVar15 * fVar35;
    fVar27 = (fVar15 * fVar25 - fVar17 * fVar22) + fVar19 * fVar35;
    fVar9 = (fVar19 * fVar22 - fVar15 * fVar24) + fVar17 * fVar35;
    fVar36 = fVar27 * fVar22 - fVar26 * fVar24;
    fVar24 = fVar9 * fVar24 - fVar27 * fVar25;
    fVar25 = fVar26 * fVar25 - fVar9 * fVar22;
    fVar22 = ((fVar24 + fVar24 + fVar15 + fVar20) - (fVar13 + fVar13 + fVar11 + fVar10)) *
             (fVar31 + fVar31 + fVar29);
    fVar25 = ((fVar25 + fVar25 + fVar19 + fVar21) - (fVar28 + fVar28 + fVar14 + fVar12)) *
             (fVar33 + fVar33 + fVar30);
    fVar24 = ((fVar36 + fVar36 + fVar17 + fVar37) - (fVar23 + fVar23 + fVar18 + fVar16)) *
             (fVar34 + fVar34 + fVar32);
  }
LAB_142cf67fb:
  fVar24 = fVar22 + fVar25 + fVar24;
  *param_2 = fVar24;
  param_2[1] = fVar24;
  param_2[2] = fVar24;
  param_2[3] = fVar24;
  return CONCAT71((int7)((ulonglong)plVar4 >> 8),1);
}

