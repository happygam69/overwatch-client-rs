
undefined8 * FUN_140c123a0(undefined8 *param_1,uint param_2)

{
  *param_1 = &PTR_FUN_1430a3fa0;
  if ((param_1[3] != 0) && (-1 < *(int *)((longlong)param_1 + 0x24))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)param_1 + 0x24) = *(uint *)((longlong)param_1 + 0x24) & 0x80000000;
    param_1[3] = 0;
  }
  *(undefined4 *)(param_1 + 4) = 0;
  FUN_140578be0(param_1);
  if ((param_2 & 1) != 0) {
    func_0x000141baff90(param_1,0x28);
  }
  return param_1;
}

