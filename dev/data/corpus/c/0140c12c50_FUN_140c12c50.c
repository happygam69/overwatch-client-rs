
undefined8 * FUN_140c12c50(undefined8 *param_1,ulonglong param_2)

{
  *param_1 = &PTR_FUN_1430a3fe0;
  if (-1 < (longlong)param_1[0x16]) {
    func_0x000141b328e0(param_1[0x14]);
    param_1[0x14] = 0;
  }
  if (-1 < (longlong)param_1[0x13]) {
    func_0x000141b328e0(param_1[0x11]);
    param_1[0x11] = 0;
  }
  FUN_14073f3d0(param_1 + 0xb);
  FUN_1407cd540(param_1 + 8);
  FUN_140578be0(param_1);
  if ((param_2 & 1) != 0) {
    func_0x000141baff90(param_1,0xb8);
  }
  return param_1;
}

