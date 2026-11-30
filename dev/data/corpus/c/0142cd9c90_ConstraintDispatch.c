
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// The per-constraint dispatcher (cases 1-9) inside the solve

void ConstraintDispatch(longlong param_1,longlong param_2,float *param_3)

{
  float *pfVar1;
  float *pfVar2;
  int iVar3;
  undefined8 uVar4;
  longlong lVar5;
  longlong lVar6;
  longlong lVar7;
  float fVar8;
  undefined1 auVar9 [16];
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
  
  lVar7 = *(longlong *)(param_2 + 0x288);
  lVar6 = (longlong)*(int *)(param_1 + 0xb0) * 0x1c0 + lVar7;
  *(undefined4 *)(param_1 + 0x90) = *(undefined4 *)(lVar6 + 0x168);
  lVar7 = lVar7 + (longlong)*(int *)(param_1 + 0xbc) * 0x1c0;
  *(undefined4 *)(param_1 + 0x94) = *(undefined4 *)(lVar7 + 0x168);
  uVar4 = *(undefined8 *)(lVar6 + 0xf8);
  *(undefined8 *)(param_1 + 0x10) = *(undefined8 *)(lVar6 + 0xf0);
  *(undefined8 *)(param_1 + 0x18) = uVar4;
  uVar4 = *(undefined8 *)(lVar6 + 0x108);
  *(undefined8 *)(param_1 + 0x20) = *(undefined8 *)(lVar6 + 0x100);
  *(undefined8 *)(param_1 + 0x28) = uVar4;
  uVar4 = *(undefined8 *)(lVar6 + 0x118);
  *(undefined8 *)(param_1 + 0x30) = *(undefined8 *)(lVar6 + 0x110);
  *(undefined8 *)(param_1 + 0x38) = uVar4;
  uVar4 = *(undefined8 *)(lVar6 + 0x128);
  *(undefined8 *)(param_1 + 0x40) = *(undefined8 *)(lVar6 + 0x120);
  *(undefined8 *)(param_1 + 0x48) = uVar4;
  uVar4 = *(undefined8 *)(lVar7 + 0xf8);
  *(undefined8 *)(param_1 + 0x50) = *(undefined8 *)(lVar7 + 0xf0);
  *(undefined8 *)(param_1 + 0x58) = uVar4;
  uVar4 = *(undefined8 *)(lVar7 + 0x108);
  *(undefined8 *)(param_1 + 0x60) = *(undefined8 *)(lVar7 + 0x100);
  *(undefined8 *)(param_1 + 0x68) = uVar4;
  uVar4 = *(undefined8 *)(lVar7 + 0x118);
  *(undefined8 *)(param_1 + 0x70) = *(undefined8 *)(lVar7 + 0x110);
  *(undefined8 *)(param_1 + 0x78) = uVar4;
  uVar4 = *(undefined8 *)(lVar7 + 0x128);
  *(undefined8 *)(param_1 + 0x80) = *(undefined8 *)(lVar7 + 0x120);
  *(undefined8 *)(param_1 + 0x88) = uVar4;
  switch(*(undefined1 *)(param_1 + 0xa4)) {
  case 1:
    FUN_142d02710((longlong)*(int *)(param_1 + 0xa8) * 0x60 + *(longlong *)(param_2 + 0x3a8),lVar6,
                  lVar7,param_1,param_3);
    return;
  case 2:
    FUN_142d02b00((longlong)*(int *)(param_1 + 0xa8) * 0x110 + *(longlong *)(param_2 + 0x3c0),lVar6,
                  lVar7,param_1,param_3);
    return;
  case 4:
    lVar6 = (longlong)*(int *)(param_1 + 0xa8) * 0x120 + *(longlong *)(param_2 + 0x3f0);
    fVar17 = *(float *)(lVar6 + 0x118) * 6.2831855;
    iVar3 = *(int *)(param_1 + 0xcc);
    fVar27 = *(float *)(lVar7 + 0x164);
    fVar28 = *param_3 * fVar17 * fVar17 * fVar27;
    fVar27 = ((fVar27 + fVar27) * *(float *)(lVar6 + 0x11c) * fVar17 + fVar28) * *param_3;
    *(float *)(lVar6 + 0x110) = fVar27;
    if (0.0 < fVar27) {
      fVar27 = 1.0 / fVar27;
      *(float *)(lVar6 + 0x110) = fVar27;
    }
    fVar17 = *(float *)(lVar7 + 0x20);
    fVar19 = *(float *)(lVar7 + 0x24);
    fVar18 = *(float *)(lVar7 + 0x28);
    fVar15 = *(float *)(lVar7 + 0x2c);
    fVar20 = *(float *)(lVar6 + 0x10);
    fVar22 = *(float *)(lVar6 + 0x14);
    fVar23 = *(float *)(lVar6 + 0x18);
    fVar24 = *(float *)(lVar6 + 0x1c);
    fVar8 = *(float *)(lVar7 + 0x14);
    fVar11 = *(float *)(lVar7 + 0x18);
    fVar13 = *(float *)(lVar7 + 0x1c);
    fVar27 = fVar27 * fVar28;
    fVar10 = (fVar23 * fVar19 - fVar18 * fVar22) + fVar15 * fVar20;
    fVar12 = (fVar20 * fVar18 - fVar17 * fVar23) + fVar15 * fVar22;
    fVar14 = (fVar22 * fVar17 - fVar19 * fVar20) + fVar15 * fVar23;
    fVar16 = (fVar24 * fVar15 - fVar15 * fVar24) + fVar15 * fVar24;
    fVar28 = fVar12 * fVar17 - fVar10 * fVar19;
    fVar12 = fVar14 * fVar19 - fVar12 * fVar18;
    fVar10 = fVar10 * fVar18 - fVar14 * fVar17;
    fVar14 = fVar16 * fVar15 - fVar16 * fVar15;
    fVar16 = fVar20 - *(float *)(lVar7 + 0x70);
    fVar25 = fVar22 - *(float *)(lVar7 + 0x74);
    fVar26 = fVar23 - *(float *)(lVar7 + 0x78);
    *(float *)(lVar6 + 0x100) =
         ((*(float *)(lVar6 + 0x20) - *(float *)(lVar7 + 0x10)) - (fVar12 + fVar12 + fVar20)) *
         fVar27;
    *(float *)(lVar6 + 0x104) =
         ((*(float *)(lVar6 + 0x24) - fVar8) - (fVar10 + fVar10 + fVar22)) * fVar27;
    *(float *)(lVar6 + 0x108) =
         ((*(float *)(lVar6 + 0x28) - fVar11) - (fVar28 + fVar28 + fVar23)) * fVar27;
    *(float *)(lVar6 + 0x10c) =
         ((*(float *)(lVar6 + 0x2c) - fVar13) - (fVar14 + fVar14 + fVar24)) * fVar27;
    fVar27 = (fVar26 * fVar19 - fVar25 * fVar18) + fVar16 * fVar15;
    fVar28 = (fVar16 * fVar18 - fVar26 * fVar17) + fVar25 * fVar15;
    fVar15 = (fVar25 * fVar17 - fVar16 * fVar19) + fVar26 * fVar15;
    fVar20 = fVar28 * fVar17 - fVar27 * fVar19;
    fVar28 = fVar15 * fVar19 - fVar28 * fVar18;
    fVar27 = fVar27 * fVar18 - fVar15 * fVar17;
    fVar21 = -(fVar28 + fVar28 + fVar16);
    fVar25 = -(fVar27 + fVar27 + fVar25);
    fVar27 = -(fVar20 + fVar20 + fVar26);
    fVar14 = -fVar21;
    fVar16 = -fVar27;
    *(undefined4 *)(lVar6 + 0x40) = 0;
    *(float *)(lVar6 + 0x44) = fVar27;
    *(float *)(lVar6 + 0x48) = -fVar25;
    *(undefined4 *)(lVar6 + 0x4c) = 0x80000000;
    *(float *)(lVar6 + 0x50) = fVar16;
    *(undefined4 *)(lVar6 + 0x54) = 0x80000000;
    *(float *)(lVar6 + 0x58) = fVar21;
    *(undefined4 *)(lVar6 + 0x5c) = 0;
    *(float *)(lVar6 + 0x60) = fVar25;
    *(float *)(lVar6 + 100) = fVar14;
    *(undefined4 *)(lVar6 + 0x68) = 0x80000000;
    *(undefined4 *)(lVar6 + 0x6c) = 0x80000000;
    *(undefined4 *)(lVar6 + 0x70) = 0;
    *(undefined4 *)(lVar6 + 0x74) = 0;
    *(undefined4 *)(lVar6 + 0x78) = 0;
    *(undefined4 *)(lVar6 + 0x7c) = 0;
    lVar7 = *(longlong *)(param_3 + 0x14);
    fVar27 = *(float *)(lVar6 + 0x40);
    fVar17 = *(float *)(lVar6 + 0x44);
    fVar28 = *(float *)(lVar6 + 0x48);
    lVar5 = (longlong)iVar3 * 0x40;
    pfVar1 = (float *)(lVar7 + 0x20 + lVar5);
    fVar19 = *pfVar1;
    fVar18 = pfVar1[1];
    fVar15 = pfVar1[2];
    fVar20 = pfVar1[3];
    pfVar1 = (float *)(lVar7 + lVar5);
    fVar22 = *pfVar1;
    fVar23 = pfVar1[1];
    fVar24 = pfVar1[2];
    fVar8 = pfVar1[3];
    pfVar1 = (float *)(lVar7 + 0x10 + lVar5);
    fVar11 = *pfVar1;
    fVar13 = pfVar1[1];
    fVar12 = pfVar1[2];
    fVar10 = pfVar1[3];
    *(float *)(lVar6 + 0x80) = fVar17 * fVar11 + fVar27 * fVar22 + fVar28 * fVar19;
    *(float *)(lVar6 + 0x84) = fVar17 * fVar13 + fVar27 * fVar23 + fVar28 * fVar18;
    *(float *)(lVar6 + 0x88) = fVar17 * fVar12 + fVar27 * fVar24 + fVar28 * fVar15;
    *(float *)(lVar6 + 0x8c) = fVar17 * fVar10 + fVar27 * fVar8 + fVar28 * fVar20;
    *(float *)(lVar6 + 0x90) = fVar11 * -0.0 + fVar16 * fVar22 + fVar21 * fVar19;
    *(float *)(lVar6 + 0x94) = fVar13 * -0.0 + fVar16 * fVar23 + fVar21 * fVar18;
    *(float *)(lVar6 + 0x98) = fVar12 * -0.0 + fVar16 * fVar24 + fVar21 * fVar15;
    *(float *)(lVar6 + 0x9c) = fVar10 * -0.0 + fVar16 * fVar8 + fVar21 * fVar20;
    *(float *)(lVar6 + 0xa0) = fVar14 * fVar11 + fVar25 * fVar22 + fVar19 * -0.0;
    *(float *)(lVar6 + 0xa4) = fVar14 * fVar13 + fVar25 * fVar23 + fVar18 * -0.0;
    *(float *)(lVar6 + 0xa8) = fVar14 * fVar12 + fVar25 * fVar24 + fVar15 * -0.0;
    *(float *)(lVar6 + 0xac) = fVar14 * fVar10 + fVar25 * fVar8 + fVar20 * -0.0;
    *(undefined8 *)(lVar6 + 0xb0) = 0;
    *(undefined8 *)(lVar6 + 0xb8) = 0x3f80000000000000;
    fVar10 = *(float *)(lVar6 + 0x90) * -1.0;
    fVar14 = *(float *)(lVar6 + 0x94) * -1.0;
    fVar16 = *(float *)(lVar6 + 0x98) * -1.0;
    fVar11 = *(float *)(lVar6 + 0x80) * -1.0;
    fVar13 = *(float *)(lVar6 + 0x84) * -1.0;
    fVar12 = *(float *)(lVar6 + 0x88) * -1.0;
    fVar21 = *(float *)(lVar6 + 0xa0) * -1.0;
    fVar25 = *(float *)(lVar6 + 0xa4) * -1.0;
    fVar26 = *(float *)(lVar6 + 0xa8) * -1.0;
    *(float *)(lVar6 + 0xb0) = *(float *)(lVar6 + 0xb0) * -1.0;
    *(float *)(lVar6 + 0xb4) = *(float *)(lVar6 + 0xb4) * -1.0;
    *(float *)(lVar6 + 0xb8) = *(float *)(lVar6 + 0xb8) * -1.0;
    *(float *)(lVar6 + 0xbc) = *(float *)(lVar6 + 0xbc) * -1.0;
    *(float *)(lVar6 + 0x90) = fVar10;
    *(float *)(lVar6 + 0x94) = fVar14;
    *(float *)(lVar6 + 0x98) = fVar16;
    *(float *)(lVar6 + 0x9c) = *(float *)(lVar6 + 0x9c) * -1.0;
    *(float *)(lVar6 + 0x80) = fVar11;
    *(float *)(lVar6 + 0x84) = fVar13;
    *(float *)(lVar6 + 0x88) = fVar12;
    *(float *)(lVar6 + 0x8c) = *(float *)(lVar6 + 0x8c) * -1.0;
    *(float *)(lVar6 + 0xa0) = fVar21;
    *(float *)(lVar6 + 0xa4) = fVar25;
    *(float *)(lVar6 + 0xa8) = fVar26;
    *(float *)(lVar6 + 0xac) = *(float *)(lVar6 + 0xac) * -1.0;
    fVar27 = *(float *)(param_1 + 0x94);
    fVar17 = *(float *)(lVar6 + 0x40);
    fVar28 = *(float *)(lVar6 + 0x44);
    fVar19 = *(float *)(lVar6 + 0x48);
    fVar8 = fVar27 + *(float *)(lVar6 + 0x110);
    fVar18 = *(float *)(lVar6 + 0x50);
    fVar15 = *(float *)(lVar6 + 0x54);
    fVar20 = *(float *)(lVar6 + 0x58);
    fVar22 = *(float *)(lVar6 + 0x60);
    fVar23 = *(float *)(lVar6 + 100);
    fVar24 = *(float *)(lVar6 + 0x68);
    fVar29 = fVar13 * fVar18 + fVar11 * fVar17 + fVar12 * fVar22 + fVar8 * 1.0;
    fVar30 = fVar13 * fVar15 + fVar11 * fVar28 + fVar12 * fVar23 + fVar8 * 0.0;
    fVar31 = fVar13 * fVar20 + fVar11 * fVar19 + fVar12 * fVar24 + fVar8 * 0.0;
    fVar11 = fVar14 * fVar18 + fVar10 * fVar17 + fVar16 * fVar22 + fVar8 * 0.0;
    fVar13 = fVar14 * fVar15 + fVar10 * fVar28 + fVar16 * fVar23 + fVar8 * 1.0;
    fVar12 = fVar14 * fVar20 + fVar10 * fVar19 + fVar16 * fVar24 + fVar8 * 0.0;
    lVar7 = (longlong)iVar3 * 0x20;
    fVar18 = fVar25 * fVar18 + fVar21 * fVar17 + fVar26 * fVar22 + fVar8 * 0.0;
    fVar15 = fVar25 * fVar15 + fVar21 * fVar28 + fVar26 * fVar23 + fVar8 * 0.0;
    fVar20 = fVar25 * fVar20 + fVar21 * fVar19 + fVar26 * fVar24 + fVar8 * 1.0;
    fVar22 = fVar15 * fVar11 - fVar13 * fVar18;
    fVar23 = fVar20 * fVar13 - fVar12 * fVar15;
    fVar24 = fVar18 * fVar12 - fVar11 * fVar20;
    fVar19 = fVar23 * fVar29 + fVar24 * fVar30 + fVar22 * fVar31;
    auVar9._4_4_ = fVar19;
    auVar9._0_4_ = fVar19;
    auVar9._8_4_ = fVar19;
    auVar9._12_4_ = fVar19;
    auVar9 = divps(_DAT_142fa62f0,auVar9);
    fVar17 = (float)(auVar9._0_4_ & -(uint)(1.17549435e-35 < ABS(fVar19)));
    fVar28 = (float)(auVar9._4_4_ & -(uint)(1.17549435e-35 < ABS(fVar19)));
    fVar19 = (float)(auVar9._8_4_ & -(uint)(1.17549435e-35 < ABS(fVar19)));
    *(float *)(lVar6 + 0xc0) = fVar17 * fVar23;
    *(float *)(lVar6 + 0xc4) = (fVar31 * fVar15 - fVar20 * fVar30) * fVar17;
    *(float *)(lVar6 + 200) = (fVar12 * fVar30 - fVar31 * fVar13) * fVar17;
    *(undefined4 *)(lVar6 + 0xcc) = 0;
    *(float *)(lVar6 + 0xd0) = fVar28 * fVar24;
    *(float *)(lVar6 + 0xd4) = (fVar29 * fVar20 - fVar18 * fVar31) * fVar28;
    *(float *)(lVar6 + 0xd8) = (fVar11 * fVar31 - fVar29 * fVar12) * fVar28;
    *(undefined4 *)(lVar6 + 0xdc) = 0;
    *(float *)(lVar6 + 0xe0) = fVar19 * fVar22;
    *(float *)(lVar6 + 0xe4) = (fVar30 * fVar18 - fVar15 * fVar29) * fVar19;
    *(float *)(lVar6 + 0xe8) = (fVar13 * fVar29 - fVar30 * fVar11) * fVar19;
    *(undefined4 *)(lVar6 + 0xec) = 0;
    *(undefined8 *)(lVar6 + 0xf0) = 0;
    *(undefined8 *)(lVar6 + 0xf8) = 0x3f80000000000000;
    pfVar1 = (float *)(lVar7 + 0x10 + *(longlong *)(param_3 + 0x12));
    fVar17 = pfVar1[1];
    fVar28 = pfVar1[2];
    fVar19 = pfVar1[3];
    pfVar2 = (float *)(lVar7 + 0x10 + *(longlong *)(param_3 + 0x12));
    *pfVar2 = *pfVar1 * 0.98;
    pfVar2[1] = fVar17 * 0.98;
    pfVar2[2] = fVar28 * 0.98;
    pfVar2[3] = fVar19 * 0.98;
    if (*(char *)(param_3 + 0xe) == '\0') {
      *(undefined8 *)(lVar6 + 0x30) = 0;
      *(undefined8 *)(lVar6 + 0x38) = 0;
    }
    else {
      fVar17 = *(float *)(lVar6 + 0x34);
      fVar28 = *(float *)(lVar6 + 0x38);
      fVar19 = *(float *)(lVar6 + 0x3c);
      pfVar1 = (float *)(lVar7 + *(longlong *)(param_3 + 0x12));
      fVar18 = pfVar1[1];
      fVar15 = pfVar1[2];
      fVar20 = pfVar1[3];
      pfVar2 = (float *)(lVar7 + *(longlong *)(param_3 + 0x12));
      *pfVar2 = *(float *)(lVar6 + 0x30) * fVar27 + *pfVar1;
      pfVar2[1] = fVar17 * fVar27 + fVar18;
      pfVar2[2] = fVar28 * fVar27 + fVar15;
      pfVar2[3] = fVar19 * fVar27 + fVar20;
      fVar27 = *(float *)(lVar6 + 0x30);
      fVar17 = *(float *)(lVar6 + 0x34);
      fVar28 = *(float *)(lVar6 + 0x38);
      fVar19 = *(float *)(lVar6 + 0x94);
      fVar18 = *(float *)(lVar6 + 0x98);
      fVar15 = *(float *)(lVar6 + 0x9c);
      fVar20 = *(float *)(lVar6 + 0x84);
      fVar22 = *(float *)(lVar6 + 0x88);
      fVar23 = *(float *)(lVar6 + 0x8c);
      fVar24 = *(float *)(lVar6 + 0xa4);
      fVar8 = *(float *)(lVar6 + 0xa8);
      fVar11 = *(float *)(lVar6 + 0xac);
      pfVar1 = (float *)(lVar7 + 0x10 + *(longlong *)(param_3 + 0x12));
      fVar13 = pfVar1[1];
      fVar12 = pfVar1[2];
      fVar10 = pfVar1[3];
      pfVar2 = (float *)(lVar7 + 0x10 + *(longlong *)(param_3 + 0x12));
      *pfVar2 = fVar17 * *(float *)(lVar6 + 0x90) + fVar27 * *(float *)(lVar6 + 0x80) +
                fVar28 * *(float *)(lVar6 + 0xa0) + *pfVar1;
      pfVar2[1] = fVar17 * fVar19 + fVar27 * fVar20 + fVar28 * fVar24 + fVar13;
      pfVar2[2] = fVar17 * fVar18 + fVar27 * fVar22 + fVar28 * fVar8 + fVar12;
      pfVar2[3] = fVar17 * fVar15 + fVar27 * fVar23 + fVar28 * fVar11 + fVar10;
    }
    return;
  case 5:
    FUN_142d042b0((longlong)*(int *)(param_1 + 0xa8) * 0x1d0 + *(longlong *)(param_2 + 0x408),lVar6,
                  lVar7,param_1,param_3);
    return;
  case 6:
    RotationInertiaSolve
              ((longlong)*(int *)(param_1 + 0xa8) * 0x2e0 + *(longlong *)(param_2 + 0x420),lVar6,
               lVar7,param_1,param_3);
    return;
  case 7:
    FUN_142d0a4c0((longlong)*(int *)(param_1 + 0xa8) * 0x310 + *(longlong *)(param_2 + 0x438),lVar6,
                  lVar7,param_1,param_3);
    return;
  case 8:
    FUN_142d0d670((longlong)*(int *)(param_1 + 0xa8) * 0x180 + *(longlong *)(param_2 + 0x450),lVar6,
                  lVar7,param_1,param_3);
    return;
  case 9:
    FUN_142d0f070((longlong)*(int *)(param_1 + 0xa8) * 0x200 + *(longlong *)(param_2 + 0x468),lVar6,
                  lVar7,param_1,param_3);
  }
  return;
}

