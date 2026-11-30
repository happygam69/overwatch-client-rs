
undefined8 FUN_140cacbf0(undefined8 param_1,ulonglong param_2,undefined4 param_3,char *param_4)

{
  undefined8 uVar1;
  
  func_0x000141bb8e80();
  uVar1 = func_0x000140cacb70(param_2 >> 0x10 & 0xffff);
  FUN_141bb96d0(param_1,"%s-%03d.%03d",uVar1,param_2 & 0xffff,param_3);
  if ((param_4 != (char *)0x0) && (*param_4 != '\0')) {
    FUN_141bb9730(param_1," (%s)",param_4);
  }
  return param_1;
}

