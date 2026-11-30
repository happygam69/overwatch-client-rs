// FUN_14209a9e0 undefined FUN_14209a9e0(void)
// size 230
// callers: []
// callees: []


undefined8 * FUN_14209a9e0(undefined8 *param_1,uint param_2)

{
  if ((param_1[8] != 0) && (-1 < *(int *)((longlong)param_1 + 0x4c))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)param_1 + 0x4c) = *(uint *)((longlong)param_1 + 0x4c) & 0x80000000;
    param_1[8] = 0;
  }
  *(undefined4 *)(param_1 + 9) = 0;
  if ((param_1[6] != 0) && (-1 < *(int *)((longlong)param_1 + 0x3c))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)param_1 + 0x3c) = *(uint *)((longlong)param_1 + 0x3c) & 0x80000000;
    param_1[6] = 0;
  }
  *(undefined4 *)(param_1 + 7) = 0;
  if ((param_1[4] != 0) && (-1 < *(int *)((longlong)param_1 + 0x2c))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)param_1 + 0x2c) = *(uint *)((longlong)param_1 + 0x2c) & 0x80000000;
    param_1[4] = 0;
  }
  *(undefined4 *)(param_1 + 5) = 0;
  if ((param_1[2] != 0) && (-1 < *(int *)((longlong)param_1 + 0x1c))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)param_1 + 0x1c) = *(uint *)((longlong)param_1 + 0x1c) & 0x80000000;
    param_1[2] = 0;
  }
  *(undefined4 *)(param_1 + 3) = 0;
  *param_1 = &PTR_FUN_143367560;
  if ((param_2 & 1) != 0) {
    func_0x000141baff90(param_1,0x3160);
  }
  return param_1;
}

