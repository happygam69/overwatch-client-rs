
void FUN_142ced930(undefined8 *param_1,longlong param_2)

{
  if (param_2 == 0) {
    func_0x000142cadf00(param_1[2]);
    func_0x000142cadf00(*param_1);
  }
  else {
    FUN_142cee300(param_2);
    FUN_142cee300(param_2,*param_1);
  }
  *param_1 = 0;
  param_1[2] = 0;
  *(undefined4 *)(param_1 + 1) = 0;
  *(undefined4 *)(param_1 + 3) = 0;
  return;
}

