
void FUN_142cd68b0(undefined8 *param_1,undefined8 *param_2,longlong param_3,undefined1 param_4)

{
  float *pfVar1;
  float fVar2;
  float fVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  undefined4 uVar9;
  undefined4 uVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  undefined8 uVar13;
  undefined8 *puVar14;
  longlong lVar15;
  longlong lVar16;
  longlong lVar17;
  undefined8 *puVar18;
  undefined8 *puVar19;
  undefined8 *puVar20;
  longlong lVar21;
  longlong lVar22;
  longlong lVar23;
  undefined8 *puVar24;
  undefined8 *puVar25;
  undefined8 *puVar26;
  undefined8 *puVar27;
  bool bVar28;
  
joined_r0x000142cd68de:
  if (((longlong)((longlong)param_2 - (longlong)param_1 & 0xfffffffffffffff0U) < 0x201) ||
     (param_3 < 1)) {
    if (0x200 < (longlong)((longlong)param_2 - (longlong)param_1 & 0xfffffffffffffff0U)) {
      lVar23 = (longlong)param_2 - (longlong)param_1 >> 4;
      if (1 < lVar23) {
        lVar22 = ((longlong)param_2 - (longlong)param_1 >> 5) + -1;
        puVar18 = param_1 + lVar22 * 2;
        lVar21 = lVar22 * 2 + 2;
        while( true ) {
          uVar4 = *(undefined4 *)puVar18;
          fVar2 = *(float *)((longlong)puVar18 + 4);
          uVar5 = *(undefined4 *)(puVar18 + 1);
          uVar6 = *(undefined4 *)((longlong)puVar18 + 0xc);
          lVar15 = lVar21;
          lVar17 = lVar22;
          while (lVar15 < lVar23) {
            fVar3 = *(float *)((longlong)param_1 + lVar15 * 0x10 + 4);
            pfVar1 = (float *)((longlong)param_1 + lVar15 * 0x10 + -0xc);
            lVar16 = lVar15 + -1;
            if (fVar3 < *pfVar1 || fVar3 == *pfVar1) {
              lVar16 = lVar15;
            }
            uVar11 = (param_1 + lVar16 * 2)[1];
            param_1[lVar17 * 2] = param_1[lVar16 * 2];
            (param_1 + lVar17 * 2)[1] = uVar11;
            lVar17 = lVar16;
            lVar15 = lVar16 * 2 + 2;
          }
          if (lVar15 == lVar23) {
            uVar11 = (param_1 + lVar15 * 2 + -2)[1];
            param_1[lVar17 * 2] = param_1[lVar15 * 2 + -2];
            (param_1 + lVar17 * 2)[1] = uVar11;
            lVar17 = lVar15 + -1;
          }
          while ((lVar22 < lVar17 &&
                 (lVar15 = lVar17 + -1 >> 1,
                 fVar2 < *(float *)((longlong)param_1 + lVar15 * 0x10 + 4)))) {
            uVar11 = (param_1 + lVar15 * 2)[1];
            param_1[lVar17 * 2] = param_1[lVar15 * 2];
            (param_1 + lVar17 * 2)[1] = uVar11;
            lVar17 = lVar15;
          }
          puVar14 = param_1 + lVar17 * 2;
          *(undefined4 *)puVar14 = uVar4;
          *(float *)((longlong)puVar14 + 4) = fVar2;
          *(undefined4 *)(puVar14 + 1) = uVar5;
          *(undefined4 *)((longlong)puVar14 + 0xc) = uVar6;
          if (lVar22 == 0) break;
          lVar22 = lVar22 + -1;
          puVar18 = puVar18 + -2;
          lVar21 = lVar21 + -2;
        }
      }
      while (1 < lVar23) {
        uVar11 = param_1[1];
        puVar18 = param_2 + -2;
        lVar21 = 0;
        lVar22 = 2;
        lVar23 = (longlong)puVar18 - (longlong)param_1 >> 4;
        uVar4 = *(undefined4 *)puVar18;
        fVar2 = *(float *)((longlong)param_2 + -0xc);
        uVar5 = *(undefined4 *)(param_2 + -1);
        uVar6 = *(undefined4 *)((longlong)param_2 + -4);
        *puVar18 = *param_1;
        param_2[-1] = uVar11;
        bVar28 = lVar23 == 2;
        lVar17 = lVar21;
        if (2 < lVar23) {
          do {
            fVar3 = *(float *)((longlong)param_1 + lVar22 * 0x10 + 4);
            pfVar1 = (float *)((longlong)param_1 + lVar22 * 0x10 + -0xc);
            lVar21 = lVar22 + -1;
            if (fVar3 < *pfVar1 || fVar3 == *pfVar1) {
              lVar21 = lVar22;
            }
            lVar22 = lVar21 * 2 + 2;
            uVar11 = (param_1 + lVar21 * 2)[1];
            param_1[lVar17 * 2] = param_1[lVar21 * 2];
            (param_1 + lVar17 * 2)[1] = uVar11;
            bVar28 = lVar22 == lVar23;
            lVar17 = lVar21;
          } while (lVar22 < lVar23);
        }
        if (bVar28) {
          uVar11 = (param_1 + lVar22 * 2 + -2)[1];
          param_1[lVar21 * 2] = param_1[lVar22 * 2 + -2];
          (param_1 + lVar21 * 2)[1] = uVar11;
          lVar21 = lVar22 + -1;
        }
        while ((0 < lVar21 &&
               (lVar22 = lVar21 + -1 >> 1, fVar2 < *(float *)((longlong)param_1 + lVar22 * 0x10 + 4)
               ))) {
          uVar11 = (param_1 + lVar22 * 2)[1];
          param_1[lVar21 * 2] = param_1[lVar22 * 2];
          (param_1 + lVar21 * 2)[1] = uVar11;
          lVar21 = lVar22;
        }
        puVar14 = param_1 + lVar21 * 2;
        *(undefined4 *)puVar14 = uVar4;
        *(float *)((longlong)puVar14 + 4) = fVar2;
        *(undefined4 *)(puVar14 + 1) = uVar5;
        *(undefined4 *)((longlong)puVar14 + 0xc) = uVar6;
        param_2 = puVar18;
      }
      return;
    }
    puVar18 = param_1;
    if (param_1 < param_2) {
      while (puVar14 = puVar18 + 2, puVar14 != param_2) {
        uVar4 = *(undefined4 *)puVar14;
        fVar2 = *(float *)((longlong)puVar18 + 0x14);
        uVar5 = *(undefined4 *)(puVar18 + 3);
        uVar6 = *(undefined4 *)((longlong)puVar18 + 0x1c);
        for (puVar18 = puVar14;
            (puVar18 != param_1 &&
            (*(float *)((longlong)puVar18 + -0xc) <= fVar2 &&
             fVar2 != *(float *)((longlong)puVar18 + -0xc))); puVar18 = puVar18 + -2) {
          *puVar18 = puVar18[-2];
          puVar18[1] = puVar18[-1];
        }
        *(undefined4 *)puVar18 = uVar4;
        *(float *)((longlong)puVar18 + 4) = fVar2;
        *(undefined4 *)(puVar18 + 1) = uVar5;
        *(undefined4 *)((longlong)puVar18 + 0xc) = uVar6;
        puVar18 = puVar14;
      }
    }
    return;
  }
  puVar18 = param_2 + -2;
  puVar14 = (undefined8 *)FUN_142cd6b10(param_1,param_2,param_4);
  uVar11 = param_2[-1];
  uVar4 = *(undefined4 *)puVar14;
  uVar5 = *(undefined4 *)((longlong)puVar14 + 4);
  uVar6 = *(undefined4 *)(puVar14 + 1);
  uVar7 = *(undefined4 *)((longlong)puVar14 + 0xc);
  *puVar14 = *puVar18;
  puVar14[1] = uVar11;
  *(undefined4 *)puVar18 = uVar4;
  *(undefined4 *)((longlong)param_2 + -0xc) = uVar5;
  *(undefined4 *)(param_2 + -1) = uVar6;
  *(undefined4 *)((longlong)param_2 + -4) = uVar7;
  puVar19 = puVar18;
  puVar14 = param_1;
  puVar24 = param_1;
  puVar26 = puVar18;
  do {
    fVar2 = *(float *)((longlong)param_2 + -0xc);
    fVar3 = *(float *)((longlong)puVar14 + 4);
    while (fVar2 < fVar3) {
      fVar3 = *(float *)((longlong)puVar14 + 0x14);
      puVar14 = puVar14 + 2;
    }
    do {
      puVar20 = puVar19;
      puVar19 = puVar20 + -2;
      if (fVar2 < *(float *)((longlong)puVar20 + -0xc) ||
          fVar2 == *(float *)((longlong)puVar20 + -0xc)) break;
    } while (puVar19 != param_1);
    uVar4 = *(undefined4 *)puVar14;
    uVar5 = *(undefined4 *)((longlong)puVar14 + 4);
    uVar6 = *(undefined4 *)(puVar14 + 1);
    uVar7 = *(undefined4 *)((longlong)puVar14 + 0xc);
    if (puVar19 <= puVar14) break;
    uVar11 = puVar20[-1];
    *puVar14 = *puVar19;
    puVar14[1] = uVar11;
    *(undefined4 *)puVar19 = uVar4;
    *(undefined4 *)((longlong)puVar20 + -0xc) = uVar5;
    *(undefined4 *)(puVar20 + -1) = uVar6;
    *(undefined4 *)((longlong)puVar20 + -4) = uVar7;
    puVar25 = puVar24;
    if ((*(float *)((longlong)puVar14 + 4) <= *(float *)((longlong)param_2 + -0xc)) &&
       (*(float *)((longlong)param_2 + -0xc) <= *(float *)((longlong)puVar14 + 4))) {
      uVar11 = puVar14[1];
      puVar25 = puVar24 + 2;
      uVar12 = *puVar24;
      uVar13 = puVar24[1];
      *puVar24 = *puVar14;
      puVar24[1] = uVar11;
      *puVar14 = uVar12;
      puVar14[1] = uVar13;
    }
    puVar27 = puVar26;
    if ((*(float *)((longlong)param_2 + -0xc) <= *(float *)((longlong)puVar20 + -0xc)) &&
       (*(float *)((longlong)puVar20 + -0xc) <= *(float *)((longlong)param_2 + -0xc))) {
      uVar11 = puVar26[-1];
      puVar27 = puVar26 + -2;
      uVar12 = *puVar19;
      uVar13 = puVar20[-1];
      *puVar19 = puVar26[-2];
      puVar20[-1] = uVar11;
      *puVar27 = uVar12;
      puVar26[-1] = uVar13;
    }
    puVar14 = puVar14 + 2;
    puVar24 = puVar25;
    puVar26 = puVar27;
  } while( true );
  uVar8 = *(undefined4 *)((longlong)param_2 + -0xc);
  uVar9 = *(undefined4 *)(param_2 + -1);
  uVar10 = *(undefined4 *)((longlong)param_2 + -4);
  *(undefined4 *)puVar14 = *(undefined4 *)puVar18;
  *(undefined4 *)((longlong)puVar14 + 4) = uVar8;
  *(undefined4 *)(puVar14 + 1) = uVar9;
  *(undefined4 *)((longlong)puVar14 + 0xc) = uVar10;
  *(undefined4 *)puVar18 = uVar4;
  *(undefined4 *)((longlong)param_2 + -0xc) = uVar5;
  *(undefined4 *)(param_2 + -1) = uVar6;
  *(undefined4 *)((longlong)param_2 + -4) = uVar7;
  puVar18 = param_1 + 2;
  puVar19 = param_1;
  puVar20 = puVar14;
  while (puVar25 = puVar20 + -2, puVar18 < puVar24) {
    uVar4 = *(undefined4 *)((longlong)puVar20 + -0xc);
    uVar5 = *(undefined4 *)(puVar25 + 1);
    uVar6 = *(undefined4 *)((longlong)puVar20 + -4);
    uVar7 = *(undefined4 *)puVar19;
    uVar8 = *(undefined4 *)((longlong)puVar19 + 4);
    uVar9 = *(undefined4 *)(puVar19 + 1);
    uVar10 = *(undefined4 *)((longlong)puVar19 + 0xc);
    *(undefined4 *)puVar19 = *(undefined4 *)puVar25;
    *(undefined4 *)((longlong)puVar19 + 4) = uVar4;
    *(undefined4 *)(puVar19 + 1) = uVar5;
    *(undefined4 *)((longlong)puVar19 + 0xc) = uVar6;
    *(undefined4 *)puVar25 = uVar7;
    *(undefined4 *)((longlong)puVar20 + -0xc) = uVar8;
    *(undefined4 *)(puVar25 + 1) = uVar9;
    *(undefined4 *)((longlong)puVar20 + -4) = uVar10;
    puVar18 = puVar19 + 4;
    puVar19 = puVar19 + 2;
    puVar20 = puVar25;
  }
  for (puVar18 = param_2 + -4; puVar19 = puVar14 + 2, puVar26 < puVar18; puVar18 = puVar18 + -2) {
    uVar4 = *(undefined4 *)((longlong)puVar18 + 4);
    uVar5 = *(undefined4 *)(puVar18 + 1);
    uVar6 = *(undefined4 *)((longlong)puVar18 + 0xc);
    uVar7 = *(undefined4 *)puVar19;
    uVar8 = *(undefined4 *)((longlong)puVar14 + 0x14);
    uVar9 = *(undefined4 *)(puVar19 + 1);
    uVar10 = *(undefined4 *)((longlong)puVar14 + 0x1c);
    *(undefined4 *)puVar19 = *(undefined4 *)puVar18;
    *(undefined4 *)((longlong)puVar14 + 0x14) = uVar4;
    *(undefined4 *)(puVar19 + 1) = uVar5;
    *(undefined4 *)((longlong)puVar14 + 0x1c) = uVar6;
    *(undefined4 *)puVar18 = uVar7;
    *(undefined4 *)((longlong)puVar18 + 4) = uVar8;
    *(undefined4 *)(puVar18 + 1) = uVar9;
    *(undefined4 *)((longlong)puVar18 + 0xc) = uVar10;
    puVar14 = puVar19;
  }
  param_3 = param_3 >> 1;
  FUN_142cd68b0(param_1,puVar25 + 2,param_3,param_4);
  param_1 = puVar19;
  goto joined_r0x000142cd68de;
}

