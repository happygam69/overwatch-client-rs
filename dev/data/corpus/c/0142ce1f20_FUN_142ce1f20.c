
void FUN_142ce1f20(longlong param_1,float param_2,float param_3)

{
  float *pfVar1;
  float *pfVar2;
  float *pfVar3;
  float *pfVar4;
  float *pfVar5;
  float fVar6;
  short sVar7;
  longlong lVar8;
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  uint uVar20;
  ulonglong uVar21;
  longlong lVar22;
  longlong lVar23;
  float fVar24;
  float fVar25;
  float fVar26;
  float fVar27;
  undefined1 in_XMM1 [16];
  float fVar28;
  float fVar29;
  float fVar30;
  float fVar31;
  float fVar32;
  float fVar33;
  
  fVar27 = in_XMM1._0_4_;
  if (((1.1920929e-07 <= fVar27) || (1.1920929e-07 <= param_2)) &&
     (fVar6 = *(float *)(param_1 + 0x340), fVar6 != 0.0)) {
    param_3 = param_3 + param_3;
    fVar28 = *(float *)(param_1 + 0x344) * 0.25;
    sVar7 = *(short *)(param_1 + 0xea);
    uVar21 = (ulonglong)sVar7;
    fVar29 = fVar28;
    if (param_2 <= fVar28) {
      fVar29 = param_2;
    }
    if (fVar27 <= fVar28) {
      fVar28 = fVar27;
    }
    fVar29 = fVar29 * 6.2831855;
    fVar28 = fVar28 * 6.2831855;
    if (*(short *)(param_1 + 0xfa) < 1) {
      if (sVar7 < *(short *)(param_1 + 0xe4)) {
        lVar22 = uVar21 * 4;
        lVar23 = uVar21 << 4;
        do {
          if (*(float *)(lVar22 + *(longlong *)(param_1 + 0x10)) != 0.0) {
            lVar8 = *(longlong *)(param_1 + 0x110);
            pfVar1 = (float *)(lVar23 + *(longlong *)(param_1 + 0x128));
            fVar11 = pfVar1[1];
            fVar12 = pfVar1[2];
            fVar13 = pfVar1[3];
            pfVar2 = (float *)(lVar8 + lVar23);
            fVar14 = pfVar2[1];
            fVar15 = pfVar2[2];
            fVar16 = pfVar2[3];
            fVar27 = *(float *)(*(longlong *)(param_1 + 0x18) + lVar22);
            pfVar3 = (float *)(*(longlong *)(param_1 + 0x148) + lVar23);
            fVar17 = pfVar3[1];
            fVar18 = pfVar3[2];
            fVar19 = pfVar3[3];
            fVar24 = fVar27 * fVar29 + fVar28;
            fVar25 = fVar27 * fVar29 + fVar28;
            fVar26 = fVar27 * fVar29 + fVar28;
            fVar27 = fVar27 * fVar29 + fVar28;
            fVar30 = fVar24 * fVar24 * fVar6;
            fVar31 = fVar25 * fVar25 * fVar6;
            fVar32 = fVar26 * fVar26 * fVar6;
            fVar33 = fVar27 * fVar27 * fVar6;
            auVar10._4_4_ = (fVar25 * param_3 + fVar31) * fVar6 + 1.0;
            auVar10._0_4_ = (fVar24 * param_3 + fVar30) * fVar6 + 1.0;
            auVar10._8_4_ = (fVar26 * param_3 + fVar32) * fVar6 + 1.0;
            auVar10._12_4_ = (fVar27 * param_3 + fVar33) * fVar6 + 1.0;
            in_XMM1 = rcpps(in_XMM1,auVar10);
            pfVar4 = (float *)(lVar8 + lVar23);
            fVar27 = pfVar4[1];
            fVar24 = pfVar4[2];
            fVar25 = pfVar4[3];
            pfVar5 = (float *)(lVar8 + lVar23);
            *pfVar5 = ((*pfVar1 * in_XMM1._0_4_ - (*pfVar2 - *pfVar3) * in_XMM1._0_4_ * fVar30) -
                      *pfVar1) * fVar6 + *pfVar4;
            pfVar5[1] = ((fVar11 * in_XMM1._4_4_ - (fVar14 - fVar17) * in_XMM1._4_4_ * fVar31) -
                        fVar11) * fVar6 + fVar27;
            pfVar5[2] = ((fVar12 * in_XMM1._8_4_ - (fVar15 - fVar18) * in_XMM1._8_4_ * fVar32) -
                        fVar12) * fVar6 + fVar24;
            pfVar5[3] = ((fVar13 * in_XMM1._12_4_ - (fVar16 - fVar19) * in_XMM1._12_4_ * fVar33) -
                        fVar13) * fVar6 + fVar25;
          }
          uVar20 = (int)uVar21 + 1;
          uVar21 = (ulonglong)uVar20;
          lVar22 = lVar22 + 4;
          lVar23 = lVar23 + 0x10;
        } while ((int)uVar20 < (int)*(short *)(param_1 + 0xe4));
      }
    }
    else if (sVar7 < *(short *)(param_1 + 0xe4)) {
      lVar22 = uVar21 * 4;
      lVar23 = uVar21 << 4;
      do {
        if (*(float *)(lVar22 + *(longlong *)(param_1 + 0x10)) != 0.0) {
          lVar8 = *(longlong *)(param_1 + 0x110);
          pfVar1 = (float *)(lVar23 + *(longlong *)(param_1 + 0x128));
          fVar11 = pfVar1[1];
          fVar12 = pfVar1[2];
          fVar13 = pfVar1[3];
          pfVar2 = (float *)(lVar8 + lVar23);
          fVar14 = pfVar2[1];
          fVar15 = pfVar2[2];
          fVar16 = pfVar2[3];
          fVar27 = *(float *)(*(longlong *)(param_1 + 0x18) + lVar22);
          pfVar3 = (float *)(*(longlong *)(param_1 + 0x148) + lVar23);
          fVar17 = pfVar3[1];
          fVar18 = pfVar3[2];
          fVar19 = pfVar3[3];
          fVar24 = fVar27 * fVar29 + fVar28;
          fVar25 = fVar27 * fVar29 + fVar28;
          fVar26 = fVar27 * fVar29 + fVar28;
          fVar27 = fVar27 * fVar29 + fVar28;
          fVar30 = fVar24 * fVar24 * fVar6;
          fVar31 = fVar25 * fVar25 * fVar6;
          fVar32 = fVar26 * fVar26 * fVar6;
          fVar33 = fVar27 * fVar27 * fVar6;
          auVar9._4_4_ = (fVar25 * param_3 + fVar31) * fVar6 + 1.0;
          auVar9._0_4_ = (fVar24 * param_3 + fVar30) * fVar6 + 1.0;
          auVar9._8_4_ = (fVar26 * param_3 + fVar32) * fVar6 + 1.0;
          auVar9._12_4_ = (fVar27 * param_3 + fVar33) * fVar6 + 1.0;
          in_XMM1 = rcpps(in_XMM1,auVar9);
          pfVar4 = (float *)(lVar8 + lVar23);
          fVar27 = pfVar4[1];
          fVar24 = pfVar4[2];
          fVar25 = pfVar4[3];
          pfVar5 = (float *)(lVar8 + lVar23);
          *pfVar5 = ((*pfVar1 * in_XMM1._0_4_ - (*pfVar2 - *pfVar3) * in_XMM1._0_4_ * fVar30) -
                    *pfVar1) * fVar6 + *pfVar4;
          pfVar5[1] = ((fVar11 * in_XMM1._4_4_ - (fVar14 - fVar17) * in_XMM1._4_4_ * fVar31) -
                      fVar11) * fVar6 + fVar27;
          pfVar5[2] = ((fVar12 * in_XMM1._8_4_ - (fVar15 - fVar18) * in_XMM1._8_4_ * fVar32) -
                      fVar12) * fVar6 + fVar24;
          pfVar5[3] = ((fVar13 * in_XMM1._12_4_ - (fVar16 - fVar19) * in_XMM1._12_4_ * fVar33) -
                      fVar13) * fVar6 + fVar25;
        }
        uVar20 = (int)uVar21 + 1;
        uVar21 = (ulonglong)uVar20;
        lVar22 = lVar22 + 4;
        lVar23 = lVar23 + 0x10;
      } while ((int)uVar20 < (int)*(short *)(param_1 + 0xe4));
    }
  }
  return;
}

