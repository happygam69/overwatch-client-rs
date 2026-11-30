
undefined8 FUN_140cc1d00(longlong *param_1,uint param_2)

{
  int iVar1;
  longlong lVar2;
  int iVar3;
  uint uVar4;
  undefined8 *puVar5;
  undefined8 *puVar6;
  uint uVar7;
  uint uVar8;
  
  iVar1 = *(int *)((longlong)param_1 + 0xc) * 2;
  iVar3 = iVar1 >> 1;
  if ((-1 < *(int *)((longlong)param_1 + 0xc)) || (iVar3 < (int)param_2)) {
    uVar4 = param_2;
    if ((iVar3 != 0) && (uVar4 = iVar3 + (iVar1 >> 2), (int)uVar4 < (int)param_2)) {
      uVar4 = param_2;
    }
    lVar2 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar4 * 0x30,1);
    uVar8 = 0;
    if (lVar2 != 0) goto LAB_140cc1d8b;
  }
  lVar2 = *param_1;
  uVar8 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
  uVar4 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
  if (lVar2 == 0) {
    return 0;
  }
LAB_140cc1d8b:
  uVar7 = *(uint *)(param_1 + 1);
  if ((int)uVar4 < (int)*(uint *)(param_1 + 1)) {
    uVar7 = uVar4;
  }
  lVar2 = func_0x000140cb0300(lVar2,*param_1,(longlong)(int)uVar7);
  puVar5 = (undefined8 *)*param_1;
  puVar6 = puVar5 + (longlong)(int)param_1[1] * 6;
  for (; puVar5 != puVar6; puVar5 = puVar5 + 6) {
    (**(code **)*puVar5)(puVar5,0);
  }
  if (-1 < *(int *)((longlong)param_1 + 0xc)) {
    func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
  }
  *param_1 = lVar2;
  *(uint *)(param_1 + 1) = uVar7;
  *(uint *)((longlong)param_1 + 0xc) = uVar8 << 0x1f | uVar4 & 0x7fffffff;
  return 1;
}

