
undefined8 * FUN_142cf2e40(undefined8 *param_1)

{
  undefined8 uVar1;
  
  *param_1 = 0;
  param_1[1] = 0;
  param_1[2] = 0;
  param_1[3] = 0;
  func_0x000140efd3c0(param_1 + 6);
  func_0x000140efd3c0(param_1 + 0xb);
  func_0x000140efd3c0(param_1 + 0x10);
  func_0x000140efd3c0(param_1 + 0x15);
  *param_1 = 0;
  param_1[1] = 0x80;
  func_0x000142cadf00(0);
  uVar1 = func_0x000142cadee0(*(int *)(param_1 + 1) << 2,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  *param_1 = uVar1;
  param_1[2] = 0;
  param_1[3] = 0x80;
  func_0x000142cadf00(0);
  uVar1 = func_0x000142cadee0(*(int *)(param_1 + 3) << 3,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  param_1[2] = uVar1;
  *(undefined4 *)(param_1 + 4) = 0xffffffff;
  *(undefined8 *)((longlong)param_1 + 0x24) = 0;
  func_0x000142cbb700(param_1 + 0x10);
  func_0x000142cbb700(param_1 + 0xb);
  func_0x000142cbb700(param_1 + 6);
  func_0x000142cbb700(param_1 + 0x15);
  *(undefined4 *)(param_1 + 0x1a) = 0;
  return param_1;
}

