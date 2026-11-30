
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_142ce2510(longlong *param_1,float *param_2)

{
  ulonglong uVar1;
  ulonglong uVar2;
  undefined8 *puVar3;
  undefined8 *puVar4;
  float *pfVar5;
  float *pfVar6;
  short sVar7;
  longlong lVar8;
  undefined1 auVar9 [16];
  undefined8 uVar10;
  undefined8 uVar11;
  bool bVar12;
  undefined1 uVar13;
  int iVar14;
  float *pfVar15;
  ulonglong uVar16;
  longlong lVar17;
  longlong lVar18;
  longlong lVar19;
  ulonglong uVar20;
  ulonglong uVar21;
  ulonglong uVar22;
  int iVar23;
  uint uVar24;
  longlong lVar25;
  ulonglong uVar26;
  uint uVar27;
  uint uVar28;
  uint uVar29;
  float fVar30;
  float extraout_XMM0_Da;
  float fVar31;
  float fVar32;
  undefined8 uVar33;
  float fVar39;
  float fVar40;
  float fVar41;
  float fVar42;
  float fVar44;
  float fVar45;
  undefined1 auVar34 [16];
  undefined8 uVar43;
  undefined1 auVar35 [16];
  undefined1 auVar36 [16];
  undefined1 auVar37 [16];
  undefined1 auVar38 [16];
  undefined1 auVar46 [16];
  undefined1 auVar47 [16];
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
  float fVar62;
  float fVar63;
  float fVar65;
  undefined1 auVar64 [16];
  float fVar66;
  float fVar67;
  float fVar68;
  float fVar69;
  float fStack_1d8;
  float fStack_1d4;
  float fStack_1d0;
  float fStack_1cc;
  float fStack_1c8;
  float fStack_1c4;
  float fStack_1c0;
  float fStack_1bc;
  longlong lStack_1b8;
  float fStack_1a8;
  float fStack_1a4;
  float fStack_1a0;
  float fStack_19c;
  undefined1 auStack_198 [16];
  undefined1 auStack_188 [8];
  float fStack_180;
  float fStack_17c;
  float fStack_178;
  float fStack_174;
  float fStack_170;
  float fStack_16c;
  float fStack_168;
  float fStack_164;
  float fStack_160;
  float fStack_15c;
  float afStack_158 [4];
  longlong lStack_148;
  longlong lStack_140;
  longlong lStack_138;
  longlong lStack_130;
  undefined1 auStack_128 [16];
  longlong lStack_118;
  undefined8 uStack_110;
  undefined4 local_108;
  undefined8 uStack_100;
  undefined4 uStack_f8;
  float fStack_f4;
  undefined1 uStack_f0;
  undefined4 uStack_ec;
  undefined4 uStack_e8;
  undefined1 uStack_e4;
  
  if (param_2[2] == 0.0) {
    return 0;
  }
  lVar19 = *(longlong *)(param_2 + 0x10);
  uVar22 = 0;
  afStack_158[1] = 1.0;
  lVar17 = *(longlong *)(param_2 + 4);
  lVar18 = *(longlong *)(param_2 + 6);
  uStack_110 = 0;
  lVar8 = *(longlong *)(param_2 + 8);
  lVar25 = *(longlong *)(param_2 + 10);
  local_108 = 0;
  fStack_1cc = -1.0;
  uStack_ec = 0xbf800000;
  uStack_e8 = 0xbf800000;
  afStack_158[0] = *param_2;
  iVar14 = (int)param_2[2] / 2;
  uStack_100 = 0;
  uStack_f8 = 0;
  uStack_f0 = 0;
  uStack_e4 = 0;
  lStack_1b8 = lVar19;
  lStack_118 = lVar19;
  fStack_f4 = param_2[0x12];
  auVar64 = maxps(*(undefined1 (*) [16])(param_2 + 0xc),_DAT_1442a1240);
  lStack_148 = lVar17;
  lStack_140 = lVar18;
  lStack_138 = lVar8;
  lStack_130 = lVar25;
  auStack_198 = _DAT_1442a1240;
  auStack_128 = auVar64;
  fVar57 = 0.005;
  if ((0.005 <= afStack_158[0]) && (fVar57 = afStack_158[0], 0.06666667 <= afStack_158[0])) {
    fVar57 = 0.06666667;
  }
  *(float *)(param_1 + 0x68) = fVar57;
  fVar67 = 1.0 / fVar57;
  fStack_1d8 = 1.0;
  *(float *)((longlong)param_1 + 0x344) = fVar67;
  fVar69 = *(float *)(param_1 + 0x55);
  if (0.0 <= fVar69) {
    pfVar15 = &fStack_1d8;
    if (fVar69 <= 1.0) {
      pfVar15 = (float *)(param_1 + 0x55);
    }
    fVar69 = *pfVar15;
  }
  else {
    fVar69 = 0.0;
  }
  fStack_1d8 = 1.0;
  fVar55 = *(float *)(param_1 + 0x56);
  if (0.0 <= fVar55) {
    pfVar15 = &fStack_1d8;
    if (fVar55 <= 1.0) {
      pfVar15 = (float *)(param_1 + 0x56);
    }
    fVar55 = *pfVar15;
  }
  else {
    fVar55 = 0.0;
  }
  fStack_1d8 = 1.0;
  fVar56 = *(float *)((longlong)param_1 + 0x2a4);
  if (0.0 <= fVar56) {
    pfVar15 = &fStack_1d8;
    if (fVar56 <= 1.0) {
      pfVar15 = (float *)((longlong)param_1 + 0x2a4);
    }
    fStack_1d0 = *pfVar15;
  }
  else {
    fStack_1d0 = 0.0;
  }
  fStack_1d8 = 1.0;
  fVar56 = *(float *)(param_1 + 0x54);
  if (0.0 <= fVar56) {
    pfVar15 = &fStack_1d8;
    if (fVar56 <= 1.0) {
      pfVar15 = (float *)(param_1 + 0x54);
    }
    fStack_1d8 = *pfVar15;
  }
  else {
    fStack_1d8 = 0.0;
  }
  fStack_1d4 = 1.0;
  fVar56 = *(float *)(param_1 + 0x5b);
  if (0.0 <= fVar56) {
    pfVar15 = &fStack_1d4;
    if (fVar56 <= 1.0) {
      pfVar15 = (float *)(param_1 + 0x5b);
    }
    fVar56 = *pfVar15;
  }
  else {
    fVar56 = 0.0;
  }
  fStack_1c8 = (float)FUN_1426cea00(1.0 - fVar69);
  fStack_1c8 = 1.0 - fStack_1c8;
  fVar30 = (float)FUN_1426cea00(1.0 - fVar55);
  fStack_1d4 = 1.0 - fVar30;
  fStack_1c4 = (float)FUN_1426cea00(1.0 - fStack_1d0);
  fStack_1c4 = 1.0 - fStack_1c4;
  fStack_1c0 = (float)FUN_1426cea00(1.0 - fStack_1d8);
  fStack_1c0 = 1.0 - fStack_1c0;
  fStack_1bc = (float)FUN_1426cea00(1.0 - fVar56);
  fStack_1bc = 1.0 - fStack_1bc;
  auStack_188._4_4_ = fVar67;
  auStack_188._0_4_ = fVar67;
  fStack_180 = fVar67;
  fStack_17c = fVar67;
  fStack_178 = fVar57;
  fStack_174 = fVar57;
  fStack_170 = fVar57;
  fStack_16c = fVar57;
  uVar16 = FUN_1426dd6f0();
  fVar67 = *(float *)(param_1 + 0x4c) * fVar57;
  fVar55 = *(float *)((longlong)param_1 + 0x264) * fVar57;
  fVar56 = *(float *)(param_1 + 0x4d) * fVar57;
  fVar57 = *(float *)((longlong)param_1 + 0x26c) * fVar57;
  param_1[0x3c] = lVar17;
  param_1[0x3d] = lVar18;
  param_1[0x3e] = lVar8;
  param_1[0x3f] = lVar25;
  *(undefined1 (*) [16])(param_1 + 0x40) = auVar64;
  fVar69 = *(float *)((longlong)param_1 + 0x1fc);
  fVar52 = -*(float *)(param_1 + 0x3e);
  fVar53 = -*(float *)((longlong)param_1 + 500);
  fVar54 = -*(float *)(param_1 + 0x3f);
  param_1[0x36] = lVar17;
  param_1[0x37] = lVar18;
  param_1[0x38] = lVar8;
  param_1[0x39] = lVar25;
  *(undefined1 (*) [16])(param_1 + 0x3a) = auVar64;
  fVar31 = fVar69 * fVar67 + (fVar56 * fVar53 - fVar54 * fVar55);
  fVar39 = fVar69 * fVar55 + (fVar67 * fVar54 - fVar52 * fVar56);
  fVar41 = fVar69 * fVar56 + (fVar55 * fVar52 - fVar53 * fVar67);
  fVar44 = fVar69 * fVar57 + (fVar57 * fVar69 - fVar69 * fVar57);
  fVar68 = fVar39 * fVar52 - fVar31 * fVar53;
  fVar39 = fVar41 * fVar53 - fVar39 * fVar54;
  fVar31 = fVar31 * fVar54 - fVar41 * fVar52;
  fVar69 = fVar44 * fVar69 - fVar44 * fVar69;
  fVar67 = fVar39 + fVar39 + fVar67;
  fVar55 = fVar31 + fVar31 + fVar55;
  fVar56 = fVar68 + fVar68 + fVar56;
  fVar57 = fVar69 + fVar69 + fVar57;
  uVar21 = uVar22;
  uVar20 = uVar22;
  if (0 < *(short *)((longlong)param_1 + 0xe4)) {
    do {
      lVar17 = param_1[0x22];
      uVar24 = (int)uVar20 + 1;
      uVar33 = ((undefined8 *)(uVar21 + *param_1))[1];
      *(undefined8 *)(uVar21 + lVar17) = *(undefined8 *)(uVar21 + *param_1);
      ((undefined8 *)(uVar21 + lVar17))[1] = uVar33;
      lVar17 = param_1[0x25];
      *(undefined8 *)(uVar21 + lVar17) = 0;
      ((undefined8 *)(uVar21 + lVar17))[1] = 0;
      lVar17 = param_1[0x26];
      *(undefined8 *)(uVar21 + lVar17) = 0;
      ((undefined8 *)(uVar21 + lVar17))[1] = 0;
      uVar16 = (ulonglong)(uint)(int)*(short *)((longlong)param_1 + 0xe4);
      uVar21 = uVar21 + 0x10;
      uVar20 = (ulonglong)uVar24;
    } while ((int)uVar24 < (int)*(short *)((longlong)param_1 + 0xe4));
  }
  uVar21 = uVar22;
  uVar20 = uVar22;
  uVar26 = uVar22;
  if (0 < *(short *)((longlong)param_1 + 0xfc)) {
    do {
      lVar17 = param_1[0x19];
      uVar1 = uVar21 + 0x30;
      lVar18 = param_1[0x2c];
      uVar2 = uVar20 + 0x40;
      uVar24 = (int)uVar26 + 1;
      uVar33 = ((undefined8 *)(uVar21 + lVar17))[1];
      puVar3 = (undefined8 *)(lVar18 + -0x30 + uVar1);
      *puVar3 = *(undefined8 *)(uVar21 + lVar17);
      puVar3[1] = uVar33;
      puVar3 = (undefined8 *)(uVar21 + 0x10 + lVar17);
      uVar33 = puVar3[1];
      puVar4 = (undefined8 *)(lVar18 + -0x20 + uVar1);
      *puVar4 = *puVar3;
      puVar4[1] = uVar33;
      puVar3 = (undefined8 *)(uVar21 + 0x20 + lVar17);
      uVar33 = puVar3[1];
      puVar4 = (undefined8 *)(lVar18 + -0x10 + uVar1);
      *puVar4 = *puVar3;
      puVar4[1] = uVar33;
      lVar17 = param_1[0x2c];
      lVar18 = param_1[0x2d];
      puVar3 = (undefined8 *)(lVar17 + -0x30 + uVar1);
      uVar33 = puVar3[1];
      *(undefined8 *)(uVar21 + lVar18) = *puVar3;
      ((undefined8 *)(uVar21 + lVar18))[1] = uVar33;
      puVar3 = (undefined8 *)(lVar17 + -0x20 + uVar1);
      uVar33 = puVar3[1];
      puVar4 = (undefined8 *)(uVar21 + 0x10 + lVar18);
      *puVar4 = *puVar3;
      puVar4[1] = uVar33;
      puVar3 = (undefined8 *)(lVar17 + -0x10 + uVar1);
      uVar33 = puVar3[1];
      puVar4 = (undefined8 *)(uVar21 + 0x20 + lVar18);
      *puVar4 = *puVar3;
      puVar4[1] = uVar33;
      lVar17 = param_1[0x2e];
      puVar3 = (undefined8 *)(lVar17 + -0x40 + uVar2);
      *puVar3 = 0x3f800000;
      puVar3[1] = 0;
      puVar3 = (undefined8 *)(lVar17 + -0x30 + uVar2);
      *puVar3 = 0x3f80000000000000;
      puVar3[1] = 0;
      puVar3 = (undefined8 *)(lVar17 + -0x20 + uVar2);
      *puVar3 = 0;
      puVar3[1] = 0x3f800000;
      puVar3 = (undefined8 *)(lVar17 + -0x10 + uVar2);
      *puVar3 = 0;
      puVar3[1] = 0x3f80000000000000;
      lVar17 = param_1[0x2f];
      *(undefined8 *)(uVar20 + lVar17) = 0x3f800000;
      ((undefined8 *)(uVar20 + lVar17))[1] = 0;
      puVar3 = (undefined8 *)(uVar20 + 0x10 + lVar17);
      *puVar3 = 0x3f80000000000000;
      puVar3[1] = 0;
      puVar3 = (undefined8 *)(uVar20 + 0x20 + lVar17);
      *puVar3 = 0;
      puVar3[1] = 0x3f800000;
      puVar3 = (undefined8 *)(uVar20 + 0x30 + lVar17);
      *puVar3 = 0;
      puVar3[1] = 0x3f80000000000000;
      uVar16 = (ulonglong)(uint)(int)*(short *)((longlong)param_1 + 0xfc);
      uVar21 = uVar1;
      uVar20 = uVar2;
      uVar26 = (ulonglong)uVar24;
    } while ((int)uVar24 < (int)*(short *)((longlong)param_1 + 0xfc));
  }
  auVar64 = _DAT_142fa62f0;
  uVar21 = uVar22;
  uVar20 = uVar22;
  fVar69 = 1.0 - fVar30;
  if (0 < *(short *)((longlong)param_1 + 0xfe)) {
    do {
      lVar19 = param_1[0x30];
      pfVar15 = (float *)(uVar20 + 0x10 + lVar19);
      fVar69 = *pfVar15;
      fVar30 = pfVar15[1];
      fVar31 = pfVar15[2];
      fVar39 = pfVar15[3];
      pfVar15 = (float *)(uVar20 + lVar19);
      lVar17 = (longlong)*(short *)(pfVar15 + 0x68);
      fVar41 = *pfVar15;
      fVar44 = pfVar15[1];
      fVar52 = pfVar15[2];
      fVar53 = pfVar15[3];
      fVar54 = 1.0;
      fVar68 = 1.0;
      fVar65 = 1.0;
      fVar66 = 1.0;
      if (*(short *)(pfVar15 + 0x68) != -1) {
        lVar18 = param_1[0x19];
        pfVar5 = (float *)(lVar18 + 0x10 + lVar17 * 0x30);
        fVar48 = *pfVar5;
        fVar49 = pfVar5[1];
        fVar50 = pfVar5[2];
        fVar51 = pfVar5[3];
        pfVar5 = (float *)(lVar18 + 0x20 + lVar17 * 0x30);
        fVar41 = *pfVar5 * fVar41;
        fVar44 = pfVar5[1] * fVar44;
        fVar52 = pfVar5[2] * fVar52;
        fVar53 = pfVar5[3] * fVar53;
        fVar54 = *pfVar5 * 1.0;
        fVar68 = pfVar5[1] * 1.0;
        fVar65 = pfVar5[2] * 1.0;
        fVar66 = pfVar5[3] * 1.0;
        fVar32 = fVar51 * fVar41 + (fVar52 * fVar49 - fVar50 * fVar44);
        fVar40 = fVar51 * fVar44 + (fVar41 * fVar50 - fVar48 * fVar52);
        fVar42 = fVar51 * fVar52 + (fVar44 * fVar48 - fVar49 * fVar41);
        fVar45 = fVar51 * fVar53 + (fVar53 * fVar51 - fVar51 * fVar53);
        fVar58 = fVar40 * fVar48 - fVar32 * fVar49;
        fVar59 = fVar42 * fVar49 - fVar40 * fVar50;
        fVar60 = fVar32 * fVar50 - fVar42 * fVar48;
        fVar45 = fVar45 * fVar51 - fVar45 * fVar51;
        fVar61 = fVar50 * fVar69;
        fVar62 = -fVar49 * fVar69;
        fVar63 = -fVar48 * fVar69;
        fVar32 = fVar48 * fVar30;
        fVar40 = -fVar49 * fVar30;
        fVar42 = -fVar50 * fVar31;
        pfVar5 = (float *)(lVar18 + lVar17 * 0x30);
        fVar41 = fVar59 + fVar59 + fVar41 + *pfVar5;
        fVar44 = fVar60 + fVar60 + fVar44 + pfVar5[1];
        fVar52 = fVar58 + fVar58 + fVar52 + pfVar5[2];
        fVar53 = fVar45 + fVar45 + fVar53 + pfVar5[3];
        fVar69 = fVar51 * fVar69 + fVar39 * fVar48 + -fVar50 * fVar30 + fVar49 * fVar31;
        fVar30 = fVar61 + fVar39 * fVar49 + fVar51 * fVar30 + -fVar48 * fVar31;
        fVar31 = fVar62 + fVar39 * fVar50 + fVar32 + fVar51 * fVar31;
        fVar39 = fVar63 + fVar39 * fVar51 + fVar40 + fVar42;
      }
      fVar32 = fVar30 + fVar30;
      fVar40 = fVar31 + fVar31;
      pfVar5 = (float *)(uVar20 + 0x20 + lVar19);
      *pfVar5 = fVar41;
      pfVar5[1] = fVar44;
      pfVar5[2] = fVar52;
      pfVar5[3] = fVar53;
      pfVar5 = (float *)(uVar20 + 0x30 + lVar19);
      *pfVar5 = fVar69;
      pfVar5[1] = fVar30;
      pfVar5[2] = fVar31;
      pfVar5[3] = fVar39;
      pfVar5 = (float *)(lVar19 + 0x40 + uVar20);
      *pfVar5 = fVar54;
      pfVar5[1] = fVar68;
      pfVar5[2] = fVar65;
      pfVar5[3] = fVar66;
      fVar48 = fVar69 * (fVar69 + fVar69);
      fVar42 = (fVar69 + fVar69) * fVar39;
      puVar3 = (undefined8 *)(uVar20 + 0x30 + lVar19);
      uVar33 = *puVar3;
      uVar43 = puVar3[1];
      puVar3 = (undefined8 *)(uVar20 + 0x20 + lVar19);
      uVar10 = puVar3[1];
      *(undefined8 *)(pfVar15 + 0x14) = *puVar3;
      *(undefined8 *)(pfVar15 + 0x16) = uVar10;
      puVar3 = (undefined8 *)(uVar20 + 0x40 + lVar19);
      uVar10 = *puVar3;
      uVar11 = puVar3[1];
      *(undefined8 *)(pfVar15 + 0x18) = uVar33;
      *(undefined8 *)(pfVar15 + 0x1a) = uVar43;
      fVar49 = (fVar32 * fVar69 - fVar40 * fVar39) * fVar54;
      fVar50 = ((1.0 - fVar48) - fVar31 * fVar40) * fVar68;
      fVar51 = (fVar42 + fVar40 * fVar30) * fVar65;
      *(undefined8 *)(pfVar15 + 0x1c) = uVar10;
      *(undefined8 *)(pfVar15 + 0x1e) = uVar11;
      fVar45 = (fVar32 * fVar39 + fVar40 * fVar69) * fVar54;
      fVar42 = (fVar40 * fVar30 - fVar42) * fVar68;
      fVar48 = ((1.0 - fVar48) - fVar30 * fVar32) * fVar65;
      fVar54 = ((1.0 - fVar30 * fVar32) - fVar31 * fVar40) * fVar54;
      fVar68 = (fVar40 * fVar39 + fVar32 * fVar69) * fVar68;
      fVar65 = (fVar40 * fVar69 - fVar32 * fVar39) * fVar65;
      pfVar15[0x20] = fVar54;
      pfVar15[0x21] = fVar68;
      pfVar15[0x22] = fVar65;
      pfVar15[0x23] = fVar66 * 0.0;
      pfVar15[0x24] = fVar49;
      pfVar15[0x25] = fVar50;
      pfVar15[0x26] = fVar51;
      pfVar15[0x27] = fVar66 * 0.0;
      pfVar15[0x30] = fVar54;
      pfVar15[0x31] = fVar68;
      pfVar15[0x32] = fVar65;
      pfVar15[0x33] = fVar66 * 0.0;
      pfVar15[0x34] = fVar49;
      pfVar15[0x35] = fVar50;
      pfVar15[0x36] = fVar51;
      pfVar15[0x37] = fVar66 * 0.0;
      pfVar15[0x28] = fVar45;
      pfVar15[0x29] = fVar42;
      pfVar15[0x2a] = fVar48;
      pfVar15[0x2b] = fVar66 * 0.0;
      pfVar15[0x2c] = fVar41;
      pfVar15[0x2d] = fVar44;
      pfVar15[0x2e] = fVar52;
      pfVar15[0x2f] = fVar53;
      pfVar15[0x38] = fVar45;
      pfVar15[0x39] = fVar42;
      pfVar15[0x3a] = fVar48;
      pfVar15[0x3b] = fVar66 * 0.0;
      pfVar15[0x3c] = fVar41;
      pfVar15[0x3d] = fVar44;
      pfVar15[0x3e] = fVar52;
      pfVar15[0x3f] = fVar53;
      fVar69 = pfVar15[0x34];
      fVar30 = pfVar15[0x35];
      fVar31 = pfVar15[0x36];
      fVar39 = pfVar15[0x30];
      fVar41 = pfVar15[0x31];
      fVar44 = pfVar15[0x32];
      fVar52 = pfVar15[0x38];
      fVar53 = pfVar15[0x39];
      fVar54 = pfVar15[0x3a];
      fVar50 = fVar53 * fVar69 - fVar30 * fVar52;
      fVar48 = fVar54 * fVar30 - fVar31 * fVar53;
      fVar49 = fVar52 * fVar31 - fVar69 * fVar54;
      uVar24 = (int)uVar21 + 1;
      fVar66 = fVar48 * fVar39 + fVar49 * fVar41 + fVar50 * fVar44;
      auVar34._4_4_ = fVar66;
      auVar34._0_4_ = fVar66;
      auVar34._8_4_ = fVar66;
      auVar34._12_4_ = fVar66;
      auVar34 = divps(auVar64,auVar34);
      fVar68 = (float)(auVar34._0_4_ & -(uint)(1.17549435e-35 < ABS(fVar66)));
      fVar65 = (float)(auVar34._4_4_ & -(uint)(1.17549435e-35 < ABS(fVar66)));
      fVar66 = (float)(auVar34._8_4_ & -(uint)(1.17549435e-35 < ABS(fVar66)));
      fVar51 = (fVar44 * fVar53 - fVar54 * fVar41) * fVar68;
      fVar54 = (fVar39 * fVar54 - fVar52 * fVar44) * fVar65;
      fVar52 = (fVar41 * fVar52 - fVar53 * fVar39) * fVar66;
      fVar48 = fVar68 * fVar48;
      fVar49 = fVar65 * fVar49;
      fVar50 = fVar66 * fVar50;
      fVar68 = (fVar31 * fVar41 - fVar44 * fVar30) * fVar68;
      fVar65 = (fVar69 * fVar44 - fVar39 * fVar31) * fVar65;
      fVar66 = (fVar30 * fVar39 - fVar41 * fVar69) * fVar66;
      fVar69 = pfVar15[0x3c];
      fVar30 = pfVar15[0x3d];
      fVar31 = pfVar15[0x3e];
      pfVar15[0x40] = fVar48;
      pfVar15[0x41] = fVar51;
      pfVar15[0x42] = fVar68;
      pfVar15[0x43] = 0.0;
      pfVar15[0x44] = fVar49;
      pfVar15[0x45] = fVar54;
      pfVar15[0x46] = fVar65;
      pfVar15[0x47] = 0.0;
      pfVar15[0x48] = fVar50;
      pfVar15[0x49] = fVar52;
      pfVar15[0x4a] = fVar66;
      pfVar15[0x4b] = 0.0;
      pfVar15[0x4c] = -(fVar30 * fVar49 + fVar69 * fVar48 + fVar31 * fVar50);
      pfVar15[0x4d] = -(fVar30 * fVar54 + fVar69 * fVar51 + fVar31 * fVar52);
      pfVar15[0x4e] = -(fVar30 * fVar65 + fVar69 * fVar68 + fVar31 * fVar66);
      pfVar15[0x4f] = -(fVar30 * 0.0 + fVar69 * 0.0 + fVar31 * 0.0);
      uVar16 = (ulonglong)(uint)(int)*(short *)((longlong)param_1 + 0xfe);
      uVar21 = (ulonglong)uVar24;
      lVar19 = lStack_1b8;
      uVar20 = uVar20 + 0x1b0;
      fVar69 = fStack_1d4;
    } while ((int)uVar24 < (int)*(short *)((longlong)param_1 + 0xfe));
  }
  uVar21 = uVar22;
  uVar20 = uVar22;
  if (0 < (short)param_1[0x20]) {
    do {
      lVar17 = param_1[0x31];
      sVar7 = *(short *)(lVar17 + 0x88 + uVar21);
      lVar18 = (longlong)sVar7;
      if (sVar7 == -1) {
        *(undefined8 *)(lVar17 + uVar21) = 0;
        ((undefined8 *)(lVar17 + uVar21))[1] = 0;
        puVar3 = (undefined8 *)(lVar17 + 0x10 + uVar21);
        *puVar3 = 0;
        puVar3[1] = 0x3f80000000000000;
        uVar33 = 0x3f8000003f800000;
        uVar43 = 0x3f8000003f800000;
      }
      else {
        lVar8 = param_1[0x19];
        puVar3 = (undefined8 *)(lVar8 + lVar18 * 0x30);
        uVar33 = puVar3[1];
        *(undefined8 *)(lVar17 + uVar21) = *puVar3;
        ((undefined8 *)(lVar17 + uVar21))[1] = uVar33;
        puVar3 = (undefined8 *)(lVar8 + 0x10 + lVar18 * 0x30);
        uVar33 = puVar3[1];
        puVar4 = (undefined8 *)(lVar17 + 0x10 + uVar21);
        *puVar4 = *puVar3;
        puVar4[1] = uVar33;
        puVar3 = (undefined8 *)(lVar8 + 0x20 + lVar18 * 0x30);
        uVar33 = *puVar3;
        uVar43 = puVar3[1];
      }
      puVar3 = (undefined8 *)(lVar17 + 0x20 + uVar21);
      *puVar3 = uVar33;
      puVar3[1] = uVar43;
      uVar24 = (int)uVar20 + 1;
      uVar33 = ((undefined8 *)(lVar17 + uVar21))[1];
      puVar3 = (undefined8 *)(lVar17 + 0x10 + uVar21);
      uVar43 = *puVar3;
      uVar10 = puVar3[1];
      puVar3 = (undefined8 *)(lVar17 + 0x30 + uVar21);
      *puVar3 = *(undefined8 *)(lVar17 + uVar21);
      puVar3[1] = uVar33;
      puVar3 = (undefined8 *)(lVar17 + 0x20 + uVar21);
      uVar33 = *puVar3;
      uVar11 = puVar3[1];
      puVar3 = (undefined8 *)(lVar17 + 0x40 + uVar21);
      *puVar3 = uVar43;
      puVar3[1] = uVar10;
      puVar3 = (undefined8 *)(lVar17 + 0x50 + uVar21);
      *puVar3 = uVar33;
      puVar3[1] = uVar11;
      uVar16 = (ulonglong)(uint)(int)(short)param_1[0x20];
      uVar21 = uVar21 + 0x90;
      uVar20 = (ulonglong)uVar24;
    } while ((int)uVar24 < (int)(short)param_1[0x20]);
  }
  *(undefined4 *)((longlong)param_1 + 0x24c) = 0;
  fStack_1a8 = fVar67;
  fStack_1a4 = fVar55;
  fStack_1a0 = fVar56;
  fStack_19c = fVar57;
  fStack_168 = extraout_XMM0_Da;
  fStack_164 = extraout_XMM0_Da;
  fStack_160 = extraout_XMM0_Da;
  fStack_15c = extraout_XMM0_Da;
  if ((int)param_1[0x49] < 0) {
    *(undefined4 *)(param_1 + 0x49) = 0;
    func_0x000142cadf00(param_1[0x48]);
    uVar16 = func_0x000142cadee0((int)param_1[0x49] * 0x1b0,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    auStack_198 = _DAT_1442a1240;
    param_1[0x48] = uVar16;
  }
  *(undefined4 *)((longlong)param_1 + 0x25c) = 0;
  if ((int)param_1[0x4b] < 0) {
    *(undefined4 *)(param_1 + 0x4b) = 0;
    func_0x000142cadf00(param_1[0x4a]);
    uVar16 = func_0x000142cadee0((int)param_1[0x4b] * 0x90,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    auStack_198 = _DAT_1442a1240;
    param_1[0x4a] = uVar16;
  }
  iVar23 = (int)uVar16;
  *(undefined4 *)(param_1 + 0x6a) = 0;
  fStack_1d0 = 0.0;
  fStack_1d8 = fStack_1cc;
  if (fStack_1cc < 0.0) {
    fStack_1d8 = *(float *)(param_1 + 0x5c);
  }
  if ((1.1920929e-07 < *(float *)((longlong)param_1 + 0x2dc) ||
       *(float *)((longlong)param_1 + 0x2dc) == 1.1920929e-07) || (1.1920929e-07 <= fStack_1d8)) {
    bVar12 = true;
  }
  else {
    bVar12 = false;
  }
  if (0 < (int)param_2[2]) {
    do {
      fVar30 = fStack_1d0;
      auVar64 = _DAT_142fa62f0;
      uVar21 = 0;
      if (iVar14 < 1) {
        fVar31 = 1.0;
      }
      else {
        fVar31 = ((float)(int)uVar22 + 1.0) / (float)iVar14;
        if (1.0 <= fVar31) {
          fVar31 = 1.0;
        }
      }
      uVar20 = uVar21;
      uVar16 = uVar21;
      uVar26 = uVar21;
      if (0 < *(short *)((longlong)param_1 + 0xfa)) {
        do {
          lVar17 = (longlong)*(short *)(uVar20 + param_1[0x1a]);
          if (*(short *)(uVar20 + param_1[0x1a]) != -1) {
            lVar18 = param_1[0x2d];
            lVar8 = param_1[0x2c];
            puVar3 = (undefined8 *)(lVar18 + lVar17 * 0x30);
            uVar33 = puVar3[1];
            puVar4 = (undefined8 *)(lVar8 + lVar17 * 0x30);
            *puVar4 = *puVar3;
            puVar4[1] = uVar33;
            puVar3 = (undefined8 *)(lVar18 + 0x10 + lVar17 * 0x30);
            uVar33 = puVar3[1];
            puVar4 = (undefined8 *)(lVar8 + 0x10 + lVar17 * 0x30);
            *puVar4 = *puVar3;
            puVar4[1] = uVar33;
            puVar3 = (undefined8 *)(lVar18 + 0x20 + lVar17 * 0x30);
            uVar33 = puVar3[1];
            puVar4 = (undefined8 *)(lVar8 + 0x20 + lVar17 * 0x30);
            *puVar4 = *puVar3;
            puVar4[1] = uVar33;
            lVar18 = param_1[0x19];
            pfVar15 = (float *)(uVar26 + 0x10 + lVar19);
            fVar57 = *pfVar15;
            fVar69 = pfVar15[1];
            fVar67 = pfVar15[2];
            fVar55 = pfVar15[3];
            pfVar15 = (float *)(lVar18 + 0x10 + lVar17 * 0x30);
            fVar56 = *pfVar15;
            fVar39 = pfVar15[1];
            fVar41 = pfVar15[2];
            fVar44 = pfVar15[3];
            pfVar15 = (float *)(lVar18 + lVar17 * 0x30);
            fVar52 = pfVar15[1];
            fVar53 = pfVar15[2];
            fVar54 = pfVar15[3];
            fVar68 = fVar39 * fVar69 + fVar56 * fVar57;
            fVar65 = fVar56 * fVar57 + fVar39 * fVar69;
            fVar66 = fVar44 * fVar55 + fVar41 * fVar67;
            fVar48 = fVar41 * fVar67 + fVar44 * fVar55;
            uVar24 = -(uint)(0.0 < fVar66 + fVar68);
            uVar27 = -(uint)(0.0 < fVar48 + fVar65);
            uVar28 = -(uint)(0.0 < fVar68 + fVar66);
            uVar29 = -(uint)(0.0 < fVar65 + fVar48);
            fVar56 = ((float)(~uVar24 & (uint)-fVar57 | (uint)fVar57 & uVar24) - fVar56) * fVar31 +
                     fVar56;
            fVar39 = ((float)(~uVar27 & (uint)-fVar69 | (uint)fVar69 & uVar27) - fVar39) * fVar31 +
                     fVar39;
            fVar41 = ((float)(~uVar28 & (uint)-fVar67 | (uint)fVar67 & uVar28) - fVar41) * fVar31 +
                     fVar41;
            fVar44 = ((float)(~uVar29 & (uint)-fVar55 | (uint)fVar55 & uVar29) - fVar44) * fVar31 +
                     fVar44;
            pfVar5 = (float *)(uVar26 + lVar19);
            fVar57 = pfVar5[1];
            fVar69 = pfVar5[2];
            fVar67 = pfVar5[3];
            pfVar6 = (float *)(uVar26 + 0x20 + lVar19);
            fVar55 = *pfVar6;
            fVar68 = pfVar6[1];
            fVar65 = pfVar6[2];
            fVar66 = pfVar6[3];
            pfVar6 = (float *)(lVar18 + 0x20 + lVar17 * 0x30);
            fVar48 = *pfVar6;
            fVar49 = pfVar6[1];
            fVar50 = pfVar6[2];
            fVar51 = pfVar6[3];
            fVar58 = 1.0 / SQRT(fVar44 * fVar44 + fVar41 * fVar41 +
                                fVar39 * fVar39 + fVar56 * fVar56);
            pfVar6 = (float *)(lVar18 + 0x20 + lVar17 * 0x30);
            fVar32 = *pfVar6;
            fVar40 = pfVar6[1];
            fVar42 = pfVar6[2];
            fVar45 = pfVar6[3];
            lVar18 = param_1[0x2d];
            pfVar6 = (float *)(lVar18 + lVar17 * 0x30);
            *pfVar6 = (*pfVar5 - *pfVar15) * fVar31 + *pfVar15;
            pfVar6[1] = (fVar57 - fVar52) * fVar31 + fVar52;
            pfVar6[2] = (fVar69 - fVar53) * fVar31 + fVar53;
            pfVar6[3] = (fVar67 - fVar54) * fVar31 + fVar54;
            pfVar15 = (float *)(lVar18 + 0x10 + lVar17 * 0x30);
            *pfVar15 = fVar58 * fVar56;
            pfVar15[1] = fVar58 * fVar39;
            pfVar15[2] = fVar58 * fVar41;
            pfVar15[3] = fVar58 * fVar44;
            pfVar15 = (float *)(lVar18 + 0x20 + lVar17 * 0x30);
            *pfVar15 = (fVar55 - fVar48) * fVar31 + fVar32;
            pfVar15[1] = (fVar68 - fVar49) * fVar31 + fVar40;
            pfVar15[2] = (fVar65 - fVar50) * fVar31 + fVar42;
            pfVar15[3] = (fVar66 - fVar51) * fVar31 + fVar45;
            auVar34 = maxps(*(undefined1 (*) [16])(param_1[0x2c] + 0x20 + lVar17 * 0x30),auStack_198
                           );
            *(undefined1 (*) [16])(param_1[0x2c] + 0x20 + lVar17 * 0x30) = auVar34;
            auVar34 = maxps(*(undefined1 (*) [16])(param_1[0x2d] + 0x20 + lVar17 * 0x30),auStack_198
                           );
            *(undefined1 (*) [16])(param_1[0x2d] + 0x20 + lVar17 * 0x30) = auVar34;
            lVar18 = param_1[0x2c];
            lVar8 = param_1[0x2d];
            auVar34 = divps(auVar64,*(undefined1 (*) [16])(lVar18 + 0x20 + lVar17 * 0x30));
            pfVar15 = (float *)(lVar8 + 0x10 + lVar17 * 0x30);
            fVar57 = *pfVar15;
            fVar69 = pfVar15[1];
            fVar67 = pfVar15[2];
            fVar55 = pfVar15[3];
            pfVar15 = (float *)(lVar18 + 0x10 + lVar17 * 0x30);
            fVar56 = pfVar15[3];
            fVar53 = -*pfVar15;
            fVar54 = -pfVar15[1];
            fVar68 = -pfVar15[2];
            pfVar15 = (float *)(lVar8 + 0x20 + lVar17 * 0x30);
            fVar42 = auVar34._0_4_ * *pfVar15;
            fVar45 = auVar34._4_4_ * pfVar15[1];
            fVar58 = auVar34._8_4_ * pfVar15[2];
            fVar59 = auVar34._12_4_ * pfVar15[3];
            pfVar15 = (float *)(lVar18 + lVar17 * 0x30);
            fVar39 = *pfVar15;
            fVar41 = pfVar15[1];
            fVar44 = pfVar15[2];
            fVar52 = pfVar15[3];
            lVar18 = param_1[0x2e];
            lVar25 = lVar17 * 0x40;
            fVar50 = fVar55 * fVar53 + fVar56 * fVar57 + -fVar67 * fVar54 + fVar69 * fVar68;
            fVar51 = fVar67 * fVar53 + fVar56 * fVar69 + fVar55 * fVar54 + -fVar57 * fVar68;
            fVar32 = -fVar69 * fVar53 + fVar56 * fVar67 + fVar57 * fVar54 + fVar55 * fVar68;
            fVar40 = -fVar57 * fVar53 + fVar56 * fVar55 + -fVar69 * fVar54 + -fVar67 * fVar68;
            fVar53 = fVar51 + fVar51;
            fVar54 = fVar32 + fVar32;
            fVar57 = (fVar44 * fVar51 - fVar32 * fVar41) + fVar40 * fVar39;
            fVar69 = (fVar39 * fVar32 - fVar50 * fVar44) + fVar40 * fVar41;
            fVar67 = (fVar41 * fVar50 - fVar51 * fVar39) + fVar40 * fVar44;
            fVar55 = (fVar52 * fVar40 - fVar40 * fVar52) + fVar40 * fVar52;
            fVar56 = (fVar50 + fVar50) * fVar50;
            fVar65 = fVar69 * fVar50 - fVar57 * fVar51;
            fVar66 = fVar67 * fVar51 - fVar69 * fVar32;
            fVar48 = fVar57 * fVar32 - fVar67 * fVar50;
            fVar49 = fVar55 * fVar40 - fVar55 * fVar40;
            fVar68 = (fVar50 + fVar50) * fVar40;
            pfVar15 = (float *)(lVar8 + lVar17 * 0x30);
            fVar57 = *pfVar15;
            fVar69 = pfVar15[1];
            fVar67 = pfVar15[2];
            fVar55 = pfVar15[3];
            pfVar15 = (float *)(lVar18 + lVar25);
            *pfVar15 = ((1.0 - fVar53 * fVar51) - fVar54 * fVar32) * fVar42;
            pfVar15[1] = (fVar54 * fVar40 + fVar53 * fVar50) * fVar45;
            pfVar15[2] = (fVar54 * fVar50 - fVar53 * fVar40) * fVar58;
            pfVar15[3] = fVar59 * 0.0;
            pfVar15 = (float *)(lVar18 + 0x10 + lVar25);
            *pfVar15 = (fVar53 * fVar50 - fVar54 * fVar40) * fVar42;
            pfVar15[1] = ((1.0 - fVar56) - fVar54 * fVar32) * fVar45;
            pfVar15[2] = (fVar68 + fVar54 * fVar51) * fVar58;
            pfVar15[3] = fVar59 * 0.0;
            pfVar15 = (float *)(lVar18 + 0x20 + lVar25);
            *pfVar15 = (fVar53 * fVar40 + fVar54 * fVar50) * fVar42;
            pfVar15[1] = (fVar54 * fVar51 - fVar68) * fVar45;
            pfVar15[2] = ((1.0 - fVar56) - fVar53 * fVar51) * fVar58;
            pfVar15[3] = fVar59 * 0.0;
            pfVar15 = (float *)(lVar18 + 0x30 + lVar25);
            *pfVar15 = fVar57 - (fVar66 + fVar66 + fVar39) * fVar42;
            pfVar15[1] = fVar69 - (fVar48 + fVar48 + fVar41) * fVar45;
            pfVar15[2] = fVar67 - (fVar65 + fVar65 + fVar44) * fVar58;
            pfVar15[3] = fVar55 - (fVar49 + fVar49 + fVar52) * fVar59;
            lVar18 = param_1[0x19];
            lVar8 = param_1[0x2d];
            pfVar15 = (float *)(lVar18 + lVar17 * 0x30);
            fVar57 = *pfVar15;
            fVar69 = pfVar15[1];
            fVar67 = pfVar15[2];
            fVar55 = pfVar15[3];
            pfVar15 = (float *)(lVar8 + 0x10 + lVar17 * 0x30);
            fVar56 = *pfVar15;
            fVar39 = pfVar15[1];
            fVar41 = pfVar15[2];
            fVar44 = pfVar15[3];
            pfVar15 = (float *)(lVar18 + 0x10 + lVar17 * 0x30);
            fVar52 = pfVar15[3];
            fVar53 = -*pfVar15;
            fVar54 = -pfVar15[1];
            fVar68 = -pfVar15[2];
            auVar34 = divps(auVar64,*(undefined1 (*) [16])(lVar18 + 0x20 + lVar17 * 0x30));
            pfVar15 = (float *)(lVar8 + 0x20 + lVar17 * 0x30);
            fVar42 = auVar34._0_4_ * *pfVar15;
            fVar45 = auVar34._4_4_ * pfVar15[1];
            fVar58 = auVar34._8_4_ * pfVar15[2];
            fVar59 = auVar34._12_4_ * pfVar15[3];
            fVar50 = fVar44 * fVar53 + fVar52 * fVar56 + -fVar41 * fVar54 + fVar39 * fVar68;
            fVar51 = fVar41 * fVar53 + fVar52 * fVar39 + fVar44 * fVar54 + -fVar56 * fVar68;
            fVar32 = -fVar39 * fVar53 + fVar52 * fVar41 + fVar56 * fVar54 + fVar44 * fVar68;
            fVar40 = -fVar56 * fVar53 + fVar52 * fVar44 + -fVar39 * fVar54 + -fVar41 * fVar68;
            fVar53 = fVar51 + fVar51;
            fVar54 = fVar32 + fVar32;
            fVar56 = (fVar67 * fVar51 - fVar69 * fVar32) + fVar57 * fVar40;
            fVar39 = (fVar57 * fVar32 - fVar67 * fVar50) + fVar69 * fVar40;
            fVar41 = (fVar69 * fVar50 - fVar57 * fVar51) + fVar67 * fVar40;
            fVar44 = (fVar55 * fVar40 - fVar55 * fVar40) + fVar55 * fVar40;
            fVar52 = (fVar50 + fVar50) * fVar50;
            fVar65 = fVar39 * fVar50 - fVar56 * fVar51;
            fVar66 = fVar41 * fVar51 - fVar39 * fVar32;
            fVar48 = fVar56 * fVar32 - fVar41 * fVar50;
            fVar49 = fVar44 * fVar40 - fVar44 * fVar40;
            fVar68 = (fVar50 + fVar50) * fVar40;
            lVar18 = param_1[0x2f];
            pfVar15 = (float *)(lVar8 + lVar17 * 0x30);
            fVar56 = *pfVar15;
            fVar39 = pfVar15[1];
            fVar41 = pfVar15[2];
            fVar44 = pfVar15[3];
            pfVar15 = (float *)(lVar18 + lVar25);
            *pfVar15 = ((1.0 - fVar53 * fVar51) - fVar54 * fVar32) * fVar42;
            pfVar15[1] = (fVar54 * fVar40 + fVar53 * fVar50) * fVar45;
            pfVar15[2] = (fVar54 * fVar50 - fVar53 * fVar40) * fVar58;
            pfVar15[3] = fVar59 * 0.0;
            auVar46._0_4_ = (fVar53 * fVar50 - fVar54 * fVar40) * fVar42;
            auVar46._4_4_ = ((1.0 - fVar52) - fVar54 * fVar32) * fVar45;
            auVar46._8_4_ = (fVar68 + fVar54 * fVar51) * fVar58;
            auVar46._12_4_ = fVar59 * 0.0;
            auVar35._0_4_ = fVar56 - (fVar66 + fVar66 + fVar57) * fVar42;
            auVar35._4_4_ = fVar39 - (fVar48 + fVar48 + fVar69) * fVar45;
            auVar35._8_4_ = fVar41 - (fVar65 + fVar65 + fVar67) * fVar58;
            auVar35._12_4_ = fVar44 - (fVar49 + fVar49 + fVar55) * fVar59;
            *(undefined1 (*) [16])(lVar18 + 0x10 + lVar25) = auVar46;
            pfVar15 = (float *)(lVar18 + 0x20 + lVar25);
            *pfVar15 = (fVar53 * fVar40 + fVar54 * fVar50) * fVar42;
            pfVar15[1] = (fVar54 * fVar51 - fVar68) * fVar45;
            pfVar15[2] = ((1.0 - fVar52) - fVar53 * fVar51) * fVar58;
            pfVar15[3] = fVar59 * 0.0;
            *(undefined1 (*) [16])(lVar18 + 0x30 + lVar25) = auVar35;
          }
          uVar24 = (int)uVar16 + 1;
          uVar20 = uVar20 + 2;
          uVar16 = (ulonglong)uVar24;
          uVar26 = uVar26 + 0x30;
          fVar69 = fStack_1d4;
          fVar67 = fStack_1a8;
          fVar55 = fStack_1a4;
          fVar56 = fStack_1a0;
          fVar57 = fStack_19c;
        } while ((int)uVar24 < (int)*(short *)((longlong)param_1 + 0xfa));
      }
      auVar64 = _DAT_142fa62f0;
      uVar20 = uVar21;
      uVar16 = uVar21;
      if (0 < *(short *)((longlong)param_1 + 0xfe)) {
        do {
          lVar19 = param_1[0x30];
          puVar3 = (undefined8 *)(lVar19 + 0x50 + uVar20);
          uVar33 = puVar3[1];
          sVar7 = *(short *)(lVar19 + 0x1a0 + uVar20);
          lVar17 = (longlong)sVar7;
          pfVar15 = (float *)(lVar19 + 0x10 + uVar20);
          fVar57 = *pfVar15;
          fVar69 = pfVar15[1];
          fVar67 = pfVar15[2];
          fVar55 = pfVar15[3];
          pfVar15 = (float *)(lVar19 + uVar20);
          fVar56 = *pfVar15;
          fVar31 = pfVar15[1];
          fVar39 = pfVar15[2];
          fVar41 = pfVar15[3];
          puVar4 = (undefined8 *)(lVar19 + 0x60 + uVar20);
          uVar43 = *puVar4;
          uVar10 = puVar4[1];
          puVar4 = (undefined8 *)(lVar19 + 0x20 + uVar20);
          *puVar4 = *puVar3;
          puVar4[1] = uVar33;
          puVar3 = (undefined8 *)(lVar19 + 0x70 + uVar20);
          uVar33 = *puVar3;
          uVar11 = puVar3[1];
          puVar3 = (undefined8 *)(lVar19 + 0x30 + uVar20);
          *puVar3 = uVar43;
          puVar3[1] = uVar10;
          puVar3 = (undefined8 *)(lVar19 + 0xd0 + uVar20);
          uVar43 = *puVar3;
          uVar10 = puVar3[1];
          puVar3 = (undefined8 *)(lVar19 + 0x40 + uVar20);
          *puVar3 = uVar33;
          puVar3[1] = uVar11;
          puVar3 = (undefined8 *)(lVar19 + 0xc0 + uVar20);
          uVar33 = puVar3[1];
          puVar4 = (undefined8 *)(lVar19 + 0x80 + uVar20);
          *puVar4 = *puVar3;
          puVar4[1] = uVar33;
          puVar3 = (undefined8 *)(lVar19 + 0xe0 + uVar20);
          uVar33 = *puVar3;
          uVar11 = puVar3[1];
          puVar3 = (undefined8 *)(lVar19 + 0x90 + uVar20);
          *puVar3 = uVar43;
          puVar3[1] = uVar10;
          puVar3 = (undefined8 *)(lVar19 + 0xf0 + uVar20);
          uVar43 = *puVar3;
          uVar10 = puVar3[1];
          puVar3 = (undefined8 *)(lVar19 + 0xa0 + uVar20);
          *puVar3 = uVar33;
          puVar3[1] = uVar11;
          puVar3 = (undefined8 *)(lVar19 + 0xb0 + uVar20);
          *puVar3 = uVar43;
          puVar3[1] = uVar10;
          fVar44 = 1.0;
          fVar52 = 1.0;
          fVar53 = 1.0;
          fVar54 = 1.0;
          if (sVar7 != -1) {
            lVar18 = param_1[0x2d];
            pfVar15 = (float *)(lVar18 + 0x10 + lVar17 * 0x30);
            fVar68 = *pfVar15;
            fVar65 = pfVar15[1];
            fVar66 = pfVar15[2];
            fVar48 = pfVar15[3];
            pfVar15 = (float *)(lVar18 + 0x20 + lVar17 * 0x30);
            fVar56 = fVar56 * *pfVar15;
            fVar31 = fVar31 * pfVar15[1];
            fVar39 = fVar39 * pfVar15[2];
            fVar41 = fVar41 * pfVar15[3];
            pfVar15 = (float *)(lVar18 + 0x20 + lVar17 * 0x30);
            fVar44 = *pfVar15 * 1.0;
            fVar52 = pfVar15[1] * 1.0;
            fVar53 = pfVar15[2] * 1.0;
            fVar54 = pfVar15[3] * 1.0;
            fVar49 = fVar48 * fVar56 + (fVar39 * fVar65 - fVar66 * fVar31);
            fVar50 = fVar48 * fVar31 + (fVar56 * fVar66 - fVar68 * fVar39);
            fVar51 = fVar48 * fVar39 + (fVar31 * fVar68 - fVar65 * fVar56);
            fVar32 = fVar48 * fVar41 + (fVar41 * fVar48 - fVar48 * fVar41);
            fVar45 = fVar50 * fVar68 - fVar49 * fVar65;
            fVar58 = fVar51 * fVar65 - fVar50 * fVar66;
            fVar59 = fVar49 * fVar66 - fVar51 * fVar68;
            fVar60 = fVar32 * fVar48 - fVar32 * fVar48;
            fVar32 = fVar66 * fVar57;
            fVar40 = -fVar65 * fVar57;
            fVar42 = -fVar68 * fVar57;
            fVar49 = fVar68 * fVar69;
            fVar50 = -fVar65 * fVar69;
            fVar51 = -fVar66 * fVar67;
            pfVar15 = (float *)(lVar18 + lVar17 * 0x30);
            fVar56 = fVar58 + fVar58 + fVar56 + *pfVar15;
            fVar31 = fVar59 + fVar59 + fVar31 + pfVar15[1];
            fVar39 = fVar45 + fVar45 + fVar39 + pfVar15[2];
            fVar41 = fVar60 + fVar60 + fVar41 + pfVar15[3];
            fVar57 = fVar48 * fVar57 + fVar55 * fVar68 + -fVar66 * fVar69 + fVar65 * fVar67;
            fVar69 = fVar32 + fVar55 * fVar65 + fVar48 * fVar69 + -fVar68 * fVar67;
            fVar67 = fVar40 + fVar55 * fVar66 + fVar49 + fVar48 * fVar67;
            fVar55 = fVar42 + fVar55 * fVar48 + fVar50 + fVar51;
          }
          pfVar15 = (float *)(lVar19 + 0x50 + uVar20);
          *pfVar15 = fVar56;
          pfVar15[1] = fVar31;
          pfVar15[2] = fVar39;
          pfVar15[3] = fVar41;
          pfVar15 = (float *)(lVar19 + 0x60 + uVar20);
          *pfVar15 = fVar57;
          pfVar15[1] = fVar69;
          pfVar15[2] = fVar67;
          pfVar15[3] = fVar55;
          pfVar15 = (float *)(lVar19 + 0x70 + uVar20);
          *pfVar15 = fVar44;
          pfVar15[1] = fVar52;
          pfVar15[2] = fVar53;
          pfVar15[3] = fVar54;
          fVar65 = fVar69 + fVar69;
          fVar66 = fVar67 + fVar67;
          fVar68 = (fVar57 + fVar57) * fVar57;
          fVar48 = (fVar57 + fVar57) * fVar55;
          pfVar15 = (float *)(lVar19 + 0xc0 + uVar20);
          *pfVar15 = ((1.0 - fVar65 * fVar69) - fVar66 * fVar67) * fVar44;
          pfVar15[1] = (fVar66 * fVar55 + fVar65 * fVar57) * fVar52;
          pfVar15[2] = (fVar66 * fVar57 - fVar65 * fVar55) * fVar53;
          pfVar15[3] = fVar54 * 0.0;
          pfVar15 = (float *)(lVar19 + 0xd0 + uVar20);
          *pfVar15 = (fVar65 * fVar57 - fVar66 * fVar55) * fVar44;
          pfVar15[1] = ((1.0 - fVar68) - fVar66 * fVar67) * fVar52;
          pfVar15[2] = (fVar48 + fVar66 * fVar69) * fVar53;
          pfVar15[3] = fVar54 * 0.0;
          pfVar15 = (float *)(lVar19 + 0xe0 + uVar20);
          *pfVar15 = (fVar65 * fVar55 + fVar66 * fVar57) * fVar44;
          pfVar15[1] = (fVar66 * fVar69 - fVar48) * fVar52;
          pfVar15[2] = ((1.0 - fVar68) - fVar65 * fVar69) * fVar53;
          pfVar15[3] = fVar54 * 0.0;
          pfVar15 = (float *)(lVar19 + 0xf0 + uVar20);
          *pfVar15 = fVar56;
          pfVar15[1] = fVar31;
          pfVar15[2] = fVar39;
          pfVar15[3] = fVar41;
          pfVar15 = (float *)(lVar19 + 0xc0 + uVar20);
          fVar57 = *pfVar15;
          fVar69 = pfVar15[1];
          fVar67 = pfVar15[2];
          pfVar15 = (float *)(lVar19 + 0xd0 + uVar20);
          fVar55 = *pfVar15;
          fVar56 = pfVar15[1];
          fVar31 = pfVar15[2];
          pfVar15 = (float *)(lVar19 + 0xe0 + uVar20);
          fVar39 = *pfVar15;
          fVar41 = pfVar15[1];
          fVar44 = pfVar15[2];
          fVar66 = fVar55 * fVar41 - fVar39 * fVar56;
          fVar68 = fVar56 * fVar44 - fVar41 * fVar31;
          fVar65 = fVar31 * fVar39 - fVar44 * fVar55;
          fVar54 = fVar68 * fVar57 + fVar65 * fVar69 + fVar66 * fVar67;
          auVar9._4_4_ = fVar54;
          auVar9._0_4_ = fVar54;
          auVar9._8_4_ = fVar54;
          auVar9._12_4_ = fVar54;
          auVar34 = divps(auVar64,auVar9);
          uVar24 = (int)uVar16 + 1;
          fVar52 = (float)(auVar34._0_4_ & -(uint)(1.17549435e-35 < ABS(fVar54)));
          fVar53 = (float)(auVar34._4_4_ & -(uint)(1.17549435e-35 < ABS(fVar54)));
          fVar54 = (float)(auVar34._8_4_ & -(uint)(1.17549435e-35 < ABS(fVar54)));
          fVar48 = (fVar41 * fVar67 - fVar69 * fVar44) * fVar52;
          fVar44 = (fVar44 * fVar57 - fVar67 * fVar39) * fVar53;
          fVar39 = (fVar39 * fVar69 - fVar57 * fVar41) * fVar54;
          fVar68 = fVar52 * fVar68;
          fVar65 = fVar53 * fVar65;
          fVar66 = fVar54 * fVar66;
          fVar52 = (fVar69 * fVar31 - fVar56 * fVar67) * fVar52;
          fVar53 = (fVar67 * fVar55 - fVar31 * fVar57) * fVar53;
          fVar54 = (fVar57 * fVar56 - fVar55 * fVar69) * fVar54;
          pfVar15 = (float *)(lVar19 + 0xf0 + uVar20);
          fVar57 = *pfVar15;
          fVar69 = pfVar15[1];
          fVar67 = pfVar15[2];
          pfVar15 = (float *)(lVar19 + 0x100 + uVar20);
          *pfVar15 = fVar68;
          pfVar15[1] = fVar48;
          pfVar15[2] = fVar52;
          pfVar15[3] = 0.0;
          pfVar15 = (float *)(lVar19 + 0x110 + uVar20);
          *pfVar15 = fVar65;
          pfVar15[1] = fVar44;
          pfVar15[2] = fVar53;
          pfVar15[3] = 0.0;
          pfVar15 = (float *)(lVar19 + 0x120 + uVar20);
          *pfVar15 = fVar66;
          pfVar15[1] = fVar39;
          pfVar15[2] = fVar54;
          pfVar15[3] = 0.0;
          pfVar15 = (float *)(lVar19 + 0x130 + uVar20);
          *pfVar15 = -(fVar69 * fVar65 + fVar57 * fVar68 + fVar67 * fVar66);
          pfVar15[1] = -(fVar69 * fVar44 + fVar57 * fVar48 + fVar67 * fVar39);
          pfVar15[2] = -(fVar69 * fVar53 + fVar57 * fVar52 + fVar67 * fVar54);
          pfVar15[3] = -(fVar69 * 0.0 + fVar57 * 0.0 + fVar67 * 0.0);
          uVar20 = uVar20 + 0x1b0;
          uVar16 = (ulonglong)uVar24;
          fVar69 = fStack_1d4;
          fVar67 = fStack_1a8;
          fVar55 = fStack_1a4;
          fVar56 = fStack_1a0;
          fVar57 = fStack_19c;
        } while ((int)uVar24 < (int)*(short *)((longlong)param_1 + 0xfe));
      }
      uVar20 = uVar21;
      if (0 < (short)param_1[0x20]) {
        do {
          lVar19 = param_1[0x31];
          puVar3 = (undefined8 *)(lVar19 + 0x30 + uVar21);
          uVar33 = puVar3[1];
          sVar7 = *(short *)(lVar19 + 0x88 + uVar21);
          lVar17 = (longlong)sVar7;
          puVar4 = (undefined8 *)(lVar19 + 0x40 + uVar21);
          uVar43 = *puVar4;
          uVar10 = puVar4[1];
          *(undefined8 *)(lVar19 + uVar21) = *puVar3;
          ((undefined8 *)(lVar19 + uVar21))[1] = uVar33;
          puVar3 = (undefined8 *)(lVar19 + 0x50 + uVar21);
          uVar33 = *puVar3;
          uVar11 = puVar3[1];
          puVar3 = (undefined8 *)(lVar19 + 0x10 + uVar21);
          *puVar3 = uVar43;
          puVar3[1] = uVar10;
          puVar3 = (undefined8 *)(lVar19 + 0x20 + uVar21);
          *puVar3 = uVar33;
          puVar3[1] = uVar11;
          if (sVar7 == -1) {
            puVar3 = (undefined8 *)(lVar19 + 0x30 + uVar21);
            *puVar3 = 0;
            puVar3[1] = 0;
            *(undefined1 (*) [16])(lVar19 + 0x40 + uVar21) = _DAT_14349abd0;
            puVar3 = (undefined8 *)(lVar19 + 0x50 + uVar21);
            *puVar3 = 0x3f8000003f800000;
            puVar3[1] = 0x3f8000003f800000;
          }
          else {
            lVar18 = param_1[0x2d];
            puVar3 = (undefined8 *)(lVar18 + lVar17 * 0x30);
            uVar33 = puVar3[1];
            auVar64 = *(undefined1 (*) [16])(lVar18 + 0x10 + lVar17 * 0x30);
            puVar4 = (undefined8 *)(lVar18 + 0x20 + lVar17 * 0x30);
            uVar43 = *puVar4;
            uVar10 = puVar4[1];
            puVar4 = (undefined8 *)(lVar19 + 0x30 + uVar21);
            *puVar4 = *puVar3;
            puVar4[1] = uVar33;
            *(undefined1 (*) [16])(lVar19 + 0x40 + uVar21) = auVar64;
            puVar3 = (undefined8 *)(lVar19 + 0x50 + uVar21);
            *puVar3 = uVar43;
            puVar3[1] = uVar10;
          }
          uVar24 = (int)uVar20 + 1;
          uVar21 = uVar21 + 0x90;
          uVar20 = (ulonglong)uVar24;
        } while ((int)uVar24 < (int)(short)param_1[0x20]);
      }
      uVar21 = (ulonglong)*(short *)((longlong)param_1 + 0xea);
      if (*(short *)((longlong)param_1 + 0xea) < *(short *)((longlong)param_1 + 0xe4)) {
        lVar19 = uVar21 << 4;
        do {
          lVar17 = param_1[0x23];
          uVar24 = (int)uVar21 + 1;
          uVar21 = (ulonglong)uVar24;
          uVar33 = ((undefined8 *)(lVar19 + param_1[0x22]))[1];
          *(undefined8 *)(lVar19 + lVar17) = *(undefined8 *)(lVar19 + param_1[0x22]);
          ((undefined8 *)(lVar19 + lVar17))[1] = uVar33;
          lVar19 = lVar19 + 0x10;
        } while ((int)uVar24 < (int)*(short *)((longlong)param_1 + 0xe4));
      }
      uVar13 = FUN_142ceb9c0(param_1,afStack_158);
      uVar21 = (ulonglong)*(short *)((longlong)param_1 + 0xea);
      if (*(short *)((longlong)param_1 + 0xea) < *(short *)((longlong)param_1 + 0xe4)) {
        lVar19 = uVar21 * 4;
        lVar17 = uVar21 << 4;
        do {
          if (*(float *)(lVar19 + param_1[2]) != 0.0) {
            auVar64 = *(undefined1 (*) [16])(lVar17 + param_1[0x22]);
            *(undefined1 (*) [16])(lVar17 + param_1[0x24]) = auVar64;
            pfVar15 = (float *)(lVar17 + param_1[0x25]);
            fVar69 = pfVar15[1];
            fVar31 = pfVar15[2];
            fVar39 = pfVar15[3];
            pfVar5 = (float *)(lVar17 + param_1[0x25]);
            *pfVar5 = *pfVar15 * fStack_168;
            pfVar5[1] = fVar69 * fStack_164;
            pfVar5[2] = fVar31 * fStack_160;
            pfVar5[3] = fVar39 * fStack_15c;
            pfVar15 = (float *)(lVar17 + param_1[0x25]);
            fVar69 = pfVar15[1];
            fVar31 = pfVar15[2];
            fVar39 = pfVar15[3];
            pfVar5 = (float *)(lVar17 + param_1[0x25]);
            *pfVar5 = *pfVar15 + fVar67;
            pfVar5[1] = fVar69 + fVar55;
            pfVar5[2] = fVar31 + fVar56;
            pfVar5[3] = fVar39 + fVar57;
            pfVar15 = (float *)(lVar17 + param_1[0x25]);
            fVar69 = pfVar15[1];
            fVar31 = pfVar15[2];
            fVar39 = pfVar15[3];
            pfVar5 = (float *)(lVar17 + param_1[0x22]);
            *pfVar5 = *pfVar15 * fStack_178 + auVar64._0_4_;
            pfVar5[1] = fVar69 * fStack_174 + auVar64._4_4_;
            pfVar5[2] = fVar31 * fStack_170 + auVar64._8_4_;
            pfVar5[3] = fVar39 * fStack_16c + auVar64._12_4_;
          }
          uVar24 = (int)uVar21 + 1;
          uVar21 = (ulonglong)uVar24;
          lVar19 = lVar19 + 4;
          lVar17 = lVar17 + 0x10;
          fVar69 = fStack_1d4;
        } while ((int)uVar24 < (int)*(short *)((longlong)param_1 + 0xe4));
      }
      if (bVar12) {
        FUN_142ce0540(param_1);
        FUN_142ce1f20(param_1);
      }
      fVar41 = fStack_1c0;
      fVar39 = fStack_1c4;
      fVar31 = fStack_1c8;
      iVar23 = 0;
      if (0 < *(int *)((longlong)param_1 + 0x294)) {
        do {
          FUN_142ce6300(param_1,param_1[0x13],*(undefined2 *)((longlong)param_1 + 0xec),fVar31);
          if (*(int *)((longlong)param_1 + 0x2ac) == 0) {
            FUN_142ce6300(param_1,param_1[0x14],*(undefined2 *)((longlong)param_1 + 0xee),fVar69);
          }
          else if (*(int *)((longlong)param_1 + 0x2ac) == 1) {
            FUN_142ce4ae0(param_1);
          }
          FUN_142ce6300(param_1,param_1[0x15],(short)param_1[0x1e],fVar39);
          FUN_142ce6300(param_1,param_1[0x16],*(undefined2 *)((longlong)param_1 + 0xf2),fVar41);
          iVar23 = iVar23 + 1;
          fVar67 = fStack_1a8;
          fVar55 = fStack_1a4;
          fVar56 = fStack_1a0;
          fVar57 = fStack_19c;
        } while (iVar23 < *(int *)((longlong)param_1 + 0x294));
      }
      FUN_142ce4980(param_1);
      FUN_142ce82e0(param_1);
      FUN_142ce67a0(param_1,uVar13);
      fStack_1d0 = fVar30 + *(float *)(param_1 + 0x68);
      uVar21 = (ulonglong)*(short *)((longlong)param_1 + 0xea);
      iVar23 = (int)*(short *)((longlong)param_1 + 0xe4);
      if (*(short *)((longlong)param_1 + 0xea) < iVar23) {
        lVar19 = uVar21 * 4;
        lVar17 = uVar21 << 4;
        do {
          if (*(float *)(lVar19 + param_1[2]) != 0.0) {
            pfVar15 = (float *)(param_1[0x22] + lVar17);
            fVar57 = *pfVar15;
            fVar69 = pfVar15[1];
            fVar67 = pfVar15[2];
            fVar55 = pfVar15[3];
            auVar64._4_4_ = -(uint)((float)((uint)fVar69 & 0x7f800000) == INFINITY);
            auVar64._0_4_ = -(uint)((float)((uint)fVar57 & 0x7f800000) == INFINITY);
            auVar64._8_4_ = -(uint)((float)((uint)fVar67 & 0x7f800000) == INFINITY);
            auVar64._12_4_ = -(uint)((float)((uint)fVar55 & 0x7f800000) == INFINITY);
            uVar24 = movmskps((int)param_1[2],auVar64);
            if ((uVar24 & 7) == 0) {
              fVar56 = fVar57 * fVar57 + fVar69 * fVar69 + fVar67 * fVar67;
              auVar36._4_4_ = -(uint)(1e+10 < fVar56);
              auVar36._0_4_ = -(uint)(1e+10 < fVar56);
              auVar36._8_4_ = -(uint)(1e+10 < fVar56);
              auVar36._12_4_ = -(uint)(1e+10 < fVar56);
              iVar23 = movmskps(uVar24,auVar36);
              if (iVar23 == 0xf) goto LAB_142ce3c64;
            }
            else {
LAB_142ce3c64:
              fVar57 = *(float *)(param_1 + 0x3e);
              fVar69 = *(float *)((longlong)param_1 + 500);
              fVar67 = *(float *)(param_1 + 0x3f);
              fVar55 = *(float *)((longlong)param_1 + 0x1fc);
              pfVar15 = (float *)(lVar17 + *param_1);
              fVar41 = *pfVar15 * *(float *)(param_1 + 0x40);
              fVar44 = pfVar15[1] * *(float *)((longlong)param_1 + 0x204);
              fVar52 = pfVar15[2] * *(float *)(param_1 + 0x41);
              fVar53 = pfVar15[3] * *(float *)((longlong)param_1 + 0x20c);
              fVar56 = fVar55 * fVar41 + (fVar52 * fVar69 - fVar67 * fVar44);
              fVar30 = fVar55 * fVar44 + (fVar41 * fVar67 - fVar57 * fVar52);
              fVar31 = fVar55 * fVar52 + (fVar44 * fVar57 - fVar69 * fVar41);
              fVar39 = fVar55 * fVar53 + (fVar53 * fVar55 - fVar55 * fVar53);
              fVar54 = fVar30 * fVar57 - fVar56 * fVar69;
              fVar69 = fVar31 * fVar69 - fVar30 * fVar67;
              fVar67 = fVar56 * fVar67 - fVar31 * fVar57;
              fVar55 = fVar39 * fVar55 - fVar39 * fVar55;
              fVar57 = fVar69 + fVar69 + fVar41 + *(float *)(param_1 + 0x3c);
              fVar69 = fVar67 + fVar67 + fVar44 + *(float *)((longlong)param_1 + 0x1e4);
              fVar67 = fVar54 + fVar54 + fVar52 + *(float *)(param_1 + 0x3d);
              fVar55 = fVar55 + fVar55 + fVar53 + *(float *)((longlong)param_1 + 0x1ec);
              pfVar15 = (float *)(param_1[0x22] + lVar17);
              *pfVar15 = fVar57;
              pfVar15[1] = fVar69;
              pfVar15[2] = fVar67;
              pfVar15[3] = fVar55;
            }
            pfVar15 = (float *)(param_1[0x24] + lVar17);
            fVar56 = pfVar15[1];
            fVar30 = pfVar15[2];
            fVar31 = pfVar15[3];
            pfVar5 = (float *)(lVar17 + param_1[0x25]);
            *pfVar5 = (fVar57 - *pfVar15) * (float)auStack_188._0_4_;
            pfVar5[1] = (fVar69 - fVar56) * (float)auStack_188._4_4_;
            pfVar5[2] = (fVar67 - fVar30) * fStack_180;
            pfVar5[3] = (fVar55 - fVar31) * fStack_17c;
            pfVar15 = (float *)(lVar17 + param_1[0x25]);
            fVar56 = *pfVar15 * *pfVar15 + pfVar15[1] * pfVar15[1] + pfVar15[2] * pfVar15[2];
            auVar37._4_4_ = -(uint)(0.0025000002 < fVar56);
            auVar37._0_4_ = -(uint)(0.0025000002 < fVar56);
            auVar37._8_4_ = -(uint)(0.0025000002 < fVar56);
            auVar37._12_4_ = -(uint)(0.0025000002 < fVar56);
            iVar23 = movmskps((int)param_1[0x25],auVar37);
            if (iVar23 == 0xf) {
              fStack_1d0 = 0.0;
            }
            pfVar15 = (float *)(lVar17 + param_1[0x22]);
            *pfVar15 = fVar57;
            pfVar15[1] = fVar69;
            pfVar15[2] = fVar67;
            pfVar15[3] = fVar55;
          }
          iVar23 = (int)*(short *)((longlong)param_1 + 0xe4);
          uVar24 = (int)uVar21 + 1;
          uVar21 = (ulonglong)uVar24;
          lVar19 = lVar19 + 4;
          lVar17 = lVar17 + 0x10;
          fVar69 = fStack_1d4;
          fVar67 = fStack_1a8;
          fVar55 = fStack_1a4;
          fVar56 = fStack_1a0;
          fVar57 = fStack_19c;
        } while ((int)uVar24 < iVar23);
      }
    } while ((fStack_1d0 < 0.5) &&
            (uVar24 = (int)uVar22 + 1, uVar22 = (ulonglong)uVar24, lVar19 = lStack_1b8,
            (int)uVar24 < (int)param_2[2]));
  }
  fVar57 = fStack_1cc;
  if (fStack_1cc < 0.0) {
    fVar57 = *(float *)(param_1 + 0x5d);
  }
  auVar38._4_4_ = fVar57;
  auVar38._0_4_ = fVar57;
  auVar38._8_4_ = fVar57;
  auVar38._12_4_ = fVar57;
  auVar64 = minps(auVar38,_DAT_14306ad20);
  auVar64 = maxps(_DAT_142f84a00,auVar64);
  auVar47._4_4_ = -(uint)(DAT_142f84a00._4_4_ < auVar64._4_4_);
  auVar47._0_4_ = -(uint)((float)DAT_142f84a00 < auVar64._0_4_);
  auVar47._8_4_ = -(uint)(DAT_142f84a00._8_4_ < auVar64._8_4_);
  auVar47._12_4_ = -(uint)(DAT_142f84a00._12_4_ < auVar64._12_4_);
  iVar14 = movmskps(iVar23,auVar47);
  if (iVar14 == 0xf) {
    FUN_142ce0540(param_1);
  }
  _auStack_188 = auVar64;
  FUN_142cea7a0(param_1,auStack_188);
  *(undefined4 *)(param_1 + 0x6a) = 0x3f800000;
  return uVar22;
}

