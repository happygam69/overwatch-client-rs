
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_141febcb0(void)

{
  undefined8 *puVar1;
  bool bVar2;
  
  LOCK();
  bVar2 = _DAT_1441b9798 == 0;
  if (bVar2) {
    _DAT_1441b9798 = 0x400;
  }
  UNLOCK();
  if (!bVar2) {
    FUN_141c5c3d0(&DAT_1441b9798);
  }
  puVar1 = _DAT_1441b9780;
  if (_DAT_1441b9780 == (undefined8 *)0x0) {
    LOCK();
    UNLOCK();
  }
  else {
    _DAT_1441b9780 = (undefined8 *)_DAT_1441b9780[1];
    if (_DAT_1441b9780 == (undefined8 *)0x0) {
      _DAT_1441b9788 = 0;
    }
    else {
      *_DAT_1441b9780 = 0;
    }
    _DAT_1441b9790 = _DAT_1441b9790 + -1;
    LOCK();
    _DAT_1441b9798 = 0;
    UNLOCK();
    if (puVar1 != (undefined8 *)0x0) {
      puVar1[2] = 0;
      puVar1[3] = 0;
      *(undefined4 *)(puVar1 + 4) = 0;
      *(undefined1 *)((longlong)puVar1 + 0x24) = 0;
                    // WARNING: Subroutine does not return
      FUN_141c23430(puVar1 + 5,0x18);
    }
  }
  _DAT_1441b9798 = 0;
                    // WARNING: Subroutine does not return
  FUN_141baff30(0x40,0);
}

