
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_14068a480(void)

{
  uint uVar1;
  uint uVar2;
  undefined1 auStack_28 [32];
  
  if (DAT_143b87f51 != '\0') {
    return 1;
  }
  if (DAT_1438546eb != '\0') {
    uVar1 = 0;
    if ((_DAT_1438546e8 & 0xffffff) != 0) {
      do {
        uVar2 = uVar1 + 1;
        (&DAT_1438546ec)[uVar1] =
             (&DAT_1438546ec)[uVar1] ^ *(byte *)((ulonglong)(uVar1 & 7) + 0x1438546e0);
        uVar1 = uVar2;
      } while (uVar2 < (_DAT_1438546e8 & 0xffffff));
    }
    _DAT_1438546e8 = _DAT_1438546e8 & 0xffffff;
  }
                    // WARNING: Subroutine does not return
  FUN_141bb8d40(auStack_28,&DAT_1438546ec);
}

