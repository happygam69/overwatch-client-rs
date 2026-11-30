
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_1402dc990(void)

{
  uint uVar1;
  ulonglong uVar2;
  
  uVar2 = 0;
  if (DAT_1438eebab != '\0') {
    if ((_DAT_1438eeba8 & 0xffffff) != 0) {
      do {
        uVar1 = (uint)uVar2 + 1;
        (&DAT_1438eebac)[uVar2] = (&DAT_1438eebac)[uVar2] ^ (&DAT_1438eeba0)[(uint)uVar2 & 7];
        uVar2 = (ulonglong)uVar1;
      } while (uVar1 < (_DAT_1438eeba8 & 0xffffff));
    }
    _DAT_1438eeba8 = _DAT_1438eeba8 & 0xffffff;
  }
  RegisterComponentTypeDescriptor
            (&DAT_143e79d50,&DAT_1438eebac,0xc45de560,0,0x68,8,0,0,0,FUN_141342c00,&LAB_140f7b210,
             FUN_140548f80,FUN_14053a070,FUN_140548d00,0,0,&LAB_1413428c0,&DAT_143e79cb0);
  return;
}

