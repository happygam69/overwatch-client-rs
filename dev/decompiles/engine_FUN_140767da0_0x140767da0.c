
undefined8 FUN_140767da0(longlong *param_1,uint param_2)

{
  undefined8 *puVar1;
  undefined8 uVar2;
  int iVar3;
  undefined8 *puVar4;
  int iVar5;
  uint uVar6;
  undefined8 *puVar7;
  uint uVar8;
  uint uVar9;
  
  iVar3 = *(int *)((longlong)param_1 + 0xc) * 2;
  iVar5 = iVar3 >> 1;
  if ((-1 < *(int *)((longlong)param_1 + 0xc)) || (iVar5 < (int)param_2)) {
    uVar6 = param_2;
    if ((iVar5 != 0) && (uVar6 = iVar5 + (iVar3 >> 2), (int)uVar6 < (int)param_2)) {
      uVar6 = param_2;
    }
    puVar4 = (undefined8 *)func_0x000141c23490(&PTR_PTR_143a01d18,uVar6 * 8,1);
    uVar9 = 0;
    if (puVar4 != (undefined8 *)0x0) goto LAB_140767e2b;
  }
  puVar4 = (undefined8 *)*param_1;
  uVar9 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
  uVar6 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
  if (puVar4 == (undefined8 *)0x0) {
    return 0;
  }
LAB_140767e2b:
  puVar1 = (undefined8 *)*param_1;
  uVar8 = *(uint *)(param_1 + 1);
  if ((int)uVar6 < (int)*(uint *)(param_1 + 1)) {
    uVar8 = uVar6;
  }
  for (puVar7 = puVar4; puVar7 != puVar4 + (int)uVar8; puVar7 = puVar7 + 1) {
    uVar2 = *puVar1;
    puVar1 = puVar1 + 1;
    *puVar7 = uVar2;
  }
  if (-1 < *(int *)((longlong)param_1 + 0xc)) {
    func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
  }
  *param_1 = (longlong)puVar4;
  *(uint *)((longlong)param_1 + 0xc) = uVar9 << 0x1f | uVar6 & 0x7fffffff;
  *(uint *)(param_1 + 1) = uVar8;
  return 1;
}

