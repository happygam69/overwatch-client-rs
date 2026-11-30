
ulonglong FUN_142cf32d0(longlong param_1,uint param_2)

{
  ulonglong uVar1;
  uint local_res10 [6];
  
  local_res10[0] = param_2;
  uVar1 = FUN_142cbbea0(param_1 + ((ulonglong)(param_2 & 3) * 5 + 6) * 8,(int)param_2 >> 2);
  if ((char)uVar1 != '\0') {
    FUN_14213bf40(param_1,local_res10);
    uVar1 = uVar1 & 0xff;
  }
  return uVar1;
}

