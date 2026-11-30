
void FUN_142cd4530(longlong param_1,longlong param_2,int param_3)

{
  int iVar1;
  int iVar2;
  longlong lVar3;
  int iVar4;
  
  if (param_3 != -1) {
    if (*(int *)(param_1 + 0x24) != -1) {
      iVar1 = *(int *)(param_1 + 0x24);
      iVar4 = -1;
      do {
        iVar2 = iVar1;
        iVar1 = *(int *)((longlong)iVar2 * 0xc0 + 0x54 + *(longlong *)(param_2 + 0x2b8));
        if (iVar2 == param_3) {
          if (iVar4 == -1) {
            *(int *)(param_1 + 0x24) = iVar1;
          }
          else {
            *(int *)((longlong)iVar4 * 0xc0 + 0x54 + *(longlong *)(param_2 + 0x2b8)) = iVar1;
          }
          break;
        }
        iVar4 = iVar2;
      } while (iVar1 != -1);
    }
    lVar3 = *(longlong *)(param_2 + 0x2b8) + (longlong)param_3 * 0xc0;
    FUN_142cb83e0(lVar3,param_2);
    *(undefined8 *)(lVar3 + 0x50) = 0xffffffffffffffff;
    *(undefined4 *)((longlong)param_3 * 0xc0 + 0xa0 + *(longlong *)(param_2 + 0x2b8)) =
         *(undefined4 *)(param_2 + 0x2cc);
    *(int *)(param_2 + 0x2c0) = *(int *)(param_2 + 0x2c0) + -1;
    *(int *)(param_2 + 0x2cc) = param_3;
  }
  return;
}

