
undefined8 FUN_141fe82b0(longlong param_1,int param_2,undefined1 param_3,undefined1 param_4)

{
  longlong lVar1;
  uint uVar2;
  ulonglong uVar4;
  ulonglong uVar3;
  
  *(int *)(param_1 + 0x10) = param_2;
  *(undefined1 *)(param_1 + 9) = param_3;
  *(undefined1 *)(param_1 + 8) = param_4;
  uVar3 = 0;
  *(undefined4 *)(param_1 + 0x14) = 0;
  lVar1 = (**(code **)(*(longlong *)(param_1 + 0x20) + 0x30))(param_1 + 0x20,param_2 * 8,1);
  *(longlong *)(param_1 + 0x18) = lVar1;
  if (lVar1 != 0) {
    uVar4 = uVar3;
    if (0 < *(int *)(param_1 + 0x10)) {
      do {
        uVar2 = (int)uVar3 + 1;
        uVar3 = (ulonglong)uVar2;
        *(undefined8 *)(uVar4 + *(longlong *)(param_1 + 0x18)) = 0;
        uVar4 = uVar4 + 8;
      } while ((int)uVar2 < *(int *)(param_1 + 0x10));
    }
    return 1;
  }
  return 0;
}

