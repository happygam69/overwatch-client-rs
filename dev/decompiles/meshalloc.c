
undefined8 FUN_141b88550(longlong *param_1,int *param_2,uint param_3)

{
  uint uVar1;
  undefined8 uVar2;
  
  if ((param_2 == (int *)0x0) || (*param_2 != -0xedcba91)) {
    uVar2 = 4;
  }
  else {
    uVar1 = param_2[2];
    if (uVar1 == 0) {
      return 1;
    }
    if (param_3 < uVar1) {
      return 2;
    }
    uVar2 = FUN_141b88620(param_1,param_2 + 4,uVar1,0,0);
    if ((int)uVar2 == 0) {
                    // WARNING: Could not recover jumptable at 0x000141b885b1. Too many branches
                    // WARNING: Treating indirect jump as call
      uVar2 = (**(code **)(*param_1 + 0x18))(param_1);
      return uVar2;
    }
  }
  return uVar2;
}

