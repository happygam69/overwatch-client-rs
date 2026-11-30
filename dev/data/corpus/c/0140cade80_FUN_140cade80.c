
void FUN_140cade80(longlong *param_1,undefined4 *param_2,undefined8 *param_3,uint param_4,
                  char param_5)

{
  uint uVar1;
  ulonglong uVar2;
  uint uVar3;
  
  if (param_5 == '\0') {
LAB_140cadefc:
    if ((param_4 & 0x70) != 0) {
      uVar1 = *(uint *)((longlong)param_1 + 0x1c);
      if (uVar1 < *(uint *)(param_1 + 3)) {
        uVar2 = param_1[1];
        *(uint *)((longlong)param_1 + 0x1c) = uVar1 + 1;
        uVar3 = uVar1 + 1 >> 6;
        if ((uVar1 >> 6 != uVar3) && (uVar3 < *(uint *)(param_1 + 3) + 0x3f >> 6)) {
          param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar3 * 8);
        }
        if ((uVar2 >> ((byte)uVar1 & 0x3f) & 1) != 0) {
          if ((param_4 & 0x10) != 0) {
            FUN_140cadba0(param_1,*param_2,param_3,param_4 & 3,1);
            *(undefined8 *)((longlong)param_3 + 4) = 0;
            return;
          }
          if ((param_4 & 0x20) != 0) {
            FUN_140cadba0(param_1,param_2[1],(undefined4 *)((longlong)param_3 + 4),param_4 & 5,1);
            *(undefined4 *)param_3 = 0;
            *(undefined4 *)(param_3 + 1) = 0;
            return;
          }
          if ((param_4 & 0x40) != 0) {
            FUN_140cadba0(param_1,param_2[2],param_3 + 1,param_4 & 9,1);
            *param_3 = 0;
            return;
          }
        }
      }
    }
    FUN_140cadba0(param_1,*param_2,param_3,param_4 & 3,1);
    FUN_140cadba0(param_1,param_2[1],(undefined4 *)((longlong)param_3 + 4),param_4 & 5,1);
    FUN_140cadba0(param_1,param_2[2],param_3 + 1,param_4 & 9,1);
    return;
  }
  uVar1 = *(uint *)((longlong)param_1 + 0x1c);
  if (uVar1 < *(uint *)(param_1 + 3)) {
    uVar2 = param_1[1];
    *(uint *)((longlong)param_1 + 0x1c) = uVar1 + 1;
    uVar3 = uVar1 + 1 >> 6;
    if ((uVar1 >> 6 != uVar3) && (uVar3 < *(uint *)(param_1 + 3) + 0x3f >> 6)) {
      param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar3 * 8);
    }
    if ((uVar2 >> ((byte)uVar1 & 0x3f) & 1) != 0) goto LAB_140cadefc;
  }
  *(undefined4 *)param_3 = *param_2;
  *(undefined4 *)((longlong)param_3 + 4) = param_2[1];
  *(undefined4 *)(param_3 + 1) = param_2[2];
  return;
}

