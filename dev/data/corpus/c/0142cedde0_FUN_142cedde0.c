
void FUN_142cedde0(longlong *param_1)

{
  int iVar1;
  longlong lVar2;
  
  iVar1 = 0;
  if (0 < (int)param_1[1]) {
    lVar2 = 0;
    do {
      func_0x000142cadf00(*(undefined8 *)(lVar2 + *param_1));
      iVar1 = iVar1 + 1;
      lVar2 = lVar2 + 0x10;
    } while (iVar1 < (int)param_1[1]);
  }
  func_0x000142cadf00(*param_1);
  *param_1 = 0;
  return;
}

