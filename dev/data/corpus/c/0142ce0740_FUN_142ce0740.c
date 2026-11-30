
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142ce0740(longlong *param_1,longlong *param_2)

{
  undefined8 *puVar1;
  undefined4 *puVar2;
  undefined8 *puVar3;
  float *pfVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  undefined1 auVar12 [16];
  longlong *plVar13;
  int iVar14;
  longlong lVar15;
  short sVar16;
  int iVar17;
  longlong lVar18;
  ulonglong uVar19;
  short *psVar20;
  int iVar21;
  int iVar22;
  uint uVar23;
  float *pfVar24;
  longlong lVar25;
  ulonglong uVar26;
  longlong lVar27;
  ulonglong uVar28;
  int iVar29;
  int iVar30;
  ushort *puVar31;
  int iVar32;
  int iVar33;
  undefined1 auVar34 [16];
  undefined1 auVar35 [16];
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
  float fVar52;
  float fVar53;
  float fVar54;
  float fVar55;
  float fVar56;
  float fVar57;
  float fVar58;
  float fVar59;
  float fVar60;
  float fVar61;
  longlong *plStack_2e8;
  undefined8 uStack_2e0;
  int iStack_2d8;
  int iStack_2d4;
  int iStack_2d0;
  int iStack_2cc;
  int iStack_2c8;
  int iStack_2c4;
  int iStack_2c0;
  int iStack_2bc;
  int iStack_2b8;
  int iStack_2b4;
  int iStack_2b0;
  int iStack_2ac;
  int iStack_2a8;
  int iStack_2a4;
  int iStack_2a0;
  int iStack_29c;
  
  plStack_2e8 = (longlong *)param_2[0x1c];
  *param_1 = *plStack_2e8;
  param_1[2] = plStack_2e8[2];
  param_1[1] = plStack_2e8[3];
  param_1[3] = plStack_2e8[4];
  param_1[4] = plStack_2e8[1];
  param_1[5] = plStack_2e8[5];
  param_1[6] = plStack_2e8[6];
  param_1[7] = plStack_2e8[7];
  param_1[8] = plStack_2e8[8];
  param_1[9] = plStack_2e8[9];
  param_1[10] = plStack_2e8[10];
  param_1[0xb] = plStack_2e8[0xb];
  param_1[0xc] = plStack_2e8[0xc];
  param_1[0xd] = plStack_2e8[0xd];
  param_1[0xe] = plStack_2e8[0xe];
  param_1[0xf] = plStack_2e8[0xf];
  param_1[0x10] = plStack_2e8[0x10];
  param_1[0x11] = plStack_2e8[0x11];
  param_1[0x12] = plStack_2e8[0x12];
  param_1[0x13] = plStack_2e8[0x15];
  param_1[0x14] = plStack_2e8[0x16];
  param_1[0x15] = plStack_2e8[0x14];
  param_1[0x16] = plStack_2e8[0x13];
  param_1[0x17] = plStack_2e8[0x17];
  param_1[0x18] = plStack_2e8[0x18];
  param_1[0x19] = plStack_2e8[0x19];
  param_1[0x1a] = plStack_2e8[0x1a];
  param_1[0x1b] = (longlong)(plStack_2e8 + 0x1b);
  *(int *)(param_1 + 0x1c) = (int)plStack_2e8[0x1f];
  *(undefined2 *)((longlong)param_1 + 0xe4) = *(undefined2 *)((longlong)plStack_2e8 + 0xfc);
  iVar17 = (int)*(short *)((longlong)plStack_2e8 + 0xfe);
  *(short *)((longlong)param_1 + 0xe6) = *(short *)((longlong)plStack_2e8 + 0xfe);
  *(undefined2 *)(param_1 + 0x1d) = *(undefined2 *)((longlong)plStack_2e8 + 0x102);
  *(short *)((longlong)param_1 + 0xea) = (short)plStack_2e8[0x20];
  *(short *)((longlong)param_1 + 0xec) = (short)plStack_2e8[0x21];
  *(undefined2 *)(param_1 + 0x1e) = *(undefined2 *)((longlong)plStack_2e8 + 0x106);
  *(undefined2 *)((longlong)param_1 + 0xf2) = *(undefined2 *)((longlong)plStack_2e8 + 0x104);
  *(undefined2 *)((longlong)param_1 + 0xee) = *(undefined2 *)((longlong)plStack_2e8 + 0x10a);
  iVar21 = iVar17 * 0x10;
  *(undefined2 *)((longlong)param_1 + 0xf4) = *(undefined2 *)((longlong)plStack_2e8 + 0x10c);
  *(undefined2 *)((longlong)param_1 + 0xf6) = *(undefined2 *)((longlong)plStack_2e8 + 0x10e);
  lVar15 = plStack_2e8[0x22];
  *(short *)(param_1 + 0x1f) = (short)lVar15;
  *(undefined2 *)((longlong)param_1 + 0xfa) = *(undefined2 *)((longlong)plStack_2e8 + 0x112);
  iVar14 = (int)*(short *)((longlong)plStack_2e8 + 0x114);
  *(short *)((longlong)param_1 + 0xfc) = *(short *)((longlong)plStack_2e8 + 0x114);
  sVar16 = *(short *)((longlong)plStack_2e8 + 0x116);
  uVar23 = (short)lVar15 * 4 + 0x13U & 0xfffffff0;
  *(short *)((longlong)param_1 + 0xfe) = sVar16;
  iVar29 = sVar16 * 0x1b0;
  iVar33 = iVar17 * 0x40;
  iVar22 = iVar14 * 0x30;
  iVar30 = iVar14 * 0x40;
  iVar32 = (short)plStack_2e8[0x23] * 0x90;
  *(short *)(param_1 + 0x20) = (short)plStack_2e8[0x23];
  iStack_2d8 = iVar21;
  iStack_2d4 = iVar21;
  iStack_2d0 = iVar21;
  iStack_2cc = iVar21;
  iStack_2c8 = iVar21;
  iStack_2c4 = iVar33;
  iStack_2c0 = iVar21;
  iStack_2bc = iVar21;
  iStack_2b8 = iVar33;
  iStack_2b4 = iVar21;
  iStack_2b0 = iVar22;
  iStack_2ac = iVar22;
  iStack_2a8 = iVar30;
  iStack_2a4 = iVar30;
  iStack_2a0 = iVar29;
  iStack_29c = iVar32;
  lVar15 = func_0x000142cadee0(uVar23 + iVar17 * 0x120 + iVar14 * 0xe0 + iVar29 + iVar32,0x10,
                               &DAT_142f7aa00,0,&DAT_142f7aa00);
  plVar13 = plStack_2e8;
  lVar25 = (longlong)iVar21;
  param_1[0x21] = lVar15;
  param_1[0x22] = lVar15;
  param_1[0x23] = lVar15 + lVar25;
  lVar15 = lVar15 + lVar25 + lVar25;
  param_1[0x24] = lVar15;
  lVar15 = lVar15 + lVar25;
  param_1[0x25] = lVar15;
  lVar15 = lVar15 + lVar25;
  param_1[0x26] = lVar15;
  lVar15 = lVar25 + lVar15;
  param_1[0x28] = lVar15;
  lVar15 = lVar15 + iVar33;
  param_1[0x27] = lVar15;
  lVar15 = lVar15 + lVar25;
  param_1[0x29] = lVar15;
  lVar15 = lVar15 + lVar25;
  lVar18 = iVar33 + lVar15;
  param_1[0x2b] = lVar15;
  param_1[0x2a] = lVar18;
  lVar18 = lVar18 + lVar25;
  lVar15 = lVar18 + iVar22;
  param_1[0x2c] = lVar18;
  lVar18 = iVar22 + lVar15;
  param_1[0x2d] = lVar15;
  param_1[0x2e] = lVar18;
  iVar14 = 0;
  uVar19 = 0;
  lVar18 = lVar18 + iVar30;
  param_1[0x2f] = lVar18;
  lVar18 = iVar30 + lVar18;
  param_1[0x30] = lVar18;
  lVar18 = iVar29 + lVar18;
  param_1[0x31] = lVar18;
  lVar18 = iVar32 + lVar18;
  param_1[0x32] = lVar18;
  lVar18 = (int)uVar23 + lVar18;
  param_1[0x33] = lVar18;
  sVar16 = *(short *)((longlong)param_1 + 0xe4);
  param_1[0x34] = lVar18 + lVar25;
  lVar15 = param_2[1];
  param_1[0x36] = *param_2;
  param_1[0x37] = lVar15;
  lVar15 = param_2[3];
  param_1[0x38] = param_2[2];
  param_1[0x39] = lVar15;
  lVar15 = param_2[5];
  param_1[0x3a] = param_2[4];
  param_1[0x3b] = lVar15;
  lVar15 = param_2[1];
  param_1[0x3c] = *param_2;
  param_1[0x3d] = lVar15;
  uVar5 = *(undefined4 *)((longlong)param_2 + 0x14);
  lVar15 = param_2[3];
  uVar6 = *(undefined4 *)((longlong)param_2 + 0x1c);
  *(int *)(param_1 + 0x3e) = (int)param_2[2];
  *(undefined4 *)((longlong)param_1 + 500) = uVar5;
  *(int *)(param_1 + 0x3f) = (int)lVar15;
  *(undefined4 *)((longlong)param_1 + 0x1fc) = uVar6;
  uVar5 = *(undefined4 *)((longlong)param_2 + 0x24);
  lVar15 = param_2[5];
  uVar6 = *(undefined4 *)((longlong)param_2 + 0x2c);
  *(int *)(param_1 + 0x40) = (int)param_2[4];
  *(undefined4 *)((longlong)param_1 + 0x204) = uVar5;
  *(int *)(param_1 + 0x41) = (int)lVar15;
  *(undefined4 *)((longlong)param_1 + 0x20c) = uVar6;
  if (0 < sVar16) {
    lVar15 = 0;
    lVar18 = 0;
    uVar26 = uVar19;
    do {
      lVar15 = lVar15 + 0x40;
      uVar23 = (int)uVar26 + 1;
      uVar26 = (ulonglong)uVar23;
      uVar7 = *(undefined8 *)(lVar18 + *param_1);
      uVar8 = ((undefined8 *)(lVar18 + *param_1))[1];
      lVar25 = param_1[0x22];
      *(undefined8 *)(lVar18 + lVar25) = uVar7;
      ((undefined8 *)(lVar18 + lVar25))[1] = uVar8;
      lVar25 = param_1[0x23];
      *(undefined8 *)(lVar18 + lVar25) = uVar7;
      ((undefined8 *)(lVar18 + lVar25))[1] = uVar8;
      lVar25 = param_1[0x24];
      *(undefined8 *)(lVar18 + lVar25) = uVar7;
      ((undefined8 *)(lVar18 + lVar25))[1] = uVar8;
      lVar25 = param_1[0x25];
      *(undefined8 *)(lVar18 + lVar25) = 0;
      ((undefined8 *)(lVar18 + lVar25))[1] = 0;
      lVar25 = param_1[0x26];
      *(undefined8 *)(lVar18 + lVar25) = 0;
      ((undefined8 *)(lVar18 + lVar25))[1] = 0;
      lVar25 = param_1[0x28];
      puVar1 = (undefined8 *)(lVar25 + -0x40 + lVar15);
      *puVar1 = 0x3f800000;
      puVar1[1] = 0;
      puVar1 = (undefined8 *)(lVar25 + -0x30 + lVar15);
      *puVar1 = 0x3f80000000000000;
      puVar1[1] = 0;
      puVar1 = (undefined8 *)(lVar25 + -0x20 + lVar15);
      *puVar1 = 0;
      puVar1[1] = 0x3f800000;
      puVar2 = (undefined4 *)(lVar25 + -0x10 + lVar15);
      *puVar2 = 0;
      puVar2[1] = 0;
      puVar2[2] = 0;
      puVar2[3] = 0x3f800000;
      lVar25 = param_1[0x27];
      *(undefined8 *)(lVar18 + lVar25) = 0;
      ((undefined8 *)(lVar18 + lVar25))[1] = 0;
      lVar25 = param_1[0x33];
      uVar7 = ((undefined8 *)(lVar18 + *param_1))[1];
      *(undefined8 *)(lVar18 + lVar25) = *(undefined8 *)(lVar18 + *param_1);
      ((undefined8 *)(lVar18 + lVar25))[1] = uVar7;
      puVar2 = (undefined4 *)(lVar18 + param_1[0x34]);
      *puVar2 = 0;
      puVar2[1] = 0;
      puVar2[2] = 0;
      puVar2[3] = 0;
      sVar16 = *(short *)((longlong)param_1 + 0xe4);
      lVar18 = lVar18 + 0x10;
    } while ((int)uVar23 < (int)sVar16);
  }
  uVar26 = (ulonglong)sVar16;
  if (sVar16 < *(short *)((longlong)param_1 + 0xe6)) {
    lVar15 = uVar26 << 6;
    lVar18 = uVar26 << 4;
    do {
      lVar25 = param_1[0x22];
      lVar15 = lVar15 + 0x40;
      uVar23 = (int)uVar26 + 1;
      uVar26 = (ulonglong)uVar23;
      *(undefined8 *)(lVar18 + lVar25) = 0;
      ((undefined8 *)(lVar18 + lVar25))[1] = 0;
      lVar25 = param_1[0x23];
      *(undefined8 *)(lVar18 + lVar25) = 0;
      ((undefined8 *)(lVar18 + lVar25))[1] = 0;
      lVar25 = param_1[0x24];
      *(undefined8 *)(lVar18 + lVar25) = 0;
      ((undefined8 *)(lVar18 + lVar25))[1] = 0;
      lVar25 = param_1[0x25];
      *(undefined8 *)(lVar18 + lVar25) = 0;
      ((undefined8 *)(lVar18 + lVar25))[1] = 0;
      lVar25 = param_1[0x26];
      *(undefined8 *)(lVar18 + lVar25) = 0;
      ((undefined8 *)(lVar18 + lVar25))[1] = 0;
      lVar25 = param_1[0x28];
      puVar1 = (undefined8 *)(lVar25 + -0x40 + lVar15);
      *puVar1 = 0x3f800000;
      puVar1[1] = 0;
      puVar1 = (undefined8 *)(lVar25 + -0x30 + lVar15);
      *puVar1 = 0x3f80000000000000;
      puVar1[1] = 0;
      puVar1 = (undefined8 *)(lVar25 + -0x20 + lVar15);
      *puVar1 = 0;
      puVar1[1] = 0x3f800000;
      puVar2 = (undefined4 *)(lVar25 + -0x10 + lVar15);
      *puVar2 = 0;
      puVar2[1] = 0;
      puVar2[2] = 0;
      puVar2[3] = 0x3f800000;
      lVar25 = param_1[0x27];
      *(undefined8 *)(lVar18 + lVar25) = 0x3f800000;
      ((undefined8 *)(lVar18 + lVar25))[1] = 0;
      lVar25 = param_1[0x33];
      *(undefined8 *)(lVar18 + lVar25) = 0;
      ((undefined8 *)(lVar18 + lVar25))[1] = 0;
      puVar2 = (undefined4 *)(lVar18 + param_1[0x34]);
      *puVar2 = 0x3f800000;
      puVar2[1] = 0;
      puVar2[2] = 0;
      puVar2[3] = 0;
      lVar18 = lVar18 + 0x10;
    } while ((int)uVar23 < (int)*(short *)((longlong)param_1 + 0xe6));
  }
  auVar35 = _DAT_1442a1240;
  auVar12 = _DAT_142fa62f0;
  uVar26 = uVar19;
  uVar28 = uVar19;
  iVar17 = iVar14;
  if (0 < *(short *)((longlong)param_1 + 0xfa)) {
    do {
      lVar15 = (longlong)*(short *)(param_1[0x1a] + uVar26);
      if (*(short *)(param_1[0x1a] + uVar26) != -1) {
        lVar18 = param_2[6];
        lVar25 = param_1[0x2c];
        lVar27 = lVar15 * 0x40;
        uVar7 = ((undefined8 *)(lVar18 + uVar28))[1];
        puVar1 = (undefined8 *)(lVar25 + lVar15 * 0x30);
        *puVar1 = *(undefined8 *)(lVar18 + uVar28);
        puVar1[1] = uVar7;
        puVar1 = (undefined8 *)(lVar18 + 0x10 + uVar28);
        uVar7 = puVar1[1];
        puVar3 = (undefined8 *)(lVar25 + 0x10 + lVar15 * 0x30);
        *puVar3 = *puVar1;
        puVar3[1] = uVar7;
        puVar1 = (undefined8 *)(lVar18 + 0x20 + uVar28);
        uVar7 = puVar1[1];
        puVar3 = (undefined8 *)(lVar25 + 0x20 + lVar15 * 0x30);
        *puVar3 = *puVar1;
        puVar3[1] = uVar7;
        lVar18 = param_2[6];
        lVar25 = param_1[0x2d];
        uVar7 = ((undefined8 *)(lVar18 + uVar28))[1];
        puVar1 = (undefined8 *)(lVar25 + lVar15 * 0x30);
        *puVar1 = *(undefined8 *)(lVar18 + uVar28);
        puVar1[1] = uVar7;
        puVar1 = (undefined8 *)(lVar18 + 0x10 + uVar28);
        uVar7 = puVar1[1];
        puVar3 = (undefined8 *)(lVar25 + 0x10 + lVar15 * 0x30);
        *puVar3 = *puVar1;
        puVar3[1] = uVar7;
        puVar1 = (undefined8 *)(lVar18 + 0x20 + uVar28);
        uVar7 = puVar1[1];
        puVar3 = (undefined8 *)(lVar25 + 0x20 + lVar15 * 0x30);
        *puVar3 = *puVar1;
        puVar3[1] = uVar7;
        auVar34 = maxps(*(undefined1 (*) [16])(param_1[0x2c] + 0x20 + lVar15 * 0x30),auVar35);
        *(undefined1 (*) [16])(param_1[0x2c] + 0x20 + lVar15 * 0x30) = auVar34;
        auVar34 = maxps(*(undefined1 (*) [16])(param_1[0x2d] + 0x20 + lVar15 * 0x30),auVar35);
        *(undefined1 (*) [16])(param_1[0x2d] + 0x20 + lVar15 * 0x30) = auVar34;
        lVar18 = param_1[0x2e];
        *(undefined8 *)(lVar18 + lVar27) = 0x3f800000;
        ((undefined8 *)(lVar18 + lVar27))[1] = 0;
        puVar1 = (undefined8 *)(lVar18 + 0x10 + lVar27);
        *puVar1 = 0x3f80000000000000;
        puVar1[1] = 0;
        puVar1 = (undefined8 *)(lVar18 + 0x20 + lVar27);
        *puVar1 = 0;
        puVar1[1] = 0x3f800000;
        puVar1 = (undefined8 *)(lVar18 + 0x30 + lVar27);
        *puVar1 = 0;
        puVar1[1] = 0x3f80000000000000;
        lVar18 = param_1[0x19];
        lVar25 = param_1[0x2d];
        pfVar24 = (float *)(lVar18 + 0x10 + lVar15 * 0x30);
        fVar36 = pfVar24[3];
        fVar41 = -*pfVar24;
        fVar42 = -pfVar24[1];
        fVar44 = -pfVar24[2];
        pfVar24 = (float *)(lVar25 + 0x10 + lVar15 * 0x30);
        fVar37 = *pfVar24;
        fVar38 = pfVar24[1];
        fVar39 = pfVar24[2];
        fVar40 = pfVar24[3];
        pfVar24 = (float *)(lVar18 + lVar15 * 0x30);
        fVar43 = *pfVar24;
        fVar45 = pfVar24[1];
        fVar46 = pfVar24[2];
        fVar54 = pfVar24[3];
        auVar34 = divps(auVar12,*(undefined1 (*) [16])(lVar18 + 0x20 + lVar15 * 0x30));
        pfVar24 = (float *)(lVar25 + 0x20 + lVar15 * 0x30);
        fVar58 = auVar34._0_4_ * *pfVar24;
        fVar59 = auVar34._4_4_ * pfVar24[1];
        fVar60 = auVar34._8_4_ * pfVar24[2];
        fVar61 = auVar34._12_4_ * pfVar24[3];
        fVar53 = fVar40 * fVar41 + fVar36 * fVar37 + -fVar39 * fVar42 + fVar38 * fVar44;
        fVar55 = fVar39 * fVar41 + fVar36 * fVar38 + fVar40 * fVar42 + -fVar37 * fVar44;
        fVar56 = -fVar38 * fVar41 + fVar36 * fVar39 + fVar37 * fVar42 + fVar40 * fVar44;
        fVar57 = -fVar37 * fVar41 + fVar36 * fVar40 + -fVar38 * fVar42 + -fVar39 * fVar44;
        lVar18 = param_1[0x2f];
        fVar36 = (fVar46 * fVar55 - fVar56 * fVar45) + fVar57 * fVar43;
        fVar37 = (fVar43 * fVar56 - fVar53 * fVar46) + fVar57 * fVar45;
        fVar38 = (fVar45 * fVar53 - fVar55 * fVar43) + fVar57 * fVar46;
        fVar39 = (fVar54 * fVar57 - fVar57 * fVar54) + fVar57 * fVar54;
        fVar41 = fVar55 + fVar55;
        fVar42 = fVar56 + fVar56;
        fVar40 = (fVar53 + fVar53) * fVar53;
        fVar47 = fVar37 * fVar53 - fVar36 * fVar55;
        fVar48 = fVar38 * fVar55 - fVar37 * fVar56;
        fVar49 = fVar36 * fVar56 - fVar38 * fVar53;
        fVar50 = fVar39 * fVar57 - fVar39 * fVar57;
        fVar44 = (fVar53 + fVar53) * fVar57;
        pfVar24 = (float *)(lVar25 + lVar15 * 0x30);
        fVar36 = *pfVar24;
        fVar37 = pfVar24[1];
        fVar38 = pfVar24[2];
        fVar39 = pfVar24[3];
        pfVar24 = (float *)(lVar27 + lVar18);
        *pfVar24 = ((1.0 - fVar41 * fVar55) - fVar42 * fVar56) * fVar58;
        pfVar24[1] = (fVar42 * fVar57 + fVar53 * fVar41) * fVar59;
        pfVar24[2] = (fVar53 * fVar42 - fVar41 * fVar57) * fVar60;
        pfVar24[3] = fVar61 * 0.0;
        pfVar24 = (float *)(lVar27 + 0x10 + lVar18);
        *pfVar24 = (fVar53 * fVar41 - fVar42 * fVar57) * fVar58;
        pfVar24[1] = ((1.0 - fVar40) - fVar42 * fVar56) * fVar59;
        pfVar24[2] = (fVar44 + fVar55 * fVar42) * fVar60;
        pfVar24[3] = fVar61 * 0.0;
        pfVar24 = (float *)(lVar27 + 0x20 + lVar18);
        *pfVar24 = (fVar41 * fVar57 + fVar53 * fVar42) * fVar58;
        pfVar24[1] = (fVar55 * fVar42 - fVar44) * fVar59;
        pfVar24[2] = ((1.0 - fVar40) - fVar41 * fVar55) * fVar60;
        pfVar24[3] = fVar61 * 0.0;
        pfVar24 = (float *)(lVar27 + 0x30 + lVar18);
        *pfVar24 = fVar36 - (fVar48 + fVar48 + fVar43) * fVar58;
        pfVar24[1] = fVar37 - (fVar49 + fVar49 + fVar45) * fVar59;
        pfVar24[2] = fVar38 - (fVar47 + fVar47 + fVar46) * fVar60;
        pfVar24[3] = fVar39 - (fVar50 + fVar50 + fVar54) * fVar61;
      }
      iVar17 = iVar17 + 1;
      uVar26 = uVar26 + 2;
      uVar28 = uVar28 + 0x30;
    } while (iVar17 < *(short *)((longlong)param_1 + 0xfa));
  }
  uVar26 = uVar19;
  iVar17 = iVar14;
  if (0 < *(short *)((longlong)param_1 + 0xfe)) {
    do {
      pfVar24 = (float *)(param_1[0x30] + uVar26);
      FUN_142ce1a60(pfVar24,(longlong)iVar17 * 0x50 + plVar13[0x17],param_1[0x1a]);
      lVar15 = (longlong)*(short *)(pfVar24 + 0x68);
      fVar36 = pfVar24[4];
      fVar37 = pfVar24[5];
      fVar38 = pfVar24[6];
      fVar39 = pfVar24[7];
      fVar40 = *pfVar24;
      fVar43 = pfVar24[1];
      fVar45 = pfVar24[2];
      fVar46 = pfVar24[3];
      fVar54 = 1.0;
      fVar41 = 1.0;
      fVar42 = 1.0;
      fVar44 = 1.0;
      if (*(short *)(pfVar24 + 0x68) != -1) {
        lVar18 = param_1[0x2c];
        pfVar4 = (float *)(lVar18 + 0x10 + lVar15 * 0x30);
        fVar47 = *pfVar4;
        fVar48 = pfVar4[1];
        fVar49 = pfVar4[2];
        fVar50 = pfVar4[3];
        pfVar4 = (float *)(lVar18 + 0x20 + lVar15 * 0x30);
        fVar40 = *pfVar4 * fVar40;
        fVar43 = pfVar4[1] * fVar43;
        fVar45 = pfVar4[2] * fVar45;
        fVar46 = pfVar4[3] * fVar46;
        fVar54 = *pfVar4 * 1.0;
        fVar41 = pfVar4[1] * 1.0;
        fVar42 = pfVar4[2] * 1.0;
        fVar44 = pfVar4[3] * 1.0;
        fVar53 = fVar50 * fVar40 + (fVar45 * fVar48 - fVar49 * fVar43);
        fVar55 = fVar50 * fVar43 + (fVar40 * fVar49 - fVar47 * fVar45);
        fVar56 = fVar50 * fVar45 + (fVar43 * fVar47 - fVar48 * fVar40);
        fVar57 = fVar50 * fVar46 + (fVar46 * fVar50 - fVar50 * fVar46);
        fVar58 = fVar55 * fVar47 - fVar53 * fVar48;
        fVar59 = fVar56 * fVar48 - fVar55 * fVar49;
        fVar60 = fVar53 * fVar49 - fVar56 * fVar47;
        fVar57 = fVar57 * fVar50 - fVar57 * fVar50;
        fVar61 = fVar49 * fVar36;
        fVar51 = -fVar48 * fVar36;
        fVar52 = -fVar47 * fVar36;
        fVar53 = fVar47 * fVar37;
        fVar55 = -fVar48 * fVar37;
        fVar56 = -fVar49 * fVar38;
        pfVar4 = (float *)(lVar18 + lVar15 * 0x30);
        fVar40 = fVar59 + fVar59 + fVar40 + *pfVar4;
        fVar43 = fVar60 + fVar60 + fVar43 + pfVar4[1];
        fVar45 = fVar58 + fVar58 + fVar45 + pfVar4[2];
        fVar46 = fVar57 + fVar57 + fVar46 + pfVar4[3];
        fVar36 = fVar50 * fVar36 + fVar39 * fVar47 + -fVar49 * fVar37 + fVar48 * fVar38;
        fVar37 = fVar61 + fVar39 * fVar48 + fVar50 * fVar37 + -fVar47 * fVar38;
        fVar38 = fVar51 + fVar39 * fVar49 + fVar53 + fVar50 * fVar38;
        fVar39 = fVar52 + fVar39 * fVar50 + fVar55 + fVar56;
      }
      pfVar24[8] = fVar40;
      pfVar24[9] = fVar43;
      pfVar24[10] = fVar45;
      pfVar24[0xb] = fVar46;
      pfVar24[0xc] = fVar36;
      pfVar24[0xd] = fVar37;
      pfVar24[0xe] = fVar38;
      pfVar24[0xf] = fVar39;
      pfVar24[0x10] = fVar54;
      pfVar24[0x11] = fVar41;
      pfVar24[0x12] = fVar42;
      pfVar24[0x13] = fVar44;
      fVar53 = fVar37 + fVar37;
      fVar55 = fVar38 + fVar38;
      fVar47 = fVar36 * (fVar36 + fVar36);
      fVar57 = fVar39 * (fVar36 + fVar36);
      *(undefined8 *)(pfVar24 + 0x14) = *(undefined8 *)(pfVar24 + 8);
      *(undefined8 *)(pfVar24 + 0x16) = *(undefined8 *)(pfVar24 + 10);
      *(undefined8 *)(pfVar24 + 0x18) = *(undefined8 *)(pfVar24 + 0xc);
      *(undefined8 *)(pfVar24 + 0x1a) = *(undefined8 *)(pfVar24 + 0xe);
      fVar48 = (fVar36 * fVar53 - fVar39 * fVar55) * fVar54;
      fVar49 = ((1.0 - fVar47) - fVar38 * fVar55) * fVar41;
      fVar50 = (fVar57 + fVar37 * fVar55) * fVar42;
      *(undefined8 *)(pfVar24 + 0x1c) = *(undefined8 *)(pfVar24 + 0x10);
      *(undefined8 *)(pfVar24 + 0x1e) = *(undefined8 *)(pfVar24 + 0x12);
      fVar56 = (fVar39 * fVar53 + fVar36 * fVar55) * fVar54;
      fVar57 = (fVar37 * fVar55 - fVar57) * fVar41;
      fVar47 = ((1.0 - fVar47) - fVar37 * fVar53) * fVar42;
      fVar54 = ((1.0 - fVar37 * fVar53) - fVar38 * fVar55) * fVar54;
      fVar41 = (fVar39 * fVar55 + fVar36 * fVar53) * fVar41;
      fVar42 = (fVar36 * fVar55 - fVar39 * fVar53) * fVar42;
      pfVar24[0x20] = fVar54;
      pfVar24[0x21] = fVar41;
      pfVar24[0x22] = fVar42;
      pfVar24[0x23] = fVar44 * 0.0;
      pfVar24[0x24] = fVar48;
      pfVar24[0x25] = fVar49;
      pfVar24[0x26] = fVar50;
      pfVar24[0x27] = fVar44 * 0.0;
      pfVar24[0x30] = fVar54;
      pfVar24[0x31] = fVar41;
      pfVar24[0x32] = fVar42;
      pfVar24[0x33] = fVar44 * 0.0;
      pfVar24[0x34] = fVar48;
      pfVar24[0x35] = fVar49;
      pfVar24[0x36] = fVar50;
      pfVar24[0x37] = fVar44 * 0.0;
      pfVar24[0x28] = fVar56;
      pfVar24[0x29] = fVar57;
      pfVar24[0x2a] = fVar47;
      pfVar24[0x2b] = fVar44 * 0.0;
      pfVar24[0x2c] = fVar40;
      pfVar24[0x2d] = fVar43;
      pfVar24[0x2e] = fVar45;
      pfVar24[0x2f] = fVar46;
      pfVar24[0x38] = fVar56;
      pfVar24[0x39] = fVar57;
      pfVar24[0x3a] = fVar47;
      pfVar24[0x3b] = fVar44 * 0.0;
      pfVar24[0x3c] = fVar40;
      pfVar24[0x3d] = fVar43;
      pfVar24[0x3e] = fVar45;
      pfVar24[0x3f] = fVar46;
      fVar36 = pfVar24[0x30];
      fVar37 = pfVar24[0x31];
      fVar38 = pfVar24[0x32];
      fVar39 = pfVar24[0x34];
      fVar40 = pfVar24[0x35];
      fVar43 = pfVar24[0x36];
      fVar45 = pfVar24[0x38];
      fVar46 = pfVar24[0x39];
      fVar54 = pfVar24[0x3a];
      fVar49 = fVar46 * fVar39 - fVar40 * fVar45;
      fVar47 = fVar54 * fVar40 - fVar43 * fVar46;
      fVar48 = fVar45 * fVar43 - fVar39 * fVar54;
      iVar17 = iVar17 + 1;
      fVar44 = fVar47 * fVar36 + fVar48 * fVar37 + fVar49 * fVar38;
      auVar35._4_4_ = fVar44;
      auVar35._0_4_ = fVar44;
      auVar35._8_4_ = fVar44;
      auVar35._12_4_ = fVar44;
      auVar35 = divps(auVar12,auVar35);
      fVar41 = (float)(auVar35._0_4_ & -(uint)(1.17549435e-35 < ABS(fVar44)));
      fVar42 = (float)(auVar35._4_4_ & -(uint)(1.17549435e-35 < ABS(fVar44)));
      fVar44 = (float)(auVar35._8_4_ & -(uint)(1.17549435e-35 < ABS(fVar44)));
      fVar50 = (fVar38 * fVar46 - fVar54 * fVar37) * fVar41;
      fVar54 = (fVar36 * fVar54 - fVar45 * fVar38) * fVar42;
      fVar45 = (fVar37 * fVar45 - fVar46 * fVar36) * fVar44;
      fVar47 = fVar41 * fVar47;
      fVar48 = fVar42 * fVar48;
      fVar49 = fVar44 * fVar49;
      fVar41 = (fVar43 * fVar37 - fVar38 * fVar40) * fVar41;
      fVar42 = (fVar39 * fVar38 - fVar36 * fVar43) * fVar42;
      fVar44 = (fVar40 * fVar36 - fVar37 * fVar39) * fVar44;
      fVar36 = pfVar24[0x3c];
      fVar37 = pfVar24[0x3d];
      fVar38 = pfVar24[0x3e];
      pfVar24[0x40] = fVar47;
      pfVar24[0x41] = fVar50;
      pfVar24[0x42] = fVar41;
      pfVar24[0x43] = 0.0;
      pfVar24[0x44] = fVar48;
      pfVar24[0x45] = fVar54;
      pfVar24[0x46] = fVar42;
      pfVar24[0x47] = 0.0;
      pfVar24[0x48] = fVar49;
      pfVar24[0x49] = fVar45;
      pfVar24[0x4a] = fVar44;
      pfVar24[0x4b] = 0.0;
      pfVar24[0x4c] = -(fVar37 * fVar48 + fVar36 * fVar47 + fVar38 * fVar49);
      pfVar24[0x4d] = -(fVar37 * fVar54 + fVar36 * fVar50 + fVar38 * fVar45);
      pfVar24[0x4e] = -(fVar37 * fVar42 + fVar36 * fVar41 + fVar38 * fVar44);
      pfVar24[0x4f] = -(fVar37 * 0.0 + fVar36 * 0.0 + fVar38 * 0.0);
      uVar26 = uVar26 + 0x1b0;
    } while (iVar17 < *(short *)((longlong)param_1 + 0xfe));
  }
  uVar26 = uVar19;
  iVar17 = iVar14;
  if (0 < (short)param_1[0x20]) {
    do {
      lVar15 = plVar13[0x18];
      lVar18 = param_1[0x1a];
      lVar25 = param_1[0x31];
      *(undefined8 *)(lVar25 + uVar19) = 0;
      ((undefined8 *)(lVar25 + uVar19))[1] = 0;
      puVar1 = (undefined8 *)(lVar25 + 0x10 + uVar19);
      *puVar1 = 0;
      puVar1[1] = 0x3f80000000000000;
      puVar1 = (undefined8 *)(lVar25 + 0x20 + uVar19);
      *puVar1 = 0x3f8000003f800000;
      puVar1[1] = 0x3f8000003f800000;
      puVar1 = (undefined8 *)(lVar25 + 0x30 + uVar19);
      *puVar1 = 0;
      puVar1[1] = 0;
      puVar1 = (undefined8 *)(lVar25 + 0x40 + uVar19);
      *puVar1 = 0;
      puVar1[1] = 0x3f80000000000000;
      puVar1 = (undefined8 *)(lVar25 + 0x50 + uVar19);
      *puVar1 = 0x3f8000003f800000;
      puVar1[1] = 0x3f8000003f800000;
      uVar7 = ((undefined8 *)(lVar15 + uVar26))[1];
      puVar1 = (undefined8 *)(lVar25 + 0x60 + uVar19);
      *puVar1 = *(undefined8 *)(lVar15 + uVar26);
      puVar1[1] = uVar7;
      puVar1 = (undefined8 *)(lVar15 + 0x10 + uVar26);
      uVar7 = puVar1[1];
      puVar3 = (undefined8 *)(lVar25 + 0x70 + uVar19);
      *puVar3 = *puVar1;
      puVar3[1] = uVar7;
      *(undefined4 *)(lVar25 + 0x80 + uVar19) = *(undefined4 *)(lVar15 + 0x20 + uVar26);
      *(undefined4 *)(lVar25 + 0x84 + uVar19) = *(undefined4 *)(lVar15 + 0x24 + uVar26);
      if ((lVar18 == 0) || (sVar16 = *(short *)(lVar15 + 0x28 + uVar26), sVar16 == -1)) {
        sVar16 = -1;
      }
      else {
        sVar16 = *(short *)(lVar18 + (longlong)sVar16 * 2);
      }
      *(short *)(lVar25 + 0x88 + uVar19) = sVar16;
      if (sVar16 == -1) {
        *(undefined8 *)(lVar25 + uVar19) = 0;
        ((undefined8 *)(lVar25 + uVar19))[1] = 0;
        puVar1 = (undefined8 *)(lVar25 + 0x10 + uVar19);
        *puVar1 = 0;
        puVar1[1] = 0x3f80000000000000;
        puVar1 = (undefined8 *)(lVar25 + 0x20 + uVar19);
        *puVar1 = 0x3f8000003f800000;
        puVar1[1] = 0x3f8000003f800000;
      }
      else {
        lVar18 = (longlong)sVar16;
        lVar15 = param_1[0x2c];
        puVar1 = (undefined8 *)(lVar15 + lVar18 * 0x30);
        uVar7 = puVar1[1];
        puVar3 = (undefined8 *)(lVar15 + 0x10 + lVar18 * 0x30);
        uVar8 = *puVar3;
        uVar9 = puVar3[1];
        puVar3 = (undefined8 *)(lVar15 + 0x20 + lVar18 * 0x30);
        uVar10 = *puVar3;
        uVar11 = puVar3[1];
        *(undefined8 *)(lVar25 + uVar19) = *puVar1;
        ((undefined8 *)(lVar25 + uVar19))[1] = uVar7;
        puVar1 = (undefined8 *)(lVar25 + 0x10 + uVar19);
        *puVar1 = uVar8;
        puVar1[1] = uVar9;
        puVar1 = (undefined8 *)(lVar25 + 0x20 + uVar19);
        *puVar1 = uVar10;
        puVar1[1] = uVar11;
      }
      uVar7 = ((undefined8 *)(lVar25 + uVar19))[1];
      iVar17 = iVar17 + 1;
      puVar1 = (undefined8 *)(lVar25 + 0x10 + uVar19);
      uVar8 = *puVar1;
      uVar9 = puVar1[1];
      puVar1 = (undefined8 *)(lVar25 + 0x30 + uVar19);
      *puVar1 = *(undefined8 *)(lVar25 + uVar19);
      puVar1[1] = uVar7;
      puVar1 = (undefined8 *)(lVar25 + 0x20 + uVar19);
      uVar7 = *puVar1;
      uVar10 = puVar1[1];
      puVar1 = (undefined8 *)(lVar25 + 0x40 + uVar19);
      *puVar1 = uVar8;
      puVar1[1] = uVar9;
      puVar1 = (undefined8 *)(lVar25 + 0x50 + uVar19);
      *puVar1 = uVar7;
      puVar1[1] = uVar10;
      uVar19 = uVar19 + 0x90;
      uVar26 = uVar26 + 0x30;
    } while (iVar17 < (short)param_1[0x20]);
  }
  param_1[0x48] = 0;
  param_1[0x49] = 0;
  param_1[0x4a] = 0;
  param_1[0x4b] = 0;
  *(undefined4 *)(param_1 + 0x68) = 0x3c888889;
  *(undefined8 *)((longlong)param_1 + 0x344) = 0x42700000;
  param_1[0x66] = 0;
  param_1[0x67] = 0;
  FUN_142ce4870(param_1,param_2 + 8);
  *(undefined4 *)((longlong)param_1 + 0x34c) = 0;
  if (0 < (short)param_1[0x1e]) {
    puVar31 = (ushort *)param_1[0x15];
    do {
      uVar19 = (ulonglong)*puVar31;
      uVar26 = (ulonglong)puVar31[1];
      if (uVar19 < uVar26) {
        sVar16 = *(short *)((longlong)param_1 + 0xe4);
        lVar15 = param_1[0xf];
        if (3 < (longlong)(uVar26 - uVar19)) {
          psVar20 = (short *)(lVar15 + 4 + uVar19 * 4);
          lVar18 = ((puVar31[1] - uVar19) - 4 >> 2) + 1;
          uVar19 = uVar19 + lVar18 * 4;
          do {
            if (((psVar20[-2] < sVar16) && (psVar20[-1] < sVar16)) &&
               (fVar36 = *(float *)((longlong)psVar20 + param_1[0x10] + -lVar15 + -4),
               *(float *)((longlong)param_1 + 0x34c) <= fVar36 &&
               fVar36 != *(float *)((longlong)param_1 + 0x34c))) {
              *(float *)((longlong)param_1 + 0x34c) = fVar36;
            }
            if (((*psVar20 < sVar16) && (psVar20[1] < sVar16)) &&
               (fVar36 = *(float *)((longlong)psVar20 + param_1[0x10] + -lVar15),
               *(float *)((longlong)param_1 + 0x34c) <= fVar36 &&
               fVar36 != *(float *)((longlong)param_1 + 0x34c))) {
              *(float *)((longlong)param_1 + 0x34c) = fVar36;
            }
            if (((psVar20[2] < sVar16) && (psVar20[3] < sVar16)) &&
               (fVar36 = *(float *)((longlong)psVar20 + param_1[0x10] + (4 - lVar15)),
               *(float *)((longlong)param_1 + 0x34c) <= fVar36 &&
               fVar36 != *(float *)((longlong)param_1 + 0x34c))) {
              *(float *)((longlong)param_1 + 0x34c) = fVar36;
            }
            if (((psVar20[4] < sVar16) && (psVar20[5] < sVar16)) &&
               (fVar36 = *(float *)((longlong)psVar20 + param_1[0x10] + (8 - lVar15)),
               *(float *)((longlong)param_1 + 0x34c) <= fVar36 &&
               fVar36 != *(float *)((longlong)param_1 + 0x34c))) {
              *(float *)((longlong)param_1 + 0x34c) = fVar36;
            }
            psVar20 = psVar20 + 8;
            lVar18 = lVar18 + -1;
          } while (lVar18 != 0);
          if ((longlong)uVar26 <= (longlong)uVar19) goto LAB_142ce180f;
        }
        psVar20 = (short *)(lVar15 + uVar19 * 4);
        do {
          if (((*psVar20 < sVar16) && (psVar20[1] < sVar16)) &&
             (fVar36 = *(float *)((longlong)psVar20 + (param_1[0x10] - lVar15)),
             *(float *)((longlong)param_1 + 0x34c) <= fVar36 &&
             fVar36 != *(float *)((longlong)param_1 + 0x34c))) {
            *(float *)((longlong)param_1 + 0x34c) = fVar36;
          }
          uVar19 = uVar19 + 1;
          psVar20 = psVar20 + 2;
        } while ((longlong)uVar19 < (longlong)uVar26);
      }
LAB_142ce180f:
      iVar14 = iVar14 + 1;
      puVar31 = puVar31 + 2;
    } while (iVar14 < (short)param_1[0x1e]);
  }
  iVar14 = 0;
  if (0 < *(short *)((longlong)param_1 + 0xf2)) {
    puVar31 = (ushort *)param_1[0x16];
    do {
      uVar19 = (ulonglong)*puVar31;
      uVar26 = (ulonglong)puVar31[1];
      if (uVar19 < uVar26) {
        sVar16 = *(short *)((longlong)param_1 + 0xe4);
        lVar15 = param_1[0xf];
        if (3 < (longlong)(uVar26 - uVar19)) {
          psVar20 = (short *)(lVar15 + 4 + uVar19 * 4);
          lVar18 = ((puVar31[1] - uVar19) - 4 >> 2) + 1;
          uVar19 = uVar19 + lVar18 * 4;
          do {
            if (((psVar20[-2] < sVar16) && (psVar20[-1] < sVar16)) &&
               (fVar36 = *(float *)((longlong)psVar20 + param_1[0x10] + -lVar15 + -4),
               *(float *)((longlong)param_1 + 0x34c) <= fVar36 &&
               fVar36 != *(float *)((longlong)param_1 + 0x34c))) {
              *(float *)((longlong)param_1 + 0x34c) = fVar36;
            }
            if (((*psVar20 < sVar16) && (psVar20[1] < sVar16)) &&
               (fVar36 = *(float *)((longlong)psVar20 + param_1[0x10] + -lVar15),
               *(float *)((longlong)param_1 + 0x34c) <= fVar36 &&
               fVar36 != *(float *)((longlong)param_1 + 0x34c))) {
              *(float *)((longlong)param_1 + 0x34c) = fVar36;
            }
            if (((psVar20[2] < sVar16) && (psVar20[3] < sVar16)) &&
               (fVar36 = *(float *)((longlong)psVar20 + param_1[0x10] + (4 - lVar15)),
               *(float *)((longlong)param_1 + 0x34c) <= fVar36 &&
               fVar36 != *(float *)((longlong)param_1 + 0x34c))) {
              *(float *)((longlong)param_1 + 0x34c) = fVar36;
            }
            if (((psVar20[4] < sVar16) && (psVar20[5] < sVar16)) &&
               (fVar36 = *(float *)((longlong)psVar20 + param_1[0x10] + (8 - lVar15)),
               *(float *)((longlong)param_1 + 0x34c) <= fVar36 &&
               fVar36 != *(float *)((longlong)param_1 + 0x34c))) {
              *(float *)((longlong)param_1 + 0x34c) = fVar36;
            }
            psVar20 = psVar20 + 8;
            lVar18 = lVar18 + -1;
          } while (lVar18 != 0);
          if ((longlong)uVar26 <= (longlong)uVar19) goto LAB_142ce19b7;
        }
        psVar20 = (short *)(lVar15 + uVar19 * 4);
        do {
          if (((*psVar20 < sVar16) && (psVar20[1] < sVar16)) &&
             (fVar36 = *(float *)((longlong)psVar20 + (param_1[0x10] - lVar15)),
             *(float *)((longlong)param_1 + 0x34c) <= fVar36 &&
             fVar36 != *(float *)((longlong)param_1 + 0x34c))) {
            *(float *)((longlong)param_1 + 0x34c) = fVar36;
          }
          uVar19 = uVar19 + 1;
          psVar20 = psVar20 + 2;
        } while ((longlong)uVar19 < (longlong)uVar26);
      }
LAB_142ce19b7:
      iVar14 = iVar14 + 1;
      puVar31 = puVar31 + 2;
    } while (iVar14 < *(short *)((longlong)param_1 + 0xf2));
  }
  *(undefined4 *)(param_1 + 0x6a) = 0x3f800000;
  *(undefined1 *)((longlong)param_1 + 0x354) = 0;
  param_1[0x60] = 0;
  param_1[0x61] = 0;
  param_1[0x62] = 0;
  param_1[99] = 0;
  param_1[100] = 0;
  *(undefined4 *)(param_1 + 0x65) = 0;
  plStack_2e8 = (longlong *)0x0;
  uStack_2e0 = 0;
  FUN_142cea7a0(param_1,&plStack_2e8);
  return;
}

