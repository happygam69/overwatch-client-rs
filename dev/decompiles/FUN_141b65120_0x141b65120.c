
undefined8 * FUN_141b65120(undefined8 *param_1)

{
  *param_1 = 0;
  param_1[1] = 0;
  param_1[2] = 0;
  *(undefined4 *)(param_1 + 3) = 0;
  FUN_141c23430((longlong)param_1 + 0x1c,0x14);
  *(undefined2 *)((longlong)param_1 + 0x1c) = 0xffff;
  *(undefined4 *)(param_1 + 6) = 0;
  param_1[10] = 0;
  *(undefined8 *)((longlong)param_1 + 0x5c) = 0;
  *(undefined4 *)((longlong)param_1 + 100) = 0;
  *(undefined1 *)((longlong)param_1 + 0x6a) = 0;
  *(undefined8 *)((longlong)param_1 + 0x34) = 0x100;
  *(undefined4 *)((longlong)param_1 + 0x3c) = 0xffff0000;
  param_1[8] = 0x7f7fffff;
  param_1[9] = 0xffffffffffffffff;
  *(undefined4 *)(param_1 + 0xb) = 0xffffffff;
  *(undefined2 *)(param_1 + 0xd) = 1;
  return param_1;
}

