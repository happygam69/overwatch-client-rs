
undefined8 FUN_140654260(longlong *param_1,uint param_2,undefined8 *param_3)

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
  uint uVar11;
  longlong lVar12;
  
  puVar7 = (undefined8 *)*param_1;
  lVar12 = (longlong)(int)param_2;
  if ((int)param_2 <= (int)param_1[1]) {
    if (param_2 != 0) {
      do {
        uVar6 = param_3[1];
        *puVar7 = *param_3;
        puVar7[1] = uVar6;
        lVar12 = lVar12 + -1;
        puVar7 = puVar7 + 2;
        param_3 = param_3 + 2;
      } while (lVar12 != 0);
    }
    *(uint *)(param_1 + 1) = param_2;
    return 1;
  }
  uVar11 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
  uVar10 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
  if ((int)uVar10 < (int)param_2) {
    puVar7 = (undefined8 *)func_0x000141c23490(&PTR_PTR_143a01d18,param_2 << 4,1);
    uVar11 = 0;
    uVar10 = param_2;
    if (puVar7 == (undefined8 *)0x0) {
      puVar7 = (undefined8 *)*param_1;
      uVar11 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
      uVar10 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
      if (puVar7 == (undefined8 *)0x0) {
        return 0;
      }
    }
  }
  if (puVar7 == (undefined8 *)*param_1) {
    puVar7 = (undefined8 *)*param_1;
    puVar8 = param_3;
    for (lVar12 = (longlong)(int)param_1[1]; lVar12 != 0; lVar12 = lVar12 + -1) {
      uVar6 = puVar8[1];
      *puVar7 = *puVar8;
      puVar7[1] = uVar6;
      puVar7 = puVar7 + 2;
      puVar8 = puVar8 + 2;
    }
    iVar2 = (int)param_1[1];
    puVar7 = (undefined8 *)(*param_1 + (longlong)iVar2 * 0x10);
    puVar9 = puVar7 + (longlong)(int)(param_2 - iVar2) * 2;
    puVar8 = param_3 + (longlong)iVar2 * 2;
    for (; puVar7 != puVar9; puVar7 = puVar7 + 2) {
      uVar6 = puVar8[1];
      *puVar7 = *puVar8;
      puVar7[1] = uVar6;
      puVar8 = puVar8 + 2;
    }
  }
  else {
    if (puVar7 != puVar7 + lVar12 * 2) {
      puVar8 = puVar7;
      do {
        puVar1 = (undefined4 *)(((longlong)param_3 - (longlong)puVar7) + (longlong)puVar8);
        uVar3 = puVar1[1];
        uVar4 = puVar1[2];
        uVar5 = puVar1[3];
        *(undefined4 *)puVar8 = *puVar1;
        *(undefined4 *)((longlong)puVar8 + 4) = uVar3;
        *(undefined4 *)(puVar8 + 1) = uVar4;
        *(undefined4 *)((longlong)puVar8 + 0xc) = uVar5;
        puVar8 = puVar8 + 2;
      } while (puVar8 != puVar7 + lVar12 * 2);
    }
    if (-1 < *(int *)((longlong)param_1 + 0xc)) {
      func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
    }
    *param_1 = (longlong)puVar7;
  }
  *(uint *)(param_1 + 1) = param_2;
  *(uint *)((longlong)param_1 + 0xc) = uVar11 << 0x1f | uVar10 & 0x7fffffff;
  return 1;
}

