
void FUN_140655090(longlong *param_1)

{
  longlong lVar1;
  uint uVar2;
  
  if (*(uint *)((longlong)param_1 + 0x14) < (*(uint *)(param_1 + 3) >> 3) + 8) {
    uVar2 = (*(uint *)(param_1 + 3) >> 3) + 0x107 & 0xffffff00;
    if (*(uint *)((longlong)param_1 + 0x14) == 0) {
      lVar1 = func_0x000141b1ab00(uVar2);
    }
    else {
      lVar1 = func_0x000141bb6760(*param_1,uVar2);
    }
    *param_1 = lVar1;
    *(uint *)((longlong)param_1 + 0x14) = uVar2;
  }
  *(longlong *)((ulonglong)(*(uint *)(param_1 + 3) >> 3) + *param_1) = param_1[1];
  *(int *)(param_1 + 3) = (int)param_1[3] + 0x40;
  *(undefined1 *)(param_1 + 2) = 0;
  param_1[1] = 0;
  return;
}

