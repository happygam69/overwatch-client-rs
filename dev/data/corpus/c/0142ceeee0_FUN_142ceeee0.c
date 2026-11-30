
void FUN_142ceeee0(longlong param_1,int param_2)

{
  ulonglong *puVar1;
  float *pfVar2;
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
  undefined1 auVar13 [16];
  undefined1 auVar14 [16];
  ulonglong uVar15;
  ulonglong uVar16;
  uint uVar17;
  int iVar18;
  undefined4 uVar19;
  int iVar20;
  ulonglong uVar22;
  float *pfVar23;
  ulonglong uVar24;
  ulonglong uVar25;
  longlong lVar26;
  float *pfVar27;
  longlong lVar28;
  ulonglong uVar29;
  ulonglong uVar30;
  longlong lVar31;
  int iVar32;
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
  float fVar51;
  float fVar52;
  float fVar53;
  float fVar54;
  uint uStackX_10;
  float *pfVar21;
  
  uVar16 = 0;
  uVar24 = *(ulonglong *)((longlong)param_2 * 8 + *(longlong *)(param_1 + 0x28));
  uVar25 = *(ulonglong *)(uVar24 + 0x30);
  uVar29 = *(ulonglong *)(uVar24 + 0x28);
  if (*(ulonglong *)(uVar25 + 0x30) == uVar29) {
    puVar1 = (ulonglong *)(*(longlong *)(param_1 + 0x10) + (longlong)*(int *)(param_1 + 0x38) * 8);
    *(int *)(param_1 + 0x38) = *(int *)(param_1 + 0x38) + 1;
    *puVar1 = uVar29;
    *(ulonglong **)(uVar29 + 0x40) = puVar1;
    *(ulonglong **)(uVar24 + 0x40) = puVar1;
    *(ulonglong **)(uVar25 + 0x40) = puVar1;
    return;
  }
  pfVar21 = *(float **)(uVar29 + 0x38);
  pfVar23 = *(float **)(uVar24 + 0x38);
  pfVar27 = *(float **)(uVar25 + 0x38);
  uVar15 = uVar24;
  uVar22 = uVar16;
  fVar33 = *pfVar23;
  fVar36 = pfVar23[1];
  fVar39 = pfVar23[2];
  fVar48 = *pfVar21;
  fVar50 = pfVar21[1];
  fVar52 = pfVar21[2];
  fVar49 = *pfVar27;
  fVar51 = pfVar27[1];
  fVar53 = pfVar27[2];
  do {
    fVar47 = fVar39;
    fVar35 = fVar36;
    fVar54 = fVar33;
    uVar30 = uVar15;
    uVar15 = uVar25;
    *(undefined8 *)(uVar30 + 0x50) = 0;
    fVar36 = fVar54 - fVar48;
    fVar39 = fVar35 - fVar50;
    *(undefined8 *)(uVar30 + 0x58) = 0;
    fVar43 = fVar49 - fVar54;
    fVar44 = fVar51 - fVar35;
    fVar33 = fVar44 * fVar36 - fVar39 * fVar43;
    auVar3._4_4_ = -(uint)(fVar33 < 0.0);
    auVar3._0_4_ = -(uint)(fVar33 < 0.0);
    auVar3._8_4_ = -(uint)(fVar33 < 0.0);
    auVar3._12_4_ = -(uint)(fVar33 < 0.0);
    uVar17 = movmskps((int)pfVar21,auVar3);
    pfVar21 = (float *)(ulonglong)uVar17;
    if (uVar17 == 0xf) {
      pfVar23[10] = 8.40779e-45;
    }
    else {
      pfVar23[10] = 1.12104e-44;
      for (uVar25 = *(ulonglong *)(uVar15 + 0x30); uVar25 != uVar29;
          uVar25 = *(ulonglong *)(uVar25 + 0x30)) {
        pfVar2 = *(float **)(uVar25 + 0x38);
        fVar45 = *pfVar2 - fVar54;
        fVar46 = pfVar2[1] - fVar35;
        fVar34 = pfVar2[2] - fVar47;
        fVar33 = fVar45 * (fVar39 * 1.0 - (fVar47 - fVar52) * 0.0) +
                 fVar46 * ((fVar47 - fVar52) * 0.0 - fVar36 * 1.0) +
                 fVar34 * (fVar36 * 0.0 - fVar39 * 0.0);
        auVar8._4_4_ = -(uint)(fVar33 < 0.0);
        auVar8._0_4_ = -(uint)(fVar33 < 0.0);
        auVar8._8_4_ = -(uint)(fVar33 < 0.0);
        auVar8._12_4_ = -(uint)(fVar33 < 0.0);
        uVar17 = movmskps((int)pfVar2,auVar8);
        pfVar21 = (float *)(ulonglong)uVar17;
        if (uVar17 == 0xf) {
          fVar33 = fVar45 * (fVar44 * 1.0 - (fVar53 - fVar47) * 0.0) +
                   fVar46 * ((fVar53 - fVar47) * 0.0 - fVar43 * 1.0) +
                   fVar34 * (fVar43 * 0.0 - fVar44 * 0.0);
          auVar11._4_4_ = -(uint)(fVar33 < 0.0);
          auVar11._0_4_ = -(uint)(fVar33 < 0.0);
          auVar11._8_4_ = -(uint)(fVar33 < 0.0);
          auVar11._12_4_ = -(uint)(fVar33 < 0.0);
          uVar17 = movmskps(0xf,auVar11);
          pfVar21 = (float *)(ulonglong)uVar17;
          if (uVar17 == 0xf) {
            fVar33 = (*pfVar2 - fVar48) * ((fVar50 - fVar51) * 1.0 - (fVar52 - fVar53) * 0.0) +
                     (pfVar2[1] - fVar50) * ((fVar52 - fVar53) * 0.0 - (fVar48 - fVar49) * 1.0) +
                     (pfVar2[2] - fVar52) * ((fVar48 - fVar49) * 0.0 - (fVar50 - fVar51) * 0.0);
            auVar14._4_4_ = -(uint)(fVar33 < 0.0);
            auVar14._0_4_ = -(uint)(fVar33 < 0.0);
            auVar14._8_4_ = -(uint)(fVar33 < 0.0);
            auVar14._12_4_ = -(uint)(fVar33 < 0.0);
            uVar17 = movmskps(0xf,auVar14);
            pfVar21 = (float *)(ulonglong)uVar17;
            if (uVar17 == 0xf) {
              pfVar23[10] = 9.80909e-45;
              break;
            }
          }
        }
      }
    }
    if (pfVar23[10] == 1.12104e-44) {
      if (uVar16 == 0) {
        *(ulonglong *)(uVar30 + 0x58) = uVar30;
        *(ulonglong *)(uVar30 + 0x50) = uVar30;
        uVar16 = uVar30;
      }
      else {
        *(ulonglong *)(*(longlong *)(uVar16 + 0x50) + 0x58) = uVar30;
        pfVar21 = *(float **)(uVar16 + 0x50);
        *(float **)(uVar30 + 0x50) = pfVar21;
        *(ulonglong *)(uVar30 + 0x58) = uVar16;
        *(ulonglong *)(uVar16 + 0x50) = uVar30;
      }
    }
    iVar32 = (int)uVar22;
    uStackX_10 = iVar32 + 1;
    uVar22 = (ulonglong)uStackX_10;
    uVar25 = *(ulonglong *)(uVar15 + 0x30);
    pfVar2 = *(float **)(uVar25 + 0x38);
    pfVar23 = pfVar27;
    pfVar27 = pfVar2;
    uVar29 = uVar30;
    fVar33 = fVar49;
    fVar36 = fVar51;
    fVar39 = fVar53;
    fVar48 = fVar54;
    fVar50 = fVar35;
    fVar52 = fVar47;
    fVar49 = *pfVar2;
    fVar51 = pfVar2[1];
    fVar53 = pfVar2[2];
  } while (uVar15 != uVar24);
  uVar24 = *(ulonglong *)((longlong)param_2 * 8 + *(longlong *)(param_1 + 0x28));
  if (uVar16 != 0) {
    iVar32 = iVar32 + -2;
LAB_142cef1b0:
    do {
      uVar25 = *(ulonglong *)(uVar16 + 0x30);
      uVar29 = *(ulonglong *)(uVar16 + 0x28);
      uVar15 = *(ulonglong *)(uVar16 + 0x58);
      lVar26 = *(longlong *)(uVar25 + 0x30);
      lVar28 = *(longlong *)(uVar29 + 0x28);
      if (uVar15 == uVar16) {
        uVar15 = 0;
      }
      else {
        *(undefined8 *)(uVar15 + 0x50) = *(undefined8 *)(uVar16 + 0x50);
        *(ulonglong *)(*(longlong *)(uVar16 + 0x50) + 0x58) = uVar15;
      }
      iVar18 = *(int *)(param_1 + 0x34);
      iVar32 = iVar32 + -1;
      pfVar21 = *(float **)(uVar25 + 0x38);
      pfVar23 = *(float **)(uVar29 + 0x38);
      *(int *)(param_1 + 0x34) = iVar18 + 2;
      uVar24 = (longlong)iVar18 * 0x60 + *(longlong *)(param_1 + 8);
      lVar31 = uVar24 + 0x60;
      *(longlong *)(uVar24 + 0x20) = lVar31;
      *(ulonglong *)(uVar24 + 0x80) = uVar24;
      *(float **)(uVar24 + 0x38) = pfVar23;
      *(float **)(uVar24 + 0x98) = pfVar21;
      puVar1 = (ulonglong *)(*(longlong *)(param_1 + 0x10) + (longlong)*(int *)(param_1 + 0x38) * 8)
      ;
      *(int *)(param_1 + 0x38) = *(int *)(param_1 + 0x38) + 1;
      *puVar1 = uVar29;
      *(ulonglong **)(uVar29 + 0x40) = puVar1;
      *(ulonglong **)(uVar16 + 0x40) = puVar1;
      *(ulonglong **)(uVar24 + 0xa0) = puVar1;
      *(longlong *)(uVar16 + 0x30) = lVar31;
      *(ulonglong *)(uVar24 + 0x88) = uVar16;
      *(ulonglong *)(uVar24 + 0x90) = uVar29;
      uStackX_10 = uStackX_10 - 1;
      *(longlong *)(uVar29 + 0x28) = lVar31;
      *(ulonglong *)(lVar28 + 0x30) = uVar24;
      *(longlong *)(uVar24 + 0x28) = lVar28;
      *(ulonglong *)(uVar24 + 0x30) = uVar25;
      *(ulonglong *)(uVar25 + 0x28) = uVar24;
      pfVar27 = *(float **)(lVar26 + 0x38);
      fVar33 = *pfVar21;
      fVar36 = pfVar21[1];
      fVar39 = pfVar21[2];
      fVar48 = *pfVar23;
      fVar50 = pfVar23[1];
      fVar52 = pfVar23[2];
      fVar43 = fVar33 - fVar48;
      fVar44 = fVar36 - fVar50;
      fVar54 = fVar39 - fVar52;
      fVar49 = *pfVar27;
      fVar51 = pfVar27[1];
      fVar53 = pfVar27[2];
      if (uStackX_10 == 3) break;
      pfVar27 = *(float **)(lVar28 + 0x38);
      fVar35 = pfVar23[10];
      fVar47 = *pfVar27;
      fVar45 = pfVar27[1];
      fVar46 = pfVar27[2];
      fVar37 = fVar48 - fVar47;
      fVar40 = fVar50 - fVar45;
      fVar34 = fVar44 * fVar37 - fVar40 * fVar43;
      auVar4._4_4_ = -(uint)(fVar34 < 0.0);
      auVar4._0_4_ = -(uint)(fVar34 < 0.0);
      auVar4._8_4_ = -(uint)(fVar34 < 0.0);
      auVar4._12_4_ = -(uint)(fVar34 < 0.0);
      iVar18 = movmskps((int)pfVar27,auVar4);
      fVar34 = (float)((iVar18 == 0xf ^ 1) + 6);
      uVar22 = (ulonglong)(uint)fVar34;
      pfVar23[10] = fVar34;
      if (fVar34 == 9.80909e-45) {
        pfVar23[10] = 1.12104e-44;
        iVar18 = 0;
        if (0 < iVar32) {
          do {
            pfVar27 = *(float **)(lVar26 + 0x38);
            fVar38 = *pfVar27 - fVar48;
            fVar41 = pfVar27[1] - fVar50;
            fVar42 = pfVar27[2] - fVar52;
            fVar34 = fVar38 * (fVar40 * 1.0 - (fVar52 - fVar46) * 0.0) +
                     fVar41 * ((fVar52 - fVar46) * 0.0 - fVar37 * 1.0) +
                     fVar42 * (fVar37 * 0.0 - fVar40 * 0.0);
            auVar6._4_4_ = -(uint)(fVar34 < 0.0);
            auVar6._0_4_ = -(uint)(fVar34 < 0.0);
            auVar6._8_4_ = -(uint)(fVar34 < 0.0);
            auVar6._12_4_ = -(uint)(fVar34 < 0.0);
            uVar17 = movmskps((int)pfVar27,auVar6);
            uVar22 = (ulonglong)uVar17;
            if (uVar17 == 0xf) {
              fVar34 = fVar38 * (fVar44 * 1.0 - fVar54 * 0.0) +
                       fVar41 * (fVar54 * 0.0 - fVar43 * 1.0) +
                       fVar42 * (fVar43 * 0.0 - fVar44 * 0.0);
              auVar9._4_4_ = -(uint)(fVar34 < 0.0);
              auVar9._0_4_ = -(uint)(fVar34 < 0.0);
              auVar9._8_4_ = -(uint)(fVar34 < 0.0);
              auVar9._12_4_ = -(uint)(fVar34 < 0.0);
              uVar17 = movmskps(0xf,auVar9);
              uVar22 = (ulonglong)uVar17;
              if (uVar17 == 0xf) {
                fVar34 = (*pfVar27 - fVar47) * ((fVar45 - fVar36) * 1.0 - (fVar46 - fVar39) * 0.0) +
                         (pfVar27[1] - fVar45) * ((fVar46 - fVar39) * 0.0 - (fVar47 - fVar33) * 1.0)
                         + (pfVar27[2] - fVar46) *
                           ((fVar47 - fVar33) * 0.0 - (fVar45 - fVar36) * 0.0);
                auVar12._4_4_ = -(uint)(fVar34 < 0.0);
                auVar12._0_4_ = -(uint)(fVar34 < 0.0);
                auVar12._8_4_ = -(uint)(fVar34 < 0.0);
                auVar12._12_4_ = -(uint)(fVar34 < 0.0);
                uVar17 = movmskps(0xf,auVar12);
                uVar22 = (ulonglong)uVar17;
                if (uVar17 == 0xf) {
                  pfVar23[10] = 9.80909e-45;
                  break;
                }
              }
            }
            lVar26 = *(longlong *)(lVar26 + 0x30);
            iVar18 = iVar18 + 1;
          } while (iVar18 < iVar32);
        }
      }
      uVar19 = (undefined4)uVar22;
      uVar16 = uVar15;
      if (pfVar23[10] == 1.12104e-44) {
        uVar16 = uVar24;
        if (fVar35 == 1.12104e-44) {
          *(undefined8 *)(uVar24 + 0x50) = *(undefined8 *)(uVar29 + 0x50);
          *(undefined8 *)(uVar24 + 0x58) = *(undefined8 *)(uVar29 + 0x58);
          *(ulonglong *)(*(longlong *)(uVar29 + 0x50) + 0x58) = uVar24;
          *(ulonglong *)(*(longlong *)(uVar29 + 0x58) + 0x50) = uVar24;
          uVar22 = uVar24;
          if (uVar15 != uVar29) {
            uVar16 = uVar15;
            uVar22 = uVar15;
          }
        }
        else if (uVar15 == 0) {
          *(ulonglong *)(uVar24 + 0x58) = uVar24;
          *(ulonglong *)(uVar24 + 0x50) = uVar24;
        }
        else {
          *(ulonglong *)(*(longlong *)(uVar15 + 0x50) + 0x58) = uVar24;
          uVar22 = *(ulonglong *)(uVar15 + 0x50);
          *(ulonglong *)(uVar24 + 0x50) = uVar22;
          *(ulonglong *)(uVar24 + 0x58) = uVar15;
          *(ulonglong *)(uVar15 + 0x50) = uVar24;
          uVar16 = uVar15;
        }
LAB_142cef4d9:
        uVar19 = (undefined4)uVar22;
      }
      else if (fVar35 == 1.12104e-44) {
        if (*(ulonglong *)(uVar29 + 0x50) != uVar29) {
          *(undefined8 *)(*(ulonglong *)(uVar29 + 0x50) + 0x58) = *(undefined8 *)(uVar29 + 0x58);
          uVar22 = *(ulonglong *)(uVar29 + 0x50);
          *(ulonglong *)(*(longlong *)(uVar29 + 0x58) + 0x50) = uVar22;
          if (uVar15 == uVar29) {
            uVar16 = *(ulonglong *)(uVar29 + 0x58);
          }
          goto LAB_142cef4d9;
        }
        uVar16 = 0;
      }
      fVar47 = pfVar21[10];
      fVar45 = fVar49 - fVar33;
      fVar46 = fVar51 - fVar36;
      fVar34 = fVar53 - fVar39;
      fVar35 = fVar43 * fVar46 - fVar44 * fVar45;
      auVar5._4_4_ = -(uint)(fVar35 < 0.0);
      auVar5._0_4_ = -(uint)(fVar35 < 0.0);
      auVar5._8_4_ = -(uint)(fVar35 < 0.0);
      auVar5._12_4_ = -(uint)(fVar35 < 0.0);
      iVar18 = movmskps(uVar19,auVar5);
      fVar35 = (float)((iVar18 == 0xf ^ 1) + 6);
      pfVar21[10] = fVar35;
      if (fVar35 == 9.80909e-45) {
        pfVar21[10] = 1.12104e-44;
        fVar49 = fVar48 - fVar49;
        fVar51 = fVar50 - fVar51;
        fVar53 = fVar52 - fVar53;
        iVar18 = 0;
        if (0 < iVar32) {
          do {
            pfVar23 = *(float **)(lVar28 + 0x38);
            fVar37 = *pfVar23 - fVar33;
            fVar40 = pfVar23[1] - fVar36;
            fVar38 = pfVar23[2] - fVar39;
            fVar35 = (fVar44 * 1.0 - fVar54 * 0.0) * fVar37 + (fVar54 * 0.0 - fVar43 * 1.0) * fVar40
                     + (fVar43 * 0.0 - fVar44 * 0.0) * fVar38;
            auVar7._4_4_ = -(uint)(fVar35 < 0.0);
            auVar7._0_4_ = -(uint)(fVar35 < 0.0);
            auVar7._8_4_ = -(uint)(fVar35 < 0.0);
            auVar7._12_4_ = -(uint)(fVar35 < 0.0);
            iVar20 = movmskps((int)pfVar23,auVar7);
            if (iVar20 == 0xf) {
              fVar35 = fVar37 * (fVar46 * 1.0 - fVar34 * 0.0) +
                       fVar40 * (fVar34 * 0.0 - fVar45 * 1.0) +
                       fVar38 * (fVar45 * 0.0 - fVar46 * 0.0);
              auVar10._4_4_ = -(uint)(fVar35 < 0.0);
              auVar10._0_4_ = -(uint)(fVar35 < 0.0);
              auVar10._8_4_ = -(uint)(fVar35 < 0.0);
              auVar10._12_4_ = -(uint)(fVar35 < 0.0);
              iVar20 = movmskps(0xf,auVar10);
              if (iVar20 == 0xf) {
                fVar35 = (*pfVar23 - fVar48) * (fVar51 * 1.0 - fVar53 * 0.0) +
                         (pfVar23[1] - fVar50) * (fVar53 * 0.0 - fVar49 * 1.0) +
                         (pfVar23[2] - fVar52) * (fVar49 * 0.0 - fVar51 * 0.0);
                auVar13._4_4_ = -(uint)(fVar35 < 0.0);
                auVar13._0_4_ = -(uint)(fVar35 < 0.0);
                auVar13._8_4_ = -(uint)(fVar35 < 0.0);
                auVar13._12_4_ = -(uint)(fVar35 < 0.0);
                iVar20 = movmskps(0xf,auVar13);
                if (iVar20 == 0xf) {
                  pfVar21[10] = 9.80909e-45;
                  break;
                }
              }
            }
            lVar28 = *(longlong *)(lVar28 + 0x28);
            iVar18 = iVar18 + 1;
          } while (iVar18 < iVar32);
        }
      }
      if (pfVar21[10] == 1.12104e-44) {
        if (fVar47 != 1.12104e-44) {
          if (uVar16 != 0) {
            *(ulonglong *)(*(longlong *)(uVar16 + 0x50) + 0x58) = uVar25;
            *(undefined8 *)(uVar25 + 0x50) = *(undefined8 *)(uVar16 + 0x50);
            *(ulonglong *)(uVar25 + 0x58) = uVar16;
            *(ulonglong *)(uVar16 + 0x50) = uVar25;
            goto LAB_142cef1b0;
          }
          *(ulonglong *)(uVar25 + 0x58) = uVar25;
          *(ulonglong *)(uVar25 + 0x50) = uVar25;
          uVar16 = uVar25;
        }
      }
      else if (fVar47 == 1.12104e-44) {
        if (*(ulonglong *)(uVar25 + 0x50) == uVar25) break;
        *(undefined8 *)(*(ulonglong *)(uVar25 + 0x50) + 0x58) = *(undefined8 *)(uVar25 + 0x58);
        *(undefined8 *)(*(longlong *)(uVar25 + 0x58) + 0x50) = *(undefined8 *)(uVar25 + 0x50);
        if (uVar16 == uVar25) {
          uVar16 = *(ulonglong *)(uVar25 + 0x58);
        }
      }
    } while (uVar16 != 0);
  }
  lVar26 = *(longlong *)(uVar24 + 0x30);
  if (3 < (int)uStackX_10) {
    uVar29 = (ulonglong)(uStackX_10 - 3);
    uVar25 = uVar24;
    lVar28 = lVar26;
    do {
      iVar32 = *(int *)(param_1 + 0x34);
      lVar26 = *(longlong *)(lVar28 + 0x30);
      lVar31 = (longlong)iVar32 * 0x60 + *(longlong *)(param_1 + 8);
      *(int *)(param_1 + 0x34) = iVar32 + 2;
      uVar24 = (longlong)(iVar32 + 1) * 0x60 + *(longlong *)(param_1 + 8);
      *(ulonglong *)(lVar31 + 0x20) = uVar24;
      *(longlong *)(uVar24 + 0x20) = lVar31;
      *(undefined8 *)(lVar31 + 0x38) = *(undefined8 *)(lVar26 + 0x38);
      *(undefined8 *)(uVar24 + 0x38) = *(undefined8 *)(uVar25 + 0x38);
      puVar1 = (ulonglong *)(*(longlong *)(param_1 + 0x10) + (longlong)*(int *)(param_1 + 0x38) * 8)
      ;
      *(int *)(param_1 + 0x38) = *(int *)(param_1 + 0x38) + 1;
      *puVar1 = uVar25;
      *(ulonglong **)(uVar25 + 0x40) = puVar1;
      *(ulonglong **)(lVar28 + 0x40) = puVar1;
      *(ulonglong **)(lVar31 + 0x40) = puVar1;
      *(longlong *)(uVar25 + 0x30) = lVar28;
      *(ulonglong *)(lVar28 + 0x28) = uVar25;
      *(longlong *)(lVar28 + 0x30) = lVar31;
      *(longlong *)(lVar31 + 0x28) = lVar28;
      *(ulonglong *)(lVar31 + 0x30) = uVar25;
      *(longlong *)(uVar25 + 0x28) = lVar31;
      uVar29 = uVar29 - 1;
      uVar25 = uVar24;
      lVar28 = lVar26;
    } while (uVar29 != 0);
  }
  lVar28 = *(longlong *)(lVar26 + 0x30);
  *(longlong *)(uVar24 + 0x30) = lVar26;
  *(ulonglong *)(lVar26 + 0x28) = uVar24;
  *(ulonglong *)(lVar28 + 0x30) = uVar24;
  *(longlong *)(uVar24 + 0x28) = lVar28;
  puVar1 = (ulonglong *)(*(longlong *)(param_1 + 0x10) + (longlong)*(int *)(param_1 + 0x38) * 8);
  *(int *)(param_1 + 0x38) = *(int *)(param_1 + 0x38) + 1;
  *puVar1 = uVar24;
  *(ulonglong **)(uVar24 + 0x40) = puVar1;
  *(ulonglong **)(lVar26 + 0x40) = puVar1;
  *(ulonglong **)(lVar28 + 0x40) = puVar1;
  return;
}

