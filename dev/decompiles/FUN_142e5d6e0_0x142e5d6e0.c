
void FUN_142e5d6e0(longlong *param_1)

{
  longlong lVar1;
  longlong lVar2;
  
  lVar1 = *param_1;
  lVar2 = param_1[1] * 0x240 + lVar1;
  for (; lVar1 != lVar2; lVar1 = lVar1 + 0x240) {
    if (-1 < *(longlong *)(lVar1 + 0x238)) {
      thunk_FUN_141baff90(*(undefined8 *)(lVar1 + 0x228));
      *(undefined8 *)(lVar1 + 0x228) = 0;
    }
    if (-1 < *(longlong *)(lVar1 + 0x200)) {
      thunk_FUN_141baff90(*(undefined8 *)(lVar1 + 0x1f0));
    }
    FUN_142e5da20(lVar1 + 0xf8);
    FUN_142e5da20(lVar1);
  }
  if (-1 < param_1[2]) {
    thunk_FUN_141baff90(*param_1);
    *param_1 = 0;
  }
  return;
}

