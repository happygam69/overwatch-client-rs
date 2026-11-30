
ulonglong FUN_142cf3330(longlong param_1)

{
  longlong *plVar1;
  longlong lVar2;
  ulonglong uVar3;
  int iVar4;
  longlong lVar5;
  ulonglong uVar6;
  int iVar7;
  longlong lVar8;
  longlong lVar9;
  
  FUN_142cbbfe0(param_1 + 0x30,10);
  FUN_142cbbfe0(param_1 + 0x80,4);
  uVar6 = FUN_142cbbfe0(param_1 + 0x58,4);
  plVar1 = (longlong *)(param_1 + 0xa8);
  if (*(int *)(param_1 + 0xbc) != -1) {
    iVar7 = *(int *)(param_1 + 0xb0);
    lVar8 = 4;
    do {
      uVar6 = (ulonglong)*(int *)(param_1 + 0xc4);
      for (iVar4 = *(int *)(uVar6 * 0x40 + 0x34 + *plVar1); iVar4 == -1;
          iVar4 = *(int *)((longlong)iVar4 * 0x40 + 0x34 + *plVar1)) {
        uVar3 = (longlong)((int)uVar6 + 1) % (longlong)iVar7;
        uVar6 = uVar3 & 0xffffffff;
        iVar4 = (int)uVar3;
        *(int *)(param_1 + 0xc4) = iVar4;
      }
      FUN_142cbc0d0(plVar1);
      FUN_142cbc950(plVar1,*(undefined4 *)(param_1 + 0xc4));
      iVar7 = *(int *)((longlong)*(int *)(param_1 + 0xc4) * 0x40 + 0x28 + *plVar1);
      while (iVar7 != -1) {
        lVar2 = *plVar1;
        lVar9 = (longlong)iVar7 * 0x40 + lVar2;
        iVar7 = *(int *)((longlong)*(int *)(lVar9 + 0x30) * 0x40 + 0x34 + lVar2);
        lVar5 = (longlong)*(int *)(lVar9 + 0x2c) * 0x40;
        if (iVar7 < *(int *)(lVar5 + 0x34 + lVar2)) {
          iVar7 = *(int *)(lVar5 + 0x34 + lVar2);
        }
        *(int *)(lVar9 + 0x34) = iVar7 + 1;
        iVar7 = *(int *)(lVar9 + 0x28);
      }
      iVar7 = *(int *)(param_1 + 0xb0);
      iVar4 = *(int *)(param_1 + 0xc4) + 1;
      uVar6 = (longlong)iVar4 / (longlong)iVar7 & 0xffffffff;
      *(int *)(param_1 + 0xc4) = iVar4 % iVar7;
      lVar8 = lVar8 + -1;
    } while (lVar8 != 0);
  }
  return uVar6;
}

