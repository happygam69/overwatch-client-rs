
void FUN_142ceee30(undefined8 param_1,undefined8 *param_2)

{
  if (param_2 != (undefined8 *)0x0) {
    FUN_142ceee30(param_1,param_2[1]);
    FUN_142ceee30(param_1,param_2[2]);
    *param_2 = 0;
    param_2[1] = 0;
    param_2[2] = 0;
    *(undefined4 *)(param_2 + 3) = 0;
  }
  return;
}

