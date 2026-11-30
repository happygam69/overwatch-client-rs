
void FUN_142cee780(undefined8 *param_1,undefined8 *param_2,undefined8 *param_3,code *param_4)

{
  undefined8 uVar1;
  char cVar2;
  
  cVar2 = (*param_4)(param_2,param_1);
  if (cVar2 != '\0') {
    uVar1 = *param_2;
    *param_2 = *param_1;
    *param_1 = uVar1;
  }
  cVar2 = (*param_4)(param_3,param_2);
  if (cVar2 != '\0') {
    uVar1 = *param_3;
    *param_3 = *param_2;
    *param_2 = uVar1;
    cVar2 = (*param_4)(param_2,param_1);
    if (cVar2 != '\0') {
      uVar1 = *param_2;
      *param_2 = *param_1;
      *param_1 = uVar1;
    }
  }
  return;
}

