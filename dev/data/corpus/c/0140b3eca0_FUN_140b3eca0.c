
longlong FUN_140b3eca0(longlong param_1,uint param_2)

{
  if ((*(longlong *)(param_1 + 0x1d8) != 0) && (-1 < *(int *)(param_1 + 0x1e4))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)(param_1 + 0x1e4) = *(uint *)(param_1 + 0x1e4) & 0x80000000;
    *(undefined8 *)(param_1 + 0x1d8) = 0;
  }
  *(undefined4 *)(param_1 + 0x1e0) = 0;
  FUN_14214b800(param_1);
  if ((param_2 & 1) != 0) {
    func_0x000141baff90(param_1,0x208);
  }
  return param_1;
}

