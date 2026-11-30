
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_1402dc690(void)

{
  uint uVar1;
  ulonglong uVar2;
  
  uVar2 = 0;
  if (DAT_1438eead3 != '\0') {
    if ((_DAT_1438eead0 & 0xffffff) != 0) {
      do {
        uVar1 = (uint)uVar2 + 1;
        (&DAT_1438eead4)[uVar2] = (&DAT_1438eead4)[uVar2] ^ (&DAT_1438eeac8)[(uint)uVar2 & 7];
        uVar2 = (ulonglong)uVar1;
      } while (uVar1 < (_DAT_1438eead0 & 0xffffff));
    }
    _DAT_1438eead0 = _DAT_1438eead0 & 0xffffff;
  }
  RegisterComponentTypeDescriptor
            (&DAT_143e79a90,&DAT_1438eead4,0x5427adc1,0,0x58,8,0,0,0,FUN_141342c50,&LAB_140f7b210,
             FUN_140548f80,FUN_14053a070,FUN_140548d00,0,0,&LAB_141342830,&DAT_143e799f0);
  return;
}

