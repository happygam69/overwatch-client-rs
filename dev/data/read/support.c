
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc9460(float *param_1,longlong *param_2)

{
  float *pfVar1;
  char cVar2;
  uint uVar3;
  int iVar4;
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  bool bVar7;
  bool bVar8;
  int iVar9;
  uint uVar10;
  float *pfVar11;
  float fVar12;
  ulonglong uVar13;
  float *pfVar14;
  float *pfVar15;
  int iVar16;
  longlong lVar17;
  longlong lVar18;
  longlong lVar19;
  float fVar31;
  undefined1 auVar20 [16];
  undefined1 auVar21 [16];
  undefined1 auVar22 [16];
  undefined1 auVar23 [16];
  undefined1 auVar24 [16];
  undefined1 auVar25 [16];
  undefined1 auVar26 [16];
  undefined1 auVar27 [16];
  float fVar32;
  undefined1 auVar28 [16];
  undefined1 auVar29 [16];
  undefined1 auVar30 [16];
  float fVar33;
  float fVar34;
  float fVar35;
  float fVar36;
  float fVar37;
  float fVar38;
  float fVar39;
  float fVar42;
  float fVar43;
  float fVar44;
  float fVar45;
  float fVar46;
  undefined1 auVar40 [16];
  undefined1 auVar41 [16];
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
  float fVar62;
  undefined1 auVar63 [16];
  float fVar64;
  float fVar65;
  float fVar66;
  float fVar67;
  float fVar68;
  float fVar69;
  undefined1 auStack_ad8 [32];
  float local_ab8;
  float fStack_ab4;
  float fStack_ab0;
  float fStack_aac;
  float *local_aa8;
  undefined1 local_a98 [16];
  float local_a88;
  float fStack_a84;
  float fStack_a80;
  float fStack_a7c;
  undefined1 local_a78 [8];
  float fStack_a70;
  float fStack_a6c;
  undefined8 local_a68;
  undefined8 uStack_a60;
  undefined8 local_a58;
  undefined8 uStack_a50;
  float local_a48;
  float fStack_a44;
  float fStack_a40;
  float fStack_a3c;
  undefined1 local_a38 [8];
  float fStack_a30;
  float fStack_a2c;
  float local_a28 [4];
  undefined8 local_a18;
  undefined8 uStack_a10;
  undefined8 local_a08;
  undefined8 uStack_a00;
  undefined8 local_9f8;
  undefined8 uStack_9f0;
  undefined8 local_9e8;
  undefined8 uStack_9e0;
  float local_9d8;
  float fStack_9d4;
  float fStack_9d0;
  float fStack_9cc;
  float local_9c8;
  float fStack_9c4;
  float fStack_9c0;
  float fStack_9bc;
  undefined8 local_9b8;
  undefined8 uStack_9b0;
  undefined8 local_9a8;
  undefined8 uStack_9a0;
  undefined8 local_998;
  undefined8 uStack_990;
  float local_988;
  float fStack_984;
  float fStack_980;
  float local_978;
  float fStack_974;
  float fStack_970;
  float fStack_96c;
  float local_958;
  float fStack_954;
  float fStack_950;
  float fStack_94c;
  float local_938;
  float fStack_934;
  float fStack_930;
  float local_928;
  float fStack_924;
  float fStack_920;
  float fStack_91c;
  float local_908;
  float fStack_904;
  float fStack_900;
  float fStack_8fc;
  int local_8e8;
  float local_8d8 [256];
  float local_4d8 [256];
  float *local_d8;
  
  pfVar11 = (float *)(_DAT_143ac5f40 ^ (ulonglong)auStack_ad8);
  local_d8 = pfVar11;
  fVar39 = *(float *)(param_2 + 10);
  fVar43 = *(float *)((longlong)param_2 + 0x54);
  fVar45 = *(float *)(param_2 + 0xb);
  fVar47 = *(float *)((longlong)param_2 + 0x5c);
  fVar48 = fVar43 + fVar43;
  fVar50 = fVar45 + fVar45;
  lVar18 = *param_2;
  pfVar15 = (float *)param_2[4];
  iVar4 = (int)param_2[5];
  fVar12 = *(float *)(param_2 + 8);
  fVar38 = *(float *)((longlong)param_2 + 0x44);
  fVar57 = *(float *)(param_2 + 9);
  fVar59 = *(float *)((longlong)param_2 + 0x4c);
  fVar33 = (fVar39 + fVar39) * fVar39;
  _local_a38 = maxps(*(undefined1 (*) [16])(param_2 + 2),_DAT_14311e0c0);
  auVar63 = maxps(*(undefined1 (*) [16])(param_2 + 6),_DAT_14311e0c0);
  fVar51 = (fVar39 + fVar39) * fVar47;
  fVar37 = *(float *)(param_2 + 0xe);
  fVar42 = *(float *)((longlong)param_2 + 0x74);
  fVar44 = *(float *)(param_2 + 0xf);
  fVar46 = *(float *)((longlong)param_2 + 0x7c);
  fVar49 = fVar42 + fVar42;
  fVar52 = fVar44 + fVar44;
  fVar34 = (fVar37 + fVar37) * fVar37;
  fVar60 = (1.0 - fVar49 * fVar42) - fVar52 * fVar44;
  fVar61 = (1.0 - fVar34) - fVar52 * fVar44;
  fVar62 = (1.0 - fVar34) - fVar49 * fVar42;
  fVar53 = (fVar37 + fVar37) * fVar46;
  fVar54 = fVar49 * fVar46 + fVar52 * fVar37;
  fVar56 = fVar52 * fVar46 + fVar49 * fVar37;
  fVar58 = fVar53 + fVar52 * fVar42;
  fVar35 = fVar52 * fVar37 - fVar49 * fVar46;
  fVar36 = fVar49 * fVar37 - fVar52 * fVar46;
  fVar53 = fVar52 * fVar42 - fVar53;
  uVar3 = *(uint *)(param_2 + 1);
  fVar37 = *pfVar15;
  fVar42 = pfVar15[1];
  fVar44 = pfVar15[2];
  fVar46 = *(float *)(param_2 + 0xc);
  fVar34 = *(float *)((longlong)param_2 + 100);
  fVar49 = *(float *)(param_2 + 0xd);
  fVar52 = *(float *)((longlong)param_2 + 0x6c);
  local_a48 = fVar37 * fVar60 + fVar46 + fVar42 * fVar36 + fVar44 * fVar54;
  fStack_a44 = fVar37 * fVar56 + fVar34 + fVar42 * fVar61 + fVar44 * fVar53;
  fStack_a40 = fVar37 * fVar35 + fVar49 + fVar42 * fVar58 + fVar44 * fVar62;
  fStack_a3c = fVar37 * 0.0 + fVar52 + fVar42 * 0.0 + fVar44 * 0.0;
  if (0 < (int)uVar3) {
    pfVar11 = local_4d8;
    uVar13 = (ulonglong)uVar3;
    do {
      pfVar14 = (float *)((longlong)pfVar11 + (lVar18 - (longlong)local_4d8));
      fVar37 = *pfVar14;
      fVar42 = pfVar14[1];
      fVar44 = pfVar14[2];
      *pfVar11 = (fVar37 * ((1.0 - fVar48 * fVar43) - fVar50 * fVar45) + fVar12 +
                  fVar42 * (fVar48 * fVar39 - fVar50 * fVar47) +
                 fVar44 * (fVar48 * fVar47 + fVar50 * fVar39)) - local_a48;
      pfVar11[1] = (fVar37 * (fVar50 * fVar47 + fVar48 * fVar39) + fVar38 +
                    fVar42 * ((1.0 - fVar33) - fVar50 * fVar45) +
                   fVar44 * (fVar50 * fVar43 - fVar51)) - fStack_a44;
      pfVar11[2] = (fVar37 * (fVar50 * fVar39 - fVar48 * fVar47) + fVar57 +
                    fVar42 * (fVar51 + fVar50 * fVar43) +
                   fVar44 * ((1.0 - fVar33) - fVar48 * fVar43)) - fStack_a40;
      pfVar11[3] = (fVar37 * 0.0 + fVar59 + fVar42 * 0.0 + fVar44 * 0.0) - fStack_a3c;
      pfVar11 = pfVar11 + 4;
      uVar13 = uVar13 - 1;
    } while (uVar13 != 0);
  }
  fVar39 = 0.0;
  fVar43 = 0.0;
  fVar45 = 0.0;
  fVar47 = 0.0;
  local_8d8[0] = 0.0;
  local_8d8[1] = 0.0;
  local_8d8[2] = 0.0;
  local_8d8[3] = 0.0;
  if (1 < iVar4) {
    pfVar11 = local_8d8 + 4;
    pfVar14 = local_8d8;
    uVar13 = (ulonglong)(iVar4 - 1);
    do {
      pfVar14 = pfVar14 + 4;
      pfVar1 = (float *)((longlong)pfVar14 + (longlong)pfVar15 + (0x10 - (longlong)pfVar11));
      fVar12 = *pfVar1;
      fVar38 = pfVar1[1];
      fVar57 = pfVar1[2];
      *pfVar14 = (fVar12 * fVar60 + fVar46 + fVar38 * fVar36 + fVar57 * fVar54) - local_a48;
      pfVar14[1] = (fVar12 * fVar56 + fVar34 + fVar38 * fVar61 + fVar57 * fVar53) - fStack_a44;
      pfVar14[2] = (fVar12 * fVar35 + fVar49 + fVar38 * fVar58 + fVar57 * fVar62) - fStack_a40;
      pfVar14[3] = (fVar12 * 0.0 + fVar52 + fVar38 * 0.0 + fVar57 * 0.0) - fStack_a3c;
      uVar13 = uVar13 - 1;
    } while (uVar13 != 0);
  }
  local_a98._0_4_ = (auVar63._0_4_ + local_a38._0_4_) - (float)DAT_14311e0c0;
  local_a98._4_4_ = (auVar63._4_4_ + local_a38._4_4_) - DAT_14311e0c0._4_4_;
  local_a98._8_4_ = (auVar63._8_4_ + local_a38._8_4_) - DAT_14311e0c0._8_4_;
  local_a98._12_4_ = (auVar63._12_4_ + local_a38._12_4_) - DAT_14311e0c0._12_4_;
  local_a68 = param_2[0x10];
  uStack_a60 = param_2[0x11];
  iVar16 = 0;
  fVar37 = 0.0 - local_4d8[0];
  fVar42 = 0.0 - local_4d8[1];
  fVar44 = 0.0 - local_4d8[2];
  fVar46 = 0.0 - local_4d8[3];
  fVar62 = local_a98._0_4_ + 0.00125;
  fVar67 = local_a98._4_4_ + 0.00125;
  fVar68 = local_a98._8_4_ + 0.00125;
  fVar69 = local_a98._12_4_ + 0.00125;
  bVar7 = false;
  local_a58 = param_2[0x12];
  uStack_a50 = param_2[0x13];
  local_8e8 = 0;
  fVar61 = 0.0;
  local_a88 = fVar62 * fVar62;
  fStack_a84 = fVar67 * fVar67;
  fStack_a80 = fVar68 * fVar68;
  fStack_a7c = fVar69 * fVar69;
  fStack_a70 = 3.4028235e+38;
  local_a78 = (undefined1  [8])0x7f7fffff7f7fffff;
  fStack_a6c = 3.4028235e+38;
  fVar35 = 3.4028235e+38;
  fVar36 = 3.4028235e+38;
  fVar53 = 3.4028235e+38;
  fVar48 = 3.4028235e+38;
  fVar12 = local_4d8[0];
  fVar38 = local_4d8[1];
  fVar57 = local_4d8[2];
  fVar59 = local_4d8[3];
  fVar50 = local_4d8[0];
  fVar51 = local_4d8[1];
  fVar54 = local_4d8[2];
  fVar34 = fVar39;
  fVar49 = fVar43;
  fVar52 = fVar45;
  fVar33 = fVar47;
  fVar56 = fVar37;
  fVar58 = fVar42;
  fVar60 = fVar44;
  local_ab8 = fVar37;
  fStack_ab4 = fVar42;
  fStack_ab0 = fVar44;
  fStack_aac = fVar46;
  local_aa8 = param_1;
  do {
    fVar64 = 0.0;
    fVar32 = 0.0;
    fVar31 = 0.0;
    fVar55 = 0.0;
    lVar18 = 1;
    auVar40._0_4_ = fVar56 * fVar56 + fVar58 * fVar58 + fVar60 * fVar60;
    auVar40._4_4_ = auVar40._0_4_;
    auVar40._8_4_ = auVar40._0_4_;
    auVar40._12_4_ = auVar40._0_4_;
    auVar63._4_4_ = -(uint)(auVar40._0_4_ < fStack_a84);
    auVar63._0_4_ = -(uint)(auVar40._0_4_ < local_a88);
    auVar63._8_4_ = -(uint)(auVar40._0_4_ < fStack_a80);
    auVar63._12_4_ = -(uint)(auVar40._0_4_ < fStack_a7c);
    iVar9 = movmskps((int)pfVar11,auVar63);
    if (iVar9 == 0xf) {
      auVar20._4_4_ = -(uint)(fVar43 == 0.0);
      auVar20._0_4_ = -(uint)(fVar39 == 0.0);
      auVar20._8_4_ = -(uint)(fVar45 == 0.0);
      auVar20._12_4_ = -(uint)(fVar47 == 0.0);
      iVar9 = movmskps(0xf,auVar20);
      if (iVar9 != 0xf) goto LAB_142cc9d47;
      if (*(char *)((longlong)param_2 + 0xa1) == '\0') {
        cVar2 = (char)param_2[0x14];
joined_r0x000142cc9e33:
        if (cVar2 == '\0') goto LAB_142cc9f83;
LAB_142cc9d47:
        if (fVar61 != 5.60519e-44) {
          if (0 < iVar16) {
            fVar12 = (float)local_a18;
            fVar38 = local_a18._4_4_;
            fVar57 = (float)uStack_a10;
            fVar59 = uStack_a10._4_4_;
            if (iVar16 != 1) {
              if (iVar16 == 2) {
                fVar12 = local_9c8 * (float)local_9a8 + (float)local_a18 * (float)local_9f8;
                fVar38 = fStack_9c4 * local_9a8._4_4_ + local_a18._4_4_ * local_9f8._4_4_;
                fVar57 = fStack_9c0 * (float)uStack_9a0 + (float)uStack_a10 * (float)uStack_9f0;
                fVar59 = fStack_9bc * uStack_9a0._4_4_ + uStack_a10._4_4_ * uStack_9f0._4_4_;
              }
              else if (iVar16 == 3) {
                fVar12 = local_9c8 * (float)local_9a8 + (float)local_a18 * (float)local_9f8 +
                         local_978 * local_958;
                fVar38 = fStack_9c4 * local_9a8._4_4_ + local_a18._4_4_ * local_9f8._4_4_ +
                         fStack_974 * fStack_954;
                fVar57 = fStack_9c0 * (float)uStack_9a0 + (float)uStack_a10 * (float)uStack_9f0 +
                         fStack_970 * fStack_950;
                fVar59 = fStack_9bc * uStack_9a0._4_4_ + uStack_a10._4_4_ * uStack_9f0._4_4_ +
                         fStack_96c * fStack_94c;
              }
              else {
                fVar12 = 0.0;
                fVar38 = 0.0;
                fVar57 = 0.0;
                fVar59 = 0.0;
                if (iVar16 == 4) {
                  fVar12 = local_9c8 * (float)local_9a8 + (float)local_a18 * (float)local_9f8 +
                           local_978 * local_958 + local_928 * local_908;
                  fVar38 = fStack_9c4 * local_9a8._4_4_ + local_a18._4_4_ * local_9f8._4_4_ +
                           fStack_974 * fStack_954 + fStack_924 * fStack_904;
                  fVar57 = fStack_9c0 * (float)uStack_9a0 + (float)uStack_a10 * (float)uStack_9f0 +
                           fStack_970 * fStack_950 + fStack_920 * fStack_900;
                  fVar59 = fStack_9bc * uStack_9a0._4_4_ + uStack_a10._4_4_ * uStack_9f0._4_4_ +
                           fStack_96c * fStack_94c + fStack_91c * fStack_8fc;
                }
              }
            }
          }
          fVar35 = fVar37 * fVar37 + fVar42 * fVar42 + fVar44 * fVar44;
          if (fVar35 <= 1.17549435e-35) {
            fVar37 = *(float *)(param_2 + 0x10);
            fVar42 = *(float *)((longlong)param_2 + 0x84);
            fVar44 = *(float *)(param_2 + 0x11);
            fVar46 = fVar37 * fVar37 + fVar42 * fVar42 + fVar44 * fVar44;
            if (1.17549435e-35 < fVar46) {
              fVar46 = 1.0 / SQRT(fVar46);
              fVar34 = -(fVar46 * fVar37);
              fVar49 = -(fVar46 * fVar42);
              fVar52 = -(fVar46 * fVar44);
              fVar33 = -(fVar46 * *(float *)((longlong)param_2 + 0x8c));
            }
          }
          else {
            fVar33 = 1.0 / SQRT(fVar35);
            fVar34 = fVar33 * fVar37;
            fVar49 = fVar33 * fVar42;
            fVar52 = fVar33 * fVar44;
            fVar33 = fVar33 * fVar46;
          }
          local_aa8[4] = fVar34;
          local_aa8[5] = fVar49;
          local_aa8[6] = fVar52;
          local_aa8[7] = fVar33;
          local_aa8[0xc] = fVar61;
          local_aa8[8] = fVar39;
          local_aa8[9] = fVar43;
          local_aa8[10] = fVar45;
          local_aa8[0xb] = fVar47;
          *local_aa8 = fVar12 + local_a48 + fVar34 * (float)local_a38._0_4_;
          local_aa8[1] = fVar38 + fStack_a44 + fVar49 * (float)local_a38._4_4_;
          local_aa8[2] = fVar57 + fStack_a40 + fVar52 * fStack_a30;
          local_aa8[3] = fVar59 + fStack_a3c + fVar33 * fStack_a2c;
        }
LAB_142cc9f83:
                    // WARNING: Subroutine does not return
        FUN_1426c3d40((ulonglong)local_d8 ^ (ulonglong)auStack_ad8);
      }
      auVar21._4_4_ = -(uint)(fVar36 <= auVar40._0_4_);
      auVar21._0_4_ = -(uint)(fVar35 <= auVar40._0_4_);
      auVar21._8_4_ = -(uint)(fVar53 <= auVar40._0_4_);
      auVar21._12_4_ = -(uint)(fVar48 <= auVar40._0_4_);
      iVar9 = movmskps(0xf,auVar21);
      if (iVar9 == 0xf) {
        auVar22._4_4_ = -(uint)(0.0001 < auVar40._0_4_);
        auVar22._0_4_ = -(uint)(0.0001 < auVar40._0_4_);
        auVar22._8_4_ = -(uint)(0.0001 < auVar40._0_4_);
        auVar22._12_4_ = -(uint)(0.0001 < auVar40._0_4_);
        iVar9 = movmskps(0xf,auVar22);
        if (iVar9 == 0xf) {
          auVar63 = sqrtps(local_a98,auVar40);
          bVar7 = false;
          local_a98._0_4_ = auVar63._0_4_ - 0.005;
          local_a98._4_4_ = auVar63._4_4_ - 0.005;
          local_a98._8_4_ = auVar63._8_4_ - 0.005;
          local_a98._12_4_ = auVar63._12_4_ - 0.005;
          fVar62 = local_a98._0_4_ + 0.00125;
          fVar67 = local_a98._4_4_ + 0.00125;
          fVar68 = local_a98._8_4_ + 0.00125;
          fVar69 = local_a98._12_4_ + 0.00125;
          local_a88 = fVar62 * fVar62;
          fStack_a84 = fVar67 * fVar67;
          fStack_a80 = fVar68 * fVar68;
          fStack_a7c = fVar69 * fVar69;
          iVar9 = 0xf;
          goto LAB_142cc9885;
        }
        goto LAB_142cc9f83;
      }
      bVar7 = true;
      _local_a78 = auVar40;
    }
LAB_142cc9885:
    fVar35 = 0.0;
    lVar17 = 0;
    fVar12 = 1.4013e-45;
    if (1 < (int)uVar3) {
      pfVar11 = local_4d8;
      fVar38 = fVar55;
      fVar57 = fVar31;
      fVar59 = fVar32;
      fVar34 = fVar64;
      do {
        pfVar11 = pfVar11 + 4;
        fVar49 = (*pfVar11 - fVar50) * fVar37 + (pfVar11[1] - fVar51) * fVar42 +
                 (pfVar11[2] - fVar54) * fVar44;
        auVar23._4_4_ = -(uint)(fVar57 < fVar49);
        auVar23._0_4_ = -(uint)(fVar38 < fVar49);
        auVar23._8_4_ = -(uint)(fVar59 < fVar49);
        auVar23._12_4_ = -(uint)(fVar34 < fVar49);
        iVar9 = movmskps(iVar9,auVar23);
        if (iVar9 == 0xf) {
          lVar17 = lVar18;
          fVar38 = fVar49;
          fVar57 = fVar49;
          fVar59 = fVar49;
          fVar34 = fVar49;
          fVar35 = fVar12;
        }
        fVar12 = (float)((int)fVar12 + 1);
        lVar18 = lVar18 + 1;
      } while ((int)fVar12 < (int)uVar3);
    }
    iVar9 = 1;
    fVar36 = 0.0;
    lVar18 = 0;
    fVar12 = 1.4013e-45;
    lVar19 = 1;
    if (1 < iVar4) {
      pfVar11 = local_8d8;
      fVar36 = 0.0;
      do {
        pfVar11 = pfVar11 + 4;
        fVar38 = (*pfVar11 - local_8d8[0]) * -fVar37 + (pfVar11[1] - local_8d8[1]) * -fVar42 +
                 (pfVar11[2] - local_8d8[2]) * -fVar44;
        auVar24._4_4_ = -(uint)(fVar31 < fVar38);
        auVar24._0_4_ = -(uint)(fVar55 < fVar38);
        auVar24._8_4_ = -(uint)(fVar32 < fVar38);
        auVar24._12_4_ = -(uint)(fVar64 < fVar38);
        iVar9 = movmskps(iVar9,auVar24);
        if (iVar9 == 0xf) {
          lVar18 = lVar19;
          fVar55 = fVar38;
          fVar31 = fVar38;
          fVar32 = fVar38;
          fVar64 = fVar38;
          fVar36 = fVar12;
        }
        fVar12 = (float)((int)fVar12 + 1);
        lVar19 = lVar19 + 1;
      } while ((int)fVar12 < iVar4);
    }
    fVar12 = local_4d8[lVar17 * 4];
    fVar38 = local_4d8[lVar17 * 4 + 1];
    fVar57 = local_4d8[lVar17 * 4 + 2];
    fVar59 = local_4d8[lVar17 * 4 + 3];
    fVar53 = local_8d8[lVar18 * 4];
    fVar48 = local_8d8[lVar18 * 4 + 1];
    fVar56 = local_8d8[lVar18 * 4 + 2];
    fVar58 = local_8d8[lVar18 * 4 + 3];
    fVar33 = 1.0 / SQRT(fVar37 * fVar37 + fVar42 * fVar42 + fVar44 * fVar44);
    fVar34 = fVar33 * fVar37;
    fVar49 = fVar33 * fVar42;
    fVar52 = fVar33 * fVar44;
    fVar33 = fVar33 * fVar46;
    fVar60 = ((fVar12 - fVar53) - fVar39 * (float)local_a68) * fVar34 +
             ((fVar38 - fVar48) - fVar43 * local_a68._4_4_) * fVar49 +
             ((fVar57 - fVar56) - fVar45 * (float)uStack_a60) * fVar52;
    auVar25._4_4_ = -(uint)(fVar67 < -fVar60);
    auVar25._0_4_ = -(uint)(fVar62 < -fVar60);
    auVar25._8_4_ = -(uint)(fVar68 < -fVar60);
    auVar25._12_4_ = -(uint)(fVar69 < -fVar60);
    iVar9 = movmskps(iVar9,auVar25);
    if ((iVar9 == 0xf) && (!bVar7)) {
      fVar55 = fVar34 * (float)local_a68 + fVar49 * local_a68._4_4_ + fVar52 * (float)uStack_a60;
      auVar26._4_4_ = -(uint)(-fVar55 < 1.1920929e-07);
      auVar26._0_4_ = -(uint)(-fVar55 < 1.1920929e-07);
      auVar26._8_4_ = -(uint)(-fVar55 < 1.1920929e-07);
      auVar26._12_4_ = -(uint)(-fVar55 < 1.1920929e-07);
      iVar9 = movmskps(0xf,auVar26);
      if (iVar9 == 0xf) goto LAB_142cc9f83;
      auVar41._0_4_ = -fVar60 - local_a98._0_4_;
      auVar41._4_4_ = -fVar60 - local_a98._4_4_;
      auVar41._8_4_ = -fVar60 - local_a98._8_4_;
      auVar41._12_4_ = -fVar60 - local_a98._12_4_;
      auVar5._4_4_ = -fVar55;
      auVar5._0_4_ = -fVar55;
      auVar5._8_4_ = -fVar55;
      auVar5._12_4_ = -fVar55;
      auVar63 = divps(auVar41,auVar5);
      fVar39 = auVar63._0_4_ + fVar39;
      fVar43 = auVar63._4_4_ + fVar43;
      fVar45 = auVar63._8_4_ + fVar45;
      fVar47 = auVar63._12_4_ + fVar47;
      auVar27._4_4_ = -(uint)(local_a58._4_4_ <= fVar43);
      auVar27._0_4_ = -(uint)((float)local_a58 <= fVar39);
      auVar27._8_4_ = -(uint)((float)uStack_a50 <= fVar45);
      auVar27._12_4_ = -(uint)(uStack_a50._4_4_ <= fVar47);
      iVar9 = movmskps(iVar9,auVar27);
      if (iVar9 == 0xf) goto LAB_142cc9f83;
    }
    bVar8 = false;
    iVar9 = 0;
    if (iVar16 < 1) {
LAB_142cc9ab8:
      pfVar11 = (float *)(longlong)iVar16;
      fVar53 = fVar39 * (float)local_a68 + fVar53;
      fVar48 = fVar43 * local_a68._4_4_ + fVar48;
      fVar56 = fVar45 * (float)uStack_a60 + fVar56;
      fVar58 = fVar47 * uStack_a60._4_4_ + fVar58;
      *(float *)(&local_a08 + (longlong)pfVar11 * 10) = fVar53;
      *(float *)((longlong)&local_a08 + (longlong)pfVar11 * 0x50 + 4) = fVar48;
      *(float *)(&uStack_a00 + (longlong)pfVar11 * 10) = fVar56;
      *(float *)((longlong)&uStack_a00 + (longlong)pfVar11 * 0x50 + 4) = fVar58;
      *(float *)(&local_9e8 + (longlong)pfVar11 * 10) = fVar35;
      *(float *)(&local_a18 + (longlong)pfVar11 * 10) = fVar12;
      *(float *)((longlong)&local_a18 + (longlong)pfVar11 * 0x50 + 4) = fVar38;
      *(float *)(&uStack_a10 + (longlong)pfVar11 * 10) = fVar57;
      *(float *)((longlong)&uStack_a10 + (longlong)pfVar11 * 0x50 + 4) = fVar59;
      *(float *)((longlong)&local_9e8 + (longlong)pfVar11 * 0x50 + 4) = fVar36;
      local_a28[(longlong)pfVar11 * 0x14] = fVar53 - fVar12;
      local_a28[(longlong)pfVar11 * 0x14 + 1] = fVar48 - fVar38;
      local_a28[(longlong)pfVar11 * 0x14 + 2] = fVar56 - fVar57;
      local_a28[(longlong)pfVar11 * 0x14 + 3] = fVar58 - fVar59;
      (&local_9f8)[(longlong)pfVar11 * 10] = 0x3f8000003f800000;
      (&uStack_9f0)[(longlong)pfVar11 * 10] = 0x3f8000003f800000;
      local_8e8 = local_8e8 + 1;
    }
    else {
      pfVar15 = (float *)&local_a08;
      do {
        lVar18 = (longlong)(int)pfVar15[9];
        pfVar11 = (float *)(lVar18 * 2);
        fVar60 = local_8d8[lVar18 * 4] + fVar39 * (float)local_a68;
        fVar55 = local_8d8[lVar18 * 4 + 1] + fVar43 * local_a68._4_4_;
        fVar31 = local_8d8[lVar18 * 4 + 2] + fVar45 * (float)uStack_a60;
        fVar32 = local_8d8[lVar18 * 4 + 3] + fVar47 * uStack_a60._4_4_;
        *pfVar15 = fVar60;
        pfVar15[1] = fVar55;
        pfVar15[2] = fVar31;
        pfVar15[3] = fVar32;
        pfVar15[-8] = fVar60 - pfVar15[-4];
        pfVar15[-7] = fVar55 - pfVar15[-3];
        pfVar15[-6] = fVar31 - pfVar15[-2];
        pfVar15[-5] = fVar32 - pfVar15[-1];
        if ((pfVar15[8] == fVar35) && (pfVar15[9] == fVar36)) {
          bVar8 = true;
        }
        iVar9 = iVar9 + 1;
        pfVar15 = pfVar15 + 0x14;
      } while (iVar9 < local_8e8);
      iVar16 = local_8e8;
      if (!bVar8) goto LAB_142cc9ab8;
    }
    iVar16 = local_8e8;
    if (local_8e8 == 1) {
      local_ab8 = local_a28[0];
      fStack_ab4 = local_a28[1];
      fStack_ab0 = local_a28[2];
      fStack_aac = local_a28[3];
      fVar37 = local_a28[0];
      fVar42 = local_a28[1];
      fVar44 = local_a28[2];
      fVar46 = local_a28[3];
    }
    else {
      if (local_8e8 == 2) {
        fVar56 = local_9d8 - local_a28[0];
        fVar58 = fStack_9d4 - local_a28[1];
        fVar60 = fStack_9d0 - local_a28[2];
        fVar55 = fStack_9cc - local_a28[3];
        fVar35 = fVar56 * local_a28[0] + fVar58 * local_a28[1] + fVar60 * local_a28[2];
        fVar36 = -fVar35;
        fVar53 = -fVar35;
        fVar48 = -fVar35;
        fVar35 = -fVar35;
        auVar28._4_4_ = -(uint)(fVar53 <= 0.0);
        auVar28._0_4_ = -(uint)(fVar36 <= 0.0);
        auVar28._8_4_ = -(uint)(fVar48 <= 0.0);
        auVar28._12_4_ = -(uint)(fVar35 <= 0.0);
        iVar9 = movmskps((int)pfVar11,auVar28);
        if (iVar9 == 0xf) {
          local_9f8 = 0x3f8000003f800000;
          uStack_9f0 = 0x3f8000003f800000;
          fVar37 = -local_a28[0];
          fVar42 = -local_a28[1];
          fVar44 = -local_a28[2];
          fVar46 = -local_a28[3];
          iVar16 = 1;
          local_8e8 = 1;
          uVar13 = 0;
LAB_142cc9d1d:
          pfVar11 = (float *)CONCAT71((int7)(uVar13 >> 8),1);
        }
        else {
          fVar31 = fVar56 * local_9d8 + fVar58 * fStack_9d4 + fVar60 * fStack_9d0;
          auVar29._4_4_ = -(uint)(fVar31 <= 0.0);
          auVar29._0_4_ = -(uint)(fVar31 <= 0.0);
          auVar29._8_4_ = -(uint)(fVar31 <= 0.0);
          auVar29._12_4_ = -(uint)(fVar31 <= 0.0);
          iVar9 = movmskps(iVar9,auVar29);
          if (iVar9 == 0xf) {
            local_a18 = CONCAT44(fStack_9c4,local_9c8);
            uStack_a10 = CONCAT44(fStack_9bc,fStack_9c0);
            iVar16 = 1;
            fVar37 = -local_9d8;
            fVar42 = -fStack_9d4;
            fVar44 = -fStack_9d0;
            fVar46 = -fStack_9cc;
            local_9e8 = local_998;
            uStack_9e0 = uStack_990;
            local_9a8 = 0x3f8000003f800000;
            uStack_9a0 = 0x3f8000003f800000;
            local_8e8 = 1;
            local_a28[0] = local_9d8;
            local_a28[1] = fStack_9d4;
            local_a28[2] = fStack_9d0;
            local_a28[3] = fStack_9cc;
            local_a08 = local_9b8;
            uStack_a00 = uStack_9b0;
            local_9f8 = 0x3f8000003f800000;
            uStack_9f0 = 0x3f8000003f800000;
            uVar13 = 0;
            goto LAB_142cc9d1d;
          }
          fVar32 = fVar31 + fVar36;
          fVar64 = fVar31 + fVar53;
          fVar65 = fVar31 + fVar48;
          fVar66 = fVar31 + fVar35;
          auVar30._4_4_ = -(uint)(fVar64 <= 0.0);
          auVar30._0_4_ = -(uint)(fVar32 <= 0.0);
          auVar30._8_4_ = -(uint)(fVar65 <= 0.0);
          auVar30._12_4_ = -(uint)(fVar66 <= 0.0);
          uVar10 = movmskps(iVar9,auVar30);
          uVar13 = (ulonglong)uVar10;
          fVar50 = local_4d8[0];
          fVar51 = local_4d8[1];
          fVar54 = local_4d8[2];
          if (uVar10 != 0xf) {
            iVar16 = 2;
            auVar6._4_4_ = fVar64;
            auVar6._0_4_ = fVar32;
            auVar6._8_4_ = fVar65;
            auVar6._12_4_ = fVar66;
            auVar63 = divps(_DAT_142fa62f0,auVar6);
            local_8e8 = 2;
            fVar37 = (float)(auVar63._0_4_ & -(uint)(1.17549435e-35 < ABS(fVar32)));
            fVar42 = (float)(auVar63._4_4_ & -(uint)(1.17549435e-35 < ABS(fVar64)));
            fVar44 = (float)(auVar63._8_4_ & -(uint)(1.17549435e-35 < ABS(fVar65)));
            fVar46 = (float)(auVar63._12_4_ & -(uint)(1.17549435e-35 < ABS(fVar66)));
            local_9f8 = CONCAT44(fVar42 * fVar31,fVar37 * fVar31);
            uStack_9f0 = CONCAT44(fVar46 * fVar31,fVar44 * fVar31);
            local_9a8 = CONCAT44(fVar42 * fVar53,fVar37 * fVar36);
            uStack_9a0 = CONCAT44(fVar46 * fVar35,fVar44 * fVar48);
            fVar42 = fVar58 * (local_9d8 + local_a28[0]) - (fStack_9d4 + local_a28[1]) * fVar56;
            fVar46 = fVar60 * (fStack_9d4 + local_a28[1]) - (fStack_9d0 + local_a28[2]) * fVar58;
            fVar37 = fVar56 * (fStack_9d0 + local_a28[2]) - (local_9d8 + local_a28[0]) * fVar60;
            fVar35 = fVar55 * (fStack_9cc + local_a28[3]) - (fStack_9cc + local_a28[3]) * fVar55;
            fVar44 = fVar46 * fVar58 - fVar37 * fVar56;
            fVar37 = fVar37 * fVar60 - fVar42 * fVar58;
            fVar42 = fVar42 * fVar56 - fVar46 * fVar60;
            fVar46 = fVar35 * fVar55 - fVar35 * fVar55;
            goto LAB_142cc9d1d;
          }
          pfVar11 = (float *)0x0;
        }
        fVar37 = -fVar37;
        fVar42 = -fVar42;
        fVar44 = -fVar44;
        fVar46 = -fVar46;
LAB_142cc9d23:
        local_ab8 = fVar37;
        fStack_ab4 = fVar42;
        fStack_ab0 = fVar44;
        fStack_aac = fVar46;
        if ((char)pfVar11 == '\0') goto LAB_142cc9f83;
      }
      else {
        if (local_8e8 == 3) {
          pfVar11 = (float *)FUN_142cc8d80(&local_ab8,local_a28);
          fVar37 = -local_ab8;
          fVar42 = -fStack_ab4;
          fVar44 = -fStack_ab0;
          fVar46 = -fStack_aac;
          iVar16 = local_8e8;
          goto LAB_142cc9d23;
        }
        if (local_8e8 == 4) {
          pfVar11 = (float *)FUN_142cc7740(&local_ab8,local_a28);
          fVar37 = -local_ab8;
          fVar42 = -fStack_ab4;
          fVar44 = -fStack_ab0;
          fVar46 = -fStack_aac;
          iVar16 = local_8e8;
          goto LAB_142cc9d23;
        }
      }
      if (iVar16 == 4) {
        cVar2 = (char)param_2[0x14];
        goto joined_r0x000142cc9e33;
      }
    }
    fVar56 = local_a28[0];
    fVar58 = local_a28[1];
    fVar60 = local_a28[2];
    if (iVar16 != 1) {
      if (iVar16 == 2) {
        fVar56 = (float)local_9a8 * local_9d8 + (float)local_9f8 * local_a28[0];
        fVar58 = local_9a8._4_4_ * fStack_9d4 + local_9f8._4_4_ * local_a28[1];
        fVar60 = (float)uStack_9a0 * fStack_9d0 + (float)uStack_9f0 * local_a28[2];
      }
      else if (iVar16 == 3) {
        fVar56 = (float)local_9a8 * local_9d8 + (float)local_9f8 * local_a28[0] +
                 local_988 * local_958;
        fVar58 = local_9a8._4_4_ * fStack_9d4 + local_9f8._4_4_ * local_a28[1] +
                 fStack_984 * fStack_954;
        fVar60 = (float)uStack_9a0 * fStack_9d0 + (float)uStack_9f0 * local_a28[2] +
                 fStack_980 * fStack_950;
      }
      else {
        fVar56 = 0.0;
        fVar58 = 0.0;
        fVar60 = 0.0;
        if (iVar16 == 4) {
          fVar56 = (float)local_9a8 * local_9d8 + (float)local_9f8 * local_a28[0] +
                   local_988 * local_958 + local_938 * local_908;
          fVar58 = local_9a8._4_4_ * fStack_9d4 + local_9f8._4_4_ * local_a28[1] +
                   fStack_984 * fStack_954 + fStack_934 * fStack_904;
          fVar60 = (float)uStack_9a0 * fStack_9d0 + (float)uStack_9f0 * local_a28[2] +
                   fStack_980 * fStack_950 + fStack_930 * fStack_900;
        }
      }
    }
    fVar61 = (float)((int)fVar61 + 1);
    local_aa8[0xc] = fVar61;
    if (0x13 < (int)fVar61) goto LAB_142cc9d47;
    fVar35 = (float)local_a78._0_4_;
    fVar36 = (float)local_a78._4_4_;
    fVar53 = fStack_a70;
    fVar48 = fStack_a6c;
  } while( true );
}

