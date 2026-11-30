
int * FUN_140cab0f0(int *param_1,longlong *param_2,int param_3)

{
  uint uVar1;
  ulonglong uVar2;
  int iVar3;
  uint uVar4;
  
  uVar1 = *(uint *)((longlong)param_2 + 0x1c);
  if (uVar1 < *(uint *)(param_2 + 3)) {
    uVar2 = param_2[1];
    *(uint *)((longlong)param_2 + 0x1c) = uVar1 + 1;
    uVar4 = uVar1 + 1 >> 6;
    if ((uVar1 >> 6 != uVar4) && (uVar4 < *(uint *)(param_2 + 3) + 0x3f >> 6)) {
      param_2[1] = *(longlong *)(*param_2 + (ulonglong)uVar4 * 8);
    }
    if ((uVar2 >> ((byte)uVar1 & 0x3f) & 1) != 0) {
      *param_1 = param_3 + 1;
      return param_1;
    }
  }
  iVar3 = FUN_141c6a800(param_2);
  *param_1 = iVar3 + param_3;
  return param_1;
}

