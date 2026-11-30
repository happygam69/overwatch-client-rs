
ulonglong FUN_142ceee80(ulonglong *param_1,ulonglong *param_2)

{
  ulonglong uVar1;
  
  uVar1 = FUN_142ceca80(*param_1,*param_2);
  if ((int)uVar1 == 1) {
    return uVar1;
  }
  if ((int)uVar1 == -1) {
    return uVar1 & 0xffffffffffffff00;
  }
  return CONCAT71((int7)(*param_2 >> 8),*param_1 < *param_2);
}

