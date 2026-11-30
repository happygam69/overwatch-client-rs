
void FUN_142cfffd0(longlong param_1)

{
  longlong lVar1;
  longlong lVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  longlong lVar11;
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
  
  lVar11 = *(longlong *)(param_1 + 0x48);
  fVar18 = 0.0;
  fVar19 = 0.0;
  fVar20 = 0.0;
  fVar21 = 0.0;
  *(undefined4 *)(param_1 + 0xca4) = 0;
  fVar22 = fVar18;
  fVar23 = fVar19;
  fVar24 = fVar20;
  fVar25 = fVar21;
  if (lVar11 != 0) {
    fVar17 = 0.0;
    do {
      lVar1 = *(longlong *)(lVar11 + 8);
      lVar2 = *(longlong *)(lVar1 + 8);
      fVar3 = *(float *)(lVar2 + 0x30);
      fVar4 = *(float *)(lVar2 + 0x34);
      fVar5 = *(float *)(lVar2 + 0x38);
      fVar6 = *(float *)(lVar2 + 0x3c);
      lVar2 = *(longlong *)(*(longlong *)(lVar1 + 0x20) + 8);
      lVar12 = *(longlong *)(*(longlong *)(lVar1 + 0x20) + 0x20);
      fVar26 = *(float *)(lVar2 + 0x30);
      fVar27 = *(float *)(lVar2 + 0x34);
      fVar28 = *(float *)(lVar2 + 0x38);
      fVar29 = *(float *)(lVar2 + 0x3c);
      do {
        lVar2 = *(longlong *)(lVar12 + 8);
        lVar12 = *(longlong *)(lVar12 + 0x20);
        fVar7 = *(float *)(lVar2 + 0x30);
        fVar8 = *(float *)(lVar2 + 0x34);
        fVar9 = *(float *)(lVar2 + 0x38);
        fVar10 = *(float *)(lVar2 + 0x3c);
        fVar15 = fVar26 + fVar3 + fVar7;
        fVar16 = (fVar9 - fVar5) * (fVar27 - fVar4) - (fVar28 - fVar5) * (fVar8 - fVar4);
        fVar18 = fVar18 + fVar15 * fVar16;
        fVar19 = fVar19 + fVar15 * fVar16;
        fVar20 = fVar20 + fVar15 * fVar16;
        fVar21 = fVar21 + fVar15 * fVar16;
        fVar22 = fVar22 + ((fVar26 + fVar3) * fVar26 + fVar3 * fVar3 + fVar15 * fVar7) * fVar16;
        fVar23 = fVar23 + ((fVar27 + fVar4) * fVar27 + fVar4 * fVar4 +
                          (fVar27 + fVar4 + fVar8) * fVar8) *
                          ((fVar7 - fVar3) * (fVar28 - fVar5) - (fVar26 - fVar3) * (fVar9 - fVar5));
        fVar24 = fVar24 + ((fVar28 + fVar5) * fVar28 + fVar5 * fVar5 +
                          (fVar28 + fVar5 + fVar9) * fVar9) *
                          ((fVar8 - fVar4) * (fVar26 - fVar3) - (fVar27 - fVar4) * (fVar7 - fVar3));
        fVar25 = fVar25 + ((fVar29 + fVar6) * fVar29 + fVar6 * fVar6 +
                          (fVar29 + fVar6 + fVar10) * fVar10) *
                          ((fVar10 - fVar6) * (fVar29 - fVar6) - (fVar29 - fVar6) * (fVar10 - fVar6)
                          );
        fVar26 = fVar7;
        fVar27 = fVar8;
        fVar28 = fVar9;
        fVar29 = fVar10;
      } while (lVar12 != lVar1);
      fVar17 = fVar17 + *(float *)(lVar11 + 0x50);
      *(float *)(param_1 + 0xca4) = fVar17;
      lVar11 = *(longlong *)(lVar11 + 0x20);
    } while (lVar11 != 0);
  }
  fVar18 = fVar18 * 0.16666667;
  fVar19 = fVar19 * 0.16666667;
  fVar20 = fVar20 * 0.16666667;
  *(float *)(param_1 + 0xca8) = fVar18;
  if (fVar18 * fVar18 + fVar19 * fVar19 + fVar20 * fVar20 <= 1.17549435e-35) {
    *(undefined8 *)(param_1 + 0xc80) = 0;
    *(undefined8 *)(param_1 + 0xc88) = 0;
    return;
  }
  auVar13._0_4_ = fVar22 * 0.25 * 0.16666667;
  auVar13._4_4_ = fVar23 * 0.25 * 0.16666667;
  auVar13._8_4_ = fVar24 * 0.25 * 0.16666667;
  auVar13._12_4_ = fVar25 * 0.25 * 0.16666667;
  auVar14._4_4_ = fVar19;
  auVar14._0_4_ = fVar18;
  auVar14._8_4_ = fVar20;
  auVar14._12_4_ = fVar21 * 0.16666667;
  auVar14 = divps(auVar13,auVar14);
  *(undefined1 (*) [16])(param_1 + 0xc80) = auVar14;
  return;
}

