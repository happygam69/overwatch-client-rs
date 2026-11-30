
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_1402dc890(void)

{
  uint uVar1;
  ulonglong uVar2;
  
  uVar2 = 0;
  if (DAT_1438eebf3 != '\0') {
    if ((_DAT_1438eebf0 & 0xffffff) != 0) {
      do {
        uVar1 = (uint)uVar2 + 1;
        (&DAT_1438eebf4)[uVar2] = (&DAT_1438eebf4)[uVar2] ^ (&DAT_1438eebe8)[(uint)uVar2 & 7];
        uVar2 = (ulonglong)uVar1;
      } while (uVar1 < (_DAT_1438eebf0 & 0xffffff));
    }
    _DAT_1438eebf0 = _DAT_1438eebf0 & 0xffffff;
  }
  RegisterComponentTypeDescriptor
            (&DAT_143e79eb0,&DAT_1438eebf4,0x3c14f504,0,0x68,8,0,0,0,FUN_141342bb0,&LAB_140f7b210,
             FUN_140548f80,FUN_14053a070,FUN_140548d00,0,0,&LAB_141342890,&DAT_143e79e10);
  return;
}

