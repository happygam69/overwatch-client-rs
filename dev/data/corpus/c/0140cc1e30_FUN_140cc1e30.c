
undefined8 FUN_140cc1e30(longlong *param_1,uint param_2)

{
  int iVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  int iVar7;
  uint uVar8;
  undefined4 *puVar9;
  uint uVar10;
  uint uVar11;
  
  iVar1 = *(int *)((longlong)param_1 + 0xc) * 2;
  iVar7 = iVar1 >> 1;
  if ((-1 < *(int *)((longlong)param_1 + 0xc)) || (iVar7 < (int)param_2)) {
    uVar8 = param_2;
    if ((iVar7 != 0) && (uVar8 = iVar7 + (iVar1 >> 2), (int)uVar8 < (int)param_2)) {
      uVar8 = param_2;
    }
    puVar6 = (undefined4 *)func_0x000141c23490(&PTR_PTR_143a01d18,uVar8 << 5,1);
    uVar11 = 0;
    if (puVar6 != (undefined4 *)0x0) goto LAB_140cc1eb9;
  }
  puVar6 = (undefined4 *)*param_1;
  uVar11 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
  uVar8 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
  if (puVar6 == (undefined4 *)0x0) {
    return 0;
  }
LAB_140cc1eb9:
  uVar10 = *(uint *)(param_1 + 1);
  if ((int)uVar8 < (int)*(uint *)(param_1 + 1)) {
    uVar10 = uVar8;
  }
  puVar5 = (undefined4 *)*param_1;
  for (puVar9 = puVar6; puVar9 != puVar6 + (longlong)(int)uVar10 * 8; puVar9 = puVar9 + 8) {
    uVar2 = puVar5[1];
    uVar3 = puVar5[2];
    uVar4 = puVar5[3];
    *puVar9 = *puVar5;
    puVar9[1] = uVar2;
    puVar9[2] = uVar3;
    puVar9[3] = uVar4;
    puVar9[4] = puVar5[4];
    *(undefined1 *)(puVar9 + 5) = *(undefined1 *)(puVar5 + 5);
    puVar5 = puVar5 + 8;
  }
  if (-1 < *(int *)((longlong)param_1 + 0xc)) {
    func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
  }
  *param_1 = (longlong)puVar6;
  *(uint *)((longlong)param_1 + 0xc) = uVar11 << 0x1f | uVar8 & 0x7fffffff;
  *(uint *)(param_1 + 1) = uVar10;
  return 1;
}

