
undefined8 FUN_141feab40(longlong *param_1,uint param_2)

{
  longlong lVar1;
  undefined8 uVar2;
  int iVar3;
  undefined8 *puVar4;
  undefined8 *puVar5;
  int iVar6;
  uint uVar7;
  undefined8 *puVar8;
  longlong lVar9;
  uint uVar10;
  uint uVar11;
  
  uVar11 = 0;
  iVar3 = *(int *)((longlong)param_1 + 0xc) * 2;
  iVar6 = iVar3 >> 1;
  if ((-1 < *(int *)((longlong)param_1 + 0xc)) || (iVar6 < (int)param_2)) {
    uVar7 = param_2;
    if ((iVar6 != 0) && (uVar7 = iVar6 + (iVar3 >> 2), (int)uVar7 < (int)param_2)) {
      uVar7 = param_2;
    }
    puVar5 = (undefined8 *)func_0x000141c23490(&PTR_PTR_143a01d18,uVar7 * 8,1);
    if (puVar5 != (undefined8 *)0x0) goto code_r0x000141feabb9;
  }
  puVar5 = (undefined8 *)*param_1;
  uVar11 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
  uVar7 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
  if (puVar5 == (undefined8 *)0x0) {
    return 0;
  }
code_r0x000141feabb9:
  uVar10 = *(uint *)(param_1 + 1);
  if ((int)uVar7 < (int)*(uint *)(param_1 + 1)) {
    uVar10 = uVar7;
  }
  puVar4 = (undefined8 *)*param_1;
  for (puVar8 = puVar5; puVar8 != puVar5 + (int)uVar10; puVar8 = puVar8 + 1) {
    uVar2 = *puVar4;
    *puVar4 = 0;
    *puVar8 = uVar2;
    puVar4 = puVar4 + 1;
  }
  lVar9 = *param_1;
  lVar1 = lVar9 + (longlong)(int)param_1[1] * 8;
  for (; lVar9 != lVar1; lVar9 = lVar9 + 8) {
    FUN_141fe7f90(lVar9);
  }
  if (-1 < *(int *)((longlong)param_1 + 0xc)) {
    func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
  }
  *(uint *)(param_1 + 1) = uVar10;
  *(uint *)((longlong)param_1 + 0xc) = uVar11 << 0x1f | uVar7 & 0x7fffffff;
  *param_1 = (longlong)puVar5;
  return 1;
}

