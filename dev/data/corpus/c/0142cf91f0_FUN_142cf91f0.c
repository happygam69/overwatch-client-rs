
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cf91f0(longlong *param_1)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  undefined4 *puVar3;
  longlong lVar4;
  float *pfVar5;
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  undefined1 auVar11 [16];
  float fVar12;
  undefined8 uVar13;
  char cVar14;
  uint uVar15;
  longlong lVar16;
  longlong lVar17;
  int iVar18;
  longlong lVar19;
  longlong lVar20;
  int iVar21;
  longlong lVar22;
  undefined4 uVar23;
  float fVar24;
  undefined4 uVar25;
  float fVar26;
  float fVar27;
  undefined4 uVar28;
  float fVar29;
  float fVar30;
  undefined4 uVar31;
  float fVar32;
  float fVar33;
  float fVar34;
  float fVar35;
  float fVar36;
  float fVar37;
  float fVar38;
  float fVar39;
  float fVar41;
  float fVar42;
  undefined1 auVar40 [16];
  float fVar43;
  float fVar46;
  float fVar47;
  undefined1 auVar44 [16];
  float fVar48;
  undefined1 auVar45 [16];
  undefined1 auVar49 [16];
  float fVar51;
  undefined1 auVar50 [16];
  float fVar52;
  float fVar54;
  float fVar55;
  undefined1 auVar53 [16];
  float fVar56;
  float fVar57;
  float fVar58;
  undefined1 auStack_118 [32];
  undefined8 uStack_f8;
  undefined8 uStack_f0;
  longlong lStack_e8;
  longlong lStack_e0;
  longlong lStack_d8;
  longlong lStack_d0;
  undefined4 uStack_c8;
  undefined4 uStack_c4;
  undefined4 uStack_c0;
  undefined4 uStack_bc;
  longlong lStack_b8;
  longlong lStack_b0;
  longlong lStack_a8;
  longlong lStack_a0;
  longlong lStack_98;
  ulonglong local_88;
  
  local_88 = _DAT_143ac5f40 ^ (ulonglong)auStack_118;
  iVar18 = 0;
  iVar21 = 0;
  lVar16 = *(longlong *)(*param_1 + 0x288);
  if (0 < (int)param_1[0x18]) {
    lVar17 = 0;
    lVar22 = 0;
    lVar19 = 0;
    do {
      lVar4 = param_1[0x15];
      lVar20 = (longlong)*(int *)(lVar22 + param_1[0x12]) * 0x1c0;
      puVar1 = (undefined8 *)(lVar20 + 0x50 + lVar16);
      uVar13 = puVar1[1];
      *(undefined8 *)(lVar17 + lVar4) = *puVar1;
      ((undefined8 *)(lVar17 + lVar4))[1] = uVar13;
      puVar1 = (undefined8 *)(lVar20 + 0x60 + lVar16);
      uVar13 = puVar1[1];
      puVar2 = (undefined8 *)(lVar17 + 0x10 + param_1[0x15]);
      *puVar2 = *puVar1;
      puVar2[1] = uVar13;
      if (*(char *)(lVar20 + 0x1ac + lVar16) == '\x02') {
        lVar4 = param_1[0x17];
        *(undefined8 *)(lVar19 + lVar4) = 0;
        ((undefined8 *)(lVar19 + lVar4))[1] = 0;
        puVar1 = (undefined8 *)(lVar19 + 0x10 + lVar4);
        *puVar1 = 0;
        puVar1[1] = 0;
        puVar1 = (undefined8 *)(lVar19 + 0x20 + lVar4);
        *puVar1 = 0;
        puVar1[1] = 0;
        puVar1 = (undefined8 *)(lVar19 + 0x30 + lVar4);
        *puVar1 = 0;
        puVar1[1] = 0;
        lVar4 = param_1[0x16];
        *(undefined8 *)(lVar17 + lVar4) = 0;
        ((undefined8 *)(lVar17 + lVar4))[1] = 0;
        uVar23 = 0;
        uVar25 = 0;
        uVar28 = 0;
        uVar31 = 0;
      }
      else {
        pfVar5 = (float *)(lVar20 + 0x20 + lVar16);
        fVar39 = *pfVar5;
        fVar41 = pfVar5[1];
        fVar42 = pfVar5[2];
        fVar12 = pfVar5[3];
        fVar47 = fVar41 + fVar41;
        fVar24 = fVar42 + fVar42;
        fVar37 = (fVar39 + fVar39) * fVar39;
        fVar32 = (1.0 - fVar47 * fVar41) - fVar24 * fVar42;
        fVar34 = (1.0 - fVar37) - fVar24 * fVar42;
        fVar52 = (1.0 - fVar37) - fVar47 * fVar41;
        pfVar5 = (float *)(lVar20 + 0x110 + lVar16);
        fVar42 = *pfVar5;
        fVar37 = pfVar5[1];
        fVar36 = pfVar5[2];
        fVar48 = fVar12 * (fVar39 + fVar39);
        pfVar5 = (float *)(lVar20 + 0x100 + lVar16);
        fVar38 = *pfVar5;
        fVar51 = pfVar5[1];
        fVar43 = pfVar5[2];
        fVar35 = fVar12 * fVar47 + fVar24 * fVar39;
        fVar57 = fVar12 * fVar24 + fVar47 * fVar39;
        fVar58 = fVar48 + fVar24 * fVar41;
        fVar46 = fVar24 * fVar39 - fVar12 * fVar47;
        fVar47 = fVar47 * fVar39 - fVar12 * fVar24;
        fVar48 = fVar24 * fVar41 - fVar48;
        pfVar5 = (float *)(lVar20 + 0xf0 + lVar16);
        fVar39 = *pfVar5;
        fVar41 = pfVar5[1];
        fVar12 = pfVar5[2];
        fVar54 = fVar35 * fVar42 + fVar47 * fVar38 + fVar32 * fVar39;
        fVar55 = fVar35 * fVar37 + fVar47 * fVar51 + fVar32 * fVar41;
        fVar56 = fVar35 * fVar36 + fVar47 * fVar43 + fVar32 * fVar12;
        fVar27 = fVar48 * fVar42 + fVar34 * fVar38 + fVar57 * fVar39;
        fVar30 = fVar48 * fVar37 + fVar34 * fVar51 + fVar57 * fVar41;
        fVar33 = fVar48 * fVar36 + fVar34 * fVar43 + fVar57 * fVar12;
        lVar4 = param_1[0x17];
        fVar24 = fVar56 * fVar48 + fVar55 * fVar34 + fVar54 * fVar57;
        fVar26 = fVar56 * fVar52 + fVar55 * fVar58 + fVar54 * fVar46;
        fVar29 = fVar56 * 0.0 + fVar55 * 0.0 + fVar54 * 0.0;
        pfVar5 = (float *)(lVar19 + lVar4);
        *pfVar5 = fVar56 * fVar35 + fVar55 * fVar47 + fVar54 * fVar32;
        pfVar5[1] = fVar24;
        pfVar5[2] = fVar26;
        pfVar5[3] = fVar29;
        fVar47 = fVar52 * fVar33 + fVar58 * fVar30 + fVar46 * fVar27;
        pfVar5 = (float *)(lVar19 + 0x10 + lVar4);
        *pfVar5 = fVar24;
        pfVar5[1] = fVar48 * fVar33 + fVar34 * fVar30 + fVar57 * fVar27;
        pfVar5[2] = fVar47;
        pfVar5[3] = fVar29;
        pfVar5 = (float *)(lVar19 + 0x20 + lVar4);
        *pfVar5 = fVar26;
        pfVar5[1] = fVar47;
        pfVar5[2] = fVar52 * (fVar52 * fVar36 + fVar58 * fVar43 + fVar46 * fVar12) +
                    fVar58 * (fVar52 * fVar37 + fVar58 * fVar51 + fVar46 * fVar41) +
                    fVar46 * (fVar52 * fVar42 + fVar58 * fVar38 + fVar46 * fVar39);
        pfVar5[3] = fVar29;
        puVar1 = (undefined8 *)(lVar19 + 0x30 + lVar4);
        *puVar1 = 0;
        puVar1[1] = 0;
        puVar1 = (undefined8 *)(lVar20 + 0x30 + lVar16);
        uVar13 = puVar1[1];
        lVar4 = param_1[0x16];
        *(undefined8 *)(lVar17 + lVar4) = *puVar1;
        ((undefined8 *)(lVar17 + lVar4))[1] = uVar13;
        puVar3 = (undefined4 *)(lVar20 + 0x40 + lVar16);
        uVar23 = *puVar3;
        uVar25 = puVar3[1];
        uVar28 = puVar3[2];
        uVar31 = puVar3[3];
      }
      iVar21 = iVar21 + 1;
      lVar22 = lVar22 + 4;
      lVar19 = lVar19 + 0x40;
      puVar3 = (undefined4 *)(lVar17 + 0x10 + param_1[0x16]);
      *puVar3 = uVar23;
      puVar3[1] = uVar25;
      puVar3[2] = uVar28;
      puVar3[3] = uVar31;
      lVar17 = lVar17 + 0x20;
    } while (iVar21 < (int)param_1[0x18]);
  }
  lStack_e8 = param_1[10];
  lStack_e0 = param_1[0xb];
  lStack_a8 = param_1[0x15];
  lStack_d8 = param_1[0xc];
  lStack_d0 = param_1[0xd];
  lStack_a0 = param_1[0x16];
  uStack_c8 = (undefined4)param_1[0xe];
  uStack_c4 = *(undefined4 *)((longlong)param_1 + 0x74);
  uStack_c0 = (undefined4)param_1[0xf];
  uStack_bc = *(undefined4 *)((longlong)param_1 + 0x7c);
  lStack_98 = param_1[0x17];
  lStack_b8 = param_1[0x10];
  lStack_b0 = param_1[0x11];
  FUN_142d1a220(param_1 + 1,&lStack_e8);
  iVar21 = 0;
  if (0 < (int)param_1[0x10]) {
    do {
      FUN_142d1bec0(param_1 + 1,&lStack_e8);
      iVar21 = iVar21 + 1;
    } while (iVar21 < (int)param_1[0x10]);
  }
  if (0 < *(int *)((longlong)param_1 + 0x84)) {
    do {
      uStack_f8 = 0x3f4000003f400000;
      uStack_f0 = 0x3f4000003f400000;
      cVar14 = FUN_142d1b8e0(param_1 + 1,&lStack_e8,&uStack_f8);
      if (cVar14 != '\0') break;
      iVar18 = iVar18 + 1;
    } while (iVar18 < *(int *)((longlong)param_1 + 0x84));
  }
  pfVar5 = (float *)param_1[0x15];
  fVar39 = *pfVar5;
  fVar41 = pfVar5[1];
  fVar42 = pfVar5[2];
  fVar12 = pfVar5[3];
  fVar37 = pfVar5[4];
  fVar36 = pfVar5[5];
  fVar38 = pfVar5[6];
  fVar51 = pfVar5[7];
  auVar44._4_4_ = -(uint)((float)((uint)fVar41 & 0x7f800000) == INFINITY);
  auVar44._0_4_ = -(uint)((float)((uint)fVar39 & 0x7f800000) == INFINITY);
  auVar44._8_4_ = -(uint)((float)((uint)fVar42 & 0x7f800000) == INFINITY);
  auVar44._12_4_ = -(uint)((float)((uint)fVar12 & 0x7f800000) == INFINITY);
  uVar15 = movmskps((int)pfVar5,auVar44);
  lVar17 = (longlong)*(int *)param_1[0x12] * 0x1c0 + lVar16;
  if (((uVar15 & 7) == 0) &&
     (auVar40._4_4_ = -(uint)((float)((uint)fVar36 & 0x7f800000) == INFINITY),
     auVar40._0_4_ = -(uint)((float)((uint)fVar37 & 0x7f800000) == INFINITY),
     auVar40._8_4_ = -(uint)((float)((uint)fVar38 & 0x7f800000) == INFINITY),
     auVar40._12_4_ = -(uint)((float)((uint)fVar51 & 0x7f800000) == INFINITY),
     iVar18 = movmskps(uVar15,auVar40), iVar18 == 0)) {
    fVar43 = *(float *)(lVar17 + 0x70);
    fVar46 = *(float *)(lVar17 + 0x74);
    fVar47 = *(float *)(lVar17 + 0x78);
    fVar48 = *(float *)(lVar17 + 0x7c);
    *(float *)(lVar17 + 0x80) = fVar39;
    *(float *)(lVar17 + 0x84) = fVar41;
    *(float *)(lVar17 + 0x88) = fVar42;
    *(float *)(lVar17 + 0x8c) = fVar12;
    *(float *)(lVar17 + 0x50) = fVar39;
    *(float *)(lVar17 + 0x54) = fVar41;
    *(float *)(lVar17 + 0x58) = fVar42;
    *(float *)(lVar17 + 0x5c) = fVar12;
    *(float *)(lVar17 + 0x90) = fVar37;
    *(float *)(lVar17 + 0x94) = fVar36;
    *(float *)(lVar17 + 0x98) = fVar38;
    *(float *)(lVar17 + 0x9c) = fVar51;
    *(float *)(lVar17 + 0x60) = fVar37;
    *(float *)(lVar17 + 100) = fVar36;
    *(float *)(lVar17 + 0x68) = fVar38;
    *(float *)(lVar17 + 0x6c) = fVar51;
    *(float *)(lVar17 + 0x20) = fVar37;
    *(float *)(lVar17 + 0x24) = fVar36;
    *(float *)(lVar17 + 0x28) = fVar38;
    *(float *)(lVar17 + 0x2c) = fVar51;
    fVar24 = fVar51 * fVar43 + (fVar47 * fVar36 - fVar38 * fVar46);
    fVar26 = fVar51 * fVar46 + (fVar43 * fVar38 - fVar37 * fVar47);
    fVar29 = fVar51 * fVar47 + (fVar46 * fVar37 - fVar36 * fVar43);
    fVar32 = fVar51 * fVar48 + (fVar48 * fVar51 - fVar51 * fVar48);
    fVar34 = fVar26 * fVar37 - fVar24 * fVar36;
    fVar36 = fVar29 * fVar36 - fVar26 * fVar38;
    fVar37 = fVar24 * fVar38 - fVar29 * fVar37;
    fVar38 = fVar32 * fVar51 - fVar32 * fVar51;
    *(float *)(lVar17 + 0x10) = fVar39 - (fVar36 + fVar36 + fVar43);
    *(float *)(lVar17 + 0x14) = fVar41 - (fVar37 + fVar37 + fVar46);
    *(float *)(lVar17 + 0x18) = fVar42 - (fVar34 + fVar34 + fVar47);
    *(float *)(lVar17 + 0x1c) = fVar12 - (fVar38 + fVar38 + fVar48);
  }
  fVar39 = *(float *)(param_1 + 10);
  fVar41 = *(float *)((longlong)param_1 + 0x54);
  fVar42 = *(float *)(param_1 + 0xb);
  fVar12 = *(float *)((longlong)param_1 + 0x5c);
  lVar16 = (longlong)*(int *)param_1[0x12] * 0x1c0 + lVar16;
  if (*(char *)(lVar16 + 0x1ac) != '\x02') {
    pfVar5 = (float *)param_1[0x16];
    fVar37 = *pfVar5;
    fVar36 = pfVar5[1];
    fVar38 = pfVar5[2];
    fVar51 = pfVar5[3];
    auVar6._4_4_ = -(uint)((float)((uint)fVar36 & 0x7f800000) == INFINITY);
    auVar6._0_4_ = -(uint)((float)((uint)fVar37 & 0x7f800000) == INFINITY);
    auVar6._8_4_ = -(uint)((float)((uint)fVar38 & 0x7f800000) == INFINITY);
    auVar6._12_4_ = -(uint)((float)((uint)fVar51 & 0x7f800000) == INFINITY);
    uVar15 = movmskps((int)pfVar5,auVar6);
    if (((uVar15 & 7) != 0) ||
       (auVar7._4_4_ = -(uint)((float)((uint)pfVar5[5] & 0x7f800000) == INFINITY),
       auVar7._0_4_ = -(uint)((float)((uint)pfVar5[4] & 0x7f800000) == INFINITY),
       auVar7._8_4_ = -(uint)((float)((uint)pfVar5[6] & 0x7f800000) == INFINITY),
       auVar7._12_4_ = -(uint)((float)((uint)pfVar5[7] & 0x7f800000) == INFINITY),
       uVar15 = movmskps(uVar15,auVar7), fVar43 = pfVar5[4], fVar46 = pfVar5[5], fVar47 = pfVar5[6],
       fVar48 = pfVar5[7], (uVar15 & 7) != 0)) {
      fVar37 = 0.0;
      fVar36 = 0.0;
      fVar38 = 0.0;
      fVar51 = 0.0;
      fVar43 = fVar37;
      fVar46 = fVar36;
      fVar47 = fVar38;
      fVar48 = fVar51;
    }
    fVar24 = fVar37 * fVar39 * fVar37 * fVar39 + fVar36 * fVar41 * fVar36 * fVar41 +
             fVar38 * fVar42 * fVar38 * fVar42;
    auVar53._4_4_ = -(uint)(16.0 < fVar24);
    auVar53._0_4_ = -(uint)(16.0 < fVar24);
    auVar53._8_4_ = -(uint)(16.0 < fVar24);
    auVar53._12_4_ = -(uint)(16.0 < fVar24);
    iVar18 = movmskps(uVar15,auVar53);
    auVar44 = _DAT_14306ad20;
    if (iVar18 == 0xf) {
      fVar24 = SQRT(fVar24);
      auVar10._4_4_ = fVar24;
      auVar10._0_4_ = fVar24;
      auVar10._8_4_ = fVar24;
      auVar10._12_4_ = fVar24;
      auVar44 = divps(_DAT_142f84b70,auVar10);
    }
    if (*(char *)(lVar16 + 0x1b5) == '\0') {
      fVar24 = fVar43 * fVar39 * fVar43 * fVar39 + fVar46 * fVar41 * fVar46 * fVar41 +
               fVar47 * fVar42 * fVar47 * fVar42;
      auVar49._4_4_ = -(uint)(0.6168503 < fVar24);
      auVar49._0_4_ = -(uint)(0.6168503 < fVar24);
      auVar49._8_4_ = -(uint)(0.6168503 < fVar24);
      auVar49._12_4_ = -(uint)(0.6168503 < fVar24);
      iVar18 = movmskps(iVar18,auVar49);
      if (iVar18 == 0xf) {
        fVar24 = SQRT(fVar24);
        auVar11._4_4_ = fVar24;
        auVar11._0_4_ = fVar24;
        auVar11._8_4_ = fVar24;
        auVar11._12_4_ = fVar24;
        auVar40 = divps(_DAT_1435ed080,auVar11);
        auVar44 = minps(auVar44,auVar40);
      }
    }
    pfVar5 = (float *)param_1[0x15];
    fVar43 = auVar44._0_4_ * fVar43;
    fVar46 = auVar44._4_4_ * fVar46;
    fVar47 = auVar44._8_4_ * fVar47;
    fVar48 = auVar44._12_4_ * fVar48;
    fVar37 = auVar44._0_4_ * fVar37;
    fVar36 = auVar44._4_4_ * fVar36;
    fVar38 = auVar44._8_4_ * fVar38;
    fVar51 = auVar44._12_4_ * fVar51;
    fVar52 = fVar37 * fVar39 + *pfVar5;
    fVar54 = fVar36 * fVar41 + pfVar5[1];
    fVar55 = fVar38 * fVar42 + pfVar5[2];
    fVar56 = fVar51 * fVar12 + pfVar5[3];
    *pfVar5 = fVar52;
    pfVar5[1] = fVar54;
    pfVar5[2] = fVar55;
    pfVar5[3] = fVar56;
    lVar17 = param_1[0x15];
    fVar24 = *(float *)(lVar17 + 0x10);
    fVar26 = *(float *)(lVar17 + 0x14);
    fVar29 = *(float *)(lVar17 + 0x18);
    fVar32 = *(float *)(lVar17 + 0x1c);
    fVar34 = (fVar46 * fVar29 + fVar32 * fVar43 + -fVar26 * fVar47) * fVar39 * 0.5 + fVar24;
    fVar41 = (fVar46 * fVar32 + -fVar29 * fVar43 + fVar24 * fVar47) * fVar41 * 0.5 + fVar26;
    fVar42 = (fVar46 * -fVar24 + fVar26 * fVar43 + fVar32 * fVar47) * fVar42 * 0.5 + fVar29;
    fVar32 = (fVar46 * -fVar26 + -fVar24 * fVar43 + -fVar29 * fVar47) * fVar12 * 0.5 + fVar32;
    fVar39 = 1.0 / SQRT(fVar32 * fVar32 + fVar42 * fVar42 + fVar41 * fVar41 + fVar34 * fVar34);
    fVar34 = fVar39 * fVar34;
    fVar41 = fVar39 * fVar41;
    fVar42 = fVar39 * fVar42;
    fVar39 = fVar39 * fVar32;
    *(float *)(lVar17 + 0x10) = fVar34;
    *(float *)(lVar17 + 0x14) = fVar41;
    *(float *)(lVar17 + 0x18) = fVar42;
    *(float *)(lVar17 + 0x1c) = fVar39;
    pfVar5 = (float *)param_1[0x16];
    *pfVar5 = fVar37;
    pfVar5[1] = fVar36;
    pfVar5[2] = fVar38;
    pfVar5[3] = fVar51;
    lVar17 = param_1[0x16];
    *(float *)(lVar17 + 0x10) = fVar43;
    *(float *)(lVar17 + 0x14) = fVar46;
    *(float *)(lVar17 + 0x18) = fVar47;
    *(float *)(lVar17 + 0x1c) = fVar48;
    auVar8._4_4_ = -(uint)((float)((uint)fVar54 & 0x7f800000) == INFINITY);
    auVar8._0_4_ = -(uint)((float)((uint)fVar52 & 0x7f800000) == INFINITY);
    auVar8._8_4_ = -(uint)((float)((uint)fVar55 & 0x7f800000) == INFINITY);
    auVar8._12_4_ = -(uint)((float)((uint)fVar56 & 0x7f800000) == INFINITY);
    uVar15 = movmskps((int)lVar17,auVar8);
    if (((uVar15 & 7) == 0) &&
       (auVar9._4_4_ = -(uint)((float)((uint)fVar41 & 0x7f800000) == INFINITY),
       auVar9._0_4_ = -(uint)((float)((uint)fVar34 & 0x7f800000) == INFINITY),
       auVar9._8_4_ = -(uint)((float)((uint)fVar42 & 0x7f800000) == INFINITY),
       auVar9._12_4_ = -(uint)((float)((uint)fVar39 & 0x7f800000) == INFINITY),
       uVar15 = movmskps(uVar15,auVar9), uVar15 == 0)) {
      fVar12 = *(float *)(lVar16 + 0x70);
      fVar24 = *(float *)(lVar16 + 0x74);
      fVar26 = *(float *)(lVar16 + 0x78);
      fVar29 = *(float *)(lVar16 + 0x7c);
      *(float *)(lVar16 + 0x50) = fVar52;
      *(float *)(lVar16 + 0x54) = fVar54;
      *(float *)(lVar16 + 0x58) = fVar55;
      *(float *)(lVar16 + 0x5c) = fVar56;
      *(float *)(lVar16 + 0x60) = fVar34;
      *(float *)(lVar16 + 100) = fVar41;
      *(float *)(lVar16 + 0x68) = fVar42;
      *(float *)(lVar16 + 0x6c) = fVar39;
      *(float *)(lVar16 + 0x20) = fVar34;
      *(float *)(lVar16 + 0x24) = fVar41;
      *(float *)(lVar16 + 0x28) = fVar42;
      *(float *)(lVar16 + 0x2c) = fVar39;
      fVar32 = fVar39 * fVar12 + (fVar26 * fVar41 - fVar42 * fVar24);
      fVar27 = fVar39 * fVar24 + (fVar12 * fVar42 - fVar34 * fVar26);
      fVar30 = fVar39 * fVar26 + (fVar24 * fVar34 - fVar41 * fVar12);
      fVar33 = fVar39 * fVar29 + (fVar29 * fVar39 - fVar39 * fVar29);
      fVar35 = fVar27 * fVar34 - fVar32 * fVar41;
      fVar41 = fVar30 * fVar41 - fVar27 * fVar42;
      fVar42 = fVar32 * fVar42 - fVar30 * fVar34;
      fVar39 = fVar33 * fVar39 - fVar33 * fVar39;
      *(float *)(lVar16 + 0x10) = fVar52 - (fVar41 + fVar41 + fVar12);
      *(float *)(lVar16 + 0x14) = fVar54 - (fVar42 + fVar42 + fVar24);
      *(float *)(lVar16 + 0x18) = fVar55 - (fVar35 + fVar35 + fVar26);
      *(float *)(lVar16 + 0x1c) = fVar56 - (fVar39 + fVar39 + fVar29);
    }
    auVar50._4_4_ = -(uint)((float)((uint)fVar36 & 0x7f800000) == INFINITY);
    auVar50._0_4_ = -(uint)((float)((uint)fVar37 & 0x7f800000) == INFINITY);
    auVar50._8_4_ = -(uint)((float)((uint)fVar38 & 0x7f800000) == INFINITY);
    auVar50._12_4_ = -(uint)((float)((uint)fVar51 & 0x7f800000) == INFINITY);
    uVar15 = movmskps(uVar15,auVar50);
    if (((uVar15 & 7) == 0) &&
       (auVar45._4_4_ = -(uint)((float)((uint)fVar46 & 0x7f800000) == INFINITY),
       auVar45._0_4_ = -(uint)((float)((uint)fVar43 & 0x7f800000) == INFINITY),
       auVar45._8_4_ = -(uint)((float)((uint)fVar47 & 0x7f800000) == INFINITY),
       auVar45._12_4_ = -(uint)((float)((uint)fVar48 & 0x7f800000) == INFINITY),
       uVar15 = movmskps(uVar15,auVar45), (uVar15 & 7) == 0)) {
      uVar13 = ((undefined8 *)param_1[0x16])[1];
      *(undefined8 *)(lVar16 + 0x30) = *(undefined8 *)param_1[0x16];
      *(undefined8 *)(lVar16 + 0x38) = uVar13;
      lVar17 = param_1[0x16];
      uVar23 = *(undefined4 *)(lVar17 + 0x14);
      uVar25 = *(undefined4 *)(lVar17 + 0x18);
      uVar28 = *(undefined4 *)(lVar17 + 0x1c);
      *(undefined4 *)(lVar16 + 0x40) = *(undefined4 *)(lVar17 + 0x10);
      *(undefined4 *)(lVar16 + 0x44) = uVar23;
      *(undefined4 *)(lVar16 + 0x48) = uVar25;
      *(undefined4 *)(lVar16 + 0x4c) = uVar28;
    }
    FUN_142cb30f0(lVar16,*param_1);
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_88 ^ (ulonglong)auStack_118);
}

