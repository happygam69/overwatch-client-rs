
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined4 FUN_142cc9ff0(float *param_1,float *param_2)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  bool bVar7;
  int iVar8;
  undefined8 in_RAX;
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
  undefined1 auVar13 [16];
  float fVar14;
  undefined1 auVar15 [12];
  float fVar18;
  undefined1 auVar16 [16];
  float fVar19;
  undefined1 auVar17 [16];
  float fVar20;
  float fVar21;
  float fVar22;
  float fVar23;
  undefined1 auVar24 [12];
  undefined1 auVar25 [16];
  undefined1 auVar26 [16];
  undefined1 auVar27 [16];
  float fVar28;
  float fVar29;
  float fVar30;
  float fVar31;
  float fVar32;
  float fVar33;
  float fVar34;
  float fVar35;
  float fVar36;
  
  fVar30 = param_1[8] + param_2[8];
  fVar34 = param_2[4] - *param_2;
  fVar35 = param_2[5] - param_2[1];
  fVar36 = param_2[6] - param_2[2];
  fVar21 = *param_1;
  fVar18 = param_1[1];
  fVar19 = param_1[2];
  fVar31 = param_1[4] - fVar21;
  fVar32 = param_1[5] - fVar18;
  fVar33 = param_1[6] - fVar19;
  fVar20 = fVar21 - *param_2;
  fVar22 = fVar18 - param_2[1];
  fVar23 = fVar19 - param_2[2];
  fVar29 = fVar31 * fVar31 + fVar32 * fVar32 + fVar33 * fVar33;
  fVar28 = fVar34 * fVar34 + fVar35 * fVar35 + fVar36 * fVar36;
  fVar14 = fVar29 * fVar29 + fVar29 * fVar29 + fVar29 * fVar29;
  bVar7 = 1.17549435e-35 < fVar28 * fVar28 + fVar28 * fVar28 + fVar28 * fVar28;
  iVar8 = (int)CONCAT71((int7)((ulonglong)in_RAX >> 8),bVar7);
  if ((1.17549435e-35 < fVar14) || (bVar7)) {
    auVar26._0_4_ = fVar20 * fVar34 + fVar22 * fVar35 + fVar23 * fVar36;
    auVar26._4_4_ = auVar26._0_4_;
    auVar26._8_4_ = auVar26._0_4_;
    auVar26._12_4_ = auVar26._0_4_;
    auVar24 = DAT_142f84a00._0_12_;
    if (1.17549435e-35 < fVar14) {
      fVar14 = fVar20 * fVar31 + fVar22 * fVar32 + fVar23 * fVar33;
      auVar15 = auVar24;
      if (bVar7) {
        fVar20 = fVar34 * fVar31 + fVar35 * fVar32 + fVar36 * fVar33;
        auVar25._0_4_ = fVar28 * fVar29 - fVar20 * fVar20;
        auVar25._4_4_ = fVar28 * fVar29 - fVar20 * fVar20;
        auVar25._8_4_ = fVar28 * fVar29 - fVar20 * fVar20;
        auVar25._12_4_ = fVar28 * fVar29 - fVar20 * fVar20;
        auVar13 = _DAT_142f84a00;
        if (1.17549435e-35 <
            auVar25._0_4_ * auVar25._0_4_ + auVar25._4_4_ * auVar25._4_4_ +
            auVar25._8_4_ * auVar25._8_4_) {
          auVar13._0_4_ = fVar20 * auVar26._0_4_ - fVar14 * fVar28;
          auVar13._4_4_ = fVar20 * auVar26._0_4_ - fVar14 * fVar28;
          auVar13._8_4_ = fVar20 * auVar26._0_4_ - fVar14 * fVar28;
          auVar13._12_4_ = fVar20 * auVar26._0_4_ - fVar14 * fVar28;
          auVar13 = divps(auVar13,auVar25);
          auVar13 = minps(auVar13,_DAT_14306ad20);
          auVar13 = maxps(_DAT_142f84a00,auVar13);
        }
        auVar24 = auVar13._0_12_;
        auVar16._0_4_ = fVar20 * auVar13._0_4_ + auVar26._0_4_;
        auVar16._4_4_ = fVar20 * auVar13._4_4_ + auVar26._0_4_;
        auVar16._8_4_ = fVar20 * auVar13._8_4_ + auVar26._0_4_;
        auVar16._12_4_ = fVar20 * auVar13._12_4_ + auVar26._0_4_;
        auVar3._4_4_ = fVar28;
        auVar3._0_4_ = fVar28;
        auVar3._8_4_ = fVar28;
        auVar3._12_4_ = fVar28;
        auVar26 = divps(auVar16,auVar3);
        auVar10._4_4_ = -(uint)(auVar26._4_4_ < DAT_142f84a00._4_4_);
        auVar10._0_4_ = -(uint)(auVar26._0_4_ < (float)DAT_142f84a00);
        auVar10._8_4_ = -(uint)(auVar26._8_4_ < DAT_142f84a00._8_4_);
        auVar10._12_4_ = -(uint)(auVar26._12_4_ < DAT_142f84a00._12_4_);
        iVar8 = movmskps(iVar8,auVar10);
        if (iVar8 == 0xf) {
          auVar11._0_8_ = CONCAT44(fVar14,fVar14) ^ 0x8000000080000000;
          auVar11._8_4_ = -fVar14;
          auVar11._12_4_ = -fVar14;
          auVar5._4_4_ = fVar29;
          auVar5._0_4_ = fVar29;
          auVar5._8_4_ = fVar29;
          auVar5._12_4_ = fVar29;
          auVar26 = divps(auVar11,auVar5);
          auVar26 = minps(auVar26,_DAT_14306ad20);
          auVar26 = maxps(_DAT_142f84a00,auVar26);
          auVar24 = auVar26._0_12_;
          iVar8 = 0xf;
        }
        else {
          auVar12._4_4_ = -(uint)(DAT_14306ad20._4_4_ < auVar26._4_4_);
          auVar12._0_4_ = -(uint)((float)DAT_14306ad20 < auVar26._0_4_);
          auVar12._8_4_ = -(uint)(DAT_14306ad20._8_4_ < auVar26._8_4_);
          auVar12._12_4_ = -(uint)(DAT_14306ad20._12_4_ < auVar26._12_4_);
          iVar8 = movmskps(iVar8,auVar12);
          auVar15 = auVar26._0_12_;
          if (iVar8 == 0xf) {
            auVar27._0_4_ = fVar20 - fVar14;
            auVar27._4_4_ = fVar20 - fVar14;
            auVar27._8_4_ = fVar20 - fVar14;
            auVar27._12_4_ = fVar20 - fVar14;
            auVar6._4_4_ = fVar29;
            auVar6._0_4_ = fVar29;
            auVar6._8_4_ = fVar29;
            auVar6._12_4_ = fVar29;
            auVar26 = divps(auVar27,auVar6);
            auVar26 = minps(auVar26,_DAT_14306ad20);
            auVar26 = maxps(_DAT_142f84a00,auVar26);
            auVar24 = auVar26._0_12_;
            auVar15 = DAT_14306ad20._0_12_;
          }
        }
      }
      else {
        auVar9._0_8_ = CONCAT44(fVar14,fVar14) ^ 0x8000000080000000;
        auVar9._8_4_ = -fVar14;
        auVar9._12_4_ = -fVar14;
        auVar4._4_4_ = fVar29;
        auVar4._0_4_ = fVar29;
        auVar4._8_4_ = fVar29;
        auVar4._12_4_ = fVar29;
        auVar26 = divps(auVar9,auVar4);
        auVar26 = minps(auVar26,_DAT_14306ad20);
        auVar26 = maxps(_DAT_142f84a00,auVar26);
        auVar24 = auVar26._0_12_;
      }
    }
    else {
      auVar2._4_4_ = fVar28;
      auVar2._0_4_ = fVar28;
      auVar2._8_4_ = fVar28;
      auVar2._12_4_ = fVar28;
      auVar26 = divps(auVar26,auVar2);
      auVar26 = minps(auVar26,_DAT_14306ad20);
      auVar26 = maxps(_DAT_142f84a00,auVar26);
      auVar15 = auVar26._0_12_;
    }
    fVar21 = (auVar15._0_4_ * fVar34 + *param_2) - (auVar24._0_4_ * fVar31 + fVar21);
    fVar18 = (auVar15._4_4_ * fVar35 + param_2[1]) - (auVar24._4_4_ * fVar32 + fVar18);
    fVar19 = (auVar15._8_4_ * fVar36 + param_2[2]) - (auVar24._8_4_ * fVar33 + fVar19);
    fVar21 = fVar21 * fVar21 + fVar18 * fVar18 + fVar19 * fVar19;
    auVar17._4_4_ = -(uint)(fVar21 < fVar30 * fVar30);
    auVar17._0_4_ = -(uint)(fVar21 < fVar30 * fVar30);
    auVar17._8_4_ = -(uint)(fVar21 < fVar30 * fVar30);
    auVar17._12_4_ = -(uint)(fVar21 < fVar30 * fVar30);
    iVar8 = movmskps(iVar8,auVar17);
  }
  else {
    fVar21 = fVar20 * fVar20 + fVar22 * fVar22 + fVar23 * fVar23;
    auVar1._4_4_ = -(uint)(fVar21 < fVar30);
    auVar1._0_4_ = -(uint)(fVar21 < fVar30);
    auVar1._8_4_ = -(uint)(fVar21 < fVar30);
    auVar1._12_4_ = -(uint)(fVar21 < fVar30);
    iVar8 = movmskps(iVar8,auVar1);
  }
  return CONCAT31((int3)((uint)iVar8 >> 8),iVar8 == 0xf);
}

