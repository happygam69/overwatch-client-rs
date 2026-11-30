
longlong FUN_142cd56e0(undefined1 (*param_1) [16],undefined1 (*param_2) [16],
                      undefined1 (*param_3) [16])

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined4 in_EAX;
  uint uVar10;
  undefined1 auVar12 [16];
  undefined1 auVar13 [16];
  undefined1 auVar14 [16];
  undefined1 auVar15 [16];
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  float fVar21;
  float fVar22;
  ulonglong uVar11;
  
  auVar13 = *param_1;
  fVar19 = auVar13._0_4_;
  fVar18 = auVar13._4_4_;
  fVar4 = auVar13._8_4_;
  auVar15._4_4_ = -(uint)((float)((uint)fVar18 & 0x7f800000) == INFINITY);
  auVar15._0_4_ = -(uint)((float)((uint)fVar19 & 0x7f800000) == INFINITY);
  auVar15._8_4_ = -(uint)((float)((uint)fVar4 & 0x7f800000) == INFINITY);
  auVar15._12_4_ = -(uint)((float)(auVar13._12_4_ & 0x7f800000) == INFINITY);
  uVar10 = movmskps(in_EAX,auVar15);
  uVar11 = (ulonglong)uVar10;
  if ((uVar10 & 7) == 0) {
    auVar15 = *param_2;
    fVar17 = auVar15._0_4_;
    fVar2 = auVar15._4_4_;
    fVar5 = auVar15._8_4_;
    auVar12._4_4_ = -(uint)((float)((uint)fVar2 & 0x7f800000) == INFINITY);
    auVar12._0_4_ = -(uint)((float)((uint)fVar17 & 0x7f800000) == INFINITY);
    auVar12._8_4_ = -(uint)((float)((uint)fVar5 & 0x7f800000) == INFINITY);
    auVar12._12_4_ = -(uint)((float)(auVar15._12_4_ & 0x7f800000) == INFINITY);
    uVar10 = movmskps(uVar10,auVar12);
    uVar11 = (ulonglong)uVar10;
    if ((uVar10 & 7) == 0) {
      auVar12 = *param_3;
      fVar1 = auVar12._0_4_;
      fVar3 = auVar12._4_4_;
      fVar6 = auVar12._8_4_;
      auVar14._4_4_ = -(uint)((float)((uint)fVar3 & 0x7f800000) == INFINITY);
      auVar14._0_4_ = -(uint)((float)((uint)fVar1 & 0x7f800000) == INFINITY);
      auVar14._8_4_ = -(uint)((float)((uint)fVar6 & 0x7f800000) == INFINITY);
      auVar14._12_4_ = -(uint)((float)(auVar12._12_4_ & 0x7f800000) == INFINITY);
      uVar10 = movmskps(uVar10,auVar14);
      uVar11 = (ulonglong)uVar10;
      if ((uVar10 & 7) == 0) {
        auVar14 = maxps(auVar13,auVar15);
        auVar13 = minps(auVar13,auVar15);
        auVar15 = maxps(auVar14,auVar12);
        auVar13 = minps(auVar13,auVar12);
        if (((auVar15._0_4_ - auVar13._0_4_ <= 1e+06) && (auVar15._4_4_ - auVar13._4_4_ <= 1e+06))
           && (auVar15._8_4_ - auVar13._8_4_ <= 1e+06)) {
          fVar20 = fVar17 - fVar19;
          fVar21 = fVar2 - fVar18;
          fVar22 = fVar5 - fVar4;
          fVar16 = fVar20 * fVar20 + fVar21 * fVar21 + fVar22 * fVar22;
          auVar13._4_4_ = -(uint)(fVar16 < 6.25e-06);
          auVar13._0_4_ = -(uint)(fVar16 < 6.25e-06);
          auVar13._8_4_ = -(uint)(fVar16 < 6.25e-06);
          auVar13._12_4_ = -(uint)(fVar16 < 6.25e-06);
          uVar10 = movmskps(uVar10,auVar13);
          uVar11 = (ulonglong)uVar10;
          if (uVar10 != 0xf) {
            fVar17 = (fVar1 - fVar17) * (fVar1 - fVar17) + (fVar3 - fVar2) * (fVar3 - fVar2) +
                     (fVar6 - fVar5) * (fVar6 - fVar5);
            auVar8._4_4_ = -(uint)(fVar17 < 6.25e-06);
            auVar8._0_4_ = -(uint)(fVar17 < 6.25e-06);
            auVar8._8_4_ = -(uint)(fVar17 < 6.25e-06);
            auVar8._12_4_ = -(uint)(fVar17 < 6.25e-06);
            uVar10 = movmskps(uVar10,auVar8);
            uVar11 = (ulonglong)uVar10;
            if (uVar10 != 0xf) {
              fVar17 = (fVar19 - fVar1) * (fVar19 - fVar1) + (fVar18 - fVar3) * (fVar18 - fVar3) +
                       (fVar4 - fVar6) * (fVar4 - fVar6);
              auVar7._4_4_ = -(uint)(fVar17 < 6.25e-06);
              auVar7._0_4_ = -(uint)(fVar17 < 6.25e-06);
              auVar7._8_4_ = -(uint)(fVar17 < 6.25e-06);
              auVar7._12_4_ = -(uint)(fVar17 < 6.25e-06);
              uVar10 = movmskps(uVar10,auVar7);
              uVar11 = (ulonglong)uVar10;
              if (uVar10 != 0xf) {
                fVar17 = (fVar3 - fVar18) * fVar20 - fVar21 * (fVar1 - fVar19);
                fVar18 = (fVar6 - fVar4) * fVar21 - fVar22 * (fVar3 - fVar18);
                fVar19 = (fVar1 - fVar19) * fVar22 - fVar20 * (fVar6 - fVar4);
                fVar19 = SQRT(fVar18 * fVar18 + fVar19 * fVar19 + fVar17 * fVar17);
                auVar9._4_4_ = -(uint)(fVar19 < 2.5e-05);
                auVar9._0_4_ = -(uint)(fVar19 < 2.5e-05);
                auVar9._8_4_ = -(uint)(fVar19 < 2.5e-05);
                auVar9._12_4_ = -(uint)(fVar19 < 2.5e-05);
                uVar10 = movmskps(uVar10,auVar9);
                uVar11 = (ulonglong)uVar10;
                if (uVar10 != 0xf) {
                  return (ulonglong)(uint3)(uVar10 >> 8) << 8;
                }
              }
            }
          }
        }
      }
    }
  }
  return CONCAT71((int7)(uVar11 >> 8),1);
}

