
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140184aa0(void)

{
  uint uVar1;
  ulonglong uVar2;
  
  uVar2 = 0;
  if (DAT_1438b5eeb != '\0') {
    if ((_DAT_1438b5ee8 & 0xffffff) != 0) {
      do {
        uVar1 = (uint)uVar2 + 1;
        (&DAT_1438b5eec)[uVar2] = (&DAT_1438b5eec)[uVar2] ^ (&DAT_1438b5ee0)[(uint)uVar2 & 7];
        uVar2 = (ulonglong)uVar1;
      } while (uVar1 < (_DAT_1438b5ee8 & 0xffffff));
    }
    _DAT_1438b5ee8 = _DAT_1438b5ee8 & 0xffffff;
  }
  RegisterComponentTypeDescriptor
            (&DAT_143d046b0,&DAT_1438b5eec,0x4b093107,0,0x18,8,0,0,0,FUN_1411358f0,&LAB_140fd9670,
             &LAB_14064fec0,&LAB_140aa6750,&SUB_14064feb0,0,0,FUN_141134770,&DAT_143d04610);
  return;
}

