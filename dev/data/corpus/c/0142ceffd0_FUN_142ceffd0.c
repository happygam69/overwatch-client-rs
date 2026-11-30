
longlong FUN_142ceffd0(longlong param_1,int param_2)

{
  longlong lVar1;
  float *pfVar2;
  longlong lVar3;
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
  undefined1 auVar15 [16];
  undefined1 auVar16 [16];
  undefined1 auVar17 [16];
  float fVar18;
  float fVar19;
  float fVar20;
  float fVar21;
  float fVar22;
  float fVar23;
  int iVar24;
  int iVar25;
  undefined4 uVar26;
  longlong lVar27;
  bool bVar28;
  
  lVar1 = *(longlong *)(*(longlong *)(param_1 + 0x28) + (longlong)param_2 * 8);
  pfVar2 = *(float **)(*(longlong *)(lVar1 + 0x28) + 0x38);
  fVar18 = *pfVar2;
  fVar19 = pfVar2[1];
  fVar20 = **(float **)(lVar1 + 0x38);
  fVar21 = (*(float **)(lVar1 + 0x38))[1];
  pfVar2 = *(float **)(*(longlong *)(lVar1 + 0x30) + 0x38);
  auVar4._4_4_ = -(uint)(fVar19 == fVar21);
  auVar4._0_4_ = -(uint)(fVar19 == fVar21);
  auVar4._8_4_ = -(uint)(fVar19 == fVar21);
  auVar4._12_4_ = -(uint)(fVar19 == fVar21);
  iVar24 = movmskps((int)*(longlong *)(lVar1 + 0x30),auVar4);
  fVar22 = *pfVar2;
  fVar23 = pfVar2[1];
  bVar28 = iVar24 == 0xf;
  uVar26 = CONCAT31((int3)((uint)iVar24 >> 8),bVar28);
  if (bVar28) {
    auVar10._4_4_ = -(uint)(fVar20 < fVar18);
    auVar10._0_4_ = -(uint)(fVar20 < fVar18);
    auVar10._8_4_ = -(uint)(fVar20 < fVar18);
    auVar10._12_4_ = -(uint)(fVar20 < fVar18);
    iVar24 = movmskps(uVar26,auVar10);
  }
  else {
    auVar9._4_4_ = -(uint)(fVar19 < fVar21);
    auVar9._0_4_ = -(uint)(fVar19 < fVar21);
    auVar9._8_4_ = -(uint)(fVar19 < fVar21);
    auVar9._12_4_ = -(uint)(fVar19 < fVar21);
    iVar24 = movmskps(uVar26,auVar9);
  }
  uVar26 = CONCAT31((int3)((uint)iVar24 >> 8),iVar24 == 0xf);
  if (iVar24 == 0xf) {
    auVar5._4_4_ = -(uint)(fVar23 == fVar21);
    auVar5._0_4_ = -(uint)(fVar23 == fVar21);
    auVar5._8_4_ = -(uint)(fVar23 == fVar21);
    auVar5._12_4_ = -(uint)(fVar23 == fVar21);
    iVar24 = movmskps(uVar26,auVar5);
    if (iVar24 == 0xf) {
      auVar6._4_4_ = -(uint)(fVar20 < fVar22);
      auVar6._0_4_ = -(uint)(fVar20 < fVar22);
      auVar6._8_4_ = -(uint)(fVar20 < fVar22);
      auVar6._12_4_ = -(uint)(fVar20 < fVar22);
      iVar25 = movmskps(0xf,auVar6);
      iVar24 = iVar25;
    }
    else {
      auVar13._4_4_ = -(uint)(fVar23 < fVar21);
      auVar13._0_4_ = -(uint)(fVar23 < fVar21);
      auVar13._8_4_ = -(uint)(fVar23 < fVar21);
      auVar13._12_4_ = -(uint)(fVar23 < fVar21);
      iVar25 = movmskps((int)pfVar2,auVar13);
    }
    uVar26 = CONCAT31((int3)((uint)iVar24 >> 8),iVar25 == 0xf);
    if (iVar25 == 0xf) {
      return lVar1;
    }
  }
  if (bVar28) {
    auVar14._4_4_ = -(uint)(fVar20 < fVar18);
    auVar14._0_4_ = -(uint)(fVar20 < fVar18);
    auVar14._8_4_ = -(uint)(fVar20 < fVar18);
    auVar14._12_4_ = -(uint)(fVar20 < fVar18);
    iVar24 = movmskps(uVar26,auVar14);
  }
  else {
    auVar17._4_4_ = -(uint)(fVar19 < fVar21);
    auVar17._0_4_ = -(uint)(fVar19 < fVar21);
    auVar17._8_4_ = -(uint)(fVar19 < fVar21);
    auVar17._12_4_ = -(uint)(fVar19 < fVar21);
    iVar24 = movmskps(uVar26,auVar17);
  }
  lVar27 = lVar1;
  if (iVar24 == 0xf) {
    while( true ) {
      lVar3 = *(longlong *)(lVar27 + 0x30);
      fVar18 = **(float **)(lVar3 + 0x38);
      fVar19 = (*(float **)(lVar3 + 0x38))[1];
      pfVar2 = *(float **)(lVar27 + 0x38);
      fVar20 = *pfVar2;
      fVar21 = pfVar2[1];
      auVar7._4_4_ = -(uint)(fVar19 == fVar21);
      auVar7._0_4_ = -(uint)(fVar19 == fVar21);
      auVar7._8_4_ = -(uint)(fVar19 == fVar21);
      auVar7._12_4_ = -(uint)(fVar19 == fVar21);
      iVar24 = movmskps((int)pfVar2,auVar7);
      if (iVar24 == 0xf) {
        auVar11._4_4_ = -(uint)(fVar20 < fVar18);
        auVar11._0_4_ = -(uint)(fVar20 < fVar18);
        auVar11._8_4_ = -(uint)(fVar20 < fVar18);
        auVar11._12_4_ = -(uint)(fVar20 < fVar18);
        iVar24 = movmskps(0xf,auVar11);
      }
      else {
        auVar15._4_4_ = -(uint)(fVar19 < fVar21);
        auVar15._0_4_ = -(uint)(fVar19 < fVar21);
        auVar15._8_4_ = -(uint)(fVar19 < fVar21);
        auVar15._12_4_ = -(uint)(fVar19 < fVar21);
        iVar24 = movmskps(iVar24,auVar15);
      }
      if (iVar24 == 0xf) break;
      lVar27 = lVar3;
      if (lVar3 == lVar1) {
        return 0;
      }
    }
  }
  else {
    while( true ) {
      lVar3 = *(longlong *)(lVar27 + 0x28);
      fVar18 = **(float **)(lVar3 + 0x38);
      fVar19 = (*(float **)(lVar3 + 0x38))[1];
      pfVar2 = *(float **)(lVar27 + 0x38);
      fVar20 = *pfVar2;
      fVar21 = pfVar2[1];
      auVar8._4_4_ = -(uint)(fVar19 == fVar21);
      auVar8._0_4_ = -(uint)(fVar19 == fVar21);
      auVar8._8_4_ = -(uint)(fVar19 == fVar21);
      auVar8._12_4_ = -(uint)(fVar19 == fVar21);
      iVar24 = movmskps((int)pfVar2,auVar8);
      if (iVar24 == 0xf) {
        auVar12._4_4_ = -(uint)(fVar20 < fVar18);
        auVar12._0_4_ = -(uint)(fVar20 < fVar18);
        auVar12._8_4_ = -(uint)(fVar20 < fVar18);
        auVar12._12_4_ = -(uint)(fVar20 < fVar18);
        iVar24 = movmskps(0xf,auVar12);
      }
      else {
        auVar16._4_4_ = -(uint)(fVar19 < fVar21);
        auVar16._0_4_ = -(uint)(fVar19 < fVar21);
        auVar16._8_4_ = -(uint)(fVar19 < fVar21);
        auVar16._12_4_ = -(uint)(fVar19 < fVar21);
        iVar24 = movmskps(iVar24,auVar16);
      }
      if (iVar24 == 0xf) break;
      lVar27 = lVar3;
      if (lVar3 == lVar1) {
        return 0;
      }
    }
  }
  return lVar27;
}

