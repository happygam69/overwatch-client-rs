
undefined8 * FUN_140cb0db0(undefined8 *param_1,longlong param_2)

{
  *param_1 = &PTR_FUN_143110100;
  *(undefined4 *)(param_1 + 1) = *(undefined4 *)(param_2 + 8);
  param_1[2] = *(undefined8 *)(param_2 + 0x10);
  *(undefined4 *)(param_1 + 3) = *(undefined4 *)(param_2 + 0x18);
  *(undefined4 *)((longlong)param_1 + 0x1c) = *(undefined4 *)(param_2 + 0x1c);
  *(undefined4 *)(param_1 + 4) = *(undefined4 *)(param_2 + 0x20);
  *param_1 = &PTR_FUN_1431101d8;
  func_0x000140cb0ec0(param_1 + 5,param_2 + 0x28);
  param_1[5] = &PTR_tls_callback_0_143110140;
  *(undefined1 *)(param_1 + 0x2b) = *(undefined1 *)(param_2 + 0x158);
  *(undefined1 *)((longlong)param_1 + 0x159) = *(undefined1 *)(param_2 + 0x159);
  *(undefined4 *)((longlong)param_1 + 0x15c) = *(undefined4 *)(param_2 + 0x15c);
  *(undefined4 *)(param_1 + 0x2c) = *(undefined4 *)(param_2 + 0x160);
  *(undefined4 *)((longlong)param_1 + 0x164) = *(undefined4 *)(param_2 + 0x164);
  *(undefined4 *)(param_1 + 0x2d) = *(undefined4 *)(param_2 + 0x168);
  *(undefined4 *)((longlong)param_1 + 0x16c) = *(undefined4 *)(param_2 + 0x16c);
  *(undefined4 *)(param_1 + 0x2e) = *(undefined4 *)(param_2 + 0x170);
  *(undefined4 *)((longlong)param_1 + 0x174) = *(undefined4 *)(param_2 + 0x174);
  *(undefined4 *)(param_1 + 0x2f) = *(undefined4 *)(param_2 + 0x178);
  *(undefined4 *)((longlong)param_1 + 0x17c) = *(undefined4 *)(param_2 + 0x17c);
  *(undefined4 *)(param_1 + 0x30) = *(undefined4 *)(param_2 + 0x180);
  return param_1;
}

