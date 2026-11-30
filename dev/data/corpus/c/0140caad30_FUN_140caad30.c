
undefined1 FUN_140caad30(longlong param_1,longlong param_2)

{
  char cVar1;
  undefined8 uVar2;
  longlong lVar3;
  int iVar4;
  int iVar5;
  longlong *plVar6;
  int *piVar7;
  longlong *plVar8;
  longlong *plVar9;
  int *piStack_50;
  undefined8 uStack_48;
  uint uStack_40;
  undefined8 *puStack_38;
  int *piStack_30;
  uint uStack_28;
  
  cVar1 = FUN_141b34740();
  if (cVar1 == '\0') {
    return 0;
  }
  piStack_50 = *(int **)(param_2 + 0x38);
  plVar9 = (longlong *)0x0;
  uStack_48 = 0;
  uStack_40 = 0xffffffff;
  puStack_38 = (undefined8 *)0x0;
  uStack_28 = 0;
  piStack_30 = piStack_50;
  if (*(longlong *)(param_2 + 0x40) == 1) {
    uStack_40 = 0;
    if (0 < piStack_50[4]) {
      plVar6 = plVar9;
      do {
        puStack_38 = *(undefined8 **)(*(longlong *)(piStack_50 + 6) + (longlong)(int)plVar6 * 8);
        if (puStack_38 != (undefined8 *)0x0) {
          uStack_48 = *puStack_38;
          plVar8 = (longlong *)puStack_38[1];
          plVar6 = plVar9;
          piVar7 = piStack_50;
          goto LAB_140caae34;
        }
        uStack_40 = (int)plVar6 + 1;
        plVar6 = (longlong *)(ulonglong)uStack_40;
      } while ((int)uStack_40 < piStack_50[4]);
    }
  }
  else if ((*piStack_50 != 0) &&
          (0 < *(int *)(*(longlong *)(piStack_50 + 2) + -4 + (longlong)*piStack_50 * 4))) {
    lVar3 = *(longlong *)(piStack_50 + 4);
    plVar6 = (longlong *)0x1;
    uStack_28 = 1;
    goto LAB_140caae30;
  }
  return 1;
LAB_140caae34:
  uVar2 = (**(code **)(*plVar8 + 0x28))(plVar8);
  cVar1 = func_0x0001421ce150(uVar2,&DAT_143e4f5f0);
  if ((cVar1 != '\0') && (*(char *)(param_1 + 0x308) == DAT_1441881a0)) {
    *(undefined1 *)(param_1 + 0x308) = 0x18;
    FUN_141c61a80(param_1,0x18);
  }
  uVar2 = (**(code **)(*plVar8 + 0x28))(plVar8);
  cVar1 = func_0x0001421ce150(uVar2,&DAT_143e45e10);
  if (cVar1 == '\0') {
    uVar2 = (**(code **)(*plVar8 + 0x28))(plVar8);
    cVar1 = func_0x0001421ce150(uVar2,&DAT_143e576d0);
    if (cVar1 != '\0') goto LAB_140caae8c;
    uVar2 = (**(code **)(*plVar8 + 0x28))(plVar8);
    cVar1 = func_0x0001421ce150(uVar2,&DAT_143e4fad0);
    if (cVar1 != '\0') {
      cVar1 = (**(code **)(*plVar8 + 0x10))(plVar8,&DAT_143e4fa30);
      if (cVar1 == '\0') {
        plVar8 = plVar9;
      }
      if ((*(char *)((longlong)plVar8 + 0x16a) == '\0') ||
         (*(char *)(param_1 + 0x468) != DAT_1441881a0)) goto LAB_140caaf21;
      *(undefined1 *)(param_1 + 0x468) = 0x23;
      uVar2 = 0x23;
      goto LAB_140caaf19;
    }
  }
  else {
LAB_140caae8c:
    if (*(char *)(param_1 + 0x868) == DAT_1441881a0) {
      *(undefined1 *)(param_1 + 0x868) = 0x43;
      uVar2 = 0x43;
LAB_140caaf19:
      FUN_141c61a80(param_1,uVar2);
    }
  }
LAB_140caaf21:
  if (*(longlong *)(param_2 + 0x40) == 1) {
    lVar3 = func_0x000140caacc0(&piStack_50);
    if (lVar3 == 0) {
      return 1;
    }
    plVar6 = (longlong *)(ulonglong)uStack_28;
LAB_140caae30:
    plVar8 = *(longlong **)(lVar3 + 8);
    piVar7 = piStack_30;
  }
  else {
    if (*piVar7 == 0) {
      iVar4 = 0;
    }
    else {
      iVar4 = *(int *)(*(longlong *)(piVar7 + 2) + -4 + (longlong)*piVar7 * 4);
    }
    iVar5 = (int)plVar6;
    if (iVar4 <= iVar5) {
      return 1;
    }
    uStack_28 = iVar5 + 1;
    plVar6 = (longlong *)(ulonglong)uStack_28;
    plVar8 = *(longlong **)(*(longlong *)(piVar7 + 4) + 8 + (longlong)iVar5 * 0x10);
  }
  goto LAB_140caae34;
}

