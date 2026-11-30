
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_142ceb9c0(longlong *param_1,longlong param_2)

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
  undefined4 *puVar18;
  short sVar19;
  undefined1 auVar20 [16];
  float fVar21;
  float fVar22;
  float fVar23;
  float fVar24;
  float fVar25;
  float fVar26;
  float fVar27;
  float fVar28;
  float fVar29;
  int iVar30;
  ulonglong in_RAX;
  longlong lVar31;
  longlong lVar32;
  longlong lVar33;
  longlong lVar34;
  ulonglong uVar35;
  ulonglong uVar36;
  ulonglong uVar37;
  longlong lVar38;
  longlong lVar39;
  longlong lVar40;
  longlong lVar41;
  longlong lVar42;
  uint uVar43;
  ulonglong uVar44;
  byte bVar45;
  longlong lVar46;
  uint uVar47;
  uint uVar48;
  uint uVar49;
  undefined1 auVar50 [16];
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
  float fVar64;
  undefined1 auVar65 [16];
  float fVar66;
  float fVar67;
  float fVar68;
  float fVar69;
  float fVar70;
  float fVar71;
  float fVar72;
  float fVar73;
  float fVar74;
  float fVar75;
  undefined1 auVar76 [16];
  
  fVar56 = (float)DAT_142f84a00;
  fVar73 = DAT_142f84a00._4_4_;
  fVar74 = DAT_142f84a00._8_4_;
  fVar75 = DAT_142f84a00._12_4_;
  auVar76 = _DAT_142f84a00;
  if ((0 < *(short *)((longlong)param_1 + 0xfa)) &&
     (uVar35 = 0, uVar36 = uVar35, uVar37 = uVar35, uVar44 = uVar35,
     0 < *(short *)((longlong)param_1 + 0xe4))) {
    do {
      if (*(float *)(uVar37 + param_1[2]) <= 0.0) {
        lVar46 = param_1[0x2f];
        pfVar1 = (float *)(uVar36 + param_1[0xb]);
        fVar67 = *pfVar1;
        fVar61 = pfVar1[1];
        fVar62 = pfVar1[2];
        fVar63 = pfVar1[3];
        pfVar1 = (float *)(uVar36 + *param_1);
        fVar64 = *pfVar1;
        fVar68 = pfVar1[1];
        fVar70 = pfVar1[2];
        lVar40 = param_1[0xc];
        lVar31 = (longlong)*(short *)(lVar40 + uVar35) * 0x40;
        lVar33 = (longlong)*(short *)(lVar40 + 2 + uVar35) * 0x40;
        lVar38 = (longlong)*(short *)(lVar40 + 4 + uVar35) * 0x40;
        lVar40 = (longlong)*(short *)(lVar40 + 6 + uVar35) * 0x40;
        pfVar6 = (float *)(lVar31 + 0x10 + lVar46);
        fVar72 = pfVar6[3];
        pfVar1 = (float *)(lVar31 + lVar46);
        fVar21 = pfVar1[3];
        pfVar7 = (float *)(lVar31 + 0x20 + lVar46);
        fVar22 = pfVar7[3];
        pfVar2 = (float *)(lVar33 + lVar46);
        fVar23 = pfVar2[3];
        pfVar8 = (float *)(lVar31 + 0x30 + lVar46);
        fVar57 = pfVar8[3];
        pfVar3 = (float *)(lVar38 + lVar46);
        fVar58 = pfVar3[3];
        pfVar4 = (float *)(lVar40 + lVar46);
        fVar59 = pfVar4[3];
        pfVar9 = (float *)(lVar33 + 0x30 + lVar46);
        fVar60 = pfVar9[3];
        pfVar10 = (float *)(lVar38 + 0x30 + lVar46);
        fVar51 = pfVar10[3];
        pfVar11 = (float *)(lVar40 + 0x30 + lVar46);
        fVar52 = pfVar11[3];
        pfVar12 = (float *)(lVar33 + 0x20 + lVar46);
        fVar53 = pfVar12[3];
        pfVar13 = (float *)(lVar33 + 0x10 + lVar46);
        fVar54 = pfVar13[3];
        pfVar14 = (float *)(lVar38 + 0x20 + lVar46);
        fVar55 = pfVar14[3];
        pfVar15 = (float *)(lVar40 + 0x20 + lVar46);
        fVar24 = pfVar15[3];
        pfVar16 = (float *)(lVar38 + 0x10 + lVar46);
        fVar25 = pfVar16[3];
        pfVar17 = (float *)(lVar40 + 0x10 + lVar46);
        fVar26 = pfVar17[3];
        pfVar5 = (float *)(param_1[0x22] + uVar36);
        fVar27 = *pfVar5;
        fVar28 = pfVar5[1];
        fVar29 = pfVar5[2];
        fVar66 = (fVar64 * *pfVar1 + *pfVar8 + fVar68 * *pfVar6 + fVar70 * *pfVar7) * fVar67 +
                 fVar56 + (fVar64 * *pfVar2 + *pfVar9 + fVar68 * *pfVar13 + fVar70 * *pfVar12) *
                          fVar61 +
                 (fVar64 * *pfVar3 + *pfVar10 + fVar68 * *pfVar16 + fVar70 * *pfVar14) * fVar62 +
                 (fVar64 * *pfVar4 + *pfVar11 + fVar68 * *pfVar17 + fVar70 * *pfVar15) * fVar63;
        fVar69 = (fVar64 * pfVar1[1] + pfVar8[1] + fVar68 * pfVar6[1] + fVar70 * pfVar7[1]) * fVar67
                 + fVar73 +
                 (fVar64 * pfVar2[1] + pfVar9[1] + fVar68 * pfVar13[1] + fVar70 * pfVar12[1]) *
                 fVar61 + (fVar64 * pfVar3[1] + pfVar10[1] + fVar68 * pfVar16[1] +
                          fVar70 * pfVar14[1]) * fVar62 +
                 (fVar64 * pfVar4[1] + pfVar11[1] + fVar68 * pfVar17[1] + fVar70 * pfVar15[1]) *
                 fVar63;
        fVar71 = (fVar64 * pfVar1[2] + pfVar8[2] + fVar68 * pfVar6[2] + fVar70 * pfVar7[2]) * fVar67
                 + fVar74 +
                 (fVar64 * pfVar2[2] + pfVar9[2] + fVar68 * pfVar13[2] + fVar70 * pfVar12[2]) *
                 fVar61 + (fVar64 * pfVar3[2] + pfVar10[2] + fVar68 * pfVar16[2] +
                          fVar70 * pfVar14[2]) * fVar62 +
                 (fVar64 * pfVar4[2] + pfVar11[2] + fVar68 * pfVar17[2] + fVar70 * pfVar15[2]) *
                 fVar63;
        pfVar1 = (float *)(param_1[0x22] + uVar36);
        *pfVar1 = fVar66;
        pfVar1[1] = fVar69;
        pfVar1[2] = fVar71;
        pfVar1[3] = (fVar64 * fVar21 + fVar57 + fVar68 * fVar72 + fVar70 * fVar22) * fVar67 + fVar75
                    + (fVar64 * fVar23 + fVar60 + fVar68 * fVar54 + fVar70 * fVar53) * fVar61 +
                    (fVar64 * fVar58 + fVar51 + fVar68 * fVar25 + fVar70 * fVar55) * fVar62 +
                    (fVar64 * fVar59 + fVar52 + fVar68 * fVar26 + fVar70 * fVar24) * fVar63;
        fVar66 = fVar66 - fVar27;
        fVar69 = fVar69 - fVar28;
        fVar71 = fVar71 - fVar29;
        fVar56 = 0.0;
        fVar73 = 0.0;
        fVar74 = 0.0;
        fVar75 = 0.0;
        fVar67 = fVar66 * fVar66 + fVar69 * fVar69 + fVar71 * fVar71;
        auVar20._4_4_ = fVar67;
        auVar20._0_4_ = fVar67;
        auVar20._8_4_ = fVar67;
        auVar20._12_4_ = fVar67;
        auVar76 = maxps(auVar76,auVar20);
      }
      in_RAX = (ulonglong)(uint)(int)*(short *)((longlong)param_1 + 0xe4);
      uVar43 = (int)uVar44 + 1;
      uVar35 = uVar35 + 8;
      uVar36 = uVar36 + 0x10;
      uVar37 = uVar37 + 4;
      uVar44 = (ulonglong)uVar43;
    } while ((int)uVar43 < (int)*(short *)((longlong)param_1 + 0xe4));
  }
  if (((*(float *)(param_1 + 0x53) == 0.0) && (*(float *)((longlong)param_1 + 0x29c) == 0.0)) &&
     (*(char *)((longlong)param_1 + 0x354) == '\0')) {
    uVar36 = in_RAX & 0xffffffffffffff00;
    param_1[0x42] = param_1[0x36];
    param_1[0x43] = param_1[0x37];
    param_1[0x44] = param_1[0x38];
    param_1[0x45] = param_1[0x39];
    param_1[0x46] = param_1[0x3a];
    param_1[0x47] = param_1[0x3b];
  }
  else {
    fVar61 = *(float *)(param_1 + 0x3c) - *(float *)(param_1 + 0x36);
    fVar62 = *(float *)((longlong)param_1 + 0x1e4) - *(float *)((longlong)param_1 + 0x1b4);
    fVar63 = *(float *)(param_1 + 0x3d) - *(float *)(param_1 + 0x37);
    bVar45 = 0;
    fVar67 = fVar61 * fVar61 + fVar62 * fVar62 + fVar63 * fVar63;
    fVar64 = (float)DAT_142f844e0;
    fVar68 = DAT_142f844e0._4_4_;
    fVar70 = DAT_142f844e0._8_4_;
    fVar72 = DAT_142f844e0._12_4_;
    if ((*(char *)((longlong)param_1 + 0x354) == '\0') &&
       (auVar50._4_4_ = -(uint)(fVar68 < fVar67), auVar50._0_4_ = -(uint)(fVar64 < fVar67),
       auVar50._8_4_ = -(uint)(fVar70 < fVar67), auVar50._12_4_ = -(uint)(fVar72 < fVar67),
       iVar30 = movmskps((int)in_RAX,auVar50), iVar30 != 0xf)) {
      fVar67 = *(float *)(param_1 + 0x3e);
      fVar21 = *(float *)((longlong)param_1 + 500);
      fVar22 = *(float *)(param_1 + 0x3f);
      fVar23 = *(float *)((longlong)param_1 + 0x1fc);
      fVar55 = (*(float *)(param_1 + 0x53) - 1.0) * *(float *)(param_2 + 4) + 1.0;
      fVar57 = *(float *)(param_1 + 0x38);
      fVar58 = *(float *)((longlong)param_1 + 0x1c4);
      fVar59 = *(float *)(param_1 + 0x39);
      fVar60 = *(float *)((longlong)param_1 + 0x1cc);
      fVar51 = fVar58 * fVar21 + fVar57 * fVar67;
      fVar52 = fVar57 * fVar67 + fVar58 * fVar21;
      fVar53 = fVar60 * fVar23 + fVar59 * fVar22;
      fVar54 = fVar59 * fVar22 + fVar60 * fVar23;
      uVar43 = -(uint)(fVar56 < fVar53 + fVar51);
      uVar47 = -(uint)(fVar73 < fVar54 + fVar52);
      uVar48 = -(uint)(fVar74 < fVar51 + fVar53);
      uVar49 = -(uint)(fVar75 < fVar52 + fVar54);
      fVar57 = ((float)(~uVar43 & (uint)-fVar67 | uVar43 & (uint)fVar67) - fVar57) * fVar55 + fVar57
      ;
      fVar58 = ((float)(~uVar47 & (uint)-fVar21 | uVar47 & (uint)fVar21) - fVar58) * fVar55 + fVar58
      ;
      fVar59 = ((float)(~uVar48 & (uint)-fVar22 | uVar48 & (uint)fVar22) - fVar59) * fVar55 + fVar59
      ;
      fVar60 = ((float)(~uVar49 & (uint)-fVar23 | uVar49 & (uint)fVar23) - fVar60) * fVar55 + fVar60
      ;
      fVar56 = 1.0 / SQRT(fVar60 * fVar60 + fVar59 * fVar59 + fVar58 * fVar58 + fVar57 * fVar57);
      *(float *)(param_1 + 0x42) = fVar55 * fVar61 + *(float *)(param_1 + 0x36);
      *(float *)((longlong)param_1 + 0x214) =
           fVar55 * fVar62 + *(float *)((longlong)param_1 + 0x1b4);
      *(float *)(param_1 + 0x43) = fVar55 * fVar63 + *(float *)(param_1 + 0x37);
      *(float *)((longlong)param_1 + 0x21c) =
           fVar55 * (*(float *)((longlong)param_1 + 0x1ec) - *(float *)((longlong)param_1 + 0x1bc))
           + *(float *)((longlong)param_1 + 0x1bc);
      *(float *)(param_1 + 0x44) = fVar56 * fVar57;
      *(float *)((longlong)param_1 + 0x224) = fVar56 * fVar58;
      *(float *)(param_1 + 0x45) = fVar56 * fVar59;
      *(float *)((longlong)param_1 + 0x22c) = fVar56 * fVar60;
      *(float *)(param_1 + 0x46) =
           (*(float *)(param_1 + 0x40) - *(float *)(param_1 + 0x3a)) * fVar55 +
           *(float *)(param_1 + 0x3a);
      *(float *)((longlong)param_1 + 0x234) =
           (*(float *)((longlong)param_1 + 0x204) - *(float *)((longlong)param_1 + 0x1d4)) * fVar55
           + *(float *)((longlong)param_1 + 0x1d4);
      *(float *)(param_1 + 0x47) =
           (*(float *)(param_1 + 0x41) - *(float *)(param_1 + 0x3b)) * fVar55 +
           *(float *)(param_1 + 0x3b);
      *(float *)((longlong)param_1 + 0x23c) =
           (*(float *)((longlong)param_1 + 0x20c) - *(float *)((longlong)param_1 + 0x1dc)) * fVar55
           + *(float *)((longlong)param_1 + 0x1dc);
    }
    else {
      uVar36 = (ulonglong)*(short *)((longlong)param_1 + 0xea);
      iVar30 = (int)*(short *)((longlong)param_1 + 0xe4);
      param_1[0x42] = param_1[0x3c];
      param_1[0x43] = param_1[0x3d];
      param_1[0x44] = param_1[0x3e];
      param_1[0x45] = param_1[0x3f];
      *(int *)(param_1 + 0x46) = (int)param_1[0x40];
      *(undefined4 *)((longlong)param_1 + 0x234) = *(undefined4 *)((longlong)param_1 + 0x204);
      *(int *)(param_1 + 0x47) = (int)param_1[0x41];
      *(undefined4 *)((longlong)param_1 + 0x23c) = *(undefined4 *)((longlong)param_1 + 0x20c);
      if (*(short *)((longlong)param_1 + 0xea) < iVar30) {
        lVar46 = uVar36 << 4;
        do {
          uVar43 = (int)uVar36 + 1;
          uVar36 = (ulonglong)uVar43;
          puVar18 = (undefined4 *)(lVar46 + param_1[0x25]);
          *puVar18 = 0;
          puVar18[1] = 0;
          puVar18[2] = 0;
          puVar18[3] = 0;
          lVar40 = param_1[0x26];
          *(undefined8 *)(lVar46 + lVar40) = 0;
          ((undefined8 *)(lVar46 + lVar40))[1] = 0;
          iVar30 = (int)*(short *)((longlong)param_1 + 0xe4);
          lVar46 = lVar46 + 0x10;
        } while ((int)uVar43 < iVar30);
      }
      bVar45 = 1;
    }
    if ((*(char *)((longlong)param_1 + 0x354) == '\0') &&
       (auVar65._4_4_ = -(uint)(fVar68 < auVar76._4_4_),
       auVar65._0_4_ = -(uint)(fVar64 < auVar76._0_4_),
       auVar65._8_4_ = -(uint)(fVar70 < auVar76._8_4_),
       auVar65._12_4_ = -(uint)(fVar72 < auVar76._12_4_), iVar30 = movmskps(iVar30,auVar65),
       iVar30 != 0xf)) {
      fVar56 = (*(float *)((longlong)param_1 + 0x29c) - 1.0) * *(float *)(param_2 + 4) + 1.0;
    }
    else {
      uVar36 = (ulonglong)*(short *)((longlong)param_1 + 0xea);
      fVar56 = 1.0;
      if (*(short *)((longlong)param_1 + 0xea) < *(short *)((longlong)param_1 + 0xe4)) {
        lVar46 = uVar36 << 4;
        do {
          uVar43 = (int)uVar36 + 1;
          uVar36 = (ulonglong)uVar43;
          puVar18 = (undefined4 *)(lVar46 + param_1[0x25]);
          *puVar18 = 0;
          puVar18[1] = 0;
          puVar18[2] = 0;
          puVar18[3] = 0;
          lVar40 = param_1[0x26];
          *(undefined8 *)(lVar46 + lVar40) = 0;
          ((undefined8 *)(lVar46 + lVar40))[1] = 0;
          lVar46 = lVar46 + 0x10;
        } while ((int)uVar43 < (int)*(short *)((longlong)param_1 + 0xe4));
      }
      bVar45 = 1;
    }
    if ((0 < *(short *)((longlong)param_1 + 0xfa)) &&
       (uVar36 = (ulonglong)*(short *)((longlong)param_1 + 0xea),
       *(short *)((longlong)param_1 + 0xea) < *(short *)((longlong)param_1 + 0xe4))) {
      lVar46 = uVar36 * 4;
      lVar31 = uVar36 << 4;
      lVar40 = uVar36 * 2;
      do {
        if (*(float *)(lVar46 + param_1[2]) != 0.0) {
          sVar19 = *(short *)(lVar40 + param_1[9]);
          if ((sVar19 != -1) && ((int)sVar19 != (int)uVar36)) {
            lVar33 = param_1[0x2e];
            lVar38 = param_1[0x22];
            pfVar1 = (float *)(param_1[0xb] + (longlong)sVar19 * 0x10);
            fVar73 = *pfVar1;
            fVar74 = pfVar1[1];
            fVar75 = pfVar1[2];
            fVar67 = pfVar1[3];
            pfVar1 = (float *)(lVar38 + lVar31);
            fVar61 = *pfVar1;
            fVar62 = pfVar1[1];
            fVar63 = pfVar1[2];
            fVar64 = pfVar1[3];
            lVar32 = (longlong)(sVar19 * 4);
            lVar42 = param_1[0xc];
            lVar34 = (longlong)*(short *)(lVar42 + lVar32 * 2) * 0x40;
            lVar39 = (longlong)*(short *)(lVar42 + 2 + lVar32 * 2) * 0x40;
            lVar41 = (longlong)*(short *)(lVar42 + 4 + lVar32 * 2) * 0x40;
            lVar42 = (longlong)*(short *)(lVar42 + 6 + lVar32 * 2) * 0x40;
            pfVar5 = (float *)(lVar34 + 0x10 + lVar33);
            pfVar1 = (float *)(lVar34 + lVar33);
            pfVar6 = (float *)(lVar34 + 0x20 + lVar33);
            pfVar2 = (float *)(lVar39 + lVar33);
            pfVar3 = (float *)(lVar41 + lVar33);
            pfVar4 = (float *)(lVar42 + lVar33);
            pfVar7 = (float *)(lVar34 + 0x30 + lVar33);
            pfVar8 = (float *)(lVar39 + 0x30 + lVar33);
            pfVar9 = (float *)(lVar41 + 0x30 + lVar33);
            pfVar10 = (float *)(lVar42 + 0x30 + lVar33);
            pfVar11 = (float *)(lVar39 + 0x20 + lVar33);
            pfVar12 = (float *)(lVar39 + 0x10 + lVar33);
            pfVar13 = (float *)(lVar41 + 0x20 + lVar33);
            pfVar14 = (float *)(lVar42 + 0x20 + lVar33);
            pfVar15 = (float *)(lVar41 + 0x10 + lVar33);
            pfVar16 = (float *)(lVar42 + 0x10 + lVar33);
            fVar68 = (fVar61 * *pfVar1 + *pfVar7 + fVar62 * *pfVar5 + fVar63 * *pfVar6) * fVar73 +
                     0.0 + (fVar61 * *pfVar2 + *pfVar8 + fVar62 * *pfVar12 + fVar63 * *pfVar11) *
                           fVar74 +
                     (fVar61 * *pfVar3 + *pfVar9 + fVar62 * *pfVar15 + fVar63 * *pfVar13) * fVar75 +
                     (fVar61 * *pfVar4 + *pfVar10 + fVar62 * *pfVar16 + fVar63 * *pfVar14) * fVar67;
            fVar70 = (fVar61 * pfVar1[1] + pfVar7[1] + fVar62 * pfVar5[1] + fVar63 * pfVar6[1]) *
                     fVar73 + 0.0 +
                     (fVar61 * pfVar2[1] + pfVar8[1] + fVar62 * pfVar12[1] + fVar63 * pfVar11[1]) *
                     fVar74 + (fVar61 * pfVar3[1] + pfVar9[1] + fVar62 * pfVar15[1] +
                              fVar63 * pfVar13[1]) * fVar75 +
                     (fVar61 * pfVar4[1] + pfVar10[1] + fVar62 * pfVar16[1] + fVar63 * pfVar14[1]) *
                     fVar67;
            fVar72 = (fVar61 * pfVar1[2] + pfVar7[2] + fVar62 * pfVar5[2] + fVar63 * pfVar6[2]) *
                     fVar73 + 0.0 +
                     (fVar61 * pfVar2[2] + pfVar8[2] + fVar62 * pfVar12[2] + fVar63 * pfVar11[2]) *
                     fVar74 + (fVar61 * pfVar3[2] + pfVar9[2] + fVar62 * pfVar15[2] +
                              fVar63 * pfVar13[2]) * fVar75 +
                     (fVar61 * pfVar4[2] + pfVar10[2] + fVar62 * pfVar16[2] + fVar63 * pfVar14[2]) *
                     fVar67;
            fVar73 = (fVar61 * pfVar1[3] + pfVar7[3] + fVar62 * pfVar5[3] + fVar63 * pfVar6[3]) *
                     fVar73 + 0.0 +
                     (fVar61 * pfVar2[3] + pfVar8[3] + fVar62 * pfVar12[3] + fVar63 * pfVar11[3]) *
                     fVar74 + (fVar61 * pfVar3[3] + pfVar9[3] + fVar62 * pfVar15[3] +
                              fVar63 * pfVar13[3]) * fVar75 +
                     (fVar61 * pfVar4[3] + pfVar10[3] + fVar62 * pfVar16[3] + fVar63 * pfVar14[3]) *
                     fVar67;
            if (bVar45 == 0) {
              pfVar1 = (float *)(lVar38 + lVar31);
              *pfVar1 = (fVar68 - fVar61) * fVar56 + fVar61;
              pfVar1[1] = (fVar70 - fVar62) * fVar56 + fVar62;
              pfVar1[2] = (fVar72 - fVar63) * fVar56 + fVar63;
              pfVar1[3] = (fVar73 - fVar64) * fVar56 + fVar64;
            }
            else {
              pfVar1 = (float *)(lVar38 + lVar31);
              *pfVar1 = fVar68;
              pfVar1[1] = fVar70;
              pfVar1[2] = fVar72;
              pfVar1[3] = fVar73;
              pfVar1 = (float *)(lVar31 + param_1[0x23]);
              *pfVar1 = fVar68;
              pfVar1[1] = fVar70;
              pfVar1[2] = fVar72;
              pfVar1[3] = fVar73;
            }
          }
        }
        uVar43 = (int)uVar36 + 1;
        uVar36 = (ulonglong)uVar43;
        lVar46 = lVar46 + 4;
        lVar40 = lVar40 + 2;
        lVar31 = lVar31 + 0x10;
      } while ((int)uVar43 < (int)*(short *)((longlong)param_1 + 0xe4));
    }
    uVar36 = (ulonglong)bVar45;
    *(undefined1 *)((longlong)param_1 + 0x354) = 0;
  }
  return uVar36;
}

