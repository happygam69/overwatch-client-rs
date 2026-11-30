
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_141febd70(undefined8 *param_1)

{
  undefined8 *puVar1;
  bool bVar2;
  
  param_1[2] = 0;
  param_1[3] = 0;
  *(undefined4 *)(param_1 + 4) = 0;
  param_1[5] = 0;
  param_1[6] = 0;
  LOCK();
  bVar2 = _DAT_1441b979c == 0;
  if (bVar2) {
    _DAT_1441b979c = 0x400;
  }
  UNLOCK();
  if (!bVar2) {
    FUN_141c5c3d0(&DAT_1441b979c);
  }
  puVar1 = param_1;
  if (_DAT_1441b97a0 != (undefined8 *)0x0) {
    *_DAT_1441b97a0 = param_1;
    puVar1 = _DAT_1441b97a8;
  }
  _DAT_1441b97a8 = puVar1;
  param_1[1] = _DAT_1441b97a0;
  *param_1 = 0;
  _DAT_1441b97b0 = _DAT_1441b97b0 + 1;
  _DAT_1441b97a0 = param_1;
  LOCK();
  _DAT_1441b979c = 0;
  UNLOCK();
  return;
}

