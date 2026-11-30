
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140402690(void)

{
  uint uVar1;
  ulonglong uVar2;
  
  uVar2 = 0;
  if (DAT_143962df3 != '\0') {
    if ((_DAT_143962df0 & 0xffffff) != 0) {
      do {
        uVar1 = (uint)uVar2 + 1;
        (&DAT_143962df4)[uVar2] = (&DAT_143962df4)[uVar2] ^ (&DAT_143962de8)[(uint)uVar2 & 7];
        uVar2 = (ulonglong)uVar1;
      } while (uVar1 < (_DAT_143962df0 & 0xffffff));
    }
    _DAT_143962df0 = _DAT_143962df0 & 0xffffff;
  }
  RegisterComponentTypeDescriptor
            (&DAT_14404ef60,&DAT_143962df4,0x91428992,0,0xf0,8,0,0,0x2cfabf7924bc00a5,FUN_1417afc20,
             &DAT_1417ade10,FUN_1417b0250,&DAT_14176b3c0,&DAT_14174a2e0,0,0,FUN_1417aefa0,
             &DAT_14404eec0);
  return;
}

