
void FUN_142cfd140(longlong *param_1)

{
  ulonglong uVar1;
  uint uVar2;
  ulonglong uVar3;
  
  uVar1 = 0;
  uVar3 = uVar1;
  if (0 < (int)param_1[1]) {
    do {
      func_0x000142cadf00(*(undefined8 *)(uVar3 + *param_1));
      uVar2 = (int)uVar1 + 1;
      uVar1 = (ulonglong)uVar2;
      uVar3 = uVar3 + 8;
    } while ((int)uVar2 < (int)param_1[1]);
  }
  func_0x000142cadf00(*param_1);
  *param_1 = 0;
  param_1[1] = 0;
  param_1[2] = 0;
  param_1[3] = 0;
  return;
}

