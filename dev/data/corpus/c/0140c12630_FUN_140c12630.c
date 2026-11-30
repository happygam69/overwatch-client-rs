
void FUN_140c12630(longlong param_1,longlong param_2)

{
  char cVar1;
  int iVar2;
  longlong lVar3;
  longlong lVar4;
  int iVar5;
  longlong lVar6;
  undefined1 auStack_38 [32];
  
  iVar2 = *(int *)(param_2 + 0x10);
  iVar5 = 0;
  if (0 < *(int *)(param_1 + 0x20)) {
    lVar3 = 0;
    do {
      if (((*(int *)(lVar3 + 0x10 + *(longlong *)(param_1 + 0x18)) == *(int *)(param_2 + 0x10)) &&
          (iVar2 != 3)) ||
         (cVar1 = func_0x000142c90440(*(longlong *)(param_1 + 0x18) + (longlong)iVar5 * 0x18,param_2
                                     ), cVar1 != '\0')) {
        func_0x000142c5b9e0(auStack_38,*(longlong *)(param_1 + 0x18) + (longlong)iVar5 * 0x18);
        lVar4 = (longlong)iVar5 * 0x18 + *(longlong *)(param_1 + 0x18);
        iVar2 = (*(int *)(param_1 + 0x20) - iVar5) + -1;
        lVar3 = lVar4 + 0x18;
        lVar6 = (longlong)iVar2;
        if ((lVar4 != lVar3) && (iVar2 != 0)) {
          do {
            func_0x000142c85940(lVar4,lVar3);
            lVar6 = lVar6 + -1;
            lVar4 = lVar4 + 0x18;
            lVar3 = lVar3 + 0x18;
          } while (lVar6 != 0);
        }
        *(int *)(param_1 + 0x20) = *(int *)(param_1 + 0x20) + -1;
        return;
      }
      iVar5 = iVar5 + 1;
      lVar3 = lVar3 + 0x18;
    } while (iVar5 < *(int *)(param_1 + 0x20));
  }
  return;
}

