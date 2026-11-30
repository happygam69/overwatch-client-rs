
void FUN_140c124d0(longlong param_1,longlong param_2)

{
  longlong *plVar1;
  longlong lVar2;
  uint uVar3;
  char cVar4;
  int iVar5;
  int iVar6;
  longlong lVar7;
  int iVar8;
  ulonglong uVar9;
  int iVar10;
  int iVar11;
  
  iVar6 = *(int *)(param_2 + 0x10);
  plVar1 = (longlong *)(param_1 + 0x18);
  iVar5 = 0;
  if (0 < *(int *)(param_1 + 0x20)) {
    lVar7 = 0;
    do {
      if ((*(int *)(lVar7 + 0x10 + *plVar1) == *(int *)(param_2 + 0x10)) && (iVar6 != 3)) {
        return;
      }
      cVar4 = func_0x000142c90440(*plVar1 + (longlong)iVar5 * 0x18,param_2);
      if (cVar4 != '\0') {
        return;
      }
      iVar5 = iVar5 + 1;
      lVar7 = lVar7 + 0x18;
    } while (iVar5 < *(int *)(param_1 + 0x20));
  }
  iVar6 = 0;
  if (*(int *)(param_1 + 0x20) != 0) {
    lVar2 = *plVar1;
    lVar7 = (longlong)*(int *)(param_1 + 0x20) * 0x18;
    iVar6 = 0;
    if (lVar2 != lVar7 + lVar2) {
      uVar9 = 0;
      lVar7 = lVar7 / 6 + (lVar7 >> 0x3f);
      iVar5 = (int)(lVar7 >> 2) - (int)(lVar7 >> 0x3f);
      iVar11 = iVar5 + -1;
      if (0 < iVar11) {
        iVar10 = iVar11;
        do {
          iVar8 = (int)(iVar10 + (uint)uVar9) >> 1;
          uVar3 = iVar8 + 1;
          if (*(int *)(param_2 + 0x10) <= *(int *)(lVar2 + 0x10 + (longlong)iVar8 * 0x18)) {
            iVar10 = iVar8;
            uVar3 = (uint)uVar9;
          }
          uVar9 = (ulonglong)uVar3;
        } while ((int)uVar3 < iVar10);
        if ((int)uVar3 < 0) goto LAB_140c125fe;
      }
      iVar6 = (int)uVar9;
      if ((iVar11 <= (int)uVar9) &&
         (iVar6 = iVar11, *(int *)(lVar2 + 0x10 + uVar9 * 0x18) < *(int *)(param_2 + 0x10))) {
        iVar6 = iVar5;
      }
    }
  }
LAB_140c125fe:
  FUN_140c120d0(plVar1,iVar6,param_2);
  return;
}

