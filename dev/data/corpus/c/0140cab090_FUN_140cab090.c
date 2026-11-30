
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

uint * FUN_140cab090(uint *param_1,undefined8 param_2)

{
  uint uVar1;
  uint uVar2;
  
  uVar1 = FUN_1406232f0(param_2,2);
  uVar2 = FUN_141c6a740(param_2);
  uVar1 = uVar2 | (uVar1 | 0xfffffffc) << 0x1d;
  if ((uVar2 & 0x1fffffff) == 0) {
    uVar1 = _DAT_1441880e8;
  }
  *param_1 = uVar1;
  return param_1;
}

