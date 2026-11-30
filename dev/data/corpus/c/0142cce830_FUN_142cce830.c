
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_142cce830(float *param_1,float *param_2,float *param_3,float *param_4)

{
  undefined1 auVar1 [16];
  int iVar2;
  uint uVar3;
  undefined4 in_R10D;
  int iVar5;
  bool bVar6;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  undefined1 auVar7 [16];
  float fVar17;
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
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
  float fVar31;
  float fVar32;
  float fVar33;
  undefined1 auVar30 [16];
  float fVar34;
  undefined1 auVar35 [16];
  undefined1 auVar36 [16];
  float fVar37;
  float fVar38;
  float fVar39;
  float fVar40;
  float fVar41;
  ulonglong uVar4;
  
  fVar29 = param_3[0x14];
  fVar31 = param_3[0x15];
  fVar32 = param_3[0x16];
  fVar33 = param_3[0x17];
  fVar15 = param_4[4];
  fVar13 = param_4[5];
  fVar17 = param_4[6];
  fVar28 = param_4[7];
  fVar23 = *param_1;
  fVar24 = param_1[1];
  fVar25 = param_1[2];
  fVar26 = param_1[3];
  fVar34 = param_1[4];
  fVar27 = *param_4;
  fVar14 = param_4[1];
  fVar16 = param_4[2];
  fVar18 = param_4[3];
  fVar19 = *param_3 - fVar27;
  fVar20 = param_3[1] - fVar14;
  fVar21 = param_3[2] - fVar16;
  fVar22 = param_3[3] - fVar18;
  fVar37 = (fVar17 * fVar20 - fVar21 * fVar13) + fVar28 * fVar19;
  fVar39 = (fVar15 * fVar21 - fVar19 * fVar17) + fVar28 * fVar20;
  fVar40 = (fVar13 * fVar19 - fVar20 * fVar15) + fVar28 * fVar21;
  fVar41 = (fVar28 * fVar22 - fVar22 * fVar28) + fVar28 * fVar22;
  fVar38 = fVar37 * fVar13 - fVar39 * fVar15;
  fVar39 = fVar39 * fVar17 - fVar40 * fVar13;
  fVar40 = fVar40 * fVar15 - fVar37 * fVar17;
  fVar41 = fVar41 * fVar28 - fVar41 * fVar28;
  fVar37 = (fVar39 + fVar39 + fVar19) - fVar23;
  fVar39 = (fVar40 + fVar40 + fVar20) - fVar24;
  fVar38 = (fVar38 + fVar38 + fVar21) - fVar25;
  fVar40 = (fVar41 + fVar41 + fVar22) - fVar26;
  fVar41 = SQRT(fVar37 * fVar37 + fVar39 * fVar39 + fVar38 * fVar38);
  auVar36._4_4_ = -(uint)(fVar41 <= fVar31 + fVar34);
  auVar36._0_4_ = -(uint)(fVar41 <= fVar29 + fVar34);
  auVar36._8_4_ = -(uint)(fVar41 <= fVar32 + fVar34);
  auVar36._12_4_ = -(uint)(fVar41 <= fVar33 + fVar34);
  iVar5 = movmskps(in_R10D,auVar36);
  auVar11._4_4_ = -(uint)(fVar41 < fVar34 - fVar31);
  auVar11._0_4_ = -(uint)(fVar41 < fVar34 - fVar29);
  auVar11._8_4_ = -(uint)(fVar41 < fVar34 - fVar32);
  auVar11._12_4_ = -(uint)(fVar41 < fVar34 - fVar33);
  iVar2 = movmskps((int)&stack0x00000000,auVar11);
  auVar7._4_4_ = -(uint)(0.0 < fVar31);
  auVar7._0_4_ = -(uint)(0.0 < fVar29);
  auVar7._8_4_ = -(uint)(0.0 < fVar32);
  auVar7._12_4_ = -(uint)(0.0 < fVar33);
  bVar6 = iVar2 == 0xf;
  uVar3 = movmskps(iVar2,auVar7);
  uVar4 = (ulonglong)uVar3;
  fVar19 = fVar34;
  fVar20 = fVar34;
  fVar21 = fVar34;
  fVar22 = fVar34;
  if (uVar3 == 0xf) {
    if (iVar5 == 0xf) {
      if (!bVar6) {
        if (*(char *)((longlong)param_3 + 0x72) != '\0') {
          auVar1._4_4_ = -(uint)(fVar41 < fVar34);
          auVar1._0_4_ = -(uint)(fVar41 < fVar34);
          auVar1._8_4_ = -(uint)(fVar41 < fVar34);
          auVar1._12_4_ = -(uint)(fVar41 < fVar34);
          iVar2 = movmskps(0xf,auVar1);
          if (iVar2 == 0xf) {
            fVar29 = -1.0;
            fVar31 = -1.0;
            fVar32 = -1.0;
            fVar33 = -1.0;
            fVar37 = -fVar37;
            fVar39 = -fVar39;
            fVar38 = -fVar38;
            fVar40 = -fVar40;
            fVar19 = (fVar38 * fVar13 - fVar17 * fVar39) + fVar28 * fVar37;
            fVar20 = (fVar37 * fVar17 - fVar15 * fVar38) + fVar28 * fVar39;
            fVar21 = (fVar39 * fVar15 - fVar13 * fVar37) + fVar28 * fVar38;
            fVar22 = (fVar40 * fVar28 - fVar28 * fVar40) + fVar28 * fVar40;
            fVar41 = fVar20 * fVar15 - fVar13 * fVar19;
            fVar20 = fVar21 * fVar13 - fVar17 * fVar20;
            fVar19 = fVar19 * fVar17 - fVar15 * fVar21;
            fVar21 = fVar22 * fVar28 - fVar28 * fVar22;
          }
          else {
            fVar29 = 1.0;
            fVar31 = 1.0;
            fVar32 = 1.0;
            fVar33 = 1.0;
            fVar19 = (fVar38 * fVar13 - fVar17 * fVar39) + fVar28 * fVar37;
            fVar20 = (fVar37 * fVar17 - fVar15 * fVar38) + fVar28 * fVar39;
            fVar21 = (fVar39 * fVar15 - fVar13 * fVar37) + fVar28 * fVar38;
            fVar22 = (fVar40 * fVar28 - fVar28 * fVar40) + fVar28 * fVar40;
            fVar41 = fVar20 * fVar15 - fVar19 * fVar13;
            fVar20 = fVar21 * fVar13 - fVar20 * fVar17;
            fVar19 = fVar19 * fVar17 - fVar21 * fVar15;
            fVar21 = fVar22 * fVar28 - fVar22 * fVar28;
          }
          fVar37 = fVar20 + fVar20 + fVar37;
          fVar39 = fVar19 + fVar19 + fVar39;
          fVar38 = fVar41 + fVar41 + fVar38;
          fVar40 = fVar21 + fVar21 + fVar40;
          fVar19 = fVar37 * fVar37 + fVar39 * fVar39 + fVar38 * fVar38;
          if (1.17549435e-35 < fVar19) {
            fVar19 = 1.0 / SQRT(fVar19);
            fVar37 = fVar37 * fVar19;
            fVar39 = fVar39 * fVar19;
            fVar38 = fVar38 * fVar19;
            fVar40 = fVar40 * fVar19;
          }
          param_2[4] = fVar37;
          param_2[5] = fVar39;
          param_2[6] = fVar38;
          param_2[7] = fVar40;
          fVar20 = (fVar25 * fVar13 - fVar24 * fVar17) + fVar23 * fVar28;
          fVar21 = (fVar23 * fVar17 - fVar25 * fVar15) + fVar24 * fVar28;
          fVar22 = (fVar24 * fVar15 - fVar23 * fVar13) + fVar25 * fVar28;
          fVar41 = (fVar26 * fVar28 - fVar26 * fVar28) + fVar26 * fVar28;
          fVar19 = fVar21 * fVar15 - fVar20 * fVar13;
          fVar13 = fVar22 * fVar13 - fVar21 * fVar17;
          fVar15 = fVar20 * fVar17 - fVar22 * fVar15;
          fVar17 = fVar41 * fVar28 - fVar41 * fVar28;
          *param_2 = fVar13 + fVar13 + fVar23 + fVar27 + fVar29 * fVar34 * fVar37;
          param_2[1] = fVar15 + fVar15 + fVar24 + fVar14 + fVar31 * fVar34 * fVar39;
          param_2[2] = fVar19 + fVar19 + fVar25 + fVar16 + fVar32 * fVar34 * fVar38;
          param_2[3] = fVar17 + fVar17 + fVar26 + fVar18 + fVar33 * fVar34 * fVar40;
          param_2[8] = 0.0;
          param_2[9] = 0.0;
          param_2[10] = 0.0;
          param_2[0xb] = 0.0;
          return CONCAT71((uint7)(uint3)((uint)iVar2 >> 8),1);
        }
        goto LAB_142cced4e;
      }
    }
    else {
      fVar19 = fVar29 + fVar34;
      fVar20 = fVar31 + fVar34;
      fVar21 = fVar32 + fVar34;
      fVar22 = fVar33 + fVar34;
      if (!bVar6) goto LAB_142cceabb;
    }
    fVar19 = fVar34 - fVar29;
    fVar20 = fVar34 - fVar31;
    fVar21 = fVar34 - fVar32;
    fVar22 = fVar34 - fVar33;
  }
LAB_142cceabb:
  fVar29 = param_3[4] - *param_3;
  fVar31 = param_3[5] - param_3[1];
  fVar32 = param_3[6] - param_3[2];
  fVar33 = param_3[7] - param_3[3];
  fVar23 = (fVar31 * fVar17 - fVar32 * fVar13) + fVar29 * fVar28;
  fVar25 = (fVar32 * fVar15 - fVar29 * fVar17) + fVar31 * fVar28;
  fVar26 = (fVar29 * fVar13 - fVar31 * fVar15) + fVar32 * fVar28;
  fVar27 = (fVar33 * fVar28 - fVar33 * fVar28) + fVar33 * fVar28;
  fVar24 = fVar23 * fVar13 - fVar25 * fVar15;
  fVar13 = fVar25 * fVar17 - fVar26 * fVar13;
  fVar15 = fVar26 * fVar15 - fVar23 * fVar17;
  fVar17 = fVar27 * fVar28 - fVar27 * fVar28;
  fVar29 = fVar13 + fVar13 + fVar29;
  fVar31 = fVar15 + fVar15 + fVar31;
  fVar32 = fVar24 + fVar24 + fVar32;
  fVar15 = fVar29 * fVar29 + fVar31 * fVar31 + fVar32 * fVar32;
  if (1.17549435e-35 < fVar15) {
    auVar30._0_4_ = SQRT(fVar15);
    fVar25 = 1.0 / auVar30._0_4_;
    auVar30._4_4_ = auVar30._0_4_;
    auVar30._8_4_ = auVar30._0_4_;
    auVar30._12_4_ = auVar30._0_4_;
    fVar29 = fVar25 * fVar29;
    fVar31 = fVar25 * fVar31;
    fVar32 = fVar25 * fVar32;
    fVar25 = fVar25 * (fVar17 + fVar17 + fVar33);
    fVar33 = fVar29 * fVar37 + fVar31 * fVar39 + fVar32 * fVar38;
    fVar15 = -fVar33;
    fVar13 = -fVar33;
    fVar17 = -fVar33;
    fVar28 = fVar15 * fVar29 + fVar37;
    fVar23 = fVar13 * fVar31 + fVar39;
    fVar24 = fVar17 * fVar32 + fVar38;
    fVar28 = fVar28 * fVar28 + fVar23 * fVar23 + fVar24 * fVar24;
    auVar8._4_4_ = -(uint)(fVar20 * fVar20 < fVar28);
    auVar8._0_4_ = -(uint)(fVar19 * fVar19 < fVar28);
    auVar8._8_4_ = -(uint)(fVar21 * fVar21 < fVar28);
    auVar8._12_4_ = -(uint)(fVar22 * fVar22 < fVar28);
    uVar3 = movmskps(uVar3,auVar8);
    uVar4 = (ulonglong)uVar3;
    if (uVar3 != 0xf) {
      auVar35._0_4_ = fVar19 * fVar19 - fVar28;
      auVar35._4_4_ = fVar20 * fVar20 - fVar28;
      auVar35._8_4_ = fVar21 * fVar21 - fVar28;
      auVar35._12_4_ = fVar22 * fVar22 - fVar28;
      auVar36 = sqrtps(auVar35,auVar35);
      if (bVar6) {
        fVar15 = auVar36._0_4_ + fVar15;
        fVar13 = auVar36._4_4_ + fVar13;
        fVar17 = auVar36._8_4_ + fVar17;
        fVar33 = auVar36._12_4_ + -fVar33;
      }
      else {
        fVar15 = fVar15 - auVar36._0_4_;
        fVar13 = fVar13 - auVar36._4_4_;
        fVar17 = fVar17 - auVar36._8_4_;
        fVar33 = -fVar33 - auVar36._12_4_;
      }
      auVar9._4_4_ = -(uint)(fVar13 < 0.0);
      auVar9._0_4_ = -(uint)(fVar15 < 0.0);
      auVar9._8_4_ = -(uint)(fVar17 < 0.0);
      auVar9._12_4_ = -(uint)(fVar33 < 0.0);
      uVar3 = movmskps(uVar3,auVar9);
      uVar4 = (ulonglong)uVar3;
      if (uVar3 != 0xf) {
        auVar36 = *(undefined1 (*) [16])(param_3 + 8);
        auVar10._4_4_ = -(uint)(auVar36._4_4_ * auVar30._0_4_ < fVar13);
        auVar10._0_4_ = -(uint)(auVar36._0_4_ * auVar30._0_4_ < fVar15);
        auVar10._8_4_ = -(uint)(auVar36._8_4_ * auVar30._0_4_ < fVar17);
        auVar10._12_4_ = -(uint)(auVar36._12_4_ * auVar30._0_4_ < fVar33);
        uVar3 = movmskps(uVar3,auVar10);
        uVar4 = (ulonglong)uVar3;
        if (uVar3 != 0xf) {
          fVar37 = fVar15 * fVar29 + fVar37;
          fVar39 = fVar13 * fVar31 + fVar39;
          fVar38 = fVar17 * fVar32 + fVar38;
          fVar28 = fVar37 * fVar37 + fVar39 * fVar39 + fVar38 * fVar38;
          if (fVar28 <= 1.17549435e-35) {
            fVar37 = -fVar29;
            fVar39 = -fVar31;
            fVar38 = -fVar32;
            fVar29 = -fVar25;
          }
          else {
            fVar29 = 1.0 / SQRT(fVar28);
            fVar37 = fVar37 * fVar29;
            fVar39 = fVar39 * fVar29;
            fVar38 = fVar38 * fVar29;
            fVar29 = (fVar33 * fVar25 + fVar40) * fVar29;
            if (bVar6) {
              fVar37 = -fVar37;
              fVar39 = -fVar39;
              fVar38 = -fVar38;
              fVar29 = -fVar29;
            }
          }
          auVar11 = divps(_DAT_142fa62f0,auVar30);
          auVar12._0_4_ =
               (float)(auVar11._0_4_ & -(uint)(1.17549435e-35 < ABS(auVar30._0_4_))) * fVar15;
          auVar12._4_4_ =
               (float)(auVar11._4_4_ & -(uint)(1.17549435e-35 < ABS(auVar30._0_4_))) * fVar13;
          auVar12._8_4_ =
               (float)(auVar11._8_4_ & -(uint)(1.17549435e-35 < ABS(auVar30._0_4_))) * fVar17;
          auVar12._12_4_ =
               (float)(auVar11._12_4_ & -(uint)(1.17549435e-35 < ABS(auVar30._0_4_))) * fVar33;
          auVar36 = minps(auVar12,auVar36);
          *(undefined1 (*) [16])(param_2 + 8) = auVar36;
          fVar31 = param_4[4];
          fVar32 = param_4[5];
          fVar33 = param_4[6];
          fVar15 = param_4[7];
          fVar13 = fVar15 * fVar37 + (fVar38 * fVar32 - fVar33 * fVar39);
          fVar17 = fVar15 * fVar39 + (fVar37 * fVar33 - fVar31 * fVar38);
          fVar28 = fVar15 * fVar38 + (fVar39 * fVar31 - fVar32 * fVar37);
          fVar23 = fVar15 * fVar29 + (fVar29 * fVar15 - fVar15 * fVar29);
          fVar24 = fVar17 * fVar31 - fVar13 * fVar32;
          fVar32 = fVar28 * fVar32 - fVar17 * fVar33;
          fVar31 = fVar13 * fVar33 - fVar28 * fVar31;
          fVar33 = fVar23 * fVar15 - fVar23 * fVar15;
          fVar37 = fVar32 + fVar32 + fVar37;
          fVar39 = fVar31 + fVar31 + fVar39;
          fVar38 = fVar24 + fVar24 + fVar38;
          fVar29 = fVar33 + fVar33 + fVar29;
          param_2[4] = fVar37;
          param_2[5] = fVar39;
          param_2[6] = fVar38;
          param_2[7] = fVar29;
          fVar31 = fVar34;
          fVar32 = fVar34;
          fVar33 = fVar34;
          if (bVar6) {
            fVar15 = -fVar34;
            fVar13 = -fVar34;
            fVar17 = -fVar34;
            fVar28 = -fVar34;
            fVar34 = fVar37;
            fVar31 = fVar39;
            fVar32 = fVar38;
            fVar33 = fVar29;
            fVar37 = fVar15;
            fVar39 = fVar13;
            fVar38 = fVar17;
            fVar29 = fVar28;
          }
          fVar15 = param_4[4];
          fVar13 = param_4[5];
          fVar17 = param_4[6];
          fVar28 = param_4[7];
          fVar23 = *param_1;
          fVar24 = param_1[1];
          fVar25 = param_1[2];
          fVar26 = param_1[3];
          fVar27 = fVar28 * fVar23 + (fVar25 * fVar13 - fVar17 * fVar24);
          fVar14 = fVar28 * fVar24 + (fVar23 * fVar17 - fVar15 * fVar25);
          fVar16 = fVar28 * fVar25 + (fVar24 * fVar15 - fVar13 * fVar23);
          fVar18 = fVar28 * fVar26 + (fVar26 * fVar28 - fVar28 * fVar26);
          fVar19 = fVar14 * fVar15 - fVar27 * fVar13;
          fVar14 = fVar16 * fVar13 - fVar14 * fVar17;
          fVar27 = fVar27 * fVar17 - fVar16 * fVar15;
          fVar28 = fVar18 * fVar28 - fVar18 * fVar28;
          fVar15 = param_4[1];
          fVar13 = param_4[2];
          fVar17 = param_4[3];
          *param_2 = fVar14 + fVar14 + fVar23 + *param_4 + fVar34 * fVar37;
          param_2[1] = fVar27 + fVar27 + fVar24 + fVar15 + fVar31 * fVar39;
          param_2[2] = fVar19 + fVar19 + fVar25 + fVar13 + fVar32 * fVar38;
          param_2[3] = fVar28 + fVar28 + fVar26 + fVar17 + fVar33 * fVar29;
          return CONCAT71((uint7)(uint3)(uVar3 >> 8),1);
        }
      }
    }
  }
LAB_142cced4e:
                    // WARNING: Read-only address (ram,0x000142fa62f0) is written
  return uVar4 & 0xffffffffffffff00;
}

