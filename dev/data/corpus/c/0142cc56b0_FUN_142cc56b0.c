
void FUN_142cc56b0(longlong param_1,longlong param_2,undefined8 param_3,undefined1 param_4)

{
  undefined1 uVar1;
  
  if (*(char *)(param_1 + 0x50) == '\0') {
    uVar1 = FUN_142cfdf50(*(longlong *)(param_2 + 0x360) + (longlong)*(int *)(param_1 + 0x3c) * 0x18
                          ,param_2,param_1,param_3,param_4);
    *(undefined1 *)(param_1 + 0x52) = uVar1;
    return;
  }
  if (*(char *)(param_1 + 0x50) == '\x01') {
    uVar1 = FUN_142cfc490((longlong)*(int *)(param_1 + 0x3c) * 0x40 + *(longlong *)(param_2 + 0x378)
                          ,param_2,param_1,param_3,param_4);
    *(undefined1 *)(param_1 + 0x52) = uVar1;
    return;
  }
  *(undefined1 *)(param_1 + 0x52) = 0;
  return;
}

