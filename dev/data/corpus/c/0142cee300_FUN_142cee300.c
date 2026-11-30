
void FUN_142cee300(longlong param_1,undefined8 param_2)

{
  longlong lVar1;
  
  lVar1 = (longlong)*(int *)(param_1 + 0x20) * 0x10 + *(longlong *)(param_1 + 0x18);
  if (*(char *)(lVar1 + -4) != '\0') {
    func_0x000142cadf00(param_2);
    *(int *)(param_1 + 0xc) = *(int *)(param_1 + 0xc) - *(int *)(lVar1 + -8);
    *(int *)(param_1 + 0x20) = *(int *)(param_1 + 0x20) + -1;
    return;
  }
  *(int *)(param_1 + 8) = *(int *)(param_1 + 8) - *(int *)(lVar1 + -8);
  *(int *)(param_1 + 0xc) = *(int *)(param_1 + 0xc) - *(int *)(lVar1 + -8);
  *(int *)(param_1 + 0x20) = *(int *)(param_1 + 0x20) + -1;
  return;
}

