
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_1402dc790(void)

{
  uint uVar1;
  ulonglong uVar2;
  
  uVar2 = 0;
  if (DAT_1438eeb93 != '\0') {
    if ((_DAT_1438eeb90 & 0xffffff) != 0) {
      do {
        uVar1 = (uint)uVar2 + 1;
        (&DAT_1438eeb94)[uVar2] = (&DAT_1438eeb94)[uVar2] ^ (&DAT_1438eeb88)[(uint)uVar2 & 7];
        uVar2 = (ulonglong)uVar1;
      } while (uVar1 < (_DAT_1438eeb90 & 0xffffff));
    }
    _DAT_1438eeb90 = _DAT_1438eeb90 & 0xffffff;
  }
  RegisterComponentTypeDescriptor
            (&DAT_143e79bf0,&DAT_1438eeb94,0xd1dc7c55,0,0x58,8,0,0,0,FUN_141342b60,&LAB_140f7b210,
             FUN_140548f80,FUN_14053a070,FUN_140548d00,0,0,&LAB_141342860,&DAT_143e79b50);
  return;
}

