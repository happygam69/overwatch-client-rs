
void FUN_140ca8e70(longlong param_1,int param_2)

{
  longlong *plVar1;
  longlong lVar2;
  int iVar3;
  int *piVar4;
  
  iVar3 = *(int *)(param_1 + 0x10a8) + -1;
  if (-1 < iVar3) {
    lVar2 = (longlong)iVar3;
    do {
      if (*(int *)(*(longlong *)(param_1 + 0x10a0) + lVar2 * 4) == param_2) {
        lVar2 = *(longlong *)(param_1 + 0x10a0) + (longlong)iVar3 * 4;
                    // WARNING: Subroutine does not return
        FUN_142efe2b0(lVar2,lVar2 + 4,(longlong)((*(int *)(param_1 + 0x10a8) - iVar3) + -1) << 2);
      }
      iVar3 = iVar3 + -1;
      lVar2 = lVar2 + -1;
    } while (-1 < lVar2);
  }
  iVar3 = *(int *)(param_1 + 0x10b8) + -1;
  if (iVar3 < 0) {
    return;
  }
  lVar2 = (longlong)iVar3;
  piVar4 = (int *)(*(longlong *)(param_1 + 0x10b0) + (lVar2 * 3 + 1) * 8);
  do {
    if (*piVar4 == param_2) {
      lVar2 = (longlong)iVar3 * 0x18;
      plVar1 = *(longlong **)(lVar2 + *(longlong *)(param_1 + 0x10b0));
      if (plVar1 != (longlong *)0x0) {
        if ((*(byte *)(plVar1 + 3) & 1) != 0) {
          if (*plVar1 != 0) {
            func_0x000141baff90();
            *plVar1 = 0;
          }
          if (plVar1[1] != 0) {
            func_0x000141baff90();
            plVar1[1] = 0;
          }
        }
        func_0x000141baff90(plVar1,0x20);
        *(undefined8 *)(lVar2 + *(longlong *)(param_1 + 0x10b0)) = 0;
      }
      lVar2 = *(longlong *)(param_1 + 0x10b0) + lVar2;
                    // WARNING: Subroutine does not return
      FUN_142efe2b0(lVar2,lVar2 + 0x18,(longlong)((*(int *)(param_1 + 0x10b8) - iVar3) + -1) * 0x18)
      ;
    }
    iVar3 = iVar3 + -1;
    piVar4 = piVar4 + -6;
    lVar2 = lVar2 + -1;
  } while (-1 < lVar2);
  return;
}

