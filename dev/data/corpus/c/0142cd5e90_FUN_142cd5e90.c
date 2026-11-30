
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cd5e90(float *param_1,float *param_2,float *param_3)

{
  float *pfVar1;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  undefined8 uVar11;
  uint uVar12;
  int iVar13;
  ulonglong uVar14;
  undefined1 (*pauVar15) [16];
  ulonglong uVar16;
  longlong lVar17;
  ulonglong uVar18;
  float *pfVar19;
  ulonglong uVar20;
  ulonglong uVar21;
  longlong lVar22;
  longlong lVar23;
  undefined1 auVar24 [16];
  undefined1 auVar25 [16];
  undefined1 auVar26 [16];
  undefined1 auVar27 [16];
  undefined1 auVar28 [16];
  undefined1 auVar29 [16];
  undefined1 auVar30 [16];
  undefined1 auVar31 [16];
  undefined1 auVar32 [16];
  undefined1 auVar33 [16];
  undefined1 auVar34 [16];
  undefined1 auVar35 [16];
  undefined1 auVar36 [16];
  undefined1 auVar37 [16];
  undefined1 auVar38 [16];
  undefined1 auVar39 [16];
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
  undefined1 auVar59 [16];
  undefined1 auVar60 [16];
  undefined1 auVar61 [16];
  float fVar62;
  float fVar63;
  float fVar65;
  undefined1 auVar64 [16];
  float fVar66;
  float fVar67;
  float fVar68;
  float local_6c8 [4];
  float local_6b8 [12];
  undefined1 auStack_688 [192];
  float local_5c8 [64];
  float local_4c8 [64];
  float afStack_3c8 [64];
  float local_2c8 [128];
  ulonglong local_c8;
  
  local_c8 = _DAT_143ac5f40 ^ (ulonglong)local_6c8;
  fVar62 = param_1[4];
  lVar22 = (longlong)(int)fVar62;
  if (1 < (int)fVar62) {
    fVar7 = *param_3;
    fVar8 = param_3[1];
    fVar9 = param_3[2];
    fVar10 = param_3[3];
    fVar58 = param_1[3];
    uVar21 = 0;
    fVar66 = *param_1 - fVar7;
    fVar67 = param_1[1] - fVar8;
    fVar68 = param_1[2] - fVar9;
    uVar14 = uVar21;
    uVar16 = uVar21;
    pfVar19 = param_3;
    fVar47 = fVar7;
    fVar50 = fVar8;
    fVar52 = fVar9;
    fVar51 = fVar10;
    while( true ) {
      *(undefined4 *)((longlong)local_4c8 + uVar16) = 0x3f800000;
      *(undefined4 *)((longlong)local_4c8 + uVar16 + 4) = 0x3f800000;
      *(undefined4 *)((longlong)local_4c8 + uVar16 + 8) = 0x3f800000;
      *(undefined4 *)((longlong)local_4c8 + uVar16 + 0xc) = 0x3f800000;
      fVar47 = fVar47 - fVar7;
      fVar50 = fVar50 - fVar8;
      fVar52 = fVar52 - fVar9;
      *(float *)((longlong)local_6c8 + uVar16) = fVar47;
      *(float *)((longlong)local_6c8 + uVar16 + 4) = fVar50;
      *(float *)((longlong)local_6c8 + uVar16 + 8) = fVar52;
      *(float *)((longlong)local_6c8 + uVar16 + 0xc) = fVar51 - fVar10;
      if ((0 < (int)uVar14) &&
         (fVar47 * fVar47 + fVar50 * fVar50 + fVar52 * fVar52 <= 1.17549435e-35))
      goto code_r0x000142cd6856;
      uVar12 = (int)uVar14 + 1;
      uVar14 = (ulonglong)uVar12;
      uVar16 = uVar16 + 0x10;
      if ((int)fVar62 <= (int)uVar12) break;
      fVar47 = pfVar19[8];
      fVar50 = pfVar19[9];
      fVar52 = pfVar19[10];
      fVar51 = pfVar19[0xb];
      pfVar19 = pfVar19 + 8;
    }
    lVar23 = lVar22 + -1;
    local_4c8[0] = 0.0;
    local_4c8[1] = 0.0;
    local_4c8[2] = 0.0;
    local_4c8[3] = 0.0;
    local_4c8[lVar23 * 4] = 0.0;
    local_4c8[lVar23 * 4 + 1] = 0.0;
    local_4c8[lVar23 * 4 + 2] = 0.0;
    local_4c8[lVar23 * 4 + 3] = 0.0;
    if (0 < lVar23) {
      pfVar19 = local_2c8 + 4;
      uVar14 = uVar21;
      uVar16 = uVar21;
      do {
        fVar47 = *(float *)((longlong)local_6b8 + uVar14 + 0xc);
        fVar50 = *(float *)((longlong)local_6c8 + uVar14 + 0xc);
        fVar52 = *(float *)((longlong)local_6b8 + uVar14) - *(float *)((longlong)local_6c8 + uVar14)
        ;
        fVar51 = *(float *)((longlong)local_6b8 + uVar14 + 4) -
                 *(float *)((longlong)local_6c8 + uVar14 + 4);
        fVar53 = *(float *)((longlong)local_6b8 + uVar14 + 8) -
                 *(float *)((longlong)local_6c8 + uVar14 + 8);
        *(float *)((longlong)afStack_3c8 + uVar14) = fVar52;
        *(float *)((longlong)afStack_3c8 + uVar14 + 4) = fVar51;
        *(float *)((longlong)afStack_3c8 + uVar14 + 8) = fVar53;
        *(float *)((longlong)afStack_3c8 + uVar14 + 0xc) = fVar47 - fVar50;
        fVar47 = fVar52 * fVar52 + fVar51 * fVar51 + fVar53 * fVar53;
        if (fVar47 <= 1.17549435e-35) goto code_r0x000142cd6856;
        fVar50 = *(float *)((longlong)local_4c8 + uVar14);
        fVar52 = *(float *)((longlong)local_4c8 + uVar14 + 4);
        fVar51 = *(float *)((longlong)local_4c8 + uVar14 + 8);
        fVar53 = *(float *)((longlong)local_4c8 + uVar14 + 0xc);
        fVar41 = *(float *)((longlong)local_4c8 + uVar14 + 0x10);
        fVar44 = *(float *)((longlong)local_4c8 + uVar14 + 0x14);
        fVar46 = *(float *)((longlong)local_4c8 + uVar14 + 0x18);
        fVar48 = *(float *)((longlong)local_4c8 + uVar14 + 0x1c);
        fVar47 = SQRT(fVar47);
        fVar40 = fVar50 + fVar41;
        fVar42 = fVar52 + fVar44;
        fVar43 = fVar51 + fVar46;
        fVar45 = fVar53 + fVar48;
        uVar16 = uVar16 + 1;
        *(float *)((longlong)local_5c8 + uVar14) = fVar47;
        *(float *)((longlong)local_5c8 + uVar14 + 4) = fVar47;
        *(float *)((longlong)local_5c8 + uVar14 + 8) = fVar47;
        *(float *)((longlong)local_5c8 + uVar14 + 0xc) = fVar47;
        uVar14 = uVar14 + 0x10;
        auVar24._4_4_ = fVar42;
        auVar24._0_4_ = fVar40;
        auVar24._8_4_ = fVar43;
        auVar24._12_4_ = fVar45;
        auVar24 = divps(_DAT_142fa62f0,auVar24);
        fVar47 = (float)(auVar24._0_4_ & -(uint)(1.17549435e-35 < ABS(fVar40)));
        fVar40 = (float)(auVar24._4_4_ & -(uint)(1.17549435e-35 < ABS(fVar42)));
        fVar42 = (float)(auVar24._8_4_ & -(uint)(1.17549435e-35 < ABS(fVar43)));
        fVar43 = (float)(auVar24._12_4_ & -(uint)(1.17549435e-35 < ABS(fVar45)));
        pfVar19[-4] = fVar50 * fVar47;
        pfVar19[-3] = fVar52 * fVar40;
        pfVar19[-2] = fVar51 * fVar42;
        pfVar19[-1] = fVar53 * fVar43;
        *pfVar19 = fVar41 * fVar47;
        pfVar19[1] = fVar44 * fVar40;
        pfVar19[2] = fVar46 * fVar42;
        pfVar19[3] = fVar48 * fVar43;
        pfVar19 = pfVar19 + 8;
      } while ((longlong)uVar16 < lVar23);
    }
    fVar47 = local_6c8[lVar23 * 4];
    fVar50 = local_6c8[lVar23 * 4 + 1];
    fVar52 = local_6c8[lVar23 * 4 + 2];
    fVar51 = fVar47 * fVar47 + fVar50 * fVar50 + fVar52 * fVar52;
    if ((1.17549435e-35 < fVar51) &&
       (fVar53 = fVar66 * fVar66 + fVar67 * fVar67 + fVar68 * fVar68, 1.17549435e-35 < fVar53)) {
      fVar53 = SQRT(fVar53);
      auVar59._0_4_ = SQRT(fVar51);
      fVar41 = 1.0 / fVar53;
      fVar51 = 1.0 / auVar59._0_4_;
      auVar59._4_4_ = auVar59._0_4_;
      auVar59._8_4_ = auVar59._0_4_;
      auVar59._12_4_ = auVar59._0_4_;
      auVar32._4_4_ = fVar53;
      auVar32._0_4_ = fVar53;
      auVar32._8_4_ = fVar53;
      auVar32._12_4_ = fVar53;
      auVar24 = divps(auVar59,auVar32);
      fVar47 = fVar51 * fVar47;
      fVar50 = fVar51 * fVar50;
      fVar51 = fVar51 * fVar52;
      fVar52 = (fVar41 * fVar66 + fVar47) * 0.5;
      fVar53 = (fVar41 * fVar67 + fVar50) * 0.5;
      fVar41 = (fVar41 * fVar68 + fVar51) * 0.5;
      fVar42 = fVar53 * fVar47 - fVar50 * fVar52;
      fVar40 = fVar41 * fVar50 - fVar51 * fVar53;
      fVar43 = fVar52 * fVar51 - fVar47 * fVar41;
      fVar48 = fVar47 * fVar52 + fVar50 * fVar53 + fVar51 * fVar41;
      fVar53 = fVar43 * fVar43 + fVar40 * fVar40;
      fVar41 = fVar40 * fVar40 + fVar43 * fVar43;
      fVar44 = fVar48 * fVar48 + fVar42 * fVar42;
      fVar46 = fVar42 * fVar42 + fVar48 * fVar48;
      fVar52 = fVar44 + fVar53;
      auVar25._4_4_ = -(uint)(5.684342e-12 < fVar46 + fVar41);
      auVar25._0_4_ = -(uint)(5.684342e-12 < fVar52);
      auVar25._8_4_ = -(uint)(5.684342e-12 < fVar53 + fVar44);
      auVar25._12_4_ = -(uint)(5.684342e-12 < fVar41 + fVar46);
      iVar13 = movmskps((int)uVar14,auVar25);
      if (iVar13 != 0xf) {
        auVar26._4_4_ = -(uint)(0.5 < ABS(fVar47));
        auVar26._0_4_ = -(uint)(0.5 < ABS(fVar47));
        auVar26._8_4_ = -(uint)(0.5 < ABS(fVar47));
        auVar26._12_4_ = -(uint)(0.5 < ABS(fVar47));
        iVar13 = movmskps(iVar13,auVar26);
        if (iVar13 == 0xf) {
          fVar40 = fVar50 * 1.0;
          fVar52 = fVar50 * 0.0;
          fVar43 = -fVar47 * 1.0;
          fVar42 = -fVar47 * 0.0;
          fVar51 = fVar50;
          fVar50 = fVar47;
        }
        else {
          fVar43 = -fVar50 * 0.0;
          fVar42 = -fVar50 * 1.0;
          fVar40 = fVar51 * 0.0;
          fVar52 = fVar51 * 1.0;
        }
        fVar40 = -fVar50 * 0.0 + fVar40;
        fVar43 = fVar43 + fVar52;
        fVar42 = fVar42 + fVar51 * 0.0;
        fVar48 = -fVar50 * 0.0 + fVar51 * 0.0;
        fVar52 = fVar48 * fVar48 + fVar42 * fVar42 + fVar43 * fVar43 + fVar40 * fVar40;
      }
      fVar47 = 1.0 / SQRT(fVar52);
      fVar40 = fVar40 * fVar47;
      fVar43 = fVar43 * fVar47;
      fVar42 = fVar42 * fVar47;
      fVar48 = fVar48 * fVar47;
      if (1 < lVar23) {
        pauVar15 = (undefined1 (*) [16])local_6b8;
        lVar17 = lVar22 + -2;
        do {
          fVar47 = *(float *)*pauVar15;
          fVar50 = *(float *)((longlong)*pauVar15 + 4);
          fVar52 = *(float *)((longlong)*pauVar15 + 8);
          fVar51 = *(float *)((longlong)*pauVar15 + 0xc);
          fVar44 = (fVar52 * fVar43 - fVar50 * fVar42) + fVar47 * fVar48;
          fVar41 = (fVar47 * fVar42 - fVar52 * fVar40) + fVar50 * fVar48;
          fVar46 = (fVar50 * fVar40 - fVar47 * fVar43) + fVar52 * fVar48;
          fVar45 = (fVar51 * fVar48 - fVar51 * fVar48) + fVar51 * fVar48;
          fVar53 = fVar41 * fVar40 - fVar44 * fVar43;
          fVar41 = fVar46 * fVar43 - fVar41 * fVar42;
          fVar44 = fVar44 * fVar42 - fVar46 * fVar40;
          fVar46 = fVar45 * fVar48 - fVar45 * fVar48;
          auVar27._0_4_ = (fVar41 + fVar41 + fVar47) * auVar24._0_4_;
          auVar27._4_4_ = (fVar44 + fVar44 + fVar50) * auVar24._4_4_;
          auVar27._8_4_ = (fVar53 + fVar53 + fVar52) * auVar24._8_4_;
          auVar27._12_4_ = (fVar46 + fVar46 + fVar51) * auVar24._12_4_;
          *pauVar15 = auVar27;
          pauVar15 = pauVar15 + 1;
          lVar17 = lVar17 + -1;
        } while (lVar17 != 0);
      }
      fVar47 = param_1[5];
      uVar14 = (ulonglong)(uint)fVar47;
      local_6c8[lVar23 * 4] = fVar66;
      local_6c8[lVar23 * 4 + 1] = fVar67;
      local_6c8[lVar23 * 4 + 2] = fVar68;
      local_6c8[lVar23 * 4 + 3] = fVar58 - fVar10;
      fVar58 = param_1[8];
      fVar50 = param_1[9];
      fVar52 = param_1[10];
      fVar51 = param_1[0xb];
      if (0 < (int)fVar47) {
        uVar16 = (ulonglong)(uint)fVar47;
        do {
          uVar20 = uVar21;
          if (3 < lVar23) {
            pfVar19 = local_2c8 + 4;
            lVar17 = (lVar22 - 5U >> 2) + 1;
            uVar20 = lVar17 * 4;
            uVar18 = uVar21;
            do {
              fVar47 = *(float *)((longlong)local_6b8 + uVar18 + 4);
              fVar66 = *(float *)((longlong)local_6b8 + uVar18 + 8);
              fVar67 = *(float *)((longlong)local_6b8 + uVar18 + 0xc);
              fVar68 = *(float *)((longlong)local_6c8 + uVar18 + 4);
              fVar53 = *(float *)((longlong)local_6c8 + uVar18 + 8);
              fVar41 = *(float *)((longlong)local_6c8 + uVar18 + 0xc);
              fVar54 = *(float *)((longlong)local_6b8 + uVar18) -
                       *(float *)((longlong)local_6c8 + uVar18);
              fVar55 = fVar47 - fVar68;
              fVar56 = fVar66 - fVar53;
              fVar42 = fVar54 * fVar54 + fVar55 * fVar55 + fVar56 * fVar56;
              fVar44 = *(float *)((longlong)local_5c8 + uVar18 + 4);
              fVar46 = *(float *)((longlong)local_5c8 + uVar18 + 8);
              fVar48 = *(float *)((longlong)local_5c8 + uVar18 + 0xc);
              fVar40 = *(float *)((longlong)local_5c8 + uVar18) *
                       *(float *)((longlong)local_5c8 + uVar18);
              fVar44 = fVar44 * fVar44;
              fVar46 = fVar46 * fVar46;
              fVar48 = fVar48 * fVar48;
              auVar28._0_4_ = fVar40 + fVar40;
              auVar28._4_4_ = fVar44 + fVar44;
              auVar28._8_4_ = fVar46 + fVar46;
              auVar28._12_4_ = fVar48 + fVar48;
              auVar2._4_4_ = fVar42 + fVar44;
              auVar2._0_4_ = fVar42 + fVar40;
              auVar2._8_4_ = fVar42 + fVar46;
              auVar2._12_4_ = fVar42 + fVar48;
              auVar24 = divps(auVar28,auVar2);
              fVar44 = pfVar19[-3];
              fVar46 = pfVar19[-2];
              fVar48 = pfVar19[-1];
              fVar54 = -((1.0 - auVar24._0_4_) * fVar58) * fVar54;
              fVar55 = -((1.0 - auVar24._4_4_) * fVar50) * fVar55;
              fVar56 = -((1.0 - auVar24._8_4_) * fVar52) * fVar56;
              fVar65 = -((1.0 - auVar24._12_4_) * fVar51) * (fVar67 - fVar41);
              fVar63 = fVar54 * *pfVar19 + *(float *)((longlong)local_6b8 + uVar18);
              fVar47 = fVar55 * pfVar19[1] + fVar47;
              fVar66 = fVar56 * pfVar19[2] + fVar66;
              fVar67 = fVar65 * pfVar19[3] + fVar67;
              fVar40 = pfVar19[8];
              fVar42 = pfVar19[9];
              fVar43 = pfVar19[10];
              fVar45 = pfVar19[0xb];
              *(float *)((longlong)local_6c8 + uVar18) =
                   *(float *)((longlong)local_6c8 + uVar18) - pfVar19[-4] * fVar54;
              *(float *)((longlong)local_6c8 + uVar18 + 4) = fVar68 - fVar44 * fVar55;
              *(float *)((longlong)local_6c8 + uVar18 + 8) = fVar53 - fVar46 * fVar56;
              *(float *)((longlong)local_6c8 + uVar18 + 0xc) = fVar41 - fVar48 * fVar65;
              fVar68 = *(float *)((longlong)local_6b8 + uVar18 + 0x10);
              fVar53 = *(float *)((longlong)local_6b8 + uVar18 + 0x14);
              fVar41 = *(float *)((longlong)local_6b8 + uVar18 + 0x18);
              fVar44 = *(float *)((longlong)local_6b8 + uVar18 + 0x1c);
              fVar56 = fVar68 - fVar63;
              fVar65 = fVar53 - fVar47;
              fVar57 = fVar41 - fVar66;
              fVar49 = fVar56 * fVar56 + fVar65 * fVar65 + fVar57 * fVar57;
              fVar46 = *(float *)((longlong)local_5c8 + uVar18 + 0x10);
              fVar48 = *(float *)((longlong)local_5c8 + uVar18 + 0x14);
              fVar54 = *(float *)((longlong)local_5c8 + uVar18 + 0x18);
              fVar55 = *(float *)((longlong)local_5c8 + uVar18 + 0x1c);
              fVar46 = fVar46 * fVar46;
              fVar48 = fVar48 * fVar48;
              fVar54 = fVar54 * fVar54;
              fVar55 = fVar55 * fVar55;
              auVar29._0_4_ = fVar46 + fVar46;
              auVar29._4_4_ = fVar48 + fVar48;
              auVar29._8_4_ = fVar54 + fVar54;
              auVar29._12_4_ = fVar55 + fVar55;
              auVar3._4_4_ = fVar49 + fVar48;
              auVar3._0_4_ = fVar49 + fVar46;
              auVar3._8_4_ = fVar49 + fVar54;
              auVar3._12_4_ = fVar49 + fVar55;
              auVar24 = divps(auVar29,auVar3);
              fVar56 = -((1.0 - auVar24._0_4_) * fVar58) * fVar56;
              fVar65 = -((1.0 - auVar24._4_4_) * fVar50) * fVar65;
              fVar57 = -((1.0 - auVar24._8_4_) * fVar52) * fVar57;
              fVar46 = -((1.0 - auVar24._12_4_) * fVar51) * (fVar44 - fVar67);
              auVar64._0_4_ = fVar63 - pfVar19[4] * fVar56;
              auVar64._4_4_ = fVar47 - pfVar19[5] * fVar65;
              auVar64._8_4_ = fVar66 - pfVar19[6] * fVar57;
              auVar64._12_4_ = fVar67 - pfVar19[7] * fVar46;
              fVar68 = fVar40 * fVar56 + fVar68;
              fVar53 = fVar42 * fVar65 + fVar53;
              fVar41 = fVar43 * fVar57 + fVar41;
              fVar44 = fVar45 * fVar46 + fVar44;
              fVar47 = *(float *)((longlong)local_6b8 + uVar18 + 0x20);
              fVar66 = *(float *)((longlong)local_6b8 + uVar18 + 0x24);
              fVar67 = *(float *)((longlong)local_6b8 + uVar18 + 0x28);
              fVar46 = *(float *)((longlong)local_6b8 + uVar18 + 0x2c);
              *(undefined1 (*) [16])((longlong)local_6b8 + uVar18) = auVar64;
              fVar45 = fVar47 - fVar68;
              fVar54 = fVar66 - fVar53;
              fVar55 = fVar67 - fVar41;
              fVar56 = fVar45 * fVar45 + fVar54 * fVar54 + fVar55 * fVar55;
              fVar48 = *(float *)((longlong)local_5c8 + uVar18 + 0x20);
              fVar40 = *(float *)((longlong)local_5c8 + uVar18 + 0x24);
              fVar42 = *(float *)((longlong)local_5c8 + uVar18 + 0x28);
              fVar43 = *(float *)((longlong)local_5c8 + uVar18 + 0x2c);
              fVar48 = fVar48 * fVar48;
              fVar40 = fVar40 * fVar40;
              fVar42 = fVar42 * fVar42;
              fVar43 = fVar43 * fVar43;
              auVar30._0_4_ = fVar48 + fVar48;
              auVar30._4_4_ = fVar40 + fVar40;
              auVar30._8_4_ = fVar42 + fVar42;
              auVar30._12_4_ = fVar43 + fVar43;
              auVar4._4_4_ = fVar56 + fVar40;
              auVar4._0_4_ = fVar56 + fVar48;
              auVar4._8_4_ = fVar56 + fVar42;
              auVar4._12_4_ = fVar56 + fVar43;
              auVar24 = divps(auVar30,auVar4);
              fVar48 = pfVar19[0xd];
              fVar40 = pfVar19[0xe];
              fVar42 = pfVar19[0xf];
              fVar45 = -((1.0 - auVar24._0_4_) * fVar58) * fVar45;
              fVar54 = -((1.0 - auVar24._4_4_) * fVar50) * fVar54;
              fVar55 = -((1.0 - auVar24._8_4_) * fVar52) * fVar55;
              fVar43 = -((1.0 - auVar24._12_4_) * fVar51) * (fVar46 - fVar44);
              *(float *)((longlong)local_6b8 + uVar18 + 0x10) = fVar68 - pfVar19[0xc] * fVar45;
              *(float *)((longlong)local_6b8 + uVar18 + 0x14) = fVar53 - fVar48 * fVar54;
              *(float *)((longlong)local_6b8 + uVar18 + 0x18) = fVar41 - fVar40 * fVar55;
              *(float *)((longlong)local_6b8 + uVar18 + 0x1c) = fVar44 - fVar42 * fVar43;
              fVar47 = pfVar19[0x10] * fVar45 + fVar47;
              fVar66 = pfVar19[0x11] * fVar54 + fVar66;
              fVar67 = pfVar19[0x12] * fVar55 + fVar67;
              fVar46 = pfVar19[0x13] * fVar43 + fVar46;
              auVar24 = *(undefined1 (*) [16])(auStack_688 + uVar18);
              fVar43 = auVar24._0_4_ - fVar47;
              fVar45 = auVar24._4_4_ - fVar66;
              fVar54 = auVar24._8_4_ - fVar67;
              fVar48 = fVar43 * fVar43 + fVar45 * fVar45 + fVar54 * fVar54;
              fVar68 = *(float *)((longlong)local_5c8 + uVar18 + 0x30);
              fVar53 = *(float *)((longlong)local_5c8 + uVar18 + 0x34);
              fVar41 = *(float *)((longlong)local_5c8 + uVar18 + 0x38);
              fVar44 = *(float *)((longlong)local_5c8 + uVar18 + 0x3c);
              fVar68 = fVar68 * fVar68;
              fVar53 = fVar53 * fVar53;
              fVar41 = fVar41 * fVar41;
              fVar44 = fVar44 * fVar44;
              auVar31._0_4_ = fVar68 + fVar68;
              auVar31._4_4_ = fVar53 + fVar53;
              auVar31._8_4_ = fVar41 + fVar41;
              auVar31._12_4_ = fVar44 + fVar44;
              auVar5._4_4_ = fVar48 + fVar53;
              auVar5._0_4_ = fVar48 + fVar68;
              auVar5._8_4_ = fVar48 + fVar41;
              auVar5._12_4_ = fVar48 + fVar44;
              auVar32 = divps(auVar31,auVar5);
              pfVar1 = pfVar19 + 0x14;
              fVar68 = pfVar19[0x15];
              fVar53 = pfVar19[0x16];
              fVar41 = pfVar19[0x17];
              fVar43 = -((1.0 - auVar32._0_4_) * fVar58) * fVar43;
              fVar45 = -((1.0 - auVar32._4_4_) * fVar50) * fVar45;
              fVar54 = -((1.0 - auVar32._8_4_) * fVar52) * fVar54;
              fVar55 = -((1.0 - auVar32._12_4_) * fVar51) * (auVar24._12_4_ - fVar46);
              fVar44 = pfVar19[0x18];
              fVar48 = pfVar19[0x19];
              fVar40 = pfVar19[0x1a];
              fVar42 = pfVar19[0x1b];
              pfVar19 = pfVar19 + 0x20;
              *(float *)((longlong)local_6b8 + uVar18 + 0x20) = fVar47 - *pfVar1 * fVar43;
              *(float *)((longlong)local_6b8 + uVar18 + 0x24) = fVar66 - fVar68 * fVar45;
              *(float *)((longlong)local_6b8 + uVar18 + 0x28) = fVar67 - fVar53 * fVar54;
              *(float *)((longlong)local_6b8 + uVar18 + 0x2c) = fVar46 - fVar41 * fVar55;
              auVar33._0_4_ = fVar44 * fVar43 + auVar24._0_4_;
              auVar33._4_4_ = fVar48 * fVar45 + auVar24._4_4_;
              auVar33._8_4_ = fVar40 * fVar54 + auVar24._8_4_;
              auVar33._12_4_ = fVar42 * fVar55 + auVar24._12_4_;
              *(undefined1 (*) [16])(auStack_688 + uVar18) = auVar33;
              uVar18 = uVar18 + 0x40;
              lVar17 = lVar17 + -1;
              uVar14 = 0;
            } while (lVar17 != 0);
          }
          if ((longlong)uVar20 < lVar23) {
            pfVar19 = local_2c8 + uVar20 * 8 + 4;
            uVar14 = uVar20 << 4;
            lVar17 = lVar23 - uVar20;
            do {
              fVar47 = *(float *)((longlong)local_6b8 + uVar14 + 4);
              fVar66 = *(float *)((longlong)local_6b8 + uVar14 + 8);
              fVar67 = *(float *)((longlong)local_6b8 + uVar14 + 0xc);
              fVar68 = *(float *)((longlong)local_6c8 + uVar14 + 4);
              fVar53 = *(float *)((longlong)local_6c8 + uVar14 + 8);
              fVar41 = *(float *)((longlong)local_6c8 + uVar14 + 0xc);
              fVar42 = *(float *)((longlong)local_6b8 + uVar14) -
                       *(float *)((longlong)local_6c8 + uVar14);
              fVar43 = fVar47 - fVar68;
              fVar45 = fVar66 - fVar53;
              fVar54 = fVar42 * fVar42 + fVar43 * fVar43 + fVar45 * fVar45;
              fVar44 = *(float *)((longlong)local_5c8 + uVar14 + 4);
              fVar46 = *(float *)((longlong)local_5c8 + uVar14 + 8);
              fVar48 = *(float *)((longlong)local_5c8 + uVar14 + 0xc);
              fVar40 = *(float *)((longlong)local_5c8 + uVar14) *
                       *(float *)((longlong)local_5c8 + uVar14);
              fVar44 = fVar44 * fVar44;
              fVar46 = fVar46 * fVar46;
              fVar48 = fVar48 * fVar48;
              auVar34._0_4_ = fVar40 + fVar40;
              auVar34._4_4_ = fVar44 + fVar44;
              auVar34._8_4_ = fVar46 + fVar46;
              auVar34._12_4_ = fVar48 + fVar48;
              auVar6._4_4_ = fVar54 + fVar44;
              auVar6._0_4_ = fVar54 + fVar40;
              auVar6._8_4_ = fVar54 + fVar46;
              auVar6._12_4_ = fVar54 + fVar48;
              auVar24 = divps(auVar34,auVar6);
              fVar42 = -((1.0 - auVar24._0_4_) * fVar58) * fVar42;
              fVar43 = -((1.0 - auVar24._4_4_) * fVar50) * fVar43;
              fVar45 = -((1.0 - auVar24._8_4_) * fVar52) * fVar45;
              fVar46 = -((1.0 - auVar24._12_4_) * fVar51) * (fVar67 - fVar41);
              auVar60._0_4_ = *(float *)((longlong)local_6c8 + uVar14) - pfVar19[-4] * fVar42;
              auVar60._4_4_ = fVar68 - pfVar19[-3] * fVar43;
              auVar60._8_4_ = fVar53 - pfVar19[-2] * fVar45;
              auVar60._12_4_ = fVar41 - pfVar19[-1] * fVar46;
              fVar68 = *pfVar19;
              fVar53 = pfVar19[1];
              fVar41 = pfVar19[2];
              fVar44 = pfVar19[3];
              pfVar19 = pfVar19 + 8;
              *(undefined1 (*) [16])((longlong)local_6c8 + uVar14) = auVar60;
              auVar35._0_4_ = fVar68 * fVar42 + *(float *)((longlong)local_6b8 + uVar14);
              auVar35._4_4_ = fVar53 * fVar43 + fVar47;
              auVar35._8_4_ = fVar41 * fVar45 + fVar66;
              auVar35._12_4_ = fVar44 * fVar46 + fVar67;
              *(undefined1 (*) [16])((longlong)local_6b8 + uVar14) = auVar35;
              uVar14 = uVar14 + 0x10;
              lVar17 = lVar17 + -1;
            } while (lVar17 != 0);
          }
          uVar16 = uVar16 - 1;
        } while (uVar16 != 0);
      }
      uVar16 = uVar21;
      uVar20 = uVar21;
      if (0 < (int)fVar62 + -1) {
        do {
          fVar62 = *(float *)((longlong)local_6c8 + uVar16 + 4);
          fVar58 = *(float *)((longlong)local_6c8 + uVar16 + 8);
          fVar47 = *(float *)((longlong)local_6c8 + uVar16 + 0xc);
          fVar50 = *(float *)((longlong)local_6b8 + uVar16) -
                   *(float *)((longlong)local_6c8 + uVar16);
          fVar52 = *(float *)((longlong)local_6b8 + uVar16 + 4) - fVar62;
          fVar51 = *(float *)((longlong)local_6b8 + uVar16 + 8) - fVar58;
          fVar66 = fVar50 * fVar50 + fVar52 * fVar52 + fVar51 * fVar51;
          if (fVar66 <= 1.17549435e-35) goto code_r0x000142cd6856;
          fVar44 = *(float *)((longlong)local_5c8 + uVar16 + 4);
          fVar46 = *(float *)((longlong)local_5c8 + uVar16 + 8);
          fVar48 = *(float *)((longlong)local_5c8 + uVar16 + 0xc);
          fVar66 = SQRT(fVar66);
          fVar40 = 1.0 / fVar66;
          fVar67 = (1.0 - param_1[0xc]) * *(float *)((longlong)local_5c8 + uVar16);
          fVar68 = (1.0 - param_1[0xd]) * fVar44;
          fVar53 = (1.0 - param_1[0xe]) * fVar46;
          fVar41 = (1.0 - param_1[0xf]) * fVar48;
          auVar36._4_4_ = -(uint)(fVar66 < fVar68);
          auVar36._0_4_ = -(uint)(fVar66 < fVar67);
          auVar36._8_4_ = -(uint)(fVar66 < fVar53);
          auVar36._12_4_ = -(uint)(fVar66 < fVar41);
          iVar13 = movmskps((int)uVar14,auVar36);
          if (iVar13 == 0xf) {
            uVar14 = 0xf;
LAB_142cd65eb:
            *(float *)((longlong)local_6b8 + uVar16) =
                 fVar50 * fVar40 * fVar67 + *(float *)((longlong)local_6c8 + uVar16);
            *(float *)((longlong)local_6b8 + uVar16 + 4) = fVar52 * fVar40 * fVar68 + fVar62;
            *(float *)((longlong)local_6b8 + uVar16 + 8) = fVar51 * fVar40 * fVar53 + fVar58;
            *(float *)((longlong)local_6b8 + uVar16 + 0xc) =
                 (*(float *)((longlong)local_6b8 + uVar16 + 0xc) - fVar47) * fVar40 * fVar41 +
                 fVar47;
          }
          else {
            fVar67 = (param_1[0xc] + 1.0) * *(float *)((longlong)local_5c8 + uVar16);
            fVar68 = (param_1[0xd] + 1.0) * fVar44;
            fVar53 = (param_1[0xe] + 1.0) * fVar46;
            fVar41 = (param_1[0xf] + 1.0) * fVar48;
            auVar37._4_4_ = -(uint)(fVar68 < fVar66);
            auVar37._0_4_ = -(uint)(fVar67 < fVar66);
            auVar37._8_4_ = -(uint)(fVar53 < fVar66);
            auVar37._12_4_ = -(uint)(fVar41 < fVar66);
            uVar12 = movmskps(iVar13,auVar37);
            uVar14 = (ulonglong)uVar12;
            if (uVar12 == 0xf) goto LAB_142cd65eb;
          }
          uVar20 = uVar20 + 1;
          uVar16 = uVar16 + 0x10;
        } while ((longlong)uVar20 < lVar23);
      }
      *param_2 = fVar7;
      param_2[1] = fVar8;
      param_2[2] = fVar9;
      param_2[3] = fVar10;
      lVar22 = (longlong)(int)param_1[4];
      uVar14 = lVar22 * 0x20;
      uVar11 = *(undefined8 *)(param_3 + lVar22 * 8 + -4 + 2);
      *(undefined8 *)(param_2 + lVar22 * 8 + -4) = *(undefined8 *)(param_3 + lVar22 * 8 + -4);
      *(undefined8 *)(param_2 + lVar22 * 8 + -4 + 2) = uVar11;
      if (0 < lVar23) {
        pfVar19 = param_3 + 4;
        uVar16 = uVar21;
        do {
          fVar62 = *(float *)((longlong)local_6b8 + uVar21 + 4);
          fVar58 = *(float *)((longlong)local_6b8 + uVar21 + 8);
          fVar47 = *(float *)((longlong)local_6b8 + uVar21 + 0xc);
          fVar50 = *(float *)((longlong)local_6b8 + uVar21) -
                   *(float *)((longlong)local_6c8 + uVar21);
          fVar52 = fVar62 - *(float *)((longlong)local_6c8 + uVar21 + 4);
          fVar51 = fVar58 - *(float *)((longlong)local_6c8 + uVar21 + 8);
          pfVar1 = (float *)((longlong)pfVar19 + ((longlong)param_2 - (longlong)param_3) + 0x10);
          *pfVar1 = *(float *)((longlong)local_6b8 + uVar21) + fVar7;
          pfVar1[1] = fVar62 + fVar8;
          pfVar1[2] = fVar58 + fVar9;
          pfVar1[3] = fVar47 + fVar10;
          fVar62 = fVar50 * fVar50 + fVar52 * fVar52 + fVar51 * fVar51;
          if (1.17549435e-35 < fVar62) {
            fVar58 = *(float *)((longlong)afStack_3c8 + uVar21);
            fVar47 = *(float *)((longlong)afStack_3c8 + uVar21 + 4);
            fVar66 = *(float *)((longlong)afStack_3c8 + uVar21 + 8);
            fVar67 = 1.0 / SQRT(fVar58 * fVar58 + fVar47 * fVar47 + fVar66 * fVar66);
            fVar62 = 1.0 / SQRT(fVar62);
            fVar58 = fVar67 * fVar58;
            fVar47 = fVar67 * fVar47;
            fVar67 = fVar67 * fVar66;
            fVar50 = (fVar62 * fVar50 + fVar58) * 0.5;
            fVar52 = (fVar62 * fVar52 + fVar47) * 0.5;
            fVar62 = (fVar62 * fVar51 + fVar67) * 0.5;
            fVar53 = fVar52 * fVar58 - fVar47 * fVar50;
            fVar41 = fVar62 * fVar47 - fVar67 * fVar52;
            fVar44 = fVar50 * fVar67 - fVar58 * fVar62;
            fVar68 = fVar50 * fVar58 + fVar52 * fVar47 + fVar62 * fVar67;
            fVar50 = fVar44 * fVar44 + fVar41 * fVar41;
            fVar52 = fVar41 * fVar41 + fVar44 * fVar44;
            fVar51 = fVar68 * fVar68 + fVar53 * fVar53;
            fVar66 = fVar53 * fVar53 + fVar68 * fVar68;
            fVar62 = fVar51 + fVar50;
            auVar38._4_4_ = -(uint)(5.684342e-12 < fVar66 + fVar52);
            auVar38._0_4_ = -(uint)(5.684342e-12 < fVar62);
            auVar38._8_4_ = -(uint)(5.684342e-12 < fVar50 + fVar51);
            auVar38._12_4_ = -(uint)(5.684342e-12 < fVar52 + fVar66);
            iVar13 = movmskps((int)uVar14,auVar38);
            if (iVar13 == 0xf) {
              uVar12 = 0xf;
            }
            else {
              auVar39._4_4_ = -(uint)(0.5 < ABS(fVar58));
              auVar39._0_4_ = -(uint)(0.5 < ABS(fVar58));
              auVar39._8_4_ = -(uint)(0.5 < ABS(fVar58));
              auVar39._12_4_ = -(uint)(0.5 < ABS(fVar58));
              uVar12 = movmskps(iVar13,auVar39);
              if (uVar12 == 0xf) {
                fVar41 = fVar47 * 1.0;
                fVar44 = fVar47 * 0.0;
                fVar62 = -fVar58 * 1.0;
                fVar53 = -fVar58 * 0.0;
                fVar67 = fVar47;
                fVar47 = fVar58;
              }
              else {
                fVar41 = fVar67 * 0.0;
                fVar44 = fVar67 * 1.0;
                fVar62 = -fVar47 * 0.0;
                fVar53 = -fVar47 * 1.0;
              }
              fVar41 = fVar41 + -fVar47 * 0.0;
              fVar44 = fVar44 + fVar62;
              fVar53 = fVar67 * 0.0 + fVar53;
              fVar68 = fVar67 * 0.0 + -fVar47 * 0.0;
              fVar62 = fVar68 * fVar68 + fVar53 * fVar53 + fVar44 * fVar44 + fVar41 * fVar41;
            }
            uVar14 = (ulonglong)uVar12;
            fVar52 = 1.0 / SQRT(fVar62);
            fVar62 = *pfVar19;
            fVar58 = pfVar19[1];
            fVar47 = pfVar19[2];
            fVar50 = pfVar19[3];
            fVar41 = fVar41 * fVar52;
            fVar44 = fVar44 * fVar52;
            fVar53 = fVar53 * fVar52;
            fVar68 = fVar68 * fVar52;
            auVar61._0_4_ = fVar68 * fVar62 + fVar50 * fVar41 + -fVar53 * fVar58 + fVar44 * fVar47;
            auVar61._4_4_ = fVar53 * fVar62 + fVar50 * fVar44 + fVar68 * fVar58 + -fVar41 * fVar47;
            auVar61._8_4_ = -fVar44 * fVar62 + fVar50 * fVar53 + fVar41 * fVar58 + fVar68 * fVar47;
            auVar61._12_4_ =
                 -fVar41 * fVar62 + fVar50 * fVar68 + -fVar44 * fVar58 + -fVar53 * fVar47;
            *(undefined1 (*) [16])((longlong)pfVar19 + ((longlong)param_2 - (longlong)param_3)) =
                 auVar61;
          }
          uVar16 = uVar16 + 1;
          uVar21 = uVar21 + 0x10;
          pfVar19 = pfVar19 + 8;
        } while ((longlong)uVar16 < lVar23);
      }
    }
  }
code_r0x000142cd6856:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_c8 ^ (ulonglong)local_6c8);
}

