
undefined8 FUN_141feafa0(longlong param_1,undefined8 *param_2)

{
  uint uVar1;
  uint uVar2;
  longlong lVar3;
  undefined8 uVar4;
  undefined8 *puVar5;
  undefined8 *puVar6;
  uint uVar7;
  undefined8 *puVar9;
  undefined8 *puVar8;
  
  puVar8 = (undefined8 *)0x0;
  uVar7 = 0;
  uVar2 = 0;
  if (*(int *)(param_1 + 0x10) != 0) {
    uVar2 = *(int *)(param_1 + 0x10) - 1U & *(uint *)(param_2 + 2);
  }
  puVar6 = *(undefined8 **)((longlong)(int)uVar2 * 8 + *(longlong *)(param_1 + 0x18));
  if (puVar6 == (undefined8 *)0x0) {
    *param_2 = 0;
  }
  else {
    puVar9 = puVar8;
    do {
      puVar5 = puVar6;
      uVar7 = (uint)puVar8;
      if (puVar5[3] == param_2[3]) goto LAB_141feb174;
      puVar6 = puVar5;
      if ((longlong)puVar5[2] < (longlong)param_2[2]) break;
      uVar7 = uVar7 + 1;
      puVar8 = (undefined8 *)(ulonglong)uVar7;
      puVar6 = (undefined8 *)*puVar5;
      puVar9 = puVar5;
    } while (puVar6 != (undefined8 *)0x0);
    *param_2 = puVar6;
    if (puVar9 != (undefined8 *)0x0) {
      *puVar9 = param_2;
      goto LAB_141feaffe;
    }
  }
  *(undefined8 **)((longlong)(int)uVar2 * 8 + *(longlong *)(param_1 + 0x18)) = param_2;
LAB_141feaffe:
  uVar2 = *(int *)(param_1 + 0x14) + 1;
  *(uint *)(param_1 + 0x14) = uVar2;
  if (((*(char *)(param_1 + 9) == '\0') || (uVar1 = *(uint *)(param_1 + 0x10), 0x3fdb < (int)uVar1))
     || ((uVar7 < *(byte *)(param_1 + 8) && (uVar2 / uVar1 < (uint)*(byte *)(param_1 + 8))))) {
    uVar4 = 1;
  }
  else {
    lVar3 = (**(code **)(*(longlong *)(param_1 + 0x20) + 0x30))(param_1 + 0x20,uVar1 << 4,1);
    if (lVar3 != 0) {
                    // WARNING: Subroutine does not return
      FUN_141c23430(lVar3,uVar1 << 4);
    }
LAB_141feb174:
    uVar4 = 0;
  }
  return uVar4;
}

