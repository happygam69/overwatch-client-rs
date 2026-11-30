
undefined8 FUN_142cfec00(longlong *param_1,undefined8 *param_2)

{
  undefined8 *puVar1;
  uint uVar2;
  int iVar3;
  longlong lVar4;
  longlong *plVar5;
  undefined4 *puVar6;
  int *piVar7;
  undefined8 uVar8;
  uint uVar9;
  int iVar10;
  longlong lVar11;
  undefined8 *puVar12;
  longlong *plVar13;
  undefined8 uVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  undefined4 local_38;
  undefined4 uStack_34;
  undefined4 uStack_30;
  undefined4 uStack_2c;
  undefined4 local_28;
  undefined4 uStack_24;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  
  FUN_142cffdb0();
  iVar16 = *(int *)(param_2 + 1);
  iVar3 = iVar16;
  if (*(int *)((longlong)param_2 + 0xc) < iVar16) {
    iVar3 = *(int *)((longlong)param_2 + 0xc);
  }
  puVar12 = (undefined8 *)*param_2;
  *(undefined4 *)(param_1 + 0x196) = *(undefined4 *)(param_2 + 4);
  param_1[0x197] = param_2[5];
  *(int *)(param_1 + 2) = iVar16;
  *(int *)(param_1 + 4) = (iVar3 + -2) * 6;
  *(int *)(param_1 + 7) = (iVar3 + -2) * 0x12;
  iVar16 = ((iVar3 + -2) * 0x15 + iVar16) * 0x50;
  lVar11 = func_0x000142cadee0(iVar16,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  *param_1 = lVar11;
  FUN_142efe950(lVar11,0,(longlong)iVar16);
  iVar17 = 0;
  iVar16 = 0;
  param_1[1] = *param_1;
  *(undefined8 *)((longlong)param_1 + 0x24) = 0;
  lVar11 = *param_1 + (longlong)(int)param_1[2] * 0x50;
  *(undefined8 *)((longlong)param_1 + 0x3c) = 0;
  param_1[3] = lVar11;
  param_1[6] = (longlong)(int)param_1[4] * 0x70 + lVar11;
  if (0 < (int)param_1[2]) {
    lVar11 = 0;
    iVar15 = iVar16;
    do {
      uVar14 = *puVar12;
      uVar8 = puVar12[1];
      lVar4 = param_1[1];
      puVar12 = puVar12 + 2;
      *(int *)(lVar11 + 0x28 + lVar4) = iVar15;
      *(int *)(lVar11 + 0x40 + lVar4) = iVar15;
      iVar15 = iVar15 + 1;
      puVar1 = (undefined8 *)(lVar11 + 0x30 + lVar4);
      *puVar1 = uVar14;
      puVar1[1] = uVar8;
      *(undefined1 *)(lVar11 + 0x48 + lVar4) = 0;
      *(undefined8 *)(lVar11 + 0x18 + lVar4) = 0;
      lVar11 = lVar11 + 0x50;
    } while (iVar15 < (int)param_1[2]);
  }
  local_38 = *(undefined4 *)((longlong)param_2 + 0x1c);
  local_28 = *(undefined4 *)(param_2 + 3);
  uStack_34 = local_38;
  uStack_30 = local_38;
  uStack_2c = local_38;
  uStack_24 = local_28;
  uStack_20 = local_28;
  uStack_1c = local_28;
  FUN_142cffc20(param_1,&local_28,&local_38);
  puVar12 = (undefined8 *)func_0x000142cadee0(0x18,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  param_1[399] = (longlong)puVar12;
  *puVar12 = 0;
  puVar12[1] = 0;
  *(undefined1 *)(puVar12 + 2) = 0;
  uVar2 = *(uint *)(param_1 + 2);
  plVar5 = (longlong *)param_1[399];
  plVar13 = (longlong *)func_0x000142cadee0(uVar2 * 8,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  *plVar5 = (longlong)plVar13;
  iVar15 = iVar17;
  if (((0 < (int)uVar2) && (1 < uVar2)) &&
     ((plVar5 < plVar13 || (plVar13 + (int)(uVar2 - 1) < plVar5)))) {
    uVar9 = uVar2 & 0x80000001;
    if ((int)uVar9 < 0) {
      uVar9 = (uVar9 - 1 | 0xfffffffe) + 1;
    }
    do {
      iVar15 = iVar15 + 2;
    } while (iVar15 < (int)(uVar2 - uVar9));
    FUN_142efe950(plVar13,0,(longlong)((int)((uVar2 - uVar9) + 1) / 2) << 4);
  }
  for (lVar11 = (longlong)iVar15; lVar11 < (int)uVar2; lVar11 = lVar11 + 1) {
    *(undefined8 *)(*plVar5 + lVar11 * 8) = 0;
  }
  *(uint *)(plVar5 + 1) = uVar2;
  *(undefined4 *)((longlong)plVar5 + 0xc) = 0;
  uVar14 = FUN_142d00520(param_1);
  if ((char)uVar14 != '\0') {
    iVar15 = iVar3 + -4;
    if (iVar3 + -4 < 0) {
      iVar15 = iVar17;
    }
    if (0 < iVar15) {
      do {
        plVar5 = (longlong *)param_1[399];
        if (*(int *)((longlong)plVar5 + 0xc) == 0) break;
        puVar6 = *(undefined4 **)*plVar5;
        *puVar6 = 0xffffffff;
        iVar3 = *(int *)((longlong)plVar5 + 0xc);
        puVar12 = (undefined8 *)*plVar5;
        iVar10 = iVar3 + -1;
        *(int *)((longlong)plVar5 + 0xc) = iVar10;
        if (iVar10 == 0) {
          *puVar12 = 0;
        }
        else {
          *puVar12 = puVar12[(longlong)iVar3 + -1];
          **(undefined4 **)*plVar5 = 0;
          FUN_142d01700(plVar5,0);
          *(undefined8 *)(*plVar5 + (longlong)*(int *)((longlong)plVar5 + 0xc) * 8) = 0;
        }
        if (puVar6 == (undefined4 *)0x0) break;
        FUN_142cfe430(param_1,puVar6);
        iVar17 = iVar17 + 1;
      } while (iVar17 < iVar15);
    }
    *(undefined4 *)(param_1 + 0x192) = 0;
    *(undefined4 *)((longlong)param_1 + 0xc94) = 0;
    *(undefined4 *)(param_1 + 0x193) = 0;
    *(undefined4 *)((longlong)param_1 + 0xc9c) = 0;
    *(undefined4 *)(param_1 + 0x194) = 0xffffffff;
    FUN_142d01330(param_1);
    FUN_142cfffd0(param_1);
    for (piVar7 = (int *)param_1[9]; piVar7 != (int *)0x0; piVar7 = *(int **)(piVar7 + 8)) {
      *piVar7 = iVar16;
      iVar16 = iVar16 + 1;
    }
    uVar14 = 1;
  }
  return uVar14;
}

