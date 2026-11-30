
void FUN_141b88df0(undefined8 *param_1,longlong param_2,undefined8 param_3,undefined8 param_4)

{
  undefined8 uVar1;
  
  if (*(int *)(param_1 + 1) == 0) {
    *(undefined8 *)(param_2 + 0x28) = 0;
    return;
  }
  uVar1 = FUN_1421d88c0(param_4,*param_1,*(int *)(param_1 + 1),0);
  *(undefined8 *)(param_2 + 0x28) = uVar1;
  return;
}

