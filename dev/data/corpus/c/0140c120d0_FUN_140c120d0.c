
undefined8 FUN_140c120d0(longlong *param_1,int param_2,undefined8 param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  longlong lVar5;
  longlong lVar6;
  uint uVar7;
  longlong lVar8;
  longlong lVar9;
  
  lVar9 = (longlong)param_2;
  iVar1 = *(int *)((longlong)param_1 + 0xc) * 2;
  iVar2 = (int)param_1[1];
  iVar3 = iVar1 >> 1;
  uVar7 = iVar2 + 1;
  if (iVar3 < (int)uVar7) {
    uVar4 = uVar7;
    if ((iVar3 != 0) && (uVar4 = iVar3 + (iVar1 >> 2), (int)uVar4 < (int)uVar7)) {
      uVar4 = uVar7;
    }
    lVar6 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar4 * 0x18,1);
    uVar7 = 0;
    if (lVar6 == 0) {
      lVar6 = *param_1;
      uVar7 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
      uVar4 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
      if (lVar6 == 0) {
        return 0;
      }
    }
    lVar5 = *param_1;
    for (lVar8 = lVar6; lVar8 != lVar6 + lVar9 * 0x18; lVar8 = lVar8 + 0x18) {
      func_0x000142c5b9e0(lVar8,lVar5);
      lVar5 = lVar5 + 0x18;
    }
    lVar8 = (longlong)param_2;
    func_0x000142c5ba10(lVar6 + lVar8 * 0x18,param_3);
    lVar9 = lVar6 + (lVar8 + 1) * 0x18;
    lVar5 = lVar9 + (longlong)((int)param_1[1] - param_2) * 0x18;
    lVar8 = *param_1 + lVar8 * 0x18;
    for (; lVar9 != lVar5; lVar9 = lVar9 + 0x18) {
      func_0x000142c5b9e0(lVar9,lVar8);
      lVar8 = lVar8 + 0x18;
    }
    if (-1 < *(int *)((longlong)param_1 + 0xc)) {
      func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
    }
    *param_1 = lVar6;
    *(uint *)((longlong)param_1 + 0xc) = uVar7 << 0x1f | uVar4 & 0x7fffffff;
  }
  else {
    lVar6 = *param_1 + (longlong)iVar2 * 0x18;
    if (param_2 < iVar2) {
      func_0x000142c5b9e0(lVar6,*param_1 + (longlong)(iVar2 + -1) * 0x18);
      iVar2 = (int)param_1[1];
      lVar8 = (longlong)((iVar2 - param_2) + -1);
      lVar6 = *param_1 + (longlong)iVar2 * 0x18;
      lVar5 = *param_1 + (lVar8 + lVar9) * 0x18;
      if (lVar6 != lVar5) {
        for (; lVar8 != 0; lVar8 = lVar8 + -1) {
          lVar5 = lVar5 + -0x18;
          lVar6 = lVar6 + -0x18;
          func_0x000142c85940(lVar6,lVar5);
        }
      }
      func_0x000142c85970(*param_1 + lVar9 * 0x18,param_3);
    }
    else {
      func_0x000142c5ba10(lVar6,param_3);
    }
  }
  iVar2 = (int)param_1[1] + 1;
  *(int *)(param_1 + 1) = iVar2;
  return CONCAT71((uint7)(uint3)((uint)iVar2 >> 8),1);
}

