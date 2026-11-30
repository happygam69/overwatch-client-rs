
void FUN_14068cde0(undefined8 *param_1,undefined8 *param_2)

{
  int iVar1;
  undefined4 uVar2;
  undefined8 uVar3;
  undefined8 *puVar4;
  undefined8 *puVar5;
  undefined8 *puVar6;
  uint uVar7;
  uint uVar8;
  
  uVar7 = *(uint *)((longlong)param_2 + 0xc);
  uVar8 = *(uint *)(param_2 + 1);
  if (-1 < (int)uVar7) {
    if (((int)uVar8 < 1) && ((int)(uVar7 * 2) <= *(int *)((longlong)param_1 + 0xc) * 2)) {
      return;
    }
    *(uint *)((longlong)param_1 + 0xc) =
         (uVar7 ^ *(uint *)((longlong)param_1 + 0xc)) & 0x80000000 ^ uVar7;
    *(undefined4 *)(param_1 + 1) = *(undefined4 *)(param_2 + 1);
    *param_1 = *param_2;
    *(uint *)((longlong)param_1 + 0xc) = uVar7 & 0x7fffffff;
    *(uint *)((longlong)param_2 + 0xc) = *(uint *)((longlong)param_2 + 0xc) & 0x80000000;
    *param_2 = 0;
    goto LAB_14068cee4;
  }
  uVar7 = *(uint *)((longlong)param_1 + 0xc);
  if (((int)uVar7 < 0) && ((int)uVar8 <= (int)(uVar7 * 2) >> 1)) {
LAB_14068ce4b:
    puVar5 = (undefined8 *)*param_1;
    uVar8 = (int)(uVar7 * 2) >> 1;
    uVar7 = uVar7 & 0x80000000;
  }
  else {
    puVar5 = (undefined8 *)func_0x000141c23490(&PTR_PTR_143a01d18,uVar8 << 4);
    if (puVar5 == (undefined8 *)0x0) {
      uVar7 = *(uint *)((longlong)param_1 + 0xc);
      goto LAB_14068ce4b;
    }
    uVar7 = 0;
  }
  iVar1 = *(int *)(param_2 + 1);
  puVar4 = (undefined8 *)*param_2;
  for (puVar6 = puVar5; puVar6 != puVar5 + (longlong)iVar1 * 2; puVar6 = puVar6 + 2) {
    uVar3 = puVar4[1];
    *puVar6 = *puVar4;
    puVar6[1] = uVar3;
    puVar4 = puVar4 + 2;
  }
  *param_1 = puVar5;
  uVar2 = *(undefined4 *)(param_2 + 1);
  *(uint *)((longlong)param_1 + 0xc) = uVar8 & 0x7fffffff | uVar7;
  *(undefined4 *)(param_1 + 1) = uVar2;
LAB_14068cee4:
  *(undefined4 *)(param_2 + 1) = 0;
  return;
}

