// FUN_14031dce0 undefined FUN_14031dce0(void)
// size 263
// callers: []
// callees: [{"name": "RegisterComponentTypeDescriptor", "address": "1421cd360"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_14031dce0(void)

{
  uint uVar1;
  ulonglong uVar2;
  
  uVar2 = 0;
  if (DAT_14390acdb != '\0') {
    if ((_DAT_14390acd8 & 0xffffff) != 0) {
      do {
        uVar1 = (uint)uVar2 + 1;
        (&DAT_14390acdc)[uVar2] = (&DAT_14390acdc)[uVar2] ^ (&DAT_14390acd0)[(uint)uVar2 & 7];
        uVar2 = (ulonglong)uVar1;
      } while (uVar1 < (_DAT_14390acd8 & 0xffffff));
    }
    _DAT_14390acd8 = _DAT_14390acd8 & 0xffffff;
  }
  RegisterComponentTypeDescriptor
            (&DAT_143ee80a0,&DAT_14390acdc,0x4bea69f1,0,0x10,8,0,0,0x250246d12be9b257,FUN_141461580,
             &LAB_14145af90,&LAB_141466da0,FUN_14053a070,FUN_140548d00,0,0,&LAB_14145eb00,
             &DAT_143ee8000);
  return;
}

