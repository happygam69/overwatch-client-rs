
void FUN_140cc2fd0(undefined8 *param_1)

{
  longlong lVar1;
  undefined8 *puVar2;
  
  lVar1 = param_1[2];
  *param_1 = &PTR_LAB_1431108a0;
  if (lVar1 != 0) {
    FUN_142364a70(lVar1);
    func_0x000141baff90(lVar1,0x4b8);
    param_1[2] = 0;
  }
  puVar2 = (undefined8 *)param_1[0x10];
  if (puVar2 != (undefined8 *)0x0) {
    (**(code **)*puVar2)(puVar2,5);
  }
  if ((param_1[4] != 0) && (-1 < *(int *)((longlong)param_1 + 0x2c))) {
    func_0x000140578190(&PTR_PTR_143a01d18);
    *(uint *)((longlong)param_1 + 0x2c) = *(uint *)((longlong)param_1 + 0x2c) & 0x80000000;
    param_1[4] = 0;
  }
  *(undefined4 *)(param_1 + 5) = 0;
  *param_1 = &PTR_LAB_142f7d778;
  return;
}

