
void FUN_140ca8a30(longlong param_1,int param_2)

{
  longlong lVar1;
  int iVar2;
  
  iVar2 = *(int *)(param_1 + 0x10a8) + -1;
  if (iVar2 < 0) {
    return;
  }
  lVar1 = (longlong)iVar2;
  do {
    if (*(int *)(*(longlong *)(param_1 + 0x10a0) + lVar1 * 4) == param_2) {
      lVar1 = *(longlong *)(param_1 + 0x10a0) + (longlong)iVar2 * 4;
                    // WARNING: Subroutine does not return
      FUN_142efe2b0(lVar1,lVar1 + 4,(longlong)((*(int *)(param_1 + 0x10a8) - iVar2) + -1) << 2);
    }
    iVar2 = iVar2 + -1;
    lVar1 = lVar1 + -1;
  } while (-1 < lVar1);
  return;
}

