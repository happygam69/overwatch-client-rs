
void FUN_142cee200(undefined8 *param_1,undefined4 param_2)

{
  undefined8 uVar1;
  
  uVar1 = func_0x000142cadee0(param_2,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  *param_1 = uVar1;
  *(undefined4 *)((longlong)param_1 + 0x24) = 0x40;
  uVar1 = func_0x000142cadee0(0x400,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  param_1[3] = uVar1;
  *(undefined4 *)((longlong)param_1 + 0x14) = param_2;
  param_1[1] = 0;
  *(undefined4 *)(param_1 + 2) = 0;
  *(undefined4 *)(param_1 + 4) = 0;
  return;
}

