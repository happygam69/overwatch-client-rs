
void FUN_140caebb0(longlong param_1,int param_2)

{
  undefined8 *puVar1;
  longlong lVar2;
  undefined8 uVar3;
  int iVar4;
  longlong lVar5;
  int iVar6;
  
  iVar6 = *(int *)(param_1 + 0x4c8);
  iVar4 = 0;
  if (0 < iVar6) {
    lVar5 = 0;
    do {
      lVar2 = *(longlong *)(param_1 + 0x4c0);
      if (*(int *)(lVar5 + 8 + lVar2) == param_2) {
        if (iVar4 != iVar6 + -1) {
          puVar1 = (undefined8 *)(lVar2 + -0x10 + (longlong)iVar6 * 0x10);
          uVar3 = puVar1[1];
          *(undefined8 *)(lVar5 + lVar2) = *puVar1;
          ((undefined8 *)(lVar5 + lVar2))[1] = uVar3;
        }
        *(int *)(param_1 + 0x4c8) = *(int *)(param_1 + 0x4c8) + -1;
        iVar4 = iVar4 + -1;
        iVar6 = *(int *)(param_1 + 0x4c8);
        lVar5 = lVar5 + -0x10;
      }
      iVar4 = iVar4 + 1;
      lVar5 = lVar5 + 0x10;
    } while (iVar4 < iVar6);
  }
  return;
}

