
void FUN_140653ed0(longlong param_1,longlong param_2,longlong *param_3)

{
  ulonglong uVar1;
  uint uVar2;
  longlong lVar3;
  uint uVar4;
  
  FUN_140654e20(param_1 + -0x28,*(undefined8 *)(param_2 + 0x10),param_3,
                *(undefined4 *)(param_2 + 0x24),*(undefined4 *)(param_2 + 0x20),param_2 + 0x38,0,
                *(undefined4 *)(param_2 + 0x20),*(undefined4 *)(param_2 + 0x24),param_2);
  uVar2 = *(uint *)((longlong)param_3 + 0x1c);
  if (uVar2 < *(uint *)(param_3 + 3)) {
    uVar1 = param_3[1];
    *(uint *)((longlong)param_3 + 0x1c) = uVar2 + 1;
    uVar4 = uVar2 + 1 >> 6;
    if ((uVar2 >> 6 != uVar4) && (uVar4 < *(uint *)(param_3 + 3) + 0x3f >> 6)) {
      param_3[1] = *(longlong *)(*param_3 + (ulonglong)uVar4 * 8);
    }
    if ((uVar1 >> ((byte)uVar2 & 0x3f) & 1) != 0) {
      uVar2 = FUN_1406232f0(param_3,0x10);
      lVar3 = FUN_140c5bd70(*(undefined8 *)(param_2 + 0x40));
      if ((lVar3 != 0) && (*(int *)(lVar3 + 0x138) == *(int *)(param_1 + 0x3c))) {
        *(double *)(param_1 + 0x48) = (double)uVar2 * 0.001;
      }
    }
  }
  return;
}

