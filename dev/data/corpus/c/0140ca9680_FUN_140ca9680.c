
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140ca9680(longlong *param_1)

{
  char cVar1;
  int iVar2;
  longlong lVar3;
  
  if ((*(char *)((longlong)param_1 + 0x1a77) == '\0') &&
     (*(char *)((longlong)param_1 + 0x1a7c) != '\0')) {
    lVar3 = FUN_140c9f000(param_1 + 0x21a);
    param_1[0x336] = lVar3;
    *(undefined1 *)((longlong)param_1 + 0x1a77) = 1;
  }
  iVar2 = (**(code **)(*param_1 + 0xa8))(param_1);
  if ((iVar2 != 2) && (cVar1 = FUN_140c9e740(param_1 + 0x21a,param_1 + 0x352), cVar1 == '\0')) {
    param_1[0x352] = _DAT_14328cdc0;
    param_1[0x353] = 0;
    param_1[0x354] = 0x3f80000000000000;
    param_1[0x355] = 0;
    param_1[0x356] = 0;
    param_1[0x357] = 0x3f800000;
    param_1[0x358] = 0;
    param_1[0x359] = 0x3f80000000000000;
  }
  return;
}

