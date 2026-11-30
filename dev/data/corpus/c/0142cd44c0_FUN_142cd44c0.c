
void FUN_142cd44c0(longlong param_1,longlong param_2)

{
  int iVar1;
  
  iVar1 = *(int *)(param_1 + 0x24);
  if (iVar1 == -1) {
    *(undefined4 *)(param_1 + 0x24) = 0xffffffff;
    return;
  }
  do {
    iVar1 = *(int *)((longlong)iVar1 * 0xc0 + 0x54 + *(longlong *)(param_2 + 0x2b8));
    FUN_142cd4530(param_1,param_2);
  } while (iVar1 != -1);
  *(undefined4 *)(param_1 + 0x24) = 0xffffffff;
  return;
}

