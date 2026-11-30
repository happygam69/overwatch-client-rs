
longlong FUN_1406895d0(longlong param_1,ulonglong param_2)

{
  FUN_1406894c0(param_1 + 0x17d0);
  FUN_1406894c0(param_1 + 0x1700);
  *(undefined ***)(param_1 + 0x1660) = &PTR_FUN_142f88c70;
  *(undefined4 *)(param_1 + 0x1640) = 0;
  if ((*(longlong *)(param_1 + 0x1398) != 0) && (-1 < *(int *)(param_1 + 0x13a4))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)(param_1 + 0x13a4) = *(uint *)(param_1 + 0x13a4) & 0x80000000;
    *(undefined8 *)(param_1 + 0x1398) = 0;
  }
  *(undefined4 *)(param_1 + 0x13a0) = 0;
  if ((*(longlong *)(param_1 + 0x12b0) != 0) && (-1 < *(int *)(param_1 + 0x12bc))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)(param_1 + 0x12bc) = *(uint *)(param_1 + 0x12bc) & 0x80000000;
    *(undefined8 *)(param_1 + 0x12b0) = 0;
  }
  *(undefined4 *)(param_1 + 0x12b8) = 0;
  func_0x000140ce7f70(param_1 + 0xdf0);
  FUN_140689560(param_1 + 0x970);
  FUN_140689560(param_1 + 0x4f0);
  FUN_140689560(param_1 + 0x70);
  FUN_140547b30(param_1);
  if ((param_2 & 1) != 0) {
    func_0x000141baff90(param_1,0x18a0);
  }
  return param_1;
}

