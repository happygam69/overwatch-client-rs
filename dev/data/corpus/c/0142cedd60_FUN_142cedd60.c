
undefined8 * FUN_142cedd60(undefined8 *param_1)

{
  undefined8 uVar1;
  
  *(undefined4 *)((longlong)param_1 + 0xc) = 0x80;
  *(undefined4 *)(param_1 + 1) = 0;
  uVar1 = func_0x000142cadee0(0x800,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  *param_1 = uVar1;
  FUN_142efe950(uVar1,0,(longlong)*(int *)((longlong)param_1 + 0xc) << 4);
  param_1[2] = 0;
  param_1[3] = 0;
  param_1[4] = 0;
  param_1[5] = 0;
  param_1[6] = 0;
  param_1[7] = 0;
  param_1[8] = 0;
  param_1[9] = 0;
  param_1[10] = 0;
  param_1[0xb] = 0;
  param_1[0xc] = 0;
  param_1[0xd] = 0;
  param_1[0xe] = 0;
  param_1[0xf] = 0;
  param_1[0x10] = 0;
  return param_1;
}

