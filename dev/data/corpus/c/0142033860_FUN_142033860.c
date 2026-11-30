
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142033860(longlong param_1)

{
  int iVar1;
  uint uVar2;
  ulonglong uVar3;
  ulonglong uVar4;
  
  if (*(int *)(param_1 + 0x73c) != _DAT_1441407d8) {
    iVar1 = *(int *)(param_1 + 0x540);
    if (iVar1 != 0) {
      do {
        func_0x000141c232f0(*(undefined8 *)(param_1 + 0x580),*(undefined8 *)(param_1 + 0x538),
                            iVar1 * 8);
        iVar1 = *(int *)(param_1 + 0x540);
        *(int *)(param_1 + 0x590) = iVar1;
        *(undefined4 *)(param_1 + 0x540) = 0;
        uVar3 = 0;
        uVar4 = 0;
        if (0 < iVar1) {
          do {
            if (*(longlong *)(uVar4 + *(longlong *)(param_1 + 0x580)) != 0) {
              func_0x000142005ea0();
            }
            uVar2 = (int)uVar3 + 1;
            uVar3 = (ulonglong)uVar2;
            uVar4 = uVar4 + 8;
          } while ((int)uVar2 < *(int *)(param_1 + 0x590));
        }
        *(undefined4 *)(param_1 + 0x590) = 0;
        iVar1 = *(int *)(param_1 + 0x540);
      } while (iVar1 != 0);
    }
    *(int *)(param_1 + 0x544) = *(int *)(param_1 + 0x544) + 1;
    FUN_142040100(param_1,0,1);
    *(int *)(param_1 + 0x73c) = _DAT_1441407d8;
    *(undefined1 *)(param_1 + 0x710) = 1;
  }
  return;
}

