
undefined8 FUN_140cc1f60(longlong *param_1,uint param_2)

{
  int iVar1;
  longlong lVar2;
  int iVar3;
  uint uVar4;
  longlong *plVar5;
  longlong *plVar6;
  uint uVar7;
  uint uVar8;
  
  iVar1 = *(int *)((longlong)param_1 + 0xc) * 2;
  iVar3 = iVar1 >> 1;
  if ((-1 < *(int *)((longlong)param_1 + 0xc)) || (iVar3 < (int)param_2)) {
    uVar4 = param_2;
    if ((iVar3 != 0) && (uVar4 = iVar3 + (iVar1 >> 2), (int)uVar4 < (int)param_2)) {
      uVar4 = param_2;
    }
    lVar2 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar4 * 0x210,1);
    if (lVar2 != 0) {
      uVar8 = 0;
      goto LAB_140cc1fc7;
    }
  }
  lVar2 = *param_1;
  uVar8 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
  uVar4 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
  if (lVar2 == 0) {
    return 0;
  }
LAB_140cc1fc7:
  uVar7 = *(uint *)(param_1 + 1);
  if ((int)uVar4 < (int)*(uint *)(param_1 + 1)) {
    uVar7 = uVar4;
  }
  lVar2 = FUN_140cb0640(lVar2,*param_1,(longlong)(int)uVar7);
  plVar5 = (longlong *)*param_1;
  plVar6 = plVar5 + (longlong)(int)param_1[1] * 0x42;
  for (; plVar5 != plVar6; plVar5 = plVar5 + 0x42) {
    if ((*plVar5 != 0) && (-1 < *(int *)((longlong)plVar5 + 0xc))) {
      func_0x000140578190(&PTR_PTR_143a01d18);
      *(uint *)((longlong)plVar5 + 0xc) = *(uint *)((longlong)plVar5 + 0xc) & 0x80000000;
      *plVar5 = 0;
    }
    *(undefined4 *)(plVar5 + 1) = 0;
  }
  if (-1 < *(int *)((longlong)param_1 + 0xc)) {
    func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
  }
  *param_1 = lVar2;
  *(uint *)(param_1 + 1) = uVar7;
  *(uint *)((longlong)param_1 + 0xc) = uVar8 << 0x1f | uVar4 & 0x7fffffff;
  return 1;
}

