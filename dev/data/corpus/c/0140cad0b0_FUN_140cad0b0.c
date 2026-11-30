
void FUN_140cad0b0(longlong *param_1,int *param_2,longlong param_3,char param_4)

{
  ulonglong uVar1;
  int iVar2;
  undefined4 uVar3;
  uint uVar4;
  uint uVar5;
  undefined4 *puVar6;
  uint uVar7;
  
  if (param_4 == '\0') {
LAB_140cad124:
    puVar6 = (undefined4 *)&DAT_143872cd8;
    uVar5 = 0;
    do {
      uVar4 = *(uint *)((longlong)param_1 + 0x1c);
      uVar3 = *puVar6;
      if (uVar4 < *(uint *)(param_1 + 3)) {
        uVar1 = param_1[1];
        *(uint *)((longlong)param_1 + 0x1c) = uVar4 + 1;
        uVar7 = uVar4 + 1 >> 6;
        if ((uVar4 >> 6 != uVar7) && (uVar7 < *(uint *)(param_1 + 3) + 0x3f >> 6)) {
          param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar7 * 8);
        }
        if ((uVar1 >> ((byte)uVar4 & 0x3f) & 1) != 0) goto LAB_140cad195;
      }
      uVar5 = uVar5 + 1;
      puVar6 = puVar6 + 1;
    } while (uVar5 < 2);
    uVar3 = 0x20;
LAB_140cad195:
    iVar2 = FUN_1406232f0(param_1,uVar3);
    *param_2 = *(int *)(param_3 + 8) - iVar2;
    return;
  }
  uVar5 = *(uint *)((longlong)param_1 + 0x1c);
  if (uVar5 < *(uint *)(param_1 + 3)) {
    uVar1 = param_1[1];
    *(uint *)((longlong)param_1 + 0x1c) = uVar5 + 1;
    uVar4 = uVar5 + 1 >> 6;
    if ((uVar5 >> 6 != uVar4) && (uVar4 < *(uint *)(param_1 + 3) + 0x3f >> 6)) {
      param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar4 * 8);
    }
    if ((uVar1 >> ((byte)uVar5 & 0x3f) & 1) != 0) goto LAB_140cad124;
  }
  *param_2 = *(int *)(param_3 + 8);
  return;
}

