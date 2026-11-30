
void FUN_142ce01a0(longlong param_1,float *param_2,float *param_3)

{
  float *pfVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  undefined1 auVar6 [16];
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  int iVar18;
  longlong lVar19;
  longlong lVar20;
  uint uVar21;
  ulonglong uVar22;
  undefined1 auVar23 [16];
  float fVar24;
  float fVar25;
  float fVar26;
  float fVar27;
  float fVar30;
  float fVar31;
  undefined1 auVar28 [16];
  undefined1 auVar29 [16];
  float fVar32;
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
  
  fVar2 = *(float *)(param_1 + 700);
  if ((fVar2 <= 0.0) && (*(float *)(param_1 + 0x2c0) <= 0.0)) {
    fVar26 = *param_3 * *param_3 + param_3[1] * param_3[1] + param_3[2] * param_3[2];
    auVar29._4_4_ = -(uint)(fVar26 == 0.0);
    auVar29._0_4_ = -(uint)(fVar26 == 0.0);
    auVar29._8_4_ = -(uint)(fVar26 == 0.0);
    auVar29._12_4_ = -(uint)(fVar26 == 0.0);
    iVar18 = movmskps((int)&stack0x00000000,auVar29);
    if (iVar18 == 0xf) {
      return;
    }
  }
  fVar26 = 0.6125;
  if (*(longlong *)(param_1 + 8) == 0) {
    fVar26 = 0.6125 / *(float *)(param_1 + 0xe0);
  }
  auVar29 = *(undefined1 (*) [16])(param_1 + 0x1f0);
  fVar5 = auVar29._12_4_;
  fVar7 = *(float *)(param_1 + 0x330);
  fVar8 = *(float *)(param_1 + 0x334);
  fVar9 = *(float *)(param_1 + 0x338);
  fVar10 = *(float *)(param_1 + 0x33c);
  fVar27 = auVar29._0_4_;
  fVar30 = auVar29._4_4_;
  fVar31 = auVar29._8_4_;
  fVar3 = *(float *)(param_1 + 0x2c4);
  uVar22 = (ulonglong)*(short *)(param_1 + 0xea);
  fVar11 = *param_2;
  fVar12 = param_2[1];
  fVar13 = param_2[2];
  fVar14 = param_2[3];
  fVar43 = fVar5 * fVar7 + (fVar31 * fVar8 - fVar9 * fVar30);
  fVar45 = fVar5 * fVar8 + (fVar27 * fVar9 - fVar7 * fVar31);
  fVar46 = fVar5 * fVar9 + (fVar30 * fVar7 - fVar8 * fVar27);
  fVar47 = fVar5 * fVar10 + (fVar5 * fVar10 - fVar10 * fVar5);
  fVar4 = *(float *)(param_1 + 0x2c0);
  fVar44 = fVar43 * fVar30 - fVar45 * fVar27;
  fVar45 = fVar45 * fVar31 - fVar46 * fVar30;
  fVar43 = fVar46 * fVar27 - fVar43 * fVar31;
  fVar46 = fVar47 * fVar5 - fVar47 * fVar5;
  fVar5 = *param_3;
  fVar27 = param_3[1];
  fVar30 = param_3[2];
  fVar31 = param_3[3];
  if (*(short *)(param_1 + 0xea) < *(short *)(param_1 + 0xe4)) {
    lVar19 = uVar22 * 4;
    lVar20 = uVar22 << 4;
    do {
      if (*(float *)(lVar19 + *(longlong *)(param_1 + 0x10)) != 0.0) {
        pfVar1 = (float *)(*(longlong *)(param_1 + 0x128) + lVar20);
        fVar47 = *pfVar1;
        fVar15 = pfVar1[1];
        fVar16 = pfVar1[2];
        fVar17 = pfVar1[3];
        auVar28._0_4_ = fVar47 * fVar47 + fVar15 * fVar15 + fVar16 * fVar16;
        auVar28._4_4_ = auVar28._0_4_;
        auVar28._8_4_ = auVar28._0_4_;
        auVar28._12_4_ = auVar28._0_4_;
        fVar35 = 1.0 / SQRT(auVar28._0_4_);
        fVar36 = (float)((uint)(fVar35 * fVar47 * 4.0) & -(uint)(16.0 < auVar28._0_4_) |
                        ~-(uint)(16.0 < auVar28._0_4_) & (uint)fVar47) * fVar4 -
                 ((fVar45 + fVar45 + fVar7) * fVar2 + fVar5);
        fVar38 = (float)((uint)(fVar35 * fVar15 * 4.0) & -(uint)(16.0 < auVar28._0_4_) |
                        ~-(uint)(16.0 < auVar28._0_4_) & (uint)fVar15) * fVar4 -
                 ((fVar43 + fVar43 + fVar8) * fVar2 + fVar27);
        fVar40 = (float)((uint)(fVar35 * fVar16 * 4.0) & -(uint)(16.0 < auVar28._0_4_) |
                        ~-(uint)(16.0 < auVar28._0_4_) & (uint)fVar16) * fVar4 -
                 ((fVar44 + fVar44 + fVar9) * fVar2 + fVar30);
        fVar32 = fVar36 * fVar36 + fVar38 * fVar38 + fVar40 * fVar40;
        auVar23._4_4_ = -(uint)(fVar32 < 1.17549435e-35);
        auVar23._0_4_ = -(uint)(fVar32 < 1.17549435e-35);
        auVar23._8_4_ = -(uint)(fVar32 < 1.17549435e-35);
        auVar23._12_4_ = -(uint)(fVar32 < 1.17549435e-35);
        iVar18 = movmskps((int)*(longlong *)(param_1 + 0x10),auVar23);
        if (iVar18 != 0xf) {
          auVar6._4_4_ = fVar32;
          auVar6._0_4_ = fVar32;
          auVar6._8_4_ = fVar32;
          auVar6._12_4_ = fVar32;
          auVar29 = rsqrtps(auVar28,auVar6);
          pfVar1 = (float *)(lVar20 + *(longlong *)(param_1 + 0x138));
          fVar34 = *pfVar1;
          fVar33 = pfVar1[1];
          fVar25 = pfVar1[2];
          fVar37 = auVar29._0_4_;
          fVar39 = auVar29._4_4_;
          fVar41 = auVar29._8_4_;
          fVar42 = auVar29._12_4_;
          fVar36 = ((0.5 - fVar37 * fVar37 * fVar32 * 0.5) * fVar37 + fVar37) * fVar36;
          fVar38 = ((0.5 - fVar39 * fVar39 * fVar32 * 0.5) * fVar39 + fVar39) * fVar38;
          fVar40 = ((0.5 - fVar41 * fVar41 * fVar32 * 0.5) * fVar41 + fVar41) * fVar40;
          fVar42 = ((0.5 - fVar42 * fVar42 * fVar32 * 0.5) * fVar42 + fVar42) *
                   ((float)((uint)(fVar35 * fVar17 * 4.0) & -(uint)(16.0 < auVar28._0_4_) |
                           ~-(uint)(16.0 < auVar28._0_4_) & (uint)fVar17) * fVar4 -
                   ((fVar46 + fVar46 + fVar10) * fVar2 + fVar31));
          fVar35 = fVar34 * fVar36 + fVar33 * fVar38 + fVar25 * fVar40;
          fVar37 = ABS(fVar35) * fVar32 * fVar26 * fVar11;
          fVar39 = ABS(fVar35) * fVar32 * fVar26 * fVar12;
          fVar41 = ABS(fVar35) * fVar32 * fVar26 * fVar13;
          fVar32 = ABS(fVar35) * fVar32 * fVar26 * fVar14;
          if (*(longlong *)(param_1 + 8) != 0) {
            fVar24 = 1.0 / *(float *)(*(longlong *)(param_1 + 8) + lVar19);
            fVar37 = fVar37 * fVar24;
            fVar39 = fVar39 * fVar24;
            fVar41 = fVar41 * fVar24;
            fVar32 = fVar32 * fVar24;
          }
          fVar34 = (float)(~-(uint)(0.0 < fVar35) & (uint)-fVar34 |
                          -(uint)(0.0 < fVar35) & (uint)fVar34);
          fVar33 = (float)(~-(uint)(0.0 < fVar35) & (uint)-fVar33 |
                          -(uint)(0.0 < fVar35) & (uint)fVar33);
          fVar25 = (float)(~-(uint)(0.0 < fVar35) & (uint)-fVar25 |
                          -(uint)(0.0 < fVar35) & (uint)fVar25);
          fVar35 = (float)(~-(uint)(0.0 < fVar35) & (uint)-pfVar1[3] |
                          -(uint)(0.0 < fVar35) & (uint)pfVar1[3]);
          fVar24 = fVar38 * fVar34 - fVar33 * fVar36;
          fVar33 = fVar40 * fVar33 - fVar25 * fVar38;
          fVar34 = fVar36 * fVar25 - fVar34 * fVar40;
          fVar35 = fVar42 * fVar35 - fVar35 * fVar42;
          pfVar1 = (float *)(*(longlong *)(param_1 + 0x128) + lVar20);
          *pfVar1 = ((fVar34 * fVar40 - fVar24 * fVar38) * fVar3 - fVar36) * fVar37 + fVar47;
          pfVar1[1] = ((fVar24 * fVar36 - fVar33 * fVar40) * fVar3 - fVar38) * fVar39 + fVar15;
          pfVar1[2] = ((fVar33 * fVar38 - fVar34 * fVar36) * fVar3 - fVar40) * fVar41 + fVar16;
          pfVar1[3] = ((fVar35 * fVar42 - fVar35 * fVar42) * fVar3 - fVar42) * fVar32 + fVar17;
        }
      }
      uVar21 = (int)uVar22 + 1;
      uVar22 = (ulonglong)uVar21;
      lVar19 = lVar19 + 4;
      lVar20 = lVar20 + 0x10;
    } while ((int)uVar21 < (int)*(short *)(param_1 + 0xe4));
  }
  return;
}

