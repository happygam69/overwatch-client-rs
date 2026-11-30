
undefined8 FUN_140654070(longlong *param_1,uint param_2,undefined8 *param_3)

{
  undefined4 *puVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined8 uVar6;
  undefined8 *puVar7;
  undefined8 *puVar8;
  undefined8 *puVar9;
  uint uVar10;
  longlong lVar11;
  uint uVar12;
  longlong lVar13;
  
  puVar8 = (undefined8 *)*param_1;
  lVar13 = (longlong)(int)param_2;
  if ((int)param_2 <= (int)param_1[1]) {
    if (param_2 != 0) {
      do {
        uVar6 = param_3[1];
        *puVar8 = *param_3;
        puVar8[1] = uVar6;
        *(undefined4 *)(puVar8 + 2) = *(undefined4 *)(param_3 + 2);
        lVar13 = lVar13 + -1;
        param_3 = param_3 + 4;
        puVar8 = puVar8 + 4;
      } while (lVar13 != 0);
    }
    *(uint *)(param_1 + 1) = param_2;
    return 1;
  }
  uVar12 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
  uVar10 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
  if ((int)uVar10 < (int)param_2) {
    puVar8 = (undefined8 *)func_0x000141c23490(&PTR_PTR_143a01d18,param_2 << 5,1);
    uVar12 = 0;
    uVar10 = param_2;
    if (puVar8 == (undefined8 *)0x0) {
      puVar8 = (undefined8 *)*param_1;
      uVar12 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
      uVar10 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
      if (puVar8 == (undefined8 *)0x0) {
        return 0;
      }
    }
  }
  if (puVar8 == (undefined8 *)*param_1) {
    puVar8 = (undefined8 *)*param_1;
    puVar7 = param_3;
    for (lVar13 = (longlong)(int)param_1[1]; lVar13 != 0; lVar13 = lVar13 + -1) {
      uVar6 = puVar7[1];
      *puVar8 = *puVar7;
      puVar8[1] = uVar6;
      *(undefined4 *)(puVar8 + 2) = *(undefined4 *)(puVar7 + 2);
      puVar8 = puVar8 + 4;
      puVar7 = puVar7 + 4;
    }
    iVar2 = (int)param_1[1];
    puVar8 = (undefined8 *)(*param_1 + (longlong)iVar2 * 0x20);
    puVar9 = puVar8 + (longlong)(int)(param_2 - iVar2) * 4;
    puVar7 = param_3 + (longlong)iVar2 * 4;
    for (; puVar8 != puVar9; puVar8 = puVar8 + 4) {
      uVar6 = puVar7[1];
      *puVar8 = *puVar7;
      puVar8[1] = uVar6;
      *(undefined4 *)(puVar8 + 2) = *(undefined4 *)(puVar7 + 2);
      puVar7 = puVar7 + 4;
    }
  }
  else {
    if (puVar8 != puVar8 + lVar13 * 4) {
      lVar11 = (longlong)puVar8 - (longlong)param_3;
      do {
        uVar3 = *(undefined4 *)((longlong)param_3 + 4);
        uVar4 = *(undefined4 *)(param_3 + 1);
        uVar5 = *(undefined4 *)((longlong)param_3 + 0xc);
        puVar1 = (undefined4 *)(lVar11 + (longlong)param_3);
        *puVar1 = *(undefined4 *)param_3;
        puVar1[1] = uVar3;
        puVar1[2] = uVar4;
        puVar1[3] = uVar5;
        *(undefined4 *)(lVar11 + 0x10 + (longlong)param_3) = *(undefined4 *)(param_3 + 2);
        param_3 = param_3 + 4;
      } while ((undefined8 *)(lVar11 + (longlong)param_3) != puVar8 + lVar13 * 4);
    }
    if (-1 < *(int *)((longlong)param_1 + 0xc)) {
      func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
    }
    *param_1 = (longlong)puVar8;
  }
  *(uint *)(param_1 + 1) = param_2;
  *(uint *)((longlong)param_1 + 0xc) = uVar12 << 0x1f | uVar10 & 0x7fffffff;
  return 1;
}

