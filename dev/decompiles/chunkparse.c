
undefined8
FUN_141b88620(longlong *param_1,ulonglong param_2,ulonglong param_3,undefined8 param_4,
             undefined8 param_5)

{
  uint uVar1;
  undefined8 uVar2;
  ulonglong uVar3;
  undefined8 local_res10;
  
  uVar3 = (param_3 & 0xffffffff) + param_2;
  while( true ) {
    if (uVar3 <= param_2) {
      return 0;
    }
    if (*(short *)(param_2 + 0xc) != -0x39a4) {
      return 5;
    }
    local_res10 = 0;
    uVar2 = (**(code **)(*param_1 + 0x10))(param_1,param_2,&local_res10,param_4,param_5);
    if ((int)uVar2 != 0) {
      return uVar2;
    }
    uVar1 = *(uint *)(param_2 + 8);
    if ((*(uint *)(param_2 + 4) != uVar1) &&
       (uVar2 = FUN_141b88620(param_1,(ulonglong)uVar1 + 0x10 + param_2,
                              *(uint *)(param_2 + 4) - uVar1,param_2,local_res10), (int)uVar2 != 0))
    break;
    param_2 = param_2 + 0x10 + (ulonglong)*(uint *)(param_2 + 4);
  }
  return uVar2;
}

