
void FUN_142ced1a0(longlong *param_1,longlong *param_2)

{
  undefined4 *puVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  undefined8 *puVar10;
  undefined8 *puVar11;
  longlong lVar12;
  char cVar13;
  int iVar14;
  ulonglong uVar15;
  longlong lVar16;
  longlong lVar17;
  longlong lVar18;
  undefined8 *puVar19;
  ulonglong uVar20;
  uint uVar21;
  longlong lVar22;
  undefined8 *puVar23;
  undefined8 *puVar24;
  undefined8 *puVar25;
  undefined8 *puStack_48;
  undefined8 *puStack_40;
  
  puStack_40 = (undefined8 *)0x142ced1db;
  lVar16 = func_0x000142cadee0(*(int *)((longlong)param_2 + 0x14) * 0x60,0x10,&DAT_142f7aa00,0);
  *param_1 = lVar16;
  puStack_40 = (undefined8 *)0x142ced1fa;
  lVar16 = func_0x000142cadee0(*(int *)((longlong)param_2 + 0x14) << 5,0x10,&DAT_142f7aa00,0);
  uVar20 = 0;
  param_1[1] = lVar16;
  param_1[2] = 0;
  iVar14 = 0;
  *(undefined4 *)(param_1 + 3) = 0;
  uVar15 = uVar20;
  if (0 < *(int *)((longlong)param_2 + 0x14)) {
    do {
      lVar18 = param_2[1];
      iVar14 = *(int *)(uVar20 + 4 + lVar18);
      lVar16 = uVar20 + lVar18;
      lVar12 = param_1[2];
      *(int *)(param_1 + 2) = (int)lVar12 + 1;
      lVar22 = (longlong)(int)lVar12 * 0x60 + *param_1;
      *(undefined8 *)(lVar22 + 0x50) = *(undefined8 *)(lVar16 + 0x14);
      *(undefined8 *)(lVar22 + 0x58) = *(undefined8 *)(lVar16 + 0x1c);
      lVar12 = *param_2;
      lVar17 = (longlong)*(int *)(lVar16 + 8) * 0x20;
      puVar19 = (undefined8 *)(lVar17 + lVar12);
      uVar2 = puVar19[1];
      *(undefined8 *)(lVar22 + 0x20) = *puVar19;
      *(undefined8 *)(lVar22 + 0x28) = uVar2;
      *(undefined8 *)(lVar22 + 0x30) = *(undefined8 *)(lVar17 + 0x10 + lVar12);
      lVar12 = *param_2;
      lVar18 = (longlong)*(int *)(lVar18 + (longlong)iVar14 * 0x28 + 8) * 0x20;
      puVar1 = (undefined4 *)(lVar18 + lVar12);
      uVar4 = *puVar1;
      uVar5 = puVar1[1];
      uVar6 = puVar1[2];
      uVar7 = puVar1[3];
      *(undefined4 *)(lVar22 + 0x38) = uVar4;
      *(undefined4 *)(lVar22 + 0x3c) = uVar5;
      *(undefined4 *)(lVar22 + 0x40) = uVar6;
      *(undefined4 *)(lVar22 + 0x44) = uVar7;
      uVar2 = *(undefined8 *)(lVar18 + 0x10 + lVar12);
      *(undefined8 *)(lVar22 + 0x48) = uVar2;
      if (*(char *)(lVar16 + 0x25) == '\0') {
        uVar8 = *(undefined8 *)(lVar22 + 0x20);
        uVar9 = *(undefined8 *)(lVar22 + 0x28);
        uVar3 = *(undefined8 *)(lVar22 + 0x30);
        *(undefined4 *)(lVar22 + 0x20) = uVar4;
        *(undefined4 *)(lVar22 + 0x24) = uVar5;
        *(undefined4 *)(lVar22 + 0x28) = uVar6;
        *(undefined4 *)(lVar22 + 0x2c) = uVar7;
        *(undefined8 *)(lVar22 + 0x30) = uVar2;
        *(undefined8 *)(lVar22 + 0x38) = uVar8;
        *(undefined8 *)(lVar22 + 0x40) = uVar9;
        *(undefined8 *)(lVar22 + 0x48) = uVar3;
      }
      uVar21 = (int)uVar15 + 1;
      uVar20 = uVar20 + 0x28;
      *(undefined4 *)(param_1[1] + (longlong)*(int *)((longlong)param_1 + 0x14) * 0x10) = 0;
      *(longlong *)(param_1[1] + 8 + (longlong)*(int *)((longlong)param_1 + 0x14) * 0x10) = lVar22;
      iVar14 = *(int *)((longlong)param_1 + 0x14);
      *(int *)((longlong)param_1 + 0x14) = iVar14 + 1;
      *(undefined4 *)(param_1[1] + ((longlong)iVar14 + 1) * 0x10) = 1;
      *(longlong *)(param_1[1] + 8 + (longlong)*(int *)((longlong)param_1 + 0x14) * 0x10) = lVar22;
      iVar14 = *(int *)((longlong)param_1 + 0x14) + 1;
      *(int *)((longlong)param_1 + 0x14) = iVar14;
      uVar15 = (ulonglong)uVar21;
    } while ((int)uVar21 < *(int *)((longlong)param_2 + 0x14));
  }
  puVar19 = (undefined8 *)param_1[1];
  lVar16 = (longlong)iVar14;
  puVar25 = puVar19 + lVar16 * 2;
  uVar15 = (longlong)puVar25 - (longlong)puVar19;
  puVar24 = puVar25;
  while( true ) {
    if ((longlong)(uVar15 & 0xfffffffffffffff0) < 0x201) {
      puVar23 = puVar19;
      puVar25 = puVar19;
      if (puVar19 != puVar24) {
        while (puVar25 = puVar25 + 2, puVar25 != puVar24) {
          puStack_48 = (undefined8 *)*puVar25;
          puStack_40 = (undefined8 *)puVar25[1];
          cVar13 = FUN_142ced9e0(&puStack_48,puVar19);
          if (cVar13 != '\0') {
                    // WARNING: Subroutine does not return
            FUN_142efe2b0(puVar19 + 2,puVar19);
          }
          cVar13 = FUN_142ced9e0(&puStack_48,puVar23);
          puVar10 = puVar25;
          puVar11 = puVar23;
          while (cVar13 != '\0') {
            uVar4 = *(undefined4 *)((longlong)puVar11 + 4);
            uVar5 = *(undefined4 *)(puVar11 + 1);
            uVar6 = *(undefined4 *)((longlong)puVar11 + 0xc);
            *(undefined4 *)puVar10 = *(undefined4 *)puVar11;
            *(undefined4 *)((longlong)puVar10 + 4) = uVar4;
            *(undefined4 *)(puVar10 + 1) = uVar5;
            *(undefined4 *)((longlong)puVar10 + 0xc) = uVar6;
            cVar13 = FUN_142ced9e0(&puStack_48,puVar11 + -2);
            puVar10 = puVar11;
            puVar11 = puVar11 + -2;
          }
          *puVar10 = puStack_48;
          puVar10[1] = puStack_40;
          puVar23 = puVar23 + 2;
        }
      }
      return;
    }
    if (lVar16 < 1) break;
    FUN_142cec360(&puStack_48,puVar19,puVar24,FUN_142ced9e0);
    puVar10 = puStack_40;
    puVar23 = puStack_48;
    lVar16 = (lVar16 >> 1) + (lVar16 >> 2);
    if ((longlong)((longlong)puStack_48 - (longlong)puVar19 & 0xfffffffffffffff0U) <
        (longlong)((longlong)puVar24 - (longlong)puStack_40 & 0xfffffffffffffff0U)) {
      FUN_142cec6d0(puVar19,puStack_48,lVar16,FUN_142ced9e0);
      puVar19 = puVar10;
      puVar23 = puVar24;
    }
    else {
      FUN_142cec6d0(puStack_40,puVar24,lVar16,FUN_142ced9e0);
      puVar25 = puVar23;
    }
    uVar15 = (longlong)puVar23 - (longlong)puVar19;
    puVar24 = puVar23;
  }
  uVar15 = (longlong)puVar24 - (longlong)puVar19 >> 4;
  lVar16 = (longlong)puVar24 - (longlong)puVar19 >> 5;
  if (0 < lVar16) {
    lVar18 = (longlong)(uVar15 - 1) >> 1;
    puVar23 = puVar19 + lVar16 * 2;
    do {
      puStack_48 = (undefined8 *)puVar23[-2];
      puStack_40 = (undefined8 *)puVar23[-1];
      lVar16 = lVar16 + -1;
      puVar23 = puVar23 + -2;
      lVar12 = lVar16;
      while (lVar12 < lVar18) {
        cVar13 = FUN_142ced9e0(puVar19 + (lVar12 * 2 + 2) * 2,puVar19 + (lVar12 * 2 + 2) * 2 + -2);
        lVar17 = (2 - (ulonglong)(cVar13 != '\0')) + lVar12 * 2;
        puVar24 = puVar19 + lVar17 * 2;
        uVar4 = *(undefined4 *)((longlong)puVar24 + 4);
        uVar5 = *(undefined4 *)(puVar24 + 1);
        uVar6 = *(undefined4 *)((longlong)puVar24 + 0xc);
        puVar10 = puVar19 + lVar12 * 2;
        *(undefined4 *)puVar10 = *(undefined4 *)puVar24;
        *(undefined4 *)((longlong)puVar10 + 4) = uVar4;
        *(undefined4 *)(puVar10 + 1) = uVar5;
        *(undefined4 *)((longlong)puVar10 + 0xc) = uVar6;
        lVar12 = lVar17;
      }
      if ((lVar12 == lVar18) && ((uVar15 & 1) == 0)) {
        puVar10 = puVar19 + uVar15 * 2 + -2;
        uVar4 = *(undefined4 *)((longlong)puVar10 + 4);
        uVar5 = *(undefined4 *)(puVar10 + 1);
        uVar6 = *(undefined4 *)((longlong)puVar10 + 0xc);
        puVar24 = puVar19 + lVar12 * 2;
        *(undefined4 *)puVar24 = *(undefined4 *)puVar10;
        *(undefined4 *)((longlong)puVar24 + 4) = uVar4;
        *(undefined4 *)(puVar24 + 1) = uVar5;
        *(undefined4 *)((longlong)puVar24 + 0xc) = uVar6;
        lVar12 = uVar15 - 1;
      }
      while (lVar16 < lVar12) {
        lVar17 = lVar12 + -1 >> 1;
        puVar24 = puVar19 + lVar17 * 2;
        cVar13 = FUN_142ced9e0(puVar24,&puStack_48);
        if (cVar13 == '\0') break;
        uVar4 = *(undefined4 *)((longlong)puVar24 + 4);
        uVar5 = *(undefined4 *)(puVar24 + 1);
        uVar6 = *(undefined4 *)((longlong)puVar24 + 0xc);
        puVar10 = puVar19 + lVar12 * 2;
        *(undefined4 *)puVar10 = *(undefined4 *)puVar24;
        *(undefined4 *)((longlong)puVar10 + 4) = uVar4;
        *(undefined4 *)(puVar10 + 1) = uVar5;
        *(undefined4 *)((longlong)puVar10 + 0xc) = uVar6;
        lVar12 = lVar17;
      }
      puVar19[lVar12 * 2] = puStack_48;
      (puVar19 + lVar12 * 2)[1] = puStack_40;
      puVar24 = puVar25;
    } while (0 < lVar16);
  }
  if ((longlong)uVar15 < 2) {
    return;
  }
  do {
    puVar25 = puVar24 + -2;
    puStack_48 = (undefined8 *)*puVar25;
    puStack_40 = (undefined8 *)puVar24[-1];
    uVar4 = *(undefined4 *)((longlong)puVar19 + 4);
    uVar5 = *(undefined4 *)(puVar19 + 1);
    uVar6 = *(undefined4 *)((longlong)puVar19 + 0xc);
    *(undefined4 *)puVar25 = *(undefined4 *)puVar19;
    *(undefined4 *)((longlong)puVar24 + -0xc) = uVar4;
    *(undefined4 *)(puVar24 + -1) = uVar5;
    *(undefined4 *)((longlong)puVar24 + -4) = uVar6;
    FUN_142cec5b0(puVar19,0,(longlong)puVar25 - (longlong)puVar19 >> 4,&puStack_48,FUN_142ced9e0);
    puVar24 = puVar25;
  } while (0x1f < (longlong)((longlong)puVar25 - (longlong)puVar19 & 0xfffffffffffffff0U));
  return;
}

