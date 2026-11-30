
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140652280(undefined8 param_1,undefined8 *param_2)

{
  longlong lVar1;
  byte *pbVar2;
  ulonglong uVar3;
  undefined1 local_res10 [24];
  
  if (0x10 < *(uint *)((longlong)param_2 + 0x14)) {
    param_2 = (undefined8 *)*param_2;
  }
  FUN_140584710(_DAT_143b7f410,0x240000000000ad5,0xa400000000005ff,param_2);
  lVar1 = _DAT_143b7f410;
  pbVar2 = (byte *)func_0x0001407b11b0(local_res10);
  uVar3 = *(longlong *)(lVar1 + 0x160) + 0x3fa981c8e7192fa6;
  uVar3 = (uVar3 >> 0x1f | uVar3 << 0x21) ^ 0x8784b4333a580288;
  func_0x000140bf0a20(*(undefined8 *)
                       ((uVar3 >> 0x29 | uVar3 << 0x17) + 0x37a9e6a2eedd5214 +
                       (ulonglong)*pbVar2 * 8),0x22);
  return;
}

