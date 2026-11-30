
undefined8 FUN_140cacaf0(undefined8 param_1,ulonglong param_2,int param_3)

{
  undefined8 uVar1;
  
  func_0x000141bb8e80();
  uVar1 = func_0x000140cacb70(param_2 >> 0x10 & 0xffff);
  FUN_141bb96d0(param_1,"%s-%03d",uVar1,param_2 & 0xffff);
  if (param_3 != 0) {
    FUN_141bb9730(param_1,".%03d",param_3);
  }
  return param_1;
}

