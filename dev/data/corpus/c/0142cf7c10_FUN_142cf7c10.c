
void FUN_142cf7c10(longlong *param_1)

{
  longlong lVar1;
  longlong lVar2;
  
  lVar1 = *param_1;
  lVar2 = lVar1 + 0x90;
  FUN_142d1a1b0(param_1 + 1,lVar2);
  FUN_142cee300(lVar2,param_1[0x17]);
  FUN_142cee300(lVar2,param_1[0x16]);
  FUN_142cee300(lVar2,param_1[0x15]);
  lVar2 = (longlong)*(int *)(lVar1 + 0xb0) * 0x10 + *(longlong *)(lVar1 + 0xa8);
  if (*(char *)(lVar2 + -4) != '\0') {
    func_0x000142cadf00(param_1[0x12]);
    *(int *)(lVar1 + 0x9c) = *(int *)(lVar1 + 0x9c) - *(int *)(lVar2 + -8);
    *(int *)(lVar1 + 0xb0) = *(int *)(lVar1 + 0xb0) + -1;
    return;
  }
  *(int *)(lVar1 + 0x98) = *(int *)(lVar1 + 0x98) - *(int *)(lVar2 + -8);
  *(int *)(lVar1 + 0x9c) = *(int *)(lVar1 + 0x9c) - *(int *)(lVar2 + -8);
  *(int *)(lVar1 + 0xb0) = *(int *)(lVar1 + 0xb0) + -1;
  return;
}

