
undefined8 * FUN_140652550(undefined8 *param_1,undefined8 param_2)

{
  byte bVar1;
  
  func_0x000141c578c0();
  param_1[2] = param_2;
  *param_1 = &PTR_LAB_142f87978;
  param_1[3] = 0;
  param_1[4] = 0;
  bVar1 = func_0x0001409cf4c0();
  param_1[5] = ((ulonglong)bVar1 + 1) * 0x10;
  *(byte *)(param_1 + 6) = bVar1;
  return param_1;
}

