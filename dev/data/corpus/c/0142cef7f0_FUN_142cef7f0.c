
void FUN_142cef7f0(longlong param_1)

{
  longlong lVar1;
  longlong *plVar2;
  float *pfVar3;
  undefined8 uVar4;
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
  float fVar13;
  float fVar14;
  float fVar15;
  bool bVar16;
  int iVar17;
  longlong lVar18;
  longlong lVar19;
  longlong lVar20;
  longlong lVar21;
  longlong lVar22;
  longlong lVar23;
  longlong lVar24;
  longlong lVar25;
  longlong *plVar26;
  longlong *plVar27;
  longlong lVar28;
  longlong lVar29;
  bool bVar30;
  bool bVar31;
  float fVar32;
  
  lVar18 = FUN_142ceffd0();
  lVar20 = *(longlong *)(lVar18 + 0x28);
  lVar29 = *(longlong *)(lVar18 + 0x30);
  fVar32 = **(float **)(lVar20 + 0x38);
  fVar13 = (*(float **)(lVar20 + 0x38))[1];
  fVar14 = **(float **)(lVar29 + 0x38);
  fVar15 = (*(float **)(lVar29 + 0x38))[1];
  auVar5._4_4_ = -(uint)(fVar13 == fVar15);
  auVar5._0_4_ = -(uint)(fVar13 == fVar15);
  auVar5._8_4_ = -(uint)(fVar13 == fVar15);
  auVar5._12_4_ = -(uint)(fVar13 == fVar15);
  iVar17 = movmskps((int)lVar18,auVar5);
  if (iVar17 == 0xf) {
    auVar8._4_4_ = -(uint)(fVar14 < fVar32);
    auVar8._0_4_ = -(uint)(fVar14 < fVar32);
    auVar8._8_4_ = -(uint)(fVar14 < fVar32);
    auVar8._12_4_ = -(uint)(fVar14 < fVar32);
    iVar17 = movmskps(0xf,auVar8);
  }
  else {
    auVar12._4_4_ = -(uint)(fVar13 < fVar15);
    auVar12._0_4_ = -(uint)(fVar13 < fVar15);
    auVar12._8_4_ = -(uint)(fVar13 < fVar15);
    auVar12._12_4_ = -(uint)(fVar13 < fVar15);
    iVar17 = movmskps(iVar17,auVar12);
  }
  bVar30 = iVar17 == 0xf;
  if (bVar30) {
    lVar19 = lVar29;
    lVar21 = lVar20;
    lVar29 = *(longlong *)(lVar29 + 0x30);
  }
  else {
    lVar21 = *(longlong *)(lVar20 + 0x28);
    lVar19 = lVar20;
  }
  lVar20 = lVar19;
  bVar16 = bVar30;
  if (lVar29 != lVar21) {
    do {
      plVar26 = (longlong *)(lVar21 + 0x38);
      fVar32 = **(float **)(lVar21 + 0x38);
      fVar13 = (*(float **)(lVar21 + 0x38))[1];
      pfVar3 = *(float **)(lVar29 + 0x38);
      fVar14 = *pfVar3;
      fVar15 = pfVar3[1];
      auVar6._4_4_ = -(uint)(fVar13 == fVar15);
      auVar6._0_4_ = -(uint)(fVar13 == fVar15);
      auVar6._8_4_ = -(uint)(fVar13 == fVar15);
      auVar6._12_4_ = -(uint)(fVar13 == fVar15);
      iVar17 = movmskps((int)pfVar3,auVar6);
      if (iVar17 == 0xf) {
        auVar9._4_4_ = -(uint)(fVar14 < fVar32);
        auVar9._0_4_ = -(uint)(fVar14 < fVar32);
        auVar9._8_4_ = -(uint)(fVar14 < fVar32);
        auVar9._12_4_ = -(uint)(fVar14 < fVar32);
        iVar17 = movmskps(0xf,auVar9);
      }
      else {
        auVar11._4_4_ = -(uint)(fVar13 < fVar15);
        auVar11._0_4_ = -(uint)(fVar13 < fVar15);
        auVar11._8_4_ = -(uint)(fVar13 < fVar15);
        auVar11._12_4_ = -(uint)(fVar13 < fVar15);
        iVar17 = movmskps(iVar17,auVar11);
      }
      bVar31 = iVar17 == 0xf;
      lVar20 = lVar29;
      lVar24 = lVar21;
      if (bVar31 == bVar30) {
        if (bVar31) {
          lVar21 = *(longlong *)(lVar18 + 0x28);
          lVar28 = *(longlong *)(lVar19 + 0x28);
          lVar1 = lVar19;
          while (lVar25 = lVar28, lVar1 != lVar18) {
            lVar28 = *(longlong *)(lVar25 + 0x28);
            fVar32 = **(float **)(lVar1 + 0x38);
            fVar13 = (*(float **)(lVar1 + 0x38))[1];
            pfVar3 = *(float **)(lVar29 + 0x38);
            fVar32 = ((*(float **)(lVar25 + 0x38))[1] - fVar13) * (*pfVar3 - fVar32) -
                     (pfVar3[1] - fVar13) * (**(float **)(lVar25 + 0x38) - fVar32);
            auVar10._4_4_ = -(uint)(fVar32 <= 0.0);
            auVar10._0_4_ = -(uint)(fVar32 <= 0.0);
            auVar10._8_4_ = -(uint)(fVar32 <= 0.0);
            auVar10._12_4_ = -(uint)(fVar32 <= 0.0);
            iVar17 = movmskps((int)pfVar3,auVar10);
            if (iVar17 == 0xf) break;
            iVar17 = *(int *)(param_1 + 0x34);
            *(int *)(param_1 + 0x34) = iVar17 + 2;
            lVar22 = (longlong)iVar17 * 0x60 + *(longlong *)(param_1 + 8);
            lVar1 = lVar22 + 0x60;
            *(longlong *)(lVar22 + 0x20) = lVar1;
            *(longlong *)(lVar22 + 0x80) = lVar22;
            *(undefined8 *)(lVar22 + 0x38) = *(undefined8 *)(lVar25 + 0x38);
            *(undefined8 *)(lVar22 + 0x98) = *(undefined8 *)(lVar29 + 0x38);
            *(longlong *)(lVar22 + 0x90) = lVar25;
            *(longlong *)(lVar25 + 0x28) = lVar1;
            *(longlong *)(lVar19 + 0x30) = lVar1;
            *(longlong *)(lVar22 + 0x88) = lVar19;
            *(longlong *)(lVar28 + 0x30) = lVar22;
            *(longlong *)(lVar22 + 0x28) = lVar28;
            plVar26 = (longlong *)
                      (*(longlong *)(param_1 + 0x10) + (longlong)*(int *)(param_1 + 0x38) * 8);
            *(int *)(param_1 + 0x38) = *(int *)(param_1 + 0x38) + 1;
            *plVar26 = lVar1;
            *(longlong **)(lVar22 + 0xa0) = plVar26;
            *(longlong **)(lVar25 + 0x40) = plVar26;
            *(longlong **)(lVar19 + 0x40) = plVar26;
            lVar19 = lVar22;
            lVar1 = lVar25;
          }
          *(longlong *)(lVar19 + 0x30) = lVar29;
          *(longlong *)(lVar29 + 0x28) = lVar19;
          lVar18 = *(longlong *)(lVar21 + 0x30);
          lVar29 = *(longlong *)(lVar29 + 0x30);
        }
        else {
          lVar24 = *(longlong *)(lVar21 + 0x28);
          lVar28 = *(longlong *)(lVar19 + 0x30);
          lVar20 = lVar21;
          while (lVar21 = lVar28, lVar19 != lVar18) {
            lVar28 = *(longlong *)(lVar21 + 0x30);
            fVar32 = **(float **)(lVar19 + 0x38);
            fVar13 = (*(float **)(lVar19 + 0x38))[1];
            pfVar3 = (float *)*plVar26;
            fVar32 = ((*(float **)(lVar21 + 0x38))[1] - fVar13) * (*pfVar3 - fVar32) -
                     (pfVar3[1] - fVar13) * (**(float **)(lVar21 + 0x38) - fVar32);
            auVar7._4_4_ = -(uint)(0.0 <= fVar32);
            auVar7._0_4_ = -(uint)(0.0 <= fVar32);
            auVar7._8_4_ = -(uint)(0.0 <= fVar32);
            auVar7._12_4_ = -(uint)(0.0 <= fVar32);
            iVar17 = movmskps((int)pfVar3,auVar7);
            if (iVar17 == 0xf) break;
            iVar17 = *(int *)(param_1 + 0x34);
            *(int *)(param_1 + 0x34) = iVar17 + 2;
            lVar25 = (longlong)iVar17 * 0x60 + *(longlong *)(param_1 + 8);
            lVar1 = lVar25 + 0x60;
            *(longlong *)(lVar25 + 0x20) = lVar1;
            *(longlong *)(lVar25 + 0x80) = lVar25;
            *(longlong *)(lVar25 + 0x38) = *plVar26;
            *(undefined8 *)(lVar25 + 0x98) = *(undefined8 *)(lVar21 + 0x38);
            *(longlong *)(lVar25 + 0x90) = lVar20;
            *(longlong *)(lVar20 + 0x28) = lVar1;
            *(longlong *)(lVar19 + 0x30) = lVar1;
            *(longlong *)(lVar25 + 0x88) = lVar19;
            *(longlong *)(lVar25 + 0x30) = lVar21;
            *(longlong *)(lVar21 + 0x28) = lVar25;
            plVar27 = (longlong *)
                      (*(longlong *)(param_1 + 0x10) + (longlong)*(int *)(param_1 + 0x38) * 8);
            *(int *)(param_1 + 0x38) = *(int *)(param_1 + 0x38) + 1;
            *plVar27 = lVar1;
            *(longlong **)(lVar25 + 0xa0) = plVar27;
            *(longlong **)(lVar19 + 0x40) = plVar27;
            *(longlong **)(lVar20 + 0x40) = plVar27;
            lVar19 = lVar21;
            lVar20 = lVar25;
          }
          *(longlong *)(lVar24 + 0x30) = lVar20;
          *(longlong *)(lVar20 + 0x28) = lVar24;
          bVar30 = bVar16;
        }
      }
      else if (bVar31) {
        lVar21 = lVar29;
        plVar26 = (longlong *)0x0;
        lVar28 = *(longlong *)(lVar19 + 0x28);
        do {
          lVar25 = lVar19;
          iVar17 = *(int *)(param_1 + 0x34);
          lVar19 = *(longlong *)(lVar25 + 0x30);
          *(int *)(param_1 + 0x34) = iVar17 + 2;
          lVar22 = (longlong)iVar17 * 0x60 + *(longlong *)(param_1 + 8);
          lVar1 = lVar22 + 0x60;
          *(longlong *)(lVar22 + 0x20) = lVar1;
          *(longlong *)(lVar22 + 0x80) = lVar22;
          *(undefined8 *)(lVar22 + 0x38) = *(undefined8 *)(lVar29 + 0x38);
          uVar4 = *(undefined8 *)(lVar25 + 0x38);
          *(longlong *)(lVar22 + 0x90) = lVar21;
          *(undefined8 *)(lVar22 + 0x98) = uVar4;
          *(longlong *)(lVar21 + 0x28) = lVar1;
          *(longlong *)(lVar28 + 0x30) = lVar1;
          *(longlong *)(lVar22 + 0x88) = lVar28;
          *(longlong *)(lVar22 + 0x30) = lVar25;
          *(longlong *)(lVar25 + 0x28) = lVar22;
          plVar27 = (longlong *)
                    (*(longlong *)(param_1 + 0x10) + (longlong)*(int *)(param_1 + 0x38) * 8);
          *(int *)(param_1 + 0x38) = *(int *)(param_1 + 0x38) + 1;
          *plVar27 = lVar22;
          *(longlong **)(lVar22 + 0x40) = plVar27;
          *(longlong **)(lVar25 + 0x40) = plVar27;
          *(longlong **)(lVar22 + 0xa0) = plVar26;
          lVar21 = lVar22;
          plVar26 = plVar27;
          lVar28 = lVar25;
        } while (lVar19 != lVar18);
        *(longlong **)(lVar18 + 0x40) = plVar27;
        *(longlong *)(lVar18 + 0x30) = lVar22;
        *(longlong *)(lVar22 + 0x28) = lVar18;
        bVar16 = true;
        lVar18 = *(longlong *)(lVar29 + 0x28);
        lVar29 = *(longlong *)(lVar29 + 0x30);
        bVar30 = true;
      }
      else {
        lVar24 = *(longlong *)(lVar21 + 0x28);
        lVar20 = lVar19;
        plVar27 = (longlong *)0x0;
        lVar28 = lVar24;
        do {
          lVar25 = *(longlong *)(lVar20 + 0x28);
          iVar17 = *(int *)(param_1 + 0x34);
          *(int *)(param_1 + 0x34) = iVar17 + 2;
          lVar23 = (longlong)iVar17 * 0x60 + *(longlong *)(param_1 + 8);
          lVar1 = lVar23 + 0x60;
          *(longlong *)(lVar23 + 0x20) = lVar1;
          *(longlong *)(lVar23 + 0x80) = lVar23;
          *(undefined8 *)(lVar23 + 0x38) = *(undefined8 *)(lVar20 + 0x38);
          lVar22 = *plVar26;
          *(longlong *)(lVar23 + 0x90) = lVar20;
          *(longlong *)(lVar23 + 0x98) = lVar22;
          *(longlong *)(lVar20 + 0x28) = lVar1;
          *(longlong *)(lVar28 + 0x30) = lVar1;
          *(longlong *)(lVar23 + 0x88) = lVar28;
          *(longlong *)(lVar25 + 0x30) = lVar23;
          *(longlong *)(lVar23 + 0x28) = lVar25;
          plVar2 = (longlong *)
                   (*(longlong *)(param_1 + 0x10) + (longlong)*(int *)(param_1 + 0x38) * 8);
          *(int *)(param_1 + 0x38) = *(int *)(param_1 + 0x38) + 1;
          *plVar2 = lVar23;
          *(longlong **)(lVar25 + 0x40) = plVar2;
          *(longlong **)(lVar23 + 0x40) = plVar2;
          *(longlong **)(lVar23 + 0xa0) = plVar27;
          lVar20 = lVar25;
          plVar27 = plVar2;
          lVar28 = lVar23;
        } while (lVar25 != lVar18);
        *(longlong **)(lVar21 + 0x40) = plVar2;
        *(longlong *)(lVar23 + 0x30) = lVar21;
        *(longlong *)(lVar21 + 0x28) = lVar23;
        bVar16 = false;
        lVar20 = *(longlong *)(lVar19 + 0x28);
        lVar18 = lVar19;
        bVar30 = false;
      }
      lVar19 = lVar20;
      lVar21 = lVar24;
    } while (lVar29 != lVar24);
  }
  lVar21 = lVar20;
  if (bVar30 != false) {
    lVar21 = lVar18;
    lVar18 = lVar20;
  }
  lVar20 = *(longlong *)(lVar21 + 0x30);
  while (lVar19 = lVar20, lVar19 != lVar18) {
    iVar17 = *(int *)(param_1 + 0x34);
    *(int *)(param_1 + 0x34) = iVar17 + 2;
    lVar24 = (longlong)iVar17 * 0x60 + *(longlong *)(param_1 + 8);
    lVar20 = lVar24 + 0x60;
    *(longlong *)(lVar24 + 0x20) = lVar20;
    *(longlong *)(lVar24 + 0x80) = lVar24;
    *(undefined8 *)(lVar24 + 0x38) = *(undefined8 *)(lVar29 + 0x38);
    *(undefined8 *)(lVar24 + 0x98) = *(undefined8 *)(lVar19 + 0x38);
    *(undefined8 *)(lVar24 + 0x90) = *(undefined8 *)(lVar21 + 0x28);
    *(longlong *)(*(longlong *)(lVar21 + 0x28) + 0x28) = lVar20;
    *(longlong *)(lVar24 + 0x30) = lVar19;
    *(longlong *)(lVar19 + 0x28) = lVar24;
    *(longlong *)(lVar21 + 0x30) = lVar20;
    *(longlong *)(lVar24 + 0x88) = lVar21;
    plVar26 = (longlong *)(*(longlong *)(param_1 + 0x10) + (longlong)*(int *)(param_1 + 0x38) * 8);
    *(int *)(param_1 + 0x38) = *(int *)(param_1 + 0x38) + 1;
    *plVar26 = lVar20;
    *(longlong **)(lVar24 + 0xa0) = plVar26;
    *(longlong **)(*(longlong *)(lVar24 + 0x88) + 0x40) = plVar26;
    *(longlong **)(*(longlong *)(lVar24 + 0x90) + 0x40) = plVar26;
    lVar21 = lVar19;
    lVar20 = *(longlong *)(lVar19 + 0x30);
  }
  *(undefined8 *)(lVar18 + 0x30) = *(undefined8 *)(lVar21 + 0x28);
  *(longlong *)(*(longlong *)(lVar21 + 0x28) + 0x28) = lVar18;
  plVar26 = (longlong *)(*(longlong *)(param_1 + 0x10) + (longlong)*(int *)(param_1 + 0x38) * 8);
  *(int *)(param_1 + 0x38) = *(int *)(param_1 + 0x38) + 1;
  *plVar26 = lVar18;
  *(longlong **)(lVar18 + 0x40) = plVar26;
  *(longlong **)(*(longlong *)(lVar18 + 0x28) + 0x40) = plVar26;
  *(longlong **)(*(longlong *)(lVar18 + 0x30) + 0x40) = plVar26;
  return;
}

