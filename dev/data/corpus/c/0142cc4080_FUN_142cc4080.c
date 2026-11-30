
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc4080(ushort param_1)

{
  longlong lVar1;
  
  if (_DAT_1442a0bc8 != 0) {
    func_0x000142694c20();
  }
  if (param_1 < 0x3fff) {
    lVar1 = (ulonglong)param_1 * 8;
    if (*(longlong *)(lVar1 + _DAT_1442a0bc0) != -0x3bc68fe326813956) {
      FUN_142cc04f0(*(longlong *)(lVar1 + _DAT_1442a0bc0) + 0xb3269b88d44d5fb2U ^ 0x77600ba5adcc265c
                   );
      func_0x000142cadf00(*(longlong *)(lVar1 + _DAT_1442a0bc0) + 0xb3269b88d44d5fb2U ^
                          0x77600ba5adcc265c);
      *(undefined8 *)(lVar1 + _DAT_1442a0bc0) = 0xc439701cd97ec6aa;
      _DAT_1442a0bd0 = _DAT_1442a0bd0 + -1;
      if (_DAT_1442a0bc8 != 0) {
        func_0x000142694c50();
      }
    }
  }
  return;
}

