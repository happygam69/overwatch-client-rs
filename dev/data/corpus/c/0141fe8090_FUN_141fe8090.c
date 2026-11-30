
longlong FUN_141fe8090(longlong param_1,ulonglong param_2)

{
  if (*(longlong *)(param_1 + 0x78) != 0) {
    (**(code **)(*(longlong *)(param_1 + 0x60) + 8))(param_1 + 0x60);
    *(undefined8 *)(param_1 + 0x78) = 0;
  }
  *(undefined4 *)(param_1 + 0x70) = 0;
  if ((*(longlong *)(param_1 + 0x40) != 0) && (-1 < *(int *)(param_1 + 0x4c))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)(param_1 + 0x4c) = *(uint *)(param_1 + 0x4c) & 0x80000000;
    *(undefined8 *)(param_1 + 0x40) = 0;
  }
  *(undefined4 *)(param_1 + 0x48) = 0;
  (**(code **)(*(longlong *)(param_1 + 0x90) + 0x10))(param_1 + 0x90);
  FUN_141c7f3a0(param_1 + 0x90);
  *(undefined ***)(param_1 + 0x60) = &PTR_FUN_142f7d720;
  if ((*(longlong *)(param_1 + 0x50) != 0) && (-1 < *(int *)(param_1 + 0x5c))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)(param_1 + 0x5c) = *(uint *)(param_1 + 0x5c) & 0x80000000;
    *(undefined8 *)(param_1 + 0x50) = 0;
  }
  *(undefined4 *)(param_1 + 0x58) = 0;
  if ((*(longlong *)(param_1 + 0x40) != 0) && (-1 < *(int *)(param_1 + 0x4c))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)(param_1 + 0x4c) = *(uint *)(param_1 + 0x4c) & 0x80000000;
    *(undefined8 *)(param_1 + 0x40) = 0;
  }
  *(undefined4 *)(param_1 + 0x48) = 0;
  if ((*(longlong *)(param_1 + 0x10) != 0) && (-1 < *(int *)(param_1 + 0x1c))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)(param_1 + 0x1c) = *(uint *)(param_1 + 0x1c) & 0x80000000;
    *(undefined8 *)(param_1 + 0x10) = 0;
  }
  *(undefined4 *)(param_1 + 0x18) = 0;
  if ((param_2 & 1) != 0) {
    func_0x000141baff90(param_1,0x270);
  }
  return param_1;
}

