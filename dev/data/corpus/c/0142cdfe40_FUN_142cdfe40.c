
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cdfe40(longlong param_1,float *param_2)

{
  float *pfVar1;
  float *pfVar2;
  float fVar3;
  undefined1 auVar4 [16];
  float fVar5;
  float fVar6;
  float fVar7;
  int iVar8;
  longlong lVar9;
  uint uVar10;
  ulonglong uVar11;
  longlong lVar12;
  undefined1 auVar13 [16];
  undefined1 auVar14 [16];
  float fVar15;
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  float fVar21;
  float fVar22;
  float fVar23;
  float fVar24;
  float fVar25;
  float fVar26;
  float fVar27;
  float fVar28;
  float fVar29;
  float fVar30;
  float fVar31;
  undefined1 auVar32 [16];
  
  fVar16 = *(float *)(param_1 + 0x2b4);
  if (((fVar16 != 0.0) && (fVar15 = param_2[0xc], ((uint)fVar15 & 0x7f800000) != 0x7f800000)) &&
     (((uint)fVar16 & 0x7f800000) != 0x7f800000)) {
    fVar5 = *param_2;
    fVar6 = param_2[1];
    fVar7 = param_2[2];
    fVar3 = param_2[0x12];
    if (*(longlong *)(param_1 + 8) == 0) {
      fVar15 = fVar15 / *(float *)(param_1 + 0xe0);
    }
    fVar21 = param_2[4] - *(float *)(param_1 + 0x1e0);
    fVar22 = param_2[5] - *(float *)(param_1 + 0x1e4);
    fVar23 = param_2[6] - *(float *)(param_1 + 0x1e8);
    fVar24 = param_2[7] - *(float *)(param_1 + 0x1ec);
    fVar28 = param_2[0xd];
    uVar11 = (ulonglong)*(short *)(param_1 + 0xea);
    fVar16 = fVar16 * fVar15;
    auVar13._4_4_ = fVar28;
    auVar13._0_4_ = fVar28;
    auVar13._8_4_ = fVar28;
    auVar13._12_4_ = fVar28;
    fVar15 = *(float *)(param_1 + 0x1f0);
    fVar28 = *(float *)(param_1 + 500);
    fVar31 = *(float *)(param_1 + 0x1f8);
    fVar17 = *(float *)(param_1 + 0x1fc);
    fVar25 = fVar17 * fVar21 + (fVar22 * fVar31 - fVar23 * fVar28);
    fVar27 = fVar17 * fVar22 + (fVar23 * fVar15 - fVar21 * fVar31);
    fVar29 = fVar17 * fVar23 + (fVar21 * fVar28 - fVar22 * fVar15);
    fVar30 = fVar17 * fVar24 + (fVar24 * fVar17 - fVar24 * fVar17);
    auVar32 = divps(auVar13,*(undefined1 (*) [16])(param_1 + 0x200));
    fVar26 = fVar25 * fVar28 - fVar27 * fVar15;
    fVar28 = fVar27 * fVar31 - fVar29 * fVar28;
    fVar15 = fVar29 * fVar15 - fVar25 * fVar31;
    fVar31 = fVar30 * fVar17 - fVar30 * fVar17;
    auVar13 = divps(_DAT_142fa62f0,*(undefined1 (*) [16])(param_1 + 0x200));
    if (*(short *)(param_1 + 0xea) < *(short *)(param_1 + 0xe4)) {
      lVar12 = uVar11 * 4;
      lVar9 = uVar11 << 4;
      do {
        pfVar1 = (float *)(lVar9 + *(longlong *)(param_1 + 0x110));
        fVar17 = *pfVar1 - (fVar28 + fVar28 + fVar21) * auVar13._0_4_;
        fVar25 = pfVar1[1] - (fVar15 + fVar15 + fVar22) * auVar13._4_4_;
        fVar27 = pfVar1[2] - (fVar26 + fVar26 + fVar23) * auVar13._8_4_;
        fVar29 = fVar17 * fVar17 + fVar25 * fVar25 + fVar27 * fVar27;
        auVar14._4_4_ = -(uint)(auVar32._4_4_ * auVar32._4_4_ < fVar29);
        auVar14._0_4_ = -(uint)(auVar32._0_4_ * auVar32._0_4_ < fVar29);
        auVar14._8_4_ = -(uint)(auVar32._8_4_ * auVar32._8_4_ < fVar29);
        auVar14._12_4_ = -(uint)(auVar32._12_4_ * auVar32._12_4_ < fVar29);
        iVar8 = movmskps((int)*(longlong *)(param_1 + 0x110),auVar14);
        if (iVar8 != 0xf) {
          fVar30 = fVar5;
          fVar18 = fVar6;
          fVar19 = fVar7;
          fVar20 = 0.0;
          if (fVar3 == 2.8026e-45) {
            auVar4._4_4_ = fVar29 + 1.1920929e-07;
            auVar4._0_4_ = fVar29 + 1.1920929e-07;
            auVar4._8_4_ = fVar29 + 1.1920929e-07;
            auVar4._12_4_ = fVar29 + 1.1920929e-07;
            auVar14 = rsqrtps(auVar14,auVar4);
            fVar30 = fVar17 * auVar14._0_4_;
            fVar18 = fVar25 * auVar14._4_4_;
            fVar19 = fVar27 * auVar14._8_4_;
            fVar20 = (pfVar1[3] - (fVar31 + fVar31 + fVar24) * auVar13._12_4_) * auVar14._12_4_;
          }
          if (*(longlong *)(param_1 + 8) != 0) {
            fVar17 = 1.0 / *(float *)(lVar12 + *(longlong *)(param_1 + 8));
            fVar30 = fVar30 * fVar17;
            fVar18 = fVar18 * fVar17;
            fVar19 = fVar19 * fVar17;
            fVar20 = fVar20 * fVar17;
          }
          pfVar1 = (float *)(*(longlong *)(param_1 + 0x128) + lVar9);
          fVar17 = pfVar1[1];
          fVar25 = pfVar1[2];
          fVar27 = pfVar1[3];
          pfVar2 = (float *)(*(longlong *)(param_1 + 0x128) + lVar9);
          *pfVar2 = fVar30 * fVar16 + *pfVar1;
          pfVar2[1] = fVar18 * fVar16 + fVar17;
          pfVar2[2] = fVar19 * fVar16 + fVar25;
          pfVar2[3] = fVar20 * fVar16 + fVar27;
        }
        uVar10 = (int)uVar11 + 1;
        uVar11 = (ulonglong)uVar10;
        lVar12 = lVar12 + 4;
        lVar9 = lVar9 + 0x10;
      } while ((int)uVar10 < (int)*(short *)(param_1 + 0xe4));
    }
  }
  return;
}

