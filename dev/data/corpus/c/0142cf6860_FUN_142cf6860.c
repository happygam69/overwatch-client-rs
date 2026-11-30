
undefined8
FUN_142cf6860(undefined8 *param_1,float *param_2,undefined4 *param_3,undefined4 *param_4,
             float *param_5)

{
  undefined1 auVar1 [16];
  int iVar2;
  undefined4 uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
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
  float local_d8;
  float fStack_d4;
  float fStack_d0;
  float fStack_cc;
  float local_c8;
  float fStack_c4;
  float fStack_c0;
  float local_b8;
  float fStack_b4;
  float fStack_b0;
  float fStack_ac;
  
  fVar21 = *(float *)(param_1 + 10);
  fVar24 = *(float *)((longlong)param_1 + 0x54);
  fVar26 = *(float *)(param_1 + 0xb);
  fVar27 = *(float *)((longlong)param_1 + 0x5c);
  fVar28 = *(float *)(param_1 + 4);
  fVar29 = *(float *)((longlong)param_1 + 0x24);
  fVar30 = *(float *)(param_1 + 5);
  fVar11 = *(float *)((longlong)param_1 + 0x2c);
  fVar8 = fVar24 * fVar29 + fVar21 * fVar28;
  fVar9 = fVar21 * fVar28 + fVar24 * fVar29;
  fVar13 = fVar27 * fVar11 + fVar26 * fVar30;
  fVar18 = fVar26 * fVar30 + fVar27 * fVar11;
  fVar16 = *param_5;
  fVar25 = param_5[1];
  fVar23 = param_5[2];
  fVar15 = param_5[3];
  uVar4 = -(uint)(0.0 < fVar13 + fVar8);
  uVar5 = -(uint)(0.0 < fVar18 + fVar9);
  uVar6 = -(uint)(0.0 < fVar8 + fVar13);
  uVar7 = -(uint)(0.0 < fVar9 + fVar18);
  fVar21 = ((float)(~uVar4 & (uint)-fVar28 | (uint)fVar28 & uVar4) - fVar21) * fVar16 + fVar21;
  fVar24 = ((float)(~uVar5 & (uint)-fVar29 | (uint)fVar29 & uVar5) - fVar24) * fVar25 + fVar24;
  fVar26 = ((float)(~uVar6 & (uint)-fVar30 | (uint)fVar30 & uVar6) - fVar26) * fVar23 + fVar26;
  fVar27 = ((float)(~uVar7 & (uint)-fVar11 | (uint)fVar11 & uVar7) - fVar27) * fVar15 + fVar27;
  fVar28 = *(float *)(param_1 + 6);
  fVar29 = *(float *)((longlong)param_1 + 0x34);
  fVar30 = *(float *)(param_1 + 7);
  fVar11 = *(float *)((longlong)param_1 + 0x3c);
  fVar34 = 1.0 / SQRT(fVar27 * fVar27 + fVar26 * fVar26 + fVar24 * fVar24 + fVar21 * fVar21);
  fVar21 = fVar34 * fVar21;
  fVar24 = fVar34 * fVar24;
  fVar26 = fVar34 * fVar26;
  fVar34 = fVar34 * fVar27;
  fVar27 = (fVar30 * fVar24 - fVar29 * fVar26) + fVar28 * fVar34;
  fVar8 = (fVar28 * fVar26 - fVar30 * fVar21) + fVar29 * fVar34;
  fVar9 = (fVar29 * fVar21 - fVar28 * fVar24) + fVar30 * fVar34;
  fVar13 = (fVar11 * fVar34 - fVar11 * fVar34) + fVar11 * fVar34;
  fVar18 = fVar8 * fVar21 - fVar27 * fVar24;
  fVar8 = fVar9 * fVar24 - fVar8 * fVar26;
  fVar27 = fVar27 * fVar26 - fVar9 * fVar21;
  fVar9 = fVar13 * fVar34 - fVar13 * fVar34;
  fVar31 = ((*(float *)(param_1 + 2) - *(float *)(param_1 + 8)) * fVar16 + *(float *)(param_1 + 8))
           - (fVar8 + fVar8 + fVar28);
  fVar32 = ((*(float *)((longlong)param_1 + 0x14) - *(float *)((longlong)param_1 + 0x44)) * fVar25 +
           *(float *)((longlong)param_1 + 0x44)) - (fVar27 + fVar27 + fVar29);
  fVar33 = ((*(float *)(param_1 + 3) - *(float *)(param_1 + 9)) * fVar23 + *(float *)(param_1 + 9))
           - (fVar18 + fVar18 + fVar30);
  fStack_cc = ((*(float *)((longlong)param_1 + 0x1c) - *(float *)((longlong)param_1 + 0x4c)) *
               fVar15 + *(float *)((longlong)param_1 + 0x4c)) - (fVar9 + fVar9 + fVar11);
  fVar27 = *(float *)(param_1 + 0x16);
  fVar28 = *(float *)((longlong)param_1 + 0xb4);
  fVar29 = *(float *)(param_1 + 0x17);
  fVar30 = *(float *)((longlong)param_1 + 0xbc);
  fVar11 = *(float *)(param_1 + 0x10);
  fVar8 = *(float *)((longlong)param_1 + 0x84);
  fVar9 = *(float *)(param_1 + 0x11);
  fVar13 = *(float *)((longlong)param_1 + 0x8c);
  fVar18 = fVar28 * fVar8 + fVar27 * fVar11;
  fVar10 = fVar27 * fVar11 + fVar28 * fVar8;
  fVar14 = fVar30 * fVar13 + fVar29 * fVar9;
  fVar19 = fVar29 * fVar9 + fVar30 * fVar13;
  uVar4 = -(uint)(0.0 < fVar14 + fVar18);
  uVar5 = -(uint)(0.0 < fVar19 + fVar10);
  uVar6 = -(uint)(0.0 < fVar18 + fVar14);
  uVar7 = -(uint)(0.0 < fVar10 + fVar19);
  fVar18 = *(float *)(param_1 + 0x12);
  fVar10 = *(float *)((longlong)param_1 + 0x94);
  fVar14 = *(float *)(param_1 + 0x13);
  fVar27 = ((float)(~uVar4 & (uint)-fVar11 | (uint)fVar11 & uVar4) - fVar27) * fVar16 + fVar27;
  fVar28 = ((float)(~uVar5 & (uint)-fVar8 | (uint)fVar8 & uVar5) - fVar28) * fVar25 + fVar28;
  fVar29 = ((float)(~uVar6 & (uint)-fVar9 | (uint)fVar9 & uVar6) - fVar29) * fVar23 + fVar29;
  fVar30 = ((float)(~uVar7 & (uint)-fVar13 | (uint)fVar13 & uVar7) - fVar30) * fVar15 + fVar30;
  fVar9 = 1.0 / SQRT(fVar30 * fVar30 + fVar29 * fVar29 + fVar28 * fVar28 + fVar27 * fVar27);
  fVar27 = fVar9 * fVar27;
  fVar28 = fVar9 * fVar28;
  fVar29 = fVar9 * fVar29;
  fVar9 = fVar9 * fVar30;
  fVar30 = (fVar14 * fVar28 - fVar10 * fVar29) + fVar18 * fVar9;
  fVar11 = (fVar18 * fVar29 - fVar14 * fVar27) + fVar10 * fVar9;
  fVar15 = (fVar10 * fVar27 - fVar18 * fVar28) + fVar14 * fVar9;
  fVar8 = fVar11 * fVar27 - fVar30 * fVar28;
  fVar11 = fVar15 * fVar28 - fVar11 * fVar29;
  fVar15 = fVar30 * fVar29 - fVar15 * fVar27;
  iVar2 = *(int *)(param_1 + 0x1a);
  fVar30 = ((*(float *)(param_1 + 0xe) - *(float *)(param_1 + 0x14)) * fVar16 +
           *(float *)(param_1 + 0x14)) - (fVar11 + fVar11 + fVar18);
  fVar11 = ((*(float *)((longlong)param_1 + 0x74) - *(float *)((longlong)param_1 + 0xa4)) * fVar25 +
           *(float *)((longlong)param_1 + 0xa4)) - (fVar15 + fVar15 + fVar10);
  fVar16 = ((*(float *)(param_1 + 0xf) - *(float *)(param_1 + 0x15)) * fVar23 +
           *(float *)(param_1 + 0x15)) - (fVar8 + fVar8 + fVar14);
  local_d8 = fVar31;
  fStack_d4 = fVar32;
  fStack_d0 = fVar33;
  if (iVar2 == 0) {
    local_b8 = *(float *)(param_1 + 0x1e);
    fStack_b4 = *(float *)((longlong)param_1 + 0xf4);
    fStack_b0 = *(float *)(param_1 + 0x1f);
    fStack_ac = *(float *)((longlong)param_1 + 0xfc);
    fVar18 = -local_b8;
    fVar10 = -fStack_b4;
    fVar14 = -fStack_b0;
    fVar19 = -fStack_ac;
    fVar25 = (fVar26 * fStack_b4 - fStack_b0 * fVar24) + fVar34 * local_b8;
    fVar15 = (fVar21 * fStack_b0 - local_b8 * fVar26) + fVar34 * fStack_b4;
    fVar8 = (fVar24 * local_b8 - fStack_b4 * fVar21) + fVar34 * fStack_b0;
    fVar13 = (fVar34 * fStack_ac - fStack_ac * fVar34) + fVar34 * fStack_ac;
    fVar23 = fVar25 * fVar24 - fVar15 * fVar21;
    fVar15 = fVar15 * fVar26 - fVar8 * fVar24;
    fVar25 = fVar8 * fVar21 - fVar25 * fVar26;
    fVar8 = fVar13 * fVar34 - fVar13 * fVar34;
    local_b8 = fVar15 + fVar15 + local_b8;
    fStack_b4 = fVar25 + fVar25 + fStack_b4;
    fStack_b0 = fVar23 + fVar23 + fStack_b0;
    fStack_ac = fVar8 + fVar8 + fStack_ac;
    fVar25 = (fVar10 * fVar29 - fVar14 * fVar28) + fVar18 * fVar9;
    fVar23 = (fVar14 * fVar27 - fVar18 * fVar29) + fVar10 * fVar9;
    fVar15 = (fVar18 * fVar28 - fVar10 * fVar27) + fVar14 * fVar9;
    fVar8 = (fVar19 * fVar9 - fVar19 * fVar9) + fVar19 * fVar9;
    fVar13 = fVar28 * fVar25 - fVar23 * fVar27;
    fVar23 = fVar29 * fVar23 - fVar15 * fVar28;
    fVar25 = fVar27 * fVar15 - fVar25 * fVar29;
    fVar15 = fVar9 * fVar8 - fVar8 * fVar9;
    uVar3 = FUN_142cc5a90(*param_1,&local_c8,&local_b8);
    *param_3 = uVar3;
    local_b8 = fVar23 + fVar23 + fVar18;
    fStack_b4 = fVar25 + fVar25 + fVar10;
    fStack_b0 = fVar13 + fVar13 + fVar14;
    fStack_ac = fVar15 + fVar15 + fVar19;
    uVar3 = FUN_142cc5a90(param_1[1],&local_d8,&local_b8);
    *param_4 = uVar3;
    fVar25 = (fStack_c0 * fVar24 - fVar26 * fStack_c4) + fVar34 * local_c8;
    fVar23 = (local_c8 * fVar26 - fVar21 * fStack_c0) + fVar34 * fStack_c4;
    fVar15 = (fStack_c4 * fVar21 - fVar24 * local_c8) + fVar34 * fStack_c0;
    fVar8 = fVar23 * fVar21 - fVar25 * fVar24;
    fVar23 = fVar15 * fVar24 - fVar23 * fVar26;
    fVar13 = fVar25 * fVar26 - fVar15 * fVar21;
    fVar21 = (fStack_d0 * fVar28 - fVar29 * fStack_d4) + fVar9 * local_d8;
    fVar24 = (local_d8 * fVar29 - fVar27 * fStack_d0) + fVar9 * fStack_d4;
    fVar26 = (fStack_d4 * fVar27 - fVar28 * local_d8) + fVar9 * fStack_d0;
    fVar15 = fVar24 * fVar27 - fVar21 * fVar28;
    fVar24 = fVar26 * fVar28 - fVar24 * fVar29;
    fVar21 = fVar21 * fVar29 - fVar26 * fVar27;
    fVar25 = ((fVar24 + fVar24 + local_d8 + fVar30) - (fVar23 + fVar23 + local_c8 + fVar31)) *
             *(float *)(param_1 + 0x1e);
    fVar23 = ((fVar21 + fVar21 + fStack_d4 + fVar11) - (fVar13 + fVar13 + fStack_c4 + fVar32)) *
             *(float *)((longlong)param_1 + 0xf4);
    fVar15 = ((fVar15 + fVar15 + fStack_d0 + fVar16) - (fVar8 + fVar8 + fStack_c0 + fVar33)) *
             *(float *)(param_1 + 0x1f);
  }
  else if (iVar2 == 1) {
    fVar25 = *(float *)(param_1 + 0x1e);
    fVar23 = *(float *)((longlong)param_1 + 0xf4);
    fVar15 = *(float *)(param_1 + 0x1f);
    fVar8 = *(float *)((longlong)param_1 + 0xfc);
    fVar13 = *(float *)(param_1 + 0x1c);
    fVar18 = *(float *)((longlong)param_1 + 0xe4);
    fVar10 = *(float *)(param_1 + 0x1d);
    *param_3 = 0xffffffff;
    fVar14 = (fVar15 * fVar24 - fVar26 * fVar23) + fVar34 * fVar25;
    fVar19 = (fVar25 * fVar26 - fVar21 * fVar15) + fVar34 * fVar23;
    fVar31 = (fVar23 * fVar21 - fVar24 * fVar25) + fVar34 * fVar15;
    fVar32 = (fVar8 * fVar34 - fVar34 * fVar8) + fVar34 * fVar8;
    fVar33 = fVar19 * fVar21 - fVar24 * fVar14;
    fVar12 = fVar31 * fVar24 - fVar26 * fVar19;
    fVar17 = fVar14 * fVar26 - fVar21 * fVar31;
    fVar32 = fVar32 * fVar34 - fVar34 * fVar32;
    fVar14 = (fVar10 * fVar24 - fVar26 * fVar18) + fVar34 * fVar13;
    fVar19 = (fVar13 * fVar26 - fVar21 * fVar10) + fVar34 * fVar18;
    fVar31 = (fVar18 * fVar21 - fVar24 * fVar13) + fVar34 * fVar10;
    fVar25 = fVar12 + fVar12 + fVar25;
    fVar23 = fVar17 + fVar17 + fVar23;
    fVar15 = fVar33 + fVar33 + fVar15;
    local_b8 = -fVar25;
    fStack_b4 = -fVar23;
    fStack_b0 = -fVar15;
    fStack_ac = -(fVar32 + fVar32 + fVar8);
    fVar32 = fVar19 * fVar21 - fVar24 * fVar14;
    fVar19 = fVar31 * fVar24 - fVar26 * fVar19;
    fVar31 = fVar14 * fVar26 - fVar21 * fVar31;
    fVar21 = (fVar29 * fStack_b4 - fStack_b0 * fVar28) + fVar9 * local_b8;
    fVar26 = (fVar27 * fStack_b0 - local_b8 * fVar29) + fVar9 * fStack_b4;
    fVar8 = (fVar28 * local_b8 - fStack_b4 * fVar27) + fVar9 * fStack_b0;
    fVar14 = (fVar9 * fStack_ac - fStack_ac * fVar9) + fVar9 * fStack_ac;
    fVar24 = fVar21 * fVar28 - fVar26 * fVar27;
    fVar26 = fVar26 * fVar29 - fVar8 * fVar28;
    fVar21 = fVar8 * fVar27 - fVar21 * fVar29;
    fVar8 = fVar14 * fVar9 - fVar14 * fVar9;
    local_b8 = fVar26 + fVar26 + local_b8;
    fStack_b4 = fVar21 + fVar21 + fStack_b4;
    fStack_b0 = fVar24 + fVar24 + fStack_b0;
    fStack_ac = fVar8 + fVar8 + fStack_ac;
    uVar3 = FUN_142cc5a90(param_1[1],&local_c8,&local_b8);
    *param_4 = uVar3;
    fVar21 = (fStack_c0 * fVar28 - fVar29 * fStack_c4) + fVar9 * local_c8;
    fVar24 = (local_c8 * fVar29 - fVar27 * fStack_c0) + fVar9 * fStack_c4;
    fVar26 = (fStack_c4 * fVar27 - fVar28 * local_c8) + fVar9 * fStack_c0;
    fVar8 = fVar24 * fVar27 - fVar21 * fVar28;
    fVar24 = fVar26 * fVar28 - fVar24 * fVar29;
    fVar21 = fVar21 * fVar29 - fVar26 * fVar27;
    fVar25 = ((fVar24 + fVar24 + local_c8 + fVar30) - (fVar19 + fVar19 + fVar13 + local_d8)) *
             fVar25;
    fVar23 = ((fVar21 + fVar21 + fStack_c4 + fVar11) - (fVar31 + fVar31 + fVar18 + fStack_d4)) *
             fVar23;
    fVar15 = ((fVar8 + fVar8 + fStack_c0 + fVar16) - (fVar32 + fVar32 + fVar10 + fStack_d0)) *
             fVar15;
  }
  else {
    if (iVar2 != 2) {
      if (iVar2 == 3) {
        fVar23 = *(float *)(param_1 + 0x22);
        fVar25 = *(float *)((longlong)param_1 + 0x114);
        fVar8 = *(float *)(param_1 + 0x23);
        fVar13 = *(float *)((longlong)param_1 + 0x11c);
        fVar18 = *(float *)(param_1 + 0x20);
        fVar10 = *(float *)((longlong)param_1 + 0x104);
        fVar14 = *(float *)(param_1 + 0x21);
        fVar19 = *(float *)((longlong)param_1 + 0x10c);
        fVar15 = (fVar8 * fVar28 - fVar29 * fVar25) + fVar9 * fVar23;
        fVar12 = (fVar23 * fVar29 - fVar27 * fVar8) + fVar9 * fVar25;
        fVar17 = (fVar25 * fVar27 - fVar28 * fVar23) + fVar9 * fVar8;
        fVar20 = (fVar13 * fVar9 - fVar9 * fVar13) + fVar9 * fVar13;
        fVar22 = fVar12 * fVar27 - fVar28 * fVar15;
        fVar12 = fVar17 * fVar28 - fVar29 * fVar12;
        fVar15 = fVar15 * fVar29 - fVar27 * fVar17;
        fVar17 = fVar20 * fVar9 - fVar9 * fVar20;
        fVar23 = fVar12 + fVar12 + fVar23;
        fVar25 = fVar15 + fVar15 + fVar25;
        fVar8 = fVar22 + fVar22 + fVar8;
        fVar13 = fVar17 + fVar17 + fVar13;
        fVar15 = (fVar14 * fVar24 - fVar26 * fVar10) + fVar34 * fVar18;
        fVar12 = (fVar18 * fVar26 - fVar21 * fVar14) + fVar34 * fVar10;
        fVar17 = (fVar10 * fVar21 - fVar24 * fVar18) + fVar34 * fVar14;
        fVar20 = (fVar19 * fVar34 - fVar34 * fVar19) + fVar34 * fVar19;
        fVar22 = fVar12 * fVar21 - fVar24 * fVar15;
        fVar12 = fVar17 * fVar24 - fVar26 * fVar12;
        fVar15 = fVar15 * fVar26 - fVar21 * fVar17;
        fVar17 = fVar20 * fVar34 - fVar34 * fVar20;
        fVar18 = fVar12 + fVar12 + fVar18;
        fVar10 = fVar15 + fVar15 + fVar10;
        fVar14 = fVar22 + fVar22 + fVar14;
        fVar19 = fVar17 + fVar17 + fVar19;
        fVar15 = fVar25 * fVar18 - fVar10 * fVar23;
        fVar25 = fVar8 * fVar10 - fVar14 * fVar25;
        fVar23 = fVar23 * fVar14 - fVar18 * fVar8;
        fVar8 = *(float *)(param_1 + 0x1e) * fVar25 + *(float *)((longlong)param_1 + 0xf4) * fVar23
                + *(float *)(param_1 + 0x1f) * fVar15;
        auVar1._4_4_ = -(uint)(fVar8 <= 0.0);
        auVar1._0_4_ = -(uint)(fVar8 <= 0.0);
        auVar1._8_4_ = -(uint)(fVar8 <= 0.0);
        auVar1._12_4_ = -(uint)(fVar8 <= 0.0);
        iVar2 = movmskps((int)param_5,auVar1);
        if ((iVar2 != 0xf) &&
           (fVar8 = fVar25 * fVar25 + fVar23 * fVar23 + fVar15 * fVar15, 1.17549435e-35 < fVar8)) {
          fStack_cc = 1.0 / SQRT(fVar8);
          fVar25 = fStack_cc * fVar25;
          fVar23 = fStack_cc * fVar23;
          fVar15 = fStack_cc * fVar15;
          fStack_cc = fStack_cc * (fVar13 * fVar19 - fVar19 * fVar13);
          fVar19 = -fVar25;
          fVar12 = -fVar23;
          fVar17 = -fVar15;
          fVar20 = -fStack_cc;
          fVar8 = (fVar26 * fVar23 - fVar15 * fVar24) + fVar34 * fVar25;
          fVar13 = (fVar21 * fVar15 - fVar25 * fVar26) + fVar34 * fVar23;
          fVar18 = (fVar24 * fVar25 - fVar23 * fVar21) + fVar34 * fVar15;
          fVar10 = (fVar34 * fStack_cc - fStack_cc * fVar34) + fVar34 * fStack_cc;
          fVar14 = fVar24 * fVar8 - fVar13 * fVar21;
          fVar13 = fVar26 * fVar13 - fVar18 * fVar24;
          fVar8 = fVar21 * fVar18 - fVar8 * fVar26;
          fVar18 = fVar34 * fVar10 - fVar10 * fVar34;
          local_d8 = fVar13 + fVar13 + fVar25;
          fStack_d4 = fVar8 + fVar8 + fVar23;
          fStack_d0 = fVar14 + fVar14 + fVar15;
          fStack_cc = fVar18 + fVar18 + fStack_cc;
          fVar8 = (fVar29 * fVar12 - fVar17 * fVar28) + fVar9 * fVar19;
          fVar18 = (fVar27 * fVar17 - fVar19 * fVar29) + fVar9 * fVar12;
          fVar10 = (fVar28 * fVar19 - fVar12 * fVar27) + fVar9 * fVar17;
          fVar14 = (fVar9 * fVar20 - fVar20 * fVar9) + fVar9 * fVar20;
          fVar13 = fVar8 * fVar28 - fVar18 * fVar27;
          fVar18 = fVar18 * fVar29 - fVar10 * fVar28;
          fVar8 = fVar10 * fVar27 - fVar8 * fVar29;
          fVar10 = fVar14 * fVar9 - fVar14 * fVar9;
          uVar3 = FUN_142cc5a90(*param_1,&local_c8,&local_d8);
          *param_3 = uVar3;
          local_d8 = fVar18 + fVar18 + fVar19;
          fStack_d4 = fVar8 + fVar8 + fVar12;
          fStack_d0 = fVar13 + fVar13 + fVar17;
          fStack_cc = fVar10 + fVar10 + fVar20;
          uVar3 = FUN_142cc5a90(param_1[1],&local_b8,&local_d8);
          *param_4 = uVar3;
          fVar8 = (fStack_c0 * fVar24 - fVar26 * fStack_c4) + fVar34 * local_c8;
          fVar13 = (local_c8 * fVar26 - fVar21 * fStack_c0) + fVar34 * fStack_c4;
          fVar18 = (fStack_c4 * fVar21 - fVar24 * local_c8) + fVar34 * fStack_c0;
          fVar10 = fVar13 * fVar21 - fVar8 * fVar24;
          fVar13 = fVar18 * fVar24 - fVar13 * fVar26;
          fVar18 = fVar8 * fVar26 - fVar18 * fVar21;
          fVar21 = (fStack_b0 * fVar28 - fVar29 * fStack_b4) + fVar9 * local_b8;
          fVar24 = (local_b8 * fVar29 - fVar27 * fStack_b0) + fVar9 * fStack_b4;
          fVar26 = (fStack_b4 * fVar27 - fVar28 * local_b8) + fVar9 * fStack_b0;
          fVar8 = fVar24 * fVar27 - fVar21 * fVar28;
          fVar24 = fVar26 * fVar28 - fVar24 * fVar29;
          fVar21 = fVar21 * fVar29 - fVar26 * fVar27;
          fVar25 = ((fVar24 + fVar24 + local_b8 + fVar30) - (fVar13 + fVar13 + local_c8 + fVar31)) *
                   fVar25;
          fVar23 = ((fVar21 + fVar21 + fStack_b4 + fVar11) - (fVar18 + fVar18 + fStack_c4 + fVar32))
                   * fVar23;
          fVar15 = ((fVar8 + fVar8 + fStack_b0 + fVar16) - (fVar10 + fVar10 + fStack_c0 + fVar33)) *
                   fVar15;
          goto LAB_142cf715f;
        }
      }
      *param_3 = 0xffffffff;
      *param_4 = 0xffffffff;
      param_2[0] = 0.0;
      param_2[1] = 0.0;
      param_2[2] = 0.0;
      param_2[3] = 0.0;
      return 0;
    }
    fVar25 = *(float *)(param_1 + 0x1e);
    fVar23 = *(float *)((longlong)param_1 + 0xf4);
    fVar15 = *(float *)(param_1 + 0x1f);
    fVar8 = *(float *)((longlong)param_1 + 0xfc);
    fVar13 = *(float *)(param_1 + 0x1c);
    fVar18 = *(float *)((longlong)param_1 + 0xe4);
    fVar10 = *(float *)(param_1 + 0x1d);
    *param_4 = 0xffffffff;
    fVar14 = (fVar15 * fVar28 - fVar29 * fVar23) + fVar9 * fVar25;
    fVar19 = (fVar25 * fVar29 - fVar27 * fVar15) + fVar9 * fVar23;
    fVar31 = (fVar23 * fVar27 - fVar28 * fVar25) + fVar9 * fVar15;
    fVar32 = (fVar8 * fVar9 - fVar9 * fVar8) + fVar9 * fVar8;
    fVar33 = fVar19 * fVar27 - fVar28 * fVar14;
    fVar12 = fVar31 * fVar28 - fVar29 * fVar19;
    fVar31 = fVar14 * fVar29 - fVar27 * fVar31;
    fVar32 = fVar32 * fVar9 - fVar9 * fVar32;
    fVar14 = (fVar10 * fVar28 - fVar29 * fVar18) + fVar9 * fVar13;
    fVar19 = (fVar13 * fVar29 - fVar27 * fVar10) + fVar9 * fVar18;
    fVar9 = (fVar18 * fVar27 - fVar28 * fVar13) + fVar9 * fVar10;
    fVar25 = fVar12 + fVar12 + fVar25;
    fVar23 = fVar31 + fVar31 + fVar23;
    fVar15 = fVar33 + fVar33 + fVar15;
    local_b8 = -fVar25;
    fStack_b4 = -fVar23;
    fStack_b0 = -fVar15;
    fStack_ac = -(fVar32 + fVar32 + fVar8);
    fVar31 = fVar19 * fVar27 - fVar28 * fVar14;
    fVar19 = fVar9 * fVar28 - fVar29 * fVar19;
    fVar14 = fVar14 * fVar29 - fVar27 * fVar9;
    fVar27 = (fVar26 * fStack_b4 - fStack_b0 * fVar24) + fVar34 * local_b8;
    fVar29 = (fVar21 * fStack_b0 - local_b8 * fVar26) + fVar34 * fStack_b4;
    fVar8 = (fVar24 * local_b8 - fStack_b4 * fVar21) + fVar34 * fStack_b0;
    fVar9 = (fVar34 * fStack_ac - fStack_ac * fVar34) + fVar34 * fStack_ac;
    fVar28 = fVar27 * fVar24 - fVar29 * fVar21;
    fVar29 = fVar29 * fVar26 - fVar8 * fVar24;
    fVar27 = fVar8 * fVar21 - fVar27 * fVar26;
    fVar8 = fVar9 * fVar34 - fVar9 * fVar34;
    local_b8 = fVar29 + fVar29 + local_b8;
    fStack_b4 = fVar27 + fVar27 + fStack_b4;
    fStack_b0 = fVar28 + fVar28 + fStack_b0;
    fStack_ac = fVar8 + fVar8 + fStack_ac;
    uVar3 = FUN_142cc5a90(*param_1,&local_c8,&local_b8);
    *param_3 = uVar3;
    fVar27 = (fStack_c0 * fVar24 - fVar26 * fStack_c4) + fVar34 * local_c8;
    fVar28 = (local_c8 * fVar26 - fVar21 * fStack_c0) + fVar34 * fStack_c4;
    fVar29 = (fStack_c4 * fVar21 - fVar24 * local_c8) + fVar34 * fStack_c0;
    fVar8 = fVar28 * fVar21 - fVar27 * fVar24;
    fVar24 = fVar29 * fVar24 - fVar28 * fVar26;
    fVar21 = fVar27 * fVar26 - fVar29 * fVar21;
    fVar25 = ((fVar24 + fVar24 + local_c8 + local_d8) - (fVar19 + fVar19 + fVar13 + fVar30)) *
             fVar25;
    fVar23 = ((fVar21 + fVar21 + fStack_c4 + fStack_d4) - (fVar14 + fVar14 + fVar18 + fVar11)) *
             fVar23;
    fVar15 = ((fVar8 + fVar8 + fStack_c0 + fStack_d0) - (fVar31 + fVar31 + fVar10 + fVar16)) *
             fVar15;
  }
LAB_142cf715f:
  fVar15 = fVar25 + fVar23 + fVar15;
  *param_2 = fVar15;
  param_2[1] = fVar15;
  param_2[2] = fVar15;
  param_2[3] = fVar15;
  return 1;
}

