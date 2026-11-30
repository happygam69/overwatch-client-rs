
void FUN_142cd6c60(undefined8 *param_1,undefined8 *param_2)

{
  undefined8 *puVar1;
  float *pfVar2;
  float fVar3;
  undefined4 uVar4;
  float fVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined8 uVar8;
  longlong lVar9;
  longlong lVar10;
  longlong lVar11;
  undefined8 *puVar12;
  longlong lVar13;
  longlong lVar14;
  longlong lVar15;
  bool bVar16;
  
  lVar15 = (longlong)param_2 - (longlong)param_1 >> 4;
  if (1 < lVar15) {
    lVar14 = ((longlong)param_2 - (longlong)param_1 >> 5) + -1;
    puVar12 = param_1 + lVar14 * 2;
    lVar13 = lVar14 * 2 + 2;
    while( true ) {
      uVar4 = *(undefined4 *)puVar12;
      fVar5 = *(float *)((longlong)puVar12 + 4);
      uVar6 = *(undefined4 *)(puVar12 + 1);
      uVar7 = *(undefined4 *)((longlong)puVar12 + 0xc);
      lVar9 = lVar13;
      lVar11 = lVar14;
      while (lVar9 < lVar15) {
        fVar3 = *(float *)((longlong)param_1 + lVar9 * 0x10 + 4);
        pfVar2 = (float *)((longlong)param_1 + lVar9 * 0x10 + -0xc);
        lVar10 = lVar9 + -1;
        if (fVar3 < *pfVar2 || fVar3 == *pfVar2) {
          lVar10 = lVar9;
        }
        uVar8 = (param_1 + lVar10 * 2)[1];
        param_1[lVar11 * 2] = param_1[lVar10 * 2];
        (param_1 + lVar11 * 2)[1] = uVar8;
        lVar11 = lVar10;
        lVar9 = lVar10 * 2 + 2;
      }
      if (lVar9 == lVar15) {
        uVar8 = (param_1 + lVar9 * 2 + -2)[1];
        param_1[lVar11 * 2] = param_1[lVar9 * 2 + -2];
        (param_1 + lVar11 * 2)[1] = uVar8;
        lVar11 = lVar9 + -1;
      }
      while ((lVar14 < lVar11 &&
             (lVar9 = lVar11 + -1 >> 1, fVar5 < *(float *)((longlong)param_1 + lVar9 * 0x10 + 4))))
      {
        uVar8 = (param_1 + lVar9 * 2)[1];
        param_1[lVar11 * 2] = param_1[lVar9 * 2];
        (param_1 + lVar11 * 2)[1] = uVar8;
        lVar11 = lVar9;
      }
      puVar1 = param_1 + lVar11 * 2;
      *(undefined4 *)puVar1 = uVar4;
      *(float *)((longlong)puVar1 + 4) = fVar5;
      *(undefined4 *)(puVar1 + 1) = uVar6;
      *(undefined4 *)((longlong)puVar1 + 0xc) = uVar7;
      if (lVar14 == 0) break;
      lVar14 = lVar14 + -1;
      puVar12 = puVar12 + -2;
      lVar13 = lVar13 + -2;
    }
  }
  while (1 < lVar15) {
    uVar8 = param_1[1];
    puVar12 = param_2 + -2;
    lVar13 = 0;
    lVar14 = 2;
    lVar15 = (longlong)puVar12 - (longlong)param_1 >> 4;
    uVar4 = *(undefined4 *)puVar12;
    fVar5 = *(float *)((longlong)param_2 + -0xc);
    uVar6 = *(undefined4 *)(param_2 + -1);
    uVar7 = *(undefined4 *)((longlong)param_2 + -4);
    *puVar12 = *param_1;
    param_2[-1] = uVar8;
    bVar16 = lVar15 == 2;
    lVar11 = lVar13;
    if (2 < lVar15) {
      do {
        fVar3 = *(float *)((longlong)param_1 + lVar14 * 0x10 + 4);
        pfVar2 = (float *)((longlong)param_1 + lVar14 * 0x10 + -0xc);
        lVar13 = lVar14 + -1;
        if (fVar3 < *pfVar2 || fVar3 == *pfVar2) {
          lVar13 = lVar14;
        }
        lVar14 = lVar13 * 2 + 2;
        uVar8 = (param_1 + lVar13 * 2)[1];
        param_1[lVar11 * 2] = param_1[lVar13 * 2];
        (param_1 + lVar11 * 2)[1] = uVar8;
        bVar16 = lVar14 == lVar15;
        lVar11 = lVar13;
      } while (lVar14 < lVar15);
    }
    if (bVar16) {
      uVar8 = (param_1 + lVar14 * 2 + -2)[1];
      param_1[lVar13 * 2] = param_1[lVar14 * 2 + -2];
      (param_1 + lVar13 * 2)[1] = uVar8;
      lVar13 = lVar14 + -1;
    }
    while ((0 < lVar13 &&
           (lVar14 = lVar13 + -1 >> 1, fVar5 < *(float *)((longlong)param_1 + lVar14 * 0x10 + 4))))
    {
      uVar8 = (param_1 + lVar14 * 2)[1];
      param_1[lVar13 * 2] = param_1[lVar14 * 2];
      (param_1 + lVar13 * 2)[1] = uVar8;
      lVar13 = lVar14;
    }
    puVar1 = param_1 + lVar13 * 2;
    *(undefined4 *)puVar1 = uVar4;
    *(float *)((longlong)puVar1 + 4) = fVar5;
    *(undefined4 *)(puVar1 + 1) = uVar6;
    *(undefined4 *)((longlong)puVar1 + 0xc) = uVar7;
    param_2 = puVar12;
  }
  return;
}

