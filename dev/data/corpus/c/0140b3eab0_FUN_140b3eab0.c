
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140b3eab0(longlong param_1)

{
  longlong lVar1;
  byte *pbVar2;
  ulonglong uVar3;
  undefined1 auStackX_8 [8];
  
  lVar1 = _DAT_143b7f410;
  if (((*(longlong *)(param_1 + 0x1c8) != _DAT_143b83da8) ||
      (*(longlong *)(param_1 + 0x1c0) != _DAT_143b83da0)) &&
     (pbVar2 = (byte *)func_0x0001407ebef0(auStackX_8),
     uVar3 = *(longlong *)(lVar1 + 0x160) + 0x3fa981c8e7192fa6,
     uVar3 = (uVar3 >> 0x1f | uVar3 << 0x21) ^ 0x8784b4333a580288,
     *(longlong *)((uVar3 >> 0x29 | uVar3 << 0x17) + 0x37a9e6a2eedd5214 + (ulonglong)*pbVar2 * 8) !=
     0)) {
    FUN_140b47d80(param_1 + 0x1d8,0);
    if (*(longlong *)(_DAT_143b796a8 + 0x40) != 0) {
      func_0x0001406ab390();
    }
                    // WARNING: Subroutine does not return
    GetPlayerComponentByIndex(param_1);
  }
  return;
}

