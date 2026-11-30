
undefined8 * FUN_140caca70(undefined8 *param_1)

{
  *(undefined4 *)((longlong)param_1 + 0x14) = 1;
  param_1[1] = 0xca3e1a1d3d45d5ca;
  *param_1 = &PTR_FUN_142fe0100;
  FUN_1414f1860(param_1 + 6);
  *(undefined8 *)((longlong)param_1 + 0x24) = 0xffff0000ffffffff;
  *(undefined4 *)(param_1 + 4) = 0;
  return param_1;
}

