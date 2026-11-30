
void FUN_142cd0180(int *param_1,undefined8 param_2,float *param_3)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  int iVar4;
  longlong lVar5;
  uint in_EAX;
  uint uVar6;
  int iVar7;
  int iVar8;
  longlong lVar9;
  int iVar10;
  int iVar11;
  int iVar12;
  int iVar13;
  undefined1 auVar14 [16];
  undefined1 auVar15 [16];
  undefined1 auVar16 [16];
  undefined1 auVar17 [16];
  undefined1 auVar18 [16];
  undefined1 auVar19 [16];
  undefined1 auVar20 [16];
  undefined1 auVar21 [16];
  undefined1 auVar22 [16];
  undefined1 auVar23 [16];
  undefined1 auVar24 [16];
  float fVar25;
  float fVar26;
  undefined1 auVar27 [16];
  undefined1 auVar28 [16];
  int aiStackX_8 [2];
  
  auVar17._0_4_ = 1.0 / (float)param_1[2];
  auVar18._0_4_ = auVar17._0_4_ * param_3[1];
  iVar8 = (int)auVar18._0_4_;
  if ((iVar8 != -0x80000000) && ((float)iVar8 != auVar18._0_4_)) {
    auVar18._4_4_ = auVar18._0_4_;
    auVar18._8_8_ = 0;
    uVar6 = movmskps(in_EAX,auVar18);
    in_EAX = uVar6 & 1;
    auVar18._0_4_ = (float)(int)(iVar8 - in_EAX);
  }
  iVar13 = (int)auVar18._0_4_;
  auVar19._0_4_ = auVar17._0_4_ * param_3[4];
  iVar8 = (int)auVar19._0_4_;
  if ((iVar8 != -0x80000000) && ((float)iVar8 != auVar19._0_4_)) {
    auVar19._4_4_ = auVar19._0_4_;
    auVar19._8_8_ = 0;
    uVar6 = movmskps(in_EAX,auVar19);
    in_EAX = uVar6 & 1;
    auVar19._0_4_ = (float)(int)(iVar8 - in_EAX);
  }
  auVar20._0_4_ = auVar17._0_4_ * param_3[5];
  iVar8 = (int)auVar20._0_4_;
  if ((iVar8 != -0x80000000) && ((float)iVar8 != auVar20._0_4_)) {
    auVar20._4_4_ = auVar20._0_4_;
    auVar20._8_8_ = 0;
    uVar6 = movmskps(in_EAX,auVar20);
    in_EAX = uVar6 & 1;
    auVar20._0_4_ = (float)(int)(iVar8 - in_EAX);
  }
  auVar17._0_4_ = auVar17._0_4_ * *param_3;
  iVar8 = (int)auVar17._0_4_;
  if ((iVar8 != -0x80000000) && ((float)iVar8 != auVar17._0_4_)) {
    auVar17._4_4_ = auVar17._0_4_;
    auVar17._8_8_ = 0;
    uVar6 = movmskps(in_EAX,auVar17);
    auVar17._0_4_ = (float)(int)(iVar8 - (uVar6 & 1));
  }
  for (iVar8 = (int)auVar17._0_4_; iVar8 <= (int)auVar19._0_4_; iVar8 = iVar8 + 1) {
    if ((-1 < iVar8) && (iVar8 <= *param_1 + -2)) {
      if (iVar13 <= (int)auVar20._0_4_) {
        iVar11 = (param_1[1] * 2 + -2) * iVar8 + iVar13 * 2;
        iVar10 = iVar13;
        do {
          if ((-1 < iVar10) && (iVar4 = param_1[1], iVar10 <= iVar4 + -2)) {
            lVar5 = *(longlong *)(param_1 + 0xe);
            lVar9 = (longlong)(iVar4 * iVar8 + iVar10);
            if (*(char *)(lVar5 + 7 + lVar9 * 8) != '\x04') {
              auVar17._0_4_ = (float)param_1[2];
              uVar1 = *(undefined4 *)(lVar5 + lVar9 * 8);
              iVar12 = iVar4 * (iVar8 + 1);
              iVar7 = iVar10 + 1 + iVar12;
              uVar2 = *(undefined4 *)(lVar5 + (longlong)(iVar12 + iVar10) * 8);
              fVar26 = (float)iVar8 * auVar17._0_4_;
              uVar3 = *(undefined4 *)(lVar5 + (longlong)iVar7 * 8);
              auVar18._0_4_ = auVar17._0_4_ + fVar26;
              fVar25 = (float)iVar10 * auVar17._0_4_;
              auVar17._0_4_ = auVar17._0_4_ + fVar25;
              auVar22._0_8_ = CONCAT44(fVar25,fVar26);
              auVar22._8_4_ = uVar1;
              auVar22._12_4_ = 0;
              auVar27._0_8_ = CONCAT44(fVar25,auVar18._0_4_);
              auVar27._8_4_ = uVar2;
              auVar27._12_4_ = 0;
              auVar16._8_4_ = uVar2;
              auVar16._0_8_ = auVar27._0_8_;
              auVar16._12_4_ = 0;
              auVar21._4_4_ = auVar17._0_4_;
              auVar21._0_4_ = fVar26;
              auVar21._8_4_ = *(undefined4 *)(lVar5 + (longlong)(iVar10 + 1 + iVar4 * iVar8) * 8);
              auVar21._12_4_ = 0;
              auVar15._8_4_ = uVar1;
              auVar15._0_8_ = auVar22._0_8_;
              auVar15._12_4_ = 0;
              auVar14._4_4_ = auVar17._0_4_;
              auVar14._0_4_ = auVar18._0_4_;
              auVar14._8_4_ = uVar3;
              auVar14._12_4_ = 0;
              auVar14 = minps(auVar16,auVar14);
              auVar23 = maxps(auVar22,auVar21);
              auVar16 = minps(auVar15,auVar21);
              auVar28._4_4_ = auVar17._0_4_;
              auVar28._0_4_ = auVar18._0_4_;
              auVar28._8_4_ = uVar3;
              auVar28._12_4_ = 0;
              auVar28 = maxps(auVar27,auVar28);
              auVar17 = minps(auVar16,auVar14);
              auVar14 = maxps(auVar23,auVar28);
              auVar23._0_4_ = param_3[4] - auVar17._0_4_;
              auVar23._4_4_ = param_3[5] - auVar17._4_4_;
              auVar23._8_4_ = param_3[6] - auVar17._8_4_;
              auVar23._12_4_ = param_3[7] - auVar17._12_4_;
              auVar24._0_4_ = auVar14._0_4_ - *param_3;
              auVar24._4_4_ = auVar14._4_4_ - param_3[1];
              auVar24._8_4_ = auVar14._8_4_ - param_3[2];
              auVar24._12_4_ = auVar14._12_4_ - param_3[3];
              uVar6 = movmskps(iVar7,auVar23 | auVar24);
              if ((uVar6 & 7) == 0) {
                aiStackX_8[0] = iVar11;
                FUN_142cd00c0(param_2,aiStackX_8,iVar12,lVar5,auVar27,auVar18._0_4_,uVar3,auVar22,
                              auVar21);
                aiStackX_8[0] = iVar11 + 1;
                FUN_142cd00c0(param_2,aiStackX_8);
              }
            }
          }
          iVar10 = iVar10 + 1;
          iVar11 = iVar11 + 2;
        } while (iVar10 <= (int)auVar20._0_4_);
      }
    }
  }
  return;
}

