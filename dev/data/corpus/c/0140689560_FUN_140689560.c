
void FUN_140689560(longlong param_1)

{
  FUN_140620ee0(param_1 + 0x1b0);
  if ((*(longlong *)(param_1 + 0x168) != 0) && (-1 < *(int *)(param_1 + 0x174))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)(param_1 + 0x174) = *(uint *)(param_1 + 0x174) & 0x80000000;
    *(undefined8 *)(param_1 + 0x168) = 0;
    *(undefined4 *)(param_1 + 0x170) = 0;
    return;
  }
  *(undefined4 *)(param_1 + 0x170) = 0;
  return;
}

