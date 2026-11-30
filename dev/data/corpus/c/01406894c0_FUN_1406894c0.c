
void FUN_1406894c0(longlong *param_1)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  
  puVar1 = (undefined8 *)*param_1;
  if (puVar1 == (undefined8 *)0x0) {
    *(undefined4 *)(param_1 + 1) = 0;
    return;
  }
  puVar2 = puVar1 + (longlong)(int)param_1[1] * 6;
  for (; puVar1 != puVar2; puVar1 = puVar1 + 6) {
    (**(code **)*puVar1)(puVar1,0);
  }
  if (*(int *)((longlong)param_1 + 0xc) < 0) {
    *(undefined4 *)(param_1 + 1) = 0;
    return;
  }
  func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
  *(uint *)((longlong)param_1 + 0xc) = *(uint *)((longlong)param_1 + 0xc) & 0x80000000;
  *param_1 = 0;
  *(undefined4 *)(param_1 + 1) = 0;
  return;
}

