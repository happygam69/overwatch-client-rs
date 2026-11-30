
void FUN_142cc09b0(longlong param_1,int param_2)

{
  if (param_2 != -1) {
    FUN_142cc53a0(*(longlong *)(param_1 + 0x348) + (longlong)param_2 * 0x58,param_1);
    *(undefined4 *)(*(longlong *)(param_1 + 0x348) + 0xc + (longlong)param_2 * 0x58) =
         *(undefined4 *)(param_1 + 0x35c);
    *(int *)(param_1 + 0x350) = *(int *)(param_1 + 0x350) + -1;
    *(int *)(param_1 + 0x35c) = param_2;
  }
  return;
}

