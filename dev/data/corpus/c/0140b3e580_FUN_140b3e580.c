
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_140b3e580(void)

{
  uint uVar1;
  ulonglong uVar2;
  
  FUN_1406a9f80(*(undefined8 *)(_DAT_143b796a8 + 0x40));
  if (DAT_14386a583 != '\0') {
    uVar2 = 0;
    if ((_DAT_14386a580 & 0xffffff) != 0) {
      do {
        uVar1 = (uint)uVar2 + 1;
        (&DAT_14386a584)[uVar2] = (&DAT_14386a584)[uVar2] ^ (&DAT_14386a578)[(uint)uVar2 & 7];
        uVar2 = (ulonglong)uVar1;
      } while (uVar1 < (_DAT_14386a580 & 0xffffff));
    }
    _DAT_14386a580 = _DAT_14386a580 & 0xffffff;
  }
  FUN_140550b30(_DAT_143b796a8,5,&DAT_14386a584,0);
  return 1;
}

