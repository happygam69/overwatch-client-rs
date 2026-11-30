
// Builds the mover command flags from the body state and the movement gate

void BuildMoverPhysicsCommand(longlong param_1,undefined4 *param_2)

{
  int *piVar1;
  int iVar2;
  char cVar3;
  byte bVar4;
  ushort uVar5;
  ushort uVar6;
  ushort uVar7;
  undefined2 uVar8;
  
  uVar7 = 0x10;
  uVar8 = 8;
  if (*(char *)(param_1 + 0x1a7b) == '\0') {
    if (*(char *)(param_1 + 0x1a75) == '\0') {
      if (*(int *)(param_1 + 0x1a60) != 0) {
        if (*(int *)(param_1 + 0x1a60) == 1) {
          uVar8 = 0x10;
        }
        else {
          uVar8 = 0x18;
        }
      }
    }
    else {
      uVar8 = 2;
    }
  }
  else {
    uVar8 = 0x18;
  }
  cVar3 = FUN_140ca7d80(param_1);
  if (cVar3 == '\0') {
    *param_2 = 0;
    goto LAB_140cb75e9;
  }
  bVar4 = *(char *)(param_1 + 0x1a79) + 0x59U ^ 0x71;
  if (((byte)(bVar4 + 0x14) >> 1 == 0 && (bVar4 & 1) == 0) || (*(char *)(param_1 + 0x652) == '\0'))
  {
    *(undefined2 *)param_2 = uVar8;
    *(undefined2 *)((longlong)param_2 + 2) = 0x10a1;
    goto LAB_140cb75e9;
  }
  uVar6 = 0x14a1;
  *(undefined2 *)param_2 = uVar8;
  *(undefined2 *)((longlong)param_2 + 2) = 0x14a1;
  piVar1 = (int *)(param_1 + 0x1a60);
  if ((*(char *)(param_1 + 0x1a75) == '\0') || (*piVar1 == 4)) {
    uVar6 = 0x14b9;
    *(undefined2 *)((longlong)param_2 + 2) = 0x14b9;
  }
  bVar4 = (*(byte *)(param_1 + 0x1a7a) >> 1 | *(byte *)(param_1 + 0x1a7a) << 7) + 0x4d;
  if ((byte)(bVar4 >> 7 | bVar4 * '\x02') == 0xc5) {
    if (*piVar1 == 0) {
      uVar5 = 0xfff7;
    }
    else {
      if (*piVar1 != 1) goto LAB_140cb75b9;
      uVar5 = 0xffef;
    }
    uVar6 = uVar6 & uVar5;
    *(ushort *)((longlong)param_2 + 2) = uVar6;
  }
LAB_140cb75b9:
  if ((*(char *)(param_1 + 0x1a7f) == '\0') && ((iVar2 = *piVar1, iVar2 == 0 || (iVar2 == 1)))) {
    if (iVar2 == 0) {
      uVar7 = 8;
    }
    *(ushort *)((longlong)param_2 + 2) = ~uVar7 & uVar6;
  }
LAB_140cb75e9:
  *(undefined2 *)(param_2 + 1) = *(undefined2 *)(param_1 + 0x23c);
  return;
}

