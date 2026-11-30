
void FUN_142cc1540(longlong param_1,longlong param_2,undefined8 param_3,ulonglong *param_4)

{
  undefined8 uVar1;
  longlong local_38;
  ulonglong local_30;
  undefined8 local_28;
  undefined8 local_20;
  undefined8 uStack_18;
  longlong local_10;
  
  *(undefined4 *)(param_2 + 0x10c) = 0;
  if (*(int *)(param_2 + 0x108) < 0) {
    *(undefined4 *)(param_2 + 0x108) = 0;
    if (*(longlong *)(param_2 + 0x100) != param_2) {
      func_0x000142cadf00();
    }
    uVar1 = func_0x000142cadee0(*(int *)(param_2 + 0x108) << 3,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00)
    ;
    *(undefined8 *)(param_2 + 0x100) = uVar1;
  }
  local_30 = *param_4;
  local_28 = 0;
  local_20 = 0;
  uStack_18 = 0;
  local_38 = param_1;
  local_10 = param_2;
  FUN_142cbd210(param_1 + 0x1b0,&local_38,param_3,local_30 >> 0x30);
  return;
}

