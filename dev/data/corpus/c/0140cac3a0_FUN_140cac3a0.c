
undefined8 FUN_140cac3a0(longlong param_1,longlong param_2,undefined8 param_3,char param_4)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined8 *puVar4;
  uint uVar5;
  undefined8 *puVar6;
  undefined8 local_48;
  undefined8 uStack_40;
  undefined8 local_38;
  undefined8 uStack_30;
  
  iVar3 = *(int *)(param_1 + 0x414);
  if (0 < iVar3) {
    puVar6 = (undefined8 *)0x0;
    puVar4 = puVar6;
    do {
      iVar2 = (int)puVar4;
      iVar1 = *(int *)(param_1 + 0x410) - iVar2;
      if (iVar1 < 0) {
        puVar4 = puVar6;
        if (*(int *)(param_1 + 0x400) <= iVar3) {
          iVar1 = iVar1 + *(int *)(param_1 + 0x400);
          goto LAB_140cac3fc;
        }
      }
      else {
LAB_140cac3fc:
        puVar4 = (undefined8 *)((longlong)iVar1 * 0x10 + param_1);
      }
      if (*(uint *)(puVar4 + 1) <= *(uint *)(param_2 + 8)) {
        puVar4 = puVar6;
        if (*(int *)(param_1 + 0x12034) != 0) {
          iVar3 = *(int *)(param_1 + 0x12030) - iVar2;
          if (iVar3 < 0) {
            if (*(int *)(param_1 + 0x12034) < *(int *)(param_1 + 0x12020)) goto LAB_140cac475;
            iVar3 = iVar3 + *(int *)(param_1 + 0x12020);
          }
          puVar4 = (undefined8 *)((longlong)iVar3 * 0x470 + 0x420 + param_1);
        }
LAB_140cac475:
        if (puVar4 == (undefined8 *)0x0) {
          return 6;
        }
        FUN_140652e70(puVar4,param_2);
        if (param_4 < '\0') {
          *(uint *)(puVar4 + 0x8c) = *(uint *)(puVar4 + 0x8c) | 7;
        }
        puVar4 = puVar6;
        if (*(int *)(param_1 + 0x414) != 0) {
          iVar2 = *(int *)(param_1 + 0x410) - iVar2;
          if (iVar2 < 0) {
            if (*(int *)(param_1 + 0x414) < *(int *)(param_1 + 0x400)) goto LAB_140cac4c4;
            iVar2 = iVar2 + *(int *)(param_1 + 0x400);
          }
          puVar4 = (undefined8 *)((longlong)iVar2 * 0x10 + param_1);
        }
LAB_140cac4c4:
        *puVar4 = param_3;
        if (*(int *)(param_1 + 0x12c40) < 1) {
          return 0;
        }
        goto LAB_140cac4d4;
      }
      puVar4 = (undefined8 *)(ulonglong)(iVar2 + 1U);
    } while ((int)(iVar2 + 1U) < iVar3);
  }
  return 6;
LAB_140cac4d4:
  if (*(int *)(param_1 + 0x12c54) != 0) {
    iVar3 = *(int *)(param_1 + 0x12c50) - (int)puVar6;
    if (iVar3 < 0) {
      if (*(int *)(param_1 + 0x12c54) < *(int *)(param_1 + 0x12c40)) goto LAB_140cac51a;
      iVar3 = iVar3 + *(int *)(param_1 + 0x12c40);
    }
    puVar4 = (undefined8 *)((longlong)iVar3 * 0x30 + 0x12040 + param_1);
    if ((puVar4 != (undefined8 *)0x0) &&
       (iVar3 = func_0x000140c71750((int)puVar4[4]), iVar3 == *(int *)(param_2 + 8))) {
      FUN_140c9a180(param_2,&local_48);
      *puVar4 = local_38;
      puVar4[1] = uStack_30;
      puVar4[2] = local_48;
      puVar4[3] = uStack_40;
      puVar4[4] = param_3;
      *(undefined4 *)(puVar4 + 5) = *(undefined4 *)(param_2 + 0xc);
      return 0;
    }
  }
LAB_140cac51a:
  uVar5 = (int)puVar6 + 1;
  puVar6 = (undefined8 *)(ulonglong)uVar5;
  if (*(int *)(param_1 + 0x12c40) <= (int)uVar5) {
    return 0;
  }
  goto LAB_140cac4d4;
}

