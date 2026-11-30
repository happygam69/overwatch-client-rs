
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_141feb9e0(undefined8 param_1,longlong param_2)

{
  uint uVar1;
  uint uVar2;
  ulonglong uVar3;
  
  uVar2 = *(uint *)(param_2 + 0x50);
  if ((uVar2 & 0xffffff) != 0x747267) {
    if (DAT_143a7eedb != '\0') {
      uVar3 = 0;
      if ((_DAT_143a7eed8 & 0xffffff) != 0) {
        do {
          (&DAT_143a7eedc)[uVar3] =
               (&DAT_143a7eedc)[uVar3] ^ *(byte *)((ulonglong)((uint)uVar3 & 7) + 0x143a7eed0);
          uVar1 = (uint)uVar3 + 1;
          uVar3 = (ulonglong)uVar1;
        } while (uVar1 < (_DAT_143a7eed8 & 0xffffff));
      }
      _DAT_143a7eed8 = _DAT_143a7eed8 & 0xffffff;
    }
    FUN_141fe2e70(&DAT_143a7eedc,uVar2);
    return 5;
  }
  if (uVar2 >> 0x18 == 0xe) {
    func_0x000141c6b880();
    return 0;
  }
  if (DAT_143a7ef0b != '\0') {
    uVar3 = 0;
    if ((_DAT_143a7ef08 & 0xffffff) != 0) {
      do {
        (&DAT_143a7ef0c)[uVar3] =
             (&DAT_143a7ef0c)[uVar3] ^ *(byte *)((ulonglong)((uint)uVar3 & 7) + 0x143a7ef00);
        uVar2 = (uint)uVar3 + 1;
        uVar3 = (ulonglong)uVar2;
      } while (uVar2 < (_DAT_143a7ef08 & 0xffffff));
    }
    _DAT_143a7ef08 = _DAT_143a7ef08 & 0xffffff;
  }
  FUN_141fe2e70(&DAT_143a7ef0c);
  return 5;
}

