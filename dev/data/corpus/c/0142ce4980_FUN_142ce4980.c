
void FUN_142ce4980(longlong param_1,float param_2)

{
  float *pfVar1;
  float *pfVar2;
  float fVar3;
  short sVar4;
  longlong lVar5;
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  int iVar15;
  longlong lVar16;
  uint uVar17;
  ulonglong uVar18;
  longlong lVar19;
  longlong lVar20;
  float fVar22;
  float fVar23;
  undefined1 auVar21 [16];
  float fVar24;
  float fVar25;
  float fVar26;
  float fVar27;
  float fVar28;
  float fVar29;
  
  if ((1.1920929e-07 <= param_2) &&
     (uVar18 = (ulonglong)*(short *)(param_1 + 0xea),
     *(short *)(param_1 + 0xea) < *(short *)(param_1 + 0xe4))) {
    lVar20 = uVar18 * 4;
    lVar19 = uVar18 * 2;
    lVar16 = uVar18 << 4;
    do {
      sVar4 = *(short *)(lVar19 + *(longlong *)(param_1 + 0x48));
      if (sVar4 != -1) {
        lVar5 = *(longlong *)(param_1 + 0x110);
        fVar3 = *(float *)(*(longlong *)(param_1 + 0x38) + lVar20);
        pfVar1 = (float *)(lVar16 + lVar5);
        fVar8 = *pfVar1;
        fVar9 = pfVar1[1];
        fVar10 = pfVar1[2];
        fVar11 = pfVar1[3];
        pfVar1 = (float *)(lVar5 + (longlong)sVar4 * 0x10);
        fVar12 = pfVar1[1];
        fVar13 = pfVar1[2];
        fVar14 = pfVar1[3];
        fVar27 = fVar8 - *pfVar1;
        fVar28 = fVar9 - fVar12;
        fVar29 = fVar10 - fVar13;
        fVar25 = fVar28 * fVar28;
        fVar26 = fVar29 * fVar29;
        auVar21._4_4_ = fVar26;
        auVar21._0_4_ = fVar25;
        auVar21._8_4_ = fVar25;
        auVar21._12_4_ = fVar26;
        fVar26 = fVar27 * fVar27 + fVar25 + fVar26;
        if ((1.17549435e-35 < fVar26) &&
           (auVar6._4_4_ = -(uint)(fVar3 * fVar3 < fVar26),
           auVar6._0_4_ = -(uint)(fVar3 * fVar3 < fVar26),
           auVar6._8_4_ = -(uint)(fVar3 * fVar3 < fVar26),
           auVar6._12_4_ = -(uint)(fVar3 * fVar3 < fVar26), iVar15 = movmskps(sVar4 * 2,auVar6),
           iVar15 == 0xf)) {
          auVar7._4_4_ = fVar26;
          auVar7._0_4_ = fVar26;
          auVar7._8_4_ = fVar26;
          auVar7._12_4_ = fVar26;
          auVar21 = rsqrtps(auVar21,auVar7);
          fVar25 = auVar21._0_4_;
          fVar22 = auVar21._4_4_;
          fVar23 = auVar21._8_4_;
          fVar24 = auVar21._12_4_;
          pfVar2 = (float *)(lVar16 + lVar5);
          *pfVar2 = ((((0.5 - fVar25 * fVar25 * fVar26 * 0.5) * fVar25 + fVar25) * fVar27 * fVar3 +
                     *pfVar1) - fVar8) * param_2 + fVar8;
          pfVar2[1] = ((((0.5 - fVar22 * fVar22 * fVar26 * 0.5) * fVar22 + fVar22) * fVar28 * fVar3
                       + fVar12) - fVar9) * param_2 + fVar9;
          pfVar2[2] = ((((0.5 - fVar23 * fVar23 * fVar26 * 0.5) * fVar23 + fVar23) * fVar29 * fVar3
                       + fVar13) - fVar10) * param_2 + fVar10;
          pfVar2[3] = ((((0.5 - fVar24 * fVar24 * fVar26 * 0.5) * fVar24 + fVar24) *
                        (fVar11 - fVar14) * fVar3 + fVar14) - fVar11) * param_2 + fVar11;
        }
      }
      uVar17 = (int)uVar18 + 1;
      uVar18 = (ulonglong)uVar17;
      lVar19 = lVar19 + 2;
      lVar20 = lVar20 + 4;
      lVar16 = lVar16 + 0x10;
    } while ((int)uVar17 < (int)*(short *)(param_1 + 0xe4));
  }
  return;
}

