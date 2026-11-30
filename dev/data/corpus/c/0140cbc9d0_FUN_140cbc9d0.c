
void FUN_140cbc9d0(longlong param_1)

{
  uint uVar1;
  longlong lVar2;
  char cVar3;
  longlong lVar4;
  int iVar5;
  undefined8 *puVar6;
  longlong lVar7;
  undefined8 *puVar8;
  int iVar9;
  
  iVar5 = 0;
  iVar9 = 0;
  if (0 < *(int *)(param_1 + 0x698)) {
    lVar7 = 0;
    do {
      lVar2 = *(longlong *)(param_1 + 0x690);
      if ((*(uint *)(lVar7 + 0x1c + lVar2) <= *(uint *)(param_1 + 0xe4)) &&
         (*(uint *)(param_1 + 0xe4) < *(uint *)(lVar7 + 0x20 + lVar2))) {
        FUN_140ee7980(*(undefined8 *)(lVar7 + 0x28 + lVar2),param_1 + 0x10d0);
        (**(code **)(**(longlong **)(lVar7 + 0x28 + lVar2) + 0x10))();
      }
      if (*(uint *)(lVar7 + 0x20 + lVar2) <= *(uint *)(param_1 + 0xe4)) {
        FUN_140ee77c0(*(undefined8 *)(lVar7 + 0x28 + lVar2),param_1 + 0x10d0);
        (**(code **)(**(longlong **)(lVar7 + 0x28 + lVar2) + 0x18))();
      }
      iVar9 = iVar9 + 1;
      lVar7 = lVar7 + 0x30;
    } while (iVar9 < *(int *)(param_1 + 0x698));
  }
  puVar8 = *(undefined8 **)(param_1 + 0xf0);
  puVar6 = puVar8 + (longlong)*(int *)(param_1 + 0xf8) * 6;
  for (; puVar8 != puVar6; puVar8 = puVar8 + 6) {
    (**(code **)*puVar8)(puVar8,0);
  }
  *(undefined4 *)(param_1 + 0xf8) = 0;
  uVar1 = *(uint *)(param_1 + 0xe4);
  if (0 < *(int *)(param_1 + 0x698)) {
    do {
      lVar7 = (longlong)iVar5 * 0x30 + *(longlong *)(param_1 + 0x690);
      if ((*(uint *)(lVar7 + 0x1c) <= uVar1) && (uVar1 < *(uint *)(lVar7 + 0x20))) {
        if (lVar7 == 0) {
          return;
        }
        do {
          if ((*(int *)(param_1 + 0xf8) + 1 <= *(int *)(param_1 + 0xfc) * 2 >> 1) ||
             (cVar3 = FUN_140cc1d00((longlong *)(param_1 + 0xf0)), cVar3 != '\0')) {
            lVar4 = (longlong)*(int *)(param_1 + 0xf8);
            lVar2 = *(longlong *)(param_1 + 0xf0);
            *(undefined ***)(lVar2 + lVar4 * 0x30) = &PTR_FUN_143110100;
            *(undefined4 *)(lVar2 + 8 + lVar4 * 0x30) = *(undefined4 *)(lVar7 + 8);
            *(undefined8 *)(lVar2 + 0x10 + lVar4 * 0x30) = *(undefined8 *)(lVar7 + 0x10);
            *(undefined4 *)(lVar2 + 0x18 + lVar4 * 0x30) = *(undefined4 *)(lVar7 + 0x18);
            *(undefined4 *)(lVar2 + 0x1c + lVar4 * 0x30) = *(undefined4 *)(lVar7 + 0x1c);
            *(undefined4 *)(lVar2 + 0x20 + lVar4 * 0x30) = *(undefined4 *)(lVar7 + 0x20);
            *(undefined ***)(lVar2 + lVar4 * 0x30) = &PTR_FUN_143110110;
            *(undefined8 *)(lVar2 + 0x28 + lVar4 * 0x30) = *(undefined8 *)(lVar7 + 0x28);
            *(int *)(param_1 + 0xf8) = *(int *)(param_1 + 0xf8) + 1;
          }
          iVar5 = iVar5 + 1;
          if (*(int *)(param_1 + 0x698) <= iVar5) {
            return;
          }
          while ((lVar7 = (longlong)iVar5 * 0x30 + *(longlong *)(param_1 + 0x690),
                 uVar1 < *(uint *)(lVar7 + 0x1c) || (*(uint *)(lVar7 + 0x20) <= uVar1))) {
            iVar5 = iVar5 + 1;
            if (*(int *)(param_1 + 0x698) <= iVar5) {
              return;
            }
          }
        } while (lVar7 != 0);
        return;
      }
      iVar5 = iVar5 + 1;
    } while (iVar5 < *(int *)(param_1 + 0x698));
  }
  return;
}

