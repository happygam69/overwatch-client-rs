
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined2 FUN_142cc3c80(undefined8 param_1)

{
  ulonglong uVar1;
  undefined2 uVar2;
  uint uVar3;
  ulonglong uVar4;
  
  if (_DAT_1442a0bc8 != 0) {
    func_0x000142694c20();
  }
  uVar2 = 0xffff;
  uVar4 = 0;
  do {
    if (*(longlong *)(uVar4 * 8 + _DAT_1442a0bc0) == -0x3bc68fe326813956) {
      uVar1 = func_0x000142cadee0(0x4d0,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
      DmWorldConstruct(uVar1,param_1);
      uVar2 = (undefined2)uVar4;
      *(ulonglong *)(uVar4 * 8 + _DAT_1442a0bc0) = (uVar1 ^ 0x77600ba5adcc265c) + 0x4cd964772bb2a04e
      ;
      *(undefined2 *)(uVar1 + 0x194) = uVar2;
      _DAT_1442a0bd0 = _DAT_1442a0bd0 + 1;
      break;
    }
    uVar3 = (int)uVar4 + 1;
    uVar4 = (ulonglong)uVar3;
  } while ((int)uVar3 < 0x3fff);
  if (_DAT_1442a0bc8 != 0) {
    func_0x000142694c50();
  }
  return uVar2;
}

