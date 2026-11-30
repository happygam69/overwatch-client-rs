
void FUN_142cd6e50(undefined8 *param_1)

{
  float fVar1;
  undefined8 uVar2;
  byte bVar3;
  byte bVar4;
  undefined8 *puVar5;
  longlong lVar6;
  undefined1 auVar7 [16];
  uint uVar8;
  int iVar9;
  ulonglong uVar10;
  ulonglong uVar11;
  ulonglong uVar12;
  ulonglong uVar13;
  byte *pbVar14;
  undefined1 auVar15 [16];
  undefined1 auVar16 [16];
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
  float fVar32;
  float fVar33;
  float fVar34;
  float fVar35;
  float fVar36;
  float fVar37;
  float fVar38;
  float fVar39;
  float fVar40;
  
  puVar5 = (undefined8 *)*param_1;
  uVar8 = *(uint *)(param_1 + 6);
  fVar27 = (float)*puVar5;
  fVar28 = (float)((ulonglong)*puVar5 >> 0x20);
  fVar1 = *(float *)(puVar5 + 1);
  fVar32 = 0.0;
  fVar34 = 0.0;
  fVar35 = 0.0;
  fVar36 = 0.0;
  fVar33 = fVar32;
  fVar37 = fVar32;
  fVar38 = fVar34;
  fVar39 = fVar35;
  fVar40 = fVar36;
  if (0 < (int)uVar8) {
    lVar6 = param_1[2];
    uVar13 = (ulonglong)uVar8;
    pbVar14 = (byte *)param_1[3];
    do {
      bVar3 = *pbVar14;
      uVar10 = (ulonglong)*(byte *)(lVar6 + 1 + (ulonglong)bVar3 * 4);
      uVar12 = (ulonglong)*(byte *)(lVar6 + 3 + (ulonglong)bVar3 * 4);
      uVar2 = *(undefined8 *)((longlong)puVar5 + uVar10 * 0xc);
      uVar11 = (ulonglong)*(byte *)(lVar6 + 1 + uVar12 * 4);
      fVar24 = (float)uVar2 - fVar27;
      fVar25 = (float)((ulonglong)uVar2 >> 0x20) - fVar28;
      fVar26 = *(float *)((longlong)puVar5 + uVar10 * 0xc + 8) - fVar1;
      bVar4 = *(byte *)(lVar6 + 3 + uVar12 * 4);
      uVar2 = *(undefined8 *)((longlong)puVar5 + uVar11 * 0xc);
      fVar29 = (float)uVar2 - fVar27;
      fVar30 = (float)((ulonglong)uVar2 >> 0x20) - fVar28;
      fVar31 = *(float *)((longlong)puVar5 + uVar11 * 0xc + 8) - fVar1;
      do {
        uVar10 = (ulonglong)*(byte *)(lVar6 + 1 + (ulonglong)bVar4 * 4);
        bVar4 = *(byte *)(lVar6 + 3 + (ulonglong)bVar4 * 4);
        uVar8 = (uint)bVar4;
        uVar2 = *(undefined8 *)((longlong)puVar5 + uVar10 * 0xc);
        fVar21 = (float)uVar2 - fVar27;
        fVar22 = (float)((ulonglong)uVar2 >> 0x20) - fVar28;
        fVar23 = *(float *)((longlong)puVar5 + uVar10 * 0xc + 8) - fVar1;
        fVar18 = (fVar22 - fVar25) * (fVar29 - fVar24) - (fVar30 - fVar25) * (fVar21 - fVar24);
        fVar19 = (fVar23 - fVar26) * (fVar30 - fVar25) - (fVar31 - fVar26) * (fVar22 - fVar25);
        fVar20 = (fVar21 - fVar24) * (fVar31 - fVar26) - (fVar29 - fVar24) * (fVar23 - fVar26);
        fVar32 = fVar32 + SQRT(fVar19 * fVar19 + fVar20 * fVar20 + fVar18 * fVar18);
        fVar17 = fVar29 + fVar24 + fVar21;
        fVar33 = fVar33 + fVar19 * fVar17;
        fVar34 = fVar34 + fVar19 * fVar17;
        fVar35 = fVar35 + fVar19 * fVar17;
        fVar36 = fVar36 + fVar19 * fVar17;
        fVar37 = fVar37 + ((fVar29 + fVar24) * fVar29 + fVar24 * fVar24 + fVar21 * fVar17) * fVar19;
        fVar38 = fVar38 + ((fVar30 + fVar25) * fVar30 + fVar25 * fVar25 +
                          fVar22 * (fVar30 + fVar25 + fVar22)) * fVar20;
        fVar39 = fVar39 + ((fVar31 + fVar26) * fVar31 + fVar26 * fVar26 +
                          fVar23 * (fVar31 + fVar26 + fVar23)) * fVar18;
        fVar40 = fVar40 + 0.0;
        fVar29 = fVar21;
        fVar30 = fVar22;
        fVar31 = fVar23;
      } while (bVar4 != bVar3);
      pbVar14 = pbVar14 + 1;
      uVar13 = uVar13 - 1;
    } while (uVar13 != 0);
  }
  fVar33 = fVar33 * 0.16666667;
  *(float *)((longlong)param_1 + 0x3c) = fVar32 * 0.5;
  *(float *)(param_1 + 7) = fVar33;
  auVar16._4_4_ = -(uint)(0.0 < fVar34 * 0.16666667);
  auVar16._0_4_ = -(uint)(0.0 < fVar33);
  auVar16._8_4_ = -(uint)(0.0 < fVar35 * 0.16666667);
  auVar16._12_4_ = -(uint)(0.0 < fVar36 * 0.16666667);
  iVar9 = movmskps(uVar8,auVar16);
  if (iVar9 != 0xf) {
    *(float *)(param_1 + 4) = fVar27;
    *(float *)((longlong)param_1 + 0x24) = fVar28;
    *(float *)(param_1 + 5) = fVar1;
    return;
  }
  auVar15._0_4_ = fVar37 * 0.25 * 0.16666667;
  auVar15._4_4_ = fVar38 * 0.25 * 0.16666667;
  auVar15._8_4_ = fVar39 * 0.25 * 0.16666667;
  auVar15._12_4_ = fVar40 * 0.25 * 0.16666667;
  auVar7._4_4_ = fVar34 * 0.16666667;
  auVar7._0_4_ = fVar33;
  auVar7._8_4_ = fVar35 * 0.16666667;
  auVar7._12_4_ = fVar36 * 0.16666667;
  auVar16 = divps(auVar15,auVar7);
  *(float *)(param_1 + 4) = auVar16._0_4_ + fVar27;
  *(float *)((longlong)param_1 + 0x24) = auVar16._4_4_ + fVar28;
  *(float *)(param_1 + 5) = auVar16._8_4_ + fVar1;
  return;
}

