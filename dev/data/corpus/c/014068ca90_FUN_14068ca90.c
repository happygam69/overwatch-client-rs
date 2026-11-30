
void FUN_14068ca90(longlong *param_1,longlong *param_2)

{
  undefined8 *puVar1;
  longlong lVar2;
  undefined8 *puVar3;
  undefined8 *puVar4;
  longlong lVar5;
  uint uVar6;
  uint uVar7;
  
  uVar6 = *(uint *)((longlong)param_2 + 0xc);
  uVar7 = *(uint *)(param_2 + 1);
  if (-1 < (int)uVar6) {
    if (((int)uVar7 < 1) && ((int)(uVar6 * 2) <= *(int *)((longlong)param_1 + 0xc) * 2)) {
      return;
    }
    *(uint *)((longlong)param_1 + 0xc) =
         (uVar6 ^ *(uint *)((longlong)param_1 + 0xc)) & 0x80000000 ^ uVar6;
    *(int *)(param_1 + 1) = (int)param_2[1];
    *param_1 = *param_2;
    *(uint *)((longlong)param_1 + 0xc) = uVar6 & 0x7fffffff;
    *(uint *)((longlong)param_2 + 0xc) = *(uint *)((longlong)param_2 + 0xc) & 0x80000000;
    *param_2 = 0;
    goto LAB_14068cc1f;
  }
  uVar6 = *(uint *)((longlong)param_1 + 0xc);
  if (((int)uVar6 < 0) && ((int)uVar7 <= (int)(uVar6 * 2) >> 1)) {
LAB_14068caf4:
    puVar3 = (undefined8 *)*param_1;
    uVar7 = (int)(uVar6 * 2) >> 1;
    uVar6 = uVar6 & 0x80000000;
  }
  else {
    puVar3 = (undefined8 *)func_0x000141c23490(&PTR_PTR_143a01d18,uVar7 * 0x30);
    if (puVar3 == (undefined8 *)0x0) {
      uVar6 = *(uint *)((longlong)param_1 + 0xc);
      goto LAB_14068caf4;
    }
    uVar6 = 0;
  }
  lVar2 = param_2[1];
  if (puVar3 != puVar3 + (longlong)(int)lVar2 * 6) {
    puVar4 = puVar3 + 2;
    lVar5 = *param_2;
    do {
      puVar4[-2] = &PTR_FUN_142f88cf0;
      *(undefined4 *)(puVar4 + -1) = *(undefined4 *)(lVar5 + 8);
      *puVar4 = *(undefined8 *)(lVar5 + 0x10);
      *(undefined4 *)(puVar4 + 1) = *(undefined4 *)(lVar5 + 0x18);
      *(undefined4 *)((longlong)puVar4 + 0xc) = *(undefined4 *)(lVar5 + 0x1c);
      puVar4[-2] = &PTR_FUN_142f88d00;
      *(undefined4 *)(puVar4 + 2) = *(undefined4 *)(lVar5 + 0x20);
      *(undefined4 *)((longlong)puVar4 + 0x14) = *(undefined4 *)(lVar5 + 0x24);
      *(undefined4 *)(puVar4 + 3) = *(undefined4 *)(lVar5 + 0x28);
      *(undefined4 *)((longlong)puVar4 + 0x1c) = *(undefined4 *)(lVar5 + 0x2c);
      puVar1 = puVar4 + 4;
      puVar4 = puVar4 + 6;
      lVar5 = lVar5 + 0x30;
    } while (puVar1 != puVar3 + (longlong)(int)lVar2 * 6);
  }
  *param_1 = (longlong)puVar3;
  lVar2 = param_2[1];
  *(uint *)((longlong)param_1 + 0xc) = uVar7 & 0x7fffffff | uVar6;
  *(int *)(param_1 + 1) = (int)lVar2;
  puVar3 = (undefined8 *)*param_2;
  puVar4 = puVar3 + (longlong)(int)param_2[1] * 6;
  for (; puVar3 != puVar4; puVar3 = puVar3 + 6) {
    (**(code **)*puVar3)(puVar3,0);
  }
LAB_14068cc1f:
  *(undefined4 *)(param_2 + 1) = 0;
  return;
}

