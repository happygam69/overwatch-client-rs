
void FUN_142cf71d0(undefined8 *param_1,float *param_2,longlong *param_3,undefined8 *param_4,
                  longlong *param_5,undefined8 *param_6,char param_7,float *param_8)

{
  float *pfVar1;
  float *pfVar2;
  byte bVar3;
  byte bVar4;
  byte bVar5;
  byte bVar6;
  byte bVar7;
  byte bVar8;
  undefined1 auVar9 [16];
  undefined8 uVar10;
  int iVar11;
  uint uVar12;
  uint uVar13;
  uint uVar14;
  uint uVar15;
  uint uVar16;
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
  
  param_1[1] = param_5;
  *param_1 = param_3;
  uVar10 = param_4[1];
  param_1[2] = *param_4;
  param_1[3] = uVar10;
  uVar10 = param_4[3];
  param_1[4] = param_4[2];
  param_1[5] = uVar10;
  uVar10 = param_4[5];
  param_1[6] = param_4[4];
  param_1[7] = uVar10;
  uVar10 = param_4[7];
  param_1[8] = param_4[6];
  param_1[9] = uVar10;
  uVar10 = param_4[9];
  param_1[10] = param_4[8];
  param_1[0xb] = uVar10;
  uVar10 = param_4[0xb];
  param_1[0xc] = param_4[10];
  param_1[0xd] = uVar10;
  uVar10 = param_6[1];
  param_1[0xe] = *param_6;
  param_1[0xf] = uVar10;
  uVar10 = param_6[3];
  param_1[0x10] = param_6[2];
  param_1[0x11] = uVar10;
  uVar10 = param_6[5];
  param_1[0x12] = param_6[4];
  param_1[0x13] = uVar10;
  uVar10 = param_6[7];
  param_1[0x14] = param_6[6];
  param_1[0x15] = uVar10;
  uVar10 = param_6[9];
  param_1[0x16] = param_6[8];
  param_1[0x17] = uVar10;
  uVar10 = param_6[0xb];
  param_1[0x18] = param_6[10];
  param_1[0x19] = uVar10;
  bVar3 = *(byte *)(param_2 + 0xd);
  if (bVar3 == 0xff) {
    iVar11 = 0;
  }
  else {
    if (*(char *)((longlong)param_2 + 0x35) == -1) {
      *(undefined4 *)(param_1 + 0x1a) = 0;
      uVar10 = *(undefined8 *)(param_2 + 10);
      param_1[0x1e] = *(undefined8 *)(param_2 + 8);
      param_1[0x1f] = uVar10;
      return;
    }
    if (*(char *)((longlong)param_2 + 0x36) == -1) {
      iVar11 = 2;
    }
    else {
      iVar11 = 3;
      if (*(char *)((longlong)param_2 + 0x37) != -1) {
        iVar11 = 4;
      }
    }
  }
  fVar33 = *(float *)(param_1 + 10);
  fVar35 = *(float *)((longlong)param_1 + 0x54);
  fVar36 = *(float *)(param_1 + 0xb);
  fVar37 = *(float *)((longlong)param_1 + 0x5c);
  fVar20 = *(float *)(param_1 + 4);
  fVar24 = *(float *)((longlong)param_1 + 0x24);
  fVar28 = *(float *)(param_1 + 5);
  fVar34 = *(float *)((longlong)param_1 + 0x2c);
  fVar21 = *param_8;
  fVar25 = param_8[1];
  fVar29 = param_8[2];
  fVar41 = param_8[3];
  fVar17 = fVar35 * fVar24 + fVar33 * fVar20;
  fVar18 = fVar33 * fVar20 + fVar35 * fVar24;
  fVar22 = fVar37 * fVar34 + fVar36 * fVar28;
  fVar26 = fVar36 * fVar28 + fVar37 * fVar34;
  uVar13 = -(uint)(0.0 < fVar22 + fVar17);
  uVar14 = -(uint)(0.0 < fVar26 + fVar18);
  uVar15 = -(uint)(0.0 < fVar17 + fVar22);
  uVar16 = -(uint)(0.0 < fVar18 + fVar26);
  fVar33 = ((float)(~uVar13 & (uint)-fVar20 | (uint)fVar20 & uVar13) - fVar33) * fVar21 + fVar33;
  fVar35 = ((float)(~uVar14 & (uint)-fVar24 | (uint)fVar24 & uVar14) - fVar35) * fVar25 + fVar35;
  fVar36 = ((float)(~uVar15 & (uint)-fVar28 | (uint)fVar28 & uVar15) - fVar36) * fVar29 + fVar36;
  fVar37 = ((float)(~uVar16 & (uint)-fVar34 | (uint)fVar34 & uVar16) - fVar37) * fVar41 + fVar37;
  fVar20 = *(float *)(param_1 + 6);
  fVar24 = *(float *)((longlong)param_1 + 0x34);
  fVar28 = *(float *)(param_1 + 7);
  fVar34 = *(float *)((longlong)param_1 + 0x3c);
  fVar45 = 1.0 / SQRT(fVar37 * fVar37 + fVar36 * fVar36 + fVar35 * fVar35 + fVar33 * fVar33);
  fVar33 = fVar45 * fVar33;
  fVar35 = fVar45 * fVar35;
  fVar36 = fVar45 * fVar36;
  fVar45 = fVar45 * fVar37;
  fVar37 = (fVar28 * fVar35 - fVar24 * fVar36) + fVar20 * fVar45;
  fVar17 = (fVar20 * fVar36 - fVar28 * fVar33) + fVar24 * fVar45;
  fVar18 = (fVar24 * fVar33 - fVar20 * fVar35) + fVar28 * fVar45;
  fVar22 = (fVar34 * fVar45 - fVar34 * fVar45) + fVar34 * fVar45;
  fVar26 = fVar17 * fVar33 - fVar37 * fVar35;
  fVar17 = fVar18 * fVar35 - fVar17 * fVar36;
  fVar37 = fVar37 * fVar36 - fVar18 * fVar33;
  fVar18 = fVar22 * fVar45 - fVar22 * fVar45;
  fVar47 = ((*(float *)(param_1 + 2) - *(float *)(param_1 + 8)) * fVar21 + *(float *)(param_1 + 8))
           - (fVar17 + fVar17 + fVar20);
  fVar48 = ((*(float *)((longlong)param_1 + 0x14) - *(float *)((longlong)param_1 + 0x44)) * fVar25 +
           *(float *)((longlong)param_1 + 0x44)) - (fVar37 + fVar37 + fVar24);
  fVar49 = ((*(float *)(param_1 + 3) - *(float *)(param_1 + 9)) * fVar29 + *(float *)(param_1 + 9))
           - (fVar26 + fVar26 + fVar28);
  fVar50 = ((*(float *)((longlong)param_1 + 0x1c) - *(float *)((longlong)param_1 + 0x4c)) * fVar41 +
           *(float *)((longlong)param_1 + 0x4c)) - (fVar18 + fVar18 + fVar34);
  fVar37 = *(float *)(param_1 + 0x10);
  fVar20 = *(float *)((longlong)param_1 + 0x84);
  fVar24 = *(float *)(param_1 + 0x11);
  fVar28 = *(float *)((longlong)param_1 + 0x8c);
  fVar34 = *(float *)(param_1 + 0x16);
  fVar17 = *(float *)((longlong)param_1 + 0xb4);
  fVar18 = *(float *)(param_1 + 0x17);
  fVar22 = *(float *)((longlong)param_1 + 0xbc);
  fVar26 = fVar17 * fVar20 + fVar34 * fVar37;
  fVar19 = fVar34 * fVar37 + fVar17 * fVar20;
  fVar23 = fVar22 * fVar28 + fVar18 * fVar24;
  fVar27 = fVar18 * fVar24 + fVar22 * fVar28;
  uVar13 = -(uint)(0.0 < fVar23 + fVar26);
  uVar14 = -(uint)(0.0 < fVar27 + fVar19);
  uVar15 = -(uint)(0.0 < fVar26 + fVar23);
  uVar16 = -(uint)(0.0 < fVar19 + fVar27);
  fVar34 = ((float)(~uVar13 & (uint)-fVar37 | (uint)fVar37 & uVar13) - fVar34) * fVar21 + fVar34;
  fVar17 = ((float)(~uVar14 & (uint)-fVar20 | (uint)fVar20 & uVar14) - fVar17) * fVar25 + fVar17;
  fVar18 = ((float)(~uVar15 & (uint)-fVar24 | (uint)fVar24 & uVar15) - fVar18) * fVar29 + fVar18;
  fVar22 = ((float)(~uVar16 & (uint)-fVar28 | (uint)fVar28 & uVar16) - fVar22) * fVar41 + fVar22;
  fVar37 = *(float *)(param_1 + 0x12);
  fVar20 = *(float *)((longlong)param_1 + 0x94);
  fVar24 = *(float *)(param_1 + 0x13);
  fVar28 = *(float *)((longlong)param_1 + 0x9c);
  fVar46 = 1.0 / SQRT(fVar22 * fVar22 + fVar18 * fVar18 + fVar17 * fVar17 + fVar34 * fVar34);
  fVar34 = fVar46 * fVar34;
  fVar17 = fVar46 * fVar17;
  fVar18 = fVar46 * fVar18;
  fVar46 = fVar46 * fVar22;
  fVar22 = (fVar24 * fVar17 - fVar20 * fVar18) + fVar37 * fVar46;
  fVar26 = (fVar37 * fVar18 - fVar24 * fVar34) + fVar20 * fVar46;
  fVar19 = (fVar20 * fVar34 - fVar37 * fVar17) + fVar24 * fVar46;
  fVar23 = (fVar28 * fVar46 - fVar28 * fVar46) + fVar28 * fVar46;
  fVar27 = fVar26 * fVar34 - fVar22 * fVar17;
  fVar26 = fVar19 * fVar17 - fVar26 * fVar18;
  fVar22 = fVar22 * fVar18 - fVar19 * fVar34;
  fVar19 = fVar23 * fVar46 - fVar23 * fVar46;
  fVar37 = ((*(float *)(param_1 + 0xe) - *(float *)(param_1 + 0x14)) * fVar21 +
           *(float *)(param_1 + 0x14)) - (fVar26 + fVar26 + fVar37);
  fVar20 = ((*(float *)((longlong)param_1 + 0x74) - *(float *)((longlong)param_1 + 0xa4)) * fVar25 +
           *(float *)((longlong)param_1 + 0xa4)) - (fVar22 + fVar22 + fVar20);
  fVar24 = ((*(float *)(param_1 + 0xf) - *(float *)(param_1 + 0x15)) * fVar29 +
           *(float *)(param_1 + 0x15)) - (fVar27 + fVar27 + fVar24);
  fVar28 = ((*(float *)((longlong)param_1 + 0x7c) - *(float *)((longlong)param_1 + 0xac)) * fVar41 +
           *(float *)((longlong)param_1 + 0xac)) - (fVar19 + fVar19 + fVar28);
  if (iVar11 == 2) {
    if (*(char *)(param_2 + 0xe) == *(char *)((longlong)param_2 + 0x39)) {
      *(undefined4 *)(param_1 + 0x1a) = 1;
      fVar47 = *param_2 - fVar47;
      fVar48 = param_2[1] - fVar48;
      fVar49 = param_2[2] - fVar49;
      fVar50 = param_2[3] - fVar50;
      fVar24 = (fVar36 * fVar48 - fVar49 * fVar35) + fVar47 * fVar45;
      fVar20 = (fVar33 * fVar49 - fVar47 * fVar36) + fVar48 * fVar45;
      fVar28 = (fVar35 * fVar47 - fVar48 * fVar33) + fVar49 * fVar45;
      fVar34 = (fVar45 * fVar50 - fVar50 * fVar45) + fVar50 * fVar45;
      fVar37 = fVar35 * fVar24 - fVar20 * fVar33;
      fVar20 = fVar36 * fVar20 - fVar28 * fVar35;
      fVar24 = fVar33 * fVar28 - fVar24 * fVar36;
      fVar28 = fVar45 * fVar34 - fVar34 * fVar45;
      *(float *)(param_1 + 0x1c) = fVar20 + fVar20 + fVar47;
      *(float *)((longlong)param_1 + 0xe4) = fVar24 + fVar24 + fVar48;
      *(float *)(param_1 + 0x1d) = fVar37 + fVar37 + fVar49;
      *(float *)((longlong)param_1 + 0xec) = fVar28 + fVar28 + fVar50;
      fVar37 = param_2[8];
      fVar20 = param_2[9];
      fVar24 = param_2[10];
      fVar28 = param_2[0xb];
      fVar34 = (fVar36 * fVar20 - fVar24 * fVar35) + fVar45 * fVar37;
      fVar21 = (fVar33 * fVar24 - fVar37 * fVar36) + fVar45 * fVar20;
      fVar25 = (fVar35 * fVar37 - fVar20 * fVar33) + fVar45 * fVar24;
      fVar29 = (fVar45 * fVar28 - fVar28 * fVar45) + fVar45 * fVar28;
      fVar41 = fVar35 * fVar34 - fVar21 * fVar33;
      fVar35 = fVar36 * fVar21 - fVar25 * fVar35;
      fVar33 = fVar33 * fVar25 - fVar34 * fVar36;
      fVar36 = fVar45 * fVar29 - fVar29 * fVar45;
      *(float *)(param_1 + 0x1e) = fVar35 + fVar35 + fVar37;
      *(float *)((longlong)param_1 + 0xf4) = fVar33 + fVar33 + fVar20;
      *(float *)(param_1 + 0x1f) = fVar41 + fVar41 + fVar24;
      *(float *)((longlong)param_1 + 0xfc) = fVar36 + fVar36 + fVar28;
      return;
    }
    *(undefined4 *)(param_1 + 0x1a) = 2;
    fVar37 = param_2[4] - fVar37;
    fVar20 = param_2[5] - fVar20;
    fVar24 = param_2[6] - fVar24;
    fVar28 = param_2[7] - fVar28;
    fVar36 = (fVar18 * fVar20 - fVar24 * fVar17) + fVar46 * fVar37;
    fVar35 = (fVar34 * fVar24 - fVar37 * fVar18) + fVar46 * fVar20;
    fVar21 = (fVar17 * fVar37 - fVar20 * fVar34) + fVar46 * fVar24;
    fVar25 = (fVar46 * fVar28 - fVar28 * fVar46) + fVar46 * fVar28;
    fVar33 = fVar17 * fVar36 - fVar35 * fVar34;
    fVar35 = fVar18 * fVar35 - fVar21 * fVar17;
    fVar36 = fVar34 * fVar21 - fVar36 * fVar18;
    fVar21 = fVar46 * fVar25 - fVar25 * fVar46;
    *(float *)(param_1 + 0x1c) = fVar35 + fVar35 + fVar37;
    *(float *)((longlong)param_1 + 0xe4) = fVar36 + fVar36 + fVar20;
    *(float *)(param_1 + 0x1d) = fVar33 + fVar33 + fVar24;
    *(float *)((longlong)param_1 + 0xec) = fVar21 + fVar21 + fVar28;
    fVar33 = param_2[8];
    fVar35 = param_2[9];
    fVar36 = param_2[10];
    fVar37 = param_2[0xb];
    fVar20 = (fVar18 * fVar35 - fVar36 * fVar17) + fVar46 * fVar33;
    fVar24 = (fVar34 * fVar36 - fVar33 * fVar18) + fVar46 * fVar35;
    fVar28 = (fVar17 * fVar33 - fVar35 * fVar34) + fVar46 * fVar36;
    fVar21 = (fVar46 * fVar37 - fVar37 * fVar46) + fVar46 * fVar37;
    fVar25 = fVar17 * fVar20 - fVar24 * fVar34;
    fVar24 = fVar18 * fVar24 - fVar28 * fVar17;
    fVar20 = fVar34 * fVar28 - fVar20 * fVar18;
    fVar28 = fVar46 * fVar21 - fVar21 * fVar46;
    *(float *)(param_1 + 0x1e) = -(fVar24 + fVar24 + fVar33);
    *(float *)((longlong)param_1 + 0xf4) = -(fVar20 + fVar20 + fVar35);
    *(float *)(param_1 + 0x1f) = -(fVar25 + fVar25 + fVar36);
    *(float *)((longlong)param_1 + 0xfc) = -(fVar28 + fVar28 + fVar37);
    return;
  }
  if (iVar11 != 3) {
    return;
  }
  bVar4 = *(byte *)((longlong)param_2 + 0x36);
  bVar5 = *(byte *)(param_2 + 0xe);
  bVar6 = *(byte *)((longlong)param_2 + 0x39);
  uVar14 = (uint)bVar6;
  bVar7 = *(byte *)((longlong)param_2 + 0x35);
  uVar13 = (uint)bVar7;
  bVar8 = *(byte *)((longlong)param_2 + 0x3a);
  if ((uint)bVar3 == (uint)bVar7) {
    uVar15 = (uint)bVar4;
    if ((uint)bVar7 != (uint)bVar4) goto LAB_142cf76ad;
    uVar16 = 1;
  }
  else {
    uVar15 = uVar13;
    if (((uint)bVar3 == (uint)bVar4) || (uVar16 = 3, (uint)bVar7 == (uint)bVar4)) {
LAB_142cf76ad:
      uVar16 = 2;
      uVar13 = uVar15;
    }
  }
  if ((uint)bVar5 == (uint)bVar6) {
    uVar15 = (uint)bVar8;
    if ((uint)bVar6 == (uint)bVar8) {
      uVar12 = 1;
      goto LAB_142cf76d5;
    }
  }
  else {
    uVar15 = uVar14;
    if (((uint)bVar5 != (uint)bVar8) && (uVar12 = 3, (uint)bVar6 != (uint)bVar8))
    goto LAB_142cf76d5;
  }
  uVar12 = 2;
  uVar14 = uVar15;
LAB_142cf76d5:
  if (((uVar16 == 2) && (uVar12 == 2)) && (param_7 != '\0')) {
    *(undefined4 *)(param_1 + 0x1a) = 3;
    pfVar1 = (float *)(*param_5 + (ulonglong)bVar5 * 0x10);
    fVar21 = pfVar1[3];
    pfVar2 = (float *)(*param_5 + (ulonglong)uVar14 * 0x10);
    fVar25 = pfVar2[3];
    fVar42 = *pfVar2 - *pfVar1;
    fVar43 = pfVar2[1] - pfVar1[1];
    fVar44 = pfVar2[2] - pfVar1[2];
    pfVar1 = (float *)(*param_3 + (ulonglong)uVar13 * 0x10);
    fVar29 = pfVar1[3];
    pfVar2 = (float *)(*param_3 + (ulonglong)bVar3 * 0x10);
    fVar41 = pfVar2[3];
    fVar30 = *pfVar1 - *pfVar2;
    fVar31 = pfVar1[1] - pfVar2[1];
    fVar32 = pfVar1[2] - pfVar2[2];
    *(float *)(param_1 + 0x20) = fVar30;
    *(float *)((longlong)param_1 + 0x104) = fVar31;
    *(float *)(param_1 + 0x21) = fVar32;
    *(float *)((longlong)param_1 + 0x10c) = fVar29 - fVar41;
    *(float *)(param_1 + 0x22) = fVar42;
    *(float *)((longlong)param_1 + 0x114) = fVar43;
    *(float *)(param_1 + 0x23) = fVar44;
    *(float *)((longlong)param_1 + 0x11c) = fVar25 - fVar21;
    fVar29 = param_2[8];
    fVar41 = param_2[9];
    fVar22 = param_2[10];
    fVar26 = param_2[0xb];
    *(float *)(param_1 + 0x1e) = fVar29;
    *(float *)((longlong)param_1 + 0xf4) = fVar41;
    *(float *)(param_1 + 0x1f) = fVar22;
    *(float *)((longlong)param_1 + 0xfc) = fVar26;
    fVar26 = (fVar44 * fVar17 - fVar18 * fVar43) + fVar46 * fVar42;
    fVar19 = (fVar42 * fVar18 - fVar34 * fVar44) + fVar46 * fVar43;
    fVar23 = (fVar43 * fVar34 - fVar17 * fVar42) + fVar46 * fVar44;
    fVar27 = fVar19 * fVar34 - fVar17 * fVar26;
    fVar38 = fVar23 * fVar17 - fVar18 * fVar19;
    fVar39 = fVar26 * fVar18 - fVar34 * fVar23;
    fVar26 = (fVar32 * fVar35 - fVar36 * fVar31) + fVar45 * fVar30;
    fVar19 = (fVar30 * fVar36 - fVar33 * fVar32) + fVar45 * fVar31;
    fVar23 = (fVar31 * fVar33 - fVar35 * fVar30) + fVar45 * fVar32;
    fVar38 = fVar38 + fVar38 + fVar42;
    fVar39 = fVar39 + fVar39 + fVar43;
    fVar40 = fVar27 + fVar27 + fVar44;
    fVar27 = fVar19 * fVar33 - fVar26 * fVar35;
    fVar19 = fVar23 * fVar35 - fVar19 * fVar36;
    fVar26 = fVar26 * fVar36 - fVar23 * fVar33;
    fVar30 = fVar19 + fVar19 + fVar30;
    fVar31 = fVar26 + fVar26 + fVar31;
    fVar32 = fVar27 + fVar27 + fVar32;
    fVar26 = fVar39 * fVar30 - fVar31 * fVar38;
    fVar19 = fVar40 * fVar31 - fVar32 * fVar39;
    fVar23 = fVar38 * fVar32 - fVar30 * fVar40;
    if (1.17549435e-35 < fVar19 * fVar19 + fVar23 * fVar23 + fVar26 * fVar26) {
      fVar33 = fVar29 * fVar19 + fVar41 * fVar23 + fVar22 * fVar26;
      auVar9._4_4_ = -(uint)(fVar33 < 0.0);
      auVar9._0_4_ = -(uint)(fVar33 < 0.0);
      auVar9._8_4_ = -(uint)(fVar33 < 0.0);
      auVar9._12_4_ = -(uint)(fVar33 < 0.0);
      iVar11 = movmskps((uint)bVar3 * 2,auVar9);
      if (iVar11 != 0xf) {
        return;
      }
      *(float *)(param_1 + 0x22) = -fVar42;
      *(float *)((longlong)param_1 + 0x114) = -fVar43;
      *(float *)(param_1 + 0x23) = -fVar44;
      *(float *)((longlong)param_1 + 0x11c) = -(fVar25 - fVar21);
      return;
    }
  }
  if (uVar16 < uVar12) {
    *(undefined4 *)(param_1 + 0x1a) = 2;
    fVar37 = param_2[4] - fVar37;
    fVar20 = param_2[5] - fVar20;
    fVar24 = param_2[6] - fVar24;
    fVar28 = param_2[7] - fVar28;
    fVar36 = (fVar18 * fVar20 - fVar24 * fVar17) + fVar46 * fVar37;
    fVar35 = (fVar34 * fVar24 - fVar37 * fVar18) + fVar46 * fVar20;
    fVar21 = (fVar17 * fVar37 - fVar20 * fVar34) + fVar46 * fVar24;
    fVar25 = (fVar46 * fVar28 - fVar28 * fVar46) + fVar46 * fVar28;
    fVar33 = fVar17 * fVar36 - fVar35 * fVar34;
    fVar35 = fVar18 * fVar35 - fVar21 * fVar17;
    fVar36 = fVar34 * fVar21 - fVar36 * fVar18;
    fVar21 = fVar46 * fVar25 - fVar25 * fVar46;
    *(float *)(param_1 + 0x1c) = fVar35 + fVar35 + fVar37;
    *(float *)((longlong)param_1 + 0xe4) = fVar36 + fVar36 + fVar20;
    *(float *)(param_1 + 0x1d) = fVar33 + fVar33 + fVar24;
    *(float *)((longlong)param_1 + 0xec) = fVar21 + fVar21 + fVar28;
    fVar33 = param_2[8];
    fVar35 = param_2[9];
    fVar36 = param_2[10];
    fVar28 = param_2[0xb];
    fVar37 = (fVar18 * fVar35 - fVar36 * fVar17) + fVar46 * fVar33;
    fVar20 = (fVar34 * fVar36 - fVar33 * fVar18) + fVar46 * fVar35;
    fVar24 = (fVar17 * fVar33 - fVar35 * fVar34) + fVar46 * fVar36;
    fVar21 = (fVar46 * fVar28 - fVar28 * fVar46) + fVar46 * fVar28;
    fVar25 = fVar17 * fVar37 - fVar20 * fVar34;
    fVar20 = fVar18 * fVar20 - fVar24 * fVar17;
    fVar24 = fVar34 * fVar24 - fVar37 * fVar18;
    fVar34 = fVar46 * fVar21 - fVar21 * fVar46;
    fVar37 = -(fVar20 + fVar20 + fVar33);
    fVar20 = -(fVar24 + fVar24 + fVar35);
    fVar24 = -(fVar25 + fVar25 + fVar36);
    fVar33 = 1.0 / SQRT(fVar37 * fVar37 + fVar20 * fVar20 + fVar24 * fVar24);
    fVar37 = fVar33 * fVar37;
    fVar20 = fVar33 * fVar20;
    fVar24 = fVar33 * fVar24;
    fVar33 = fVar33 * -(fVar34 + fVar34 + fVar28);
  }
  else {
    *(undefined4 *)(param_1 + 0x1a) = 1;
    fVar47 = *param_2 - fVar47;
    fVar48 = param_2[1] - fVar48;
    fVar49 = param_2[2] - fVar49;
    fVar50 = param_2[3] - fVar50;
    fVar37 = (fVar48 * fVar36 - fVar49 * fVar35) + fVar47 * fVar45;
    fVar24 = (fVar49 * fVar33 - fVar47 * fVar36) + fVar48 * fVar45;
    fVar28 = (fVar47 * fVar35 - fVar48 * fVar33) + fVar49 * fVar45;
    fVar34 = (fVar50 * fVar45 - fVar50 * fVar45) + fVar50 * fVar45;
    fVar20 = fVar37 * fVar35 - fVar24 * fVar33;
    fVar24 = fVar24 * fVar36 - fVar28 * fVar35;
    fVar37 = fVar28 * fVar33 - fVar37 * fVar36;
    fVar28 = fVar34 * fVar45 - fVar34 * fVar45;
    *(float *)(param_1 + 0x1c) = fVar24 + fVar24 + fVar47;
    *(float *)((longlong)param_1 + 0xe4) = fVar37 + fVar37 + fVar48;
    *(float *)(param_1 + 0x1d) = fVar20 + fVar20 + fVar49;
    *(float *)((longlong)param_1 + 0xec) = fVar28 + fVar28 + fVar50;
    fVar37 = param_2[8];
    fVar20 = param_2[9];
    fVar24 = param_2[10];
    fVar28 = param_2[0xb];
    fVar34 = (fVar36 * fVar20 - fVar24 * fVar35) + fVar45 * fVar37;
    fVar21 = (fVar33 * fVar24 - fVar37 * fVar36) + fVar45 * fVar20;
    fVar25 = (fVar35 * fVar37 - fVar20 * fVar33) + fVar45 * fVar24;
    fVar29 = (fVar45 * fVar28 - fVar28 * fVar45) + fVar45 * fVar28;
    fVar33 = fVar34 * fVar35 - fVar21 * fVar33;
    fVar33 = fVar21 * fVar36 - fVar25 * fVar35;
    fVar33 = fVar25 * fVar33 - fVar34 * fVar36;
    fVar33 = fVar29 * fVar45 - fVar29 * fVar45;
    fVar37 = fVar33 + fVar33 + fVar37;
    fVar20 = fVar33 + fVar33 + fVar20;
    fVar24 = fVar33 + fVar33 + fVar24;
    fVar37 = 1.0 / SQRT(fVar37 * fVar37 + fVar20 * fVar20 + fVar24 * fVar24);
    fVar37 = fVar37 * fVar37;
    fVar20 = fVar37 * fVar20;
    fVar24 = fVar37 * fVar24;
    fVar33 = fVar37 * (fVar33 + fVar33 + fVar28);
  }
  *(float *)(param_1 + 0x1e) = fVar37;
  *(float *)((longlong)param_1 + 0xf4) = fVar20;
  *(float *)(param_1 + 0x1f) = fVar24;
  *(float *)((longlong)param_1 + 0xfc) = fVar33;
  return;
}

