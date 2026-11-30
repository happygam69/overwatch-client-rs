
undefined8 FUN_140cab5f0(longlong param_1,longlong param_2,double param_3,byte param_4)

{
  undefined8 *puVar1;
  int iVar2;
  longlong lVar3;
  double *pdVar4;
  int iVar5;
  double *pdVar6;
  undefined8 local_48;
  undefined8 uStack_40;
  undefined8 local_38;
  undefined8 uStack_30;
  
  pdVar6 = (double *)0x0;
  iVar5 = 0;
  if (*(int *)(param_1 + 0x414) < 1) goto LAB_140cab739;
  iVar2 = *(int *)(param_1 + 0x410);
  if (iVar2 < 0) {
    pdVar4 = pdVar6;
    if (*(int *)(param_1 + 0x400) <= *(int *)(param_1 + 0x414)) {
      iVar2 = iVar2 + *(int *)(param_1 + 0x400);
      goto LAB_140cab64d;
    }
  }
  else {
LAB_140cab64d:
    pdVar4 = (double *)((longlong)iVar2 * 0x10 + param_1);
  }
  if (((*(uint *)(param_2 + 8) <= *(uint *)(pdVar4 + 1)) && (*(char *)(param_1 + 0x12c68) != '\0'))
     && (iVar2 = FUN_140cac3a0(param_1,param_2), iVar2 == 0)) {
    return 0;
  }
  if (*(uint *)(pdVar4 + 1) == *(uint *)(param_2 + 8)) {
    if (*(int *)(param_1 + 0x12034) != 0) {
      pdVar6 = (double *)((longlong)*(int *)(param_1 + 0x12030) * 0x470 + param_1 + 0x420);
    }
    if (*(uint *)(param_2 + 0xc) < *(uint *)((longlong)pdVar6 + 0xc)) {
      return 3;
    }
    if (*(char *)((longlong)pdVar6 + 0x41) != '\0') {
      return 7;
    }
    FUN_140652e70(pdVar6,param_2);
    *(undefined1 *)((longlong)pdVar6 + 0x41) = 0;
    if (-1 < (char)param_4) {
      return 0;
    }
    *(uint *)(pdVar6 + 0x8c) = *(uint *)(pdVar6 + 0x8c) | 7;
    return 0;
  }
  if (*(uint *)(param_2 + 8) <= *(uint *)(pdVar4 + 1)) {
    return 2;
  }
  if (param_3 < *pdVar4 || param_3 == *pdVar4) {
    return 4;
  }
  if (*(int *)(param_1 + 0x12034) != 0) {
    pdVar6 = (double *)((longlong)*(int *)(param_1 + 0x12030) * 0x470 + param_1 + 0x420);
  }
  if (*(uint *)(param_2 + 0xc) < *(uint *)((longlong)pdVar6 + 0xc)) {
    return 3;
  }
LAB_140cab739:
  if ((param_4 & 0x20) == 0) {
    if (*(int *)(param_1 + 0x414) < *(int *)(param_1 + 0x400)) {
      *(int *)(param_1 + 0x414) = *(int *)(param_1 + 0x414) + 1;
    }
    *(int *)(param_1 + 0x410) = *(int *)(param_1 + 0x410) + 1;
    iVar2 = *(int *)(param_1 + 0x410);
    if (*(int *)(param_1 + 0x400) <= *(int *)(param_1 + 0x410)) {
      *(undefined4 *)(param_1 + 0x410) = 0;
      iVar2 = iVar5;
    }
    *(double *)(param_1 + (longlong)iVar2 * 0x10) = param_3;
    *(undefined4 *)(param_1 + 8 + (longlong)iVar2 * 0x10) = *(undefined4 *)(param_2 + 8);
    if (*(int *)(param_1 + 0x12034) < *(int *)(param_1 + 0x12020)) {
      *(int *)(param_1 + 0x12034) = *(int *)(param_1 + 0x12034) + 1;
    }
    *(int *)(param_1 + 0x12030) = *(int *)(param_1 + 0x12030) + 1;
    iVar2 = *(int *)(param_1 + 0x12030);
    if (*(int *)(param_1 + 0x12020) <= *(int *)(param_1 + 0x12030)) {
      *(undefined4 *)(param_1 + 0x12030) = 0;
      iVar2 = iVar5;
    }
    FUN_140652e70(param_1 + 0x420 + (longlong)iVar2 * 0x470,param_2);
    *(undefined1 *)((longlong)iVar2 * 0x470 + 0x461 + param_1) = 0;
  }
  if (*(int *)(param_1 + 0x12c54) < *(int *)(param_1 + 0x12c40)) {
    *(int *)(param_1 + 0x12c54) = *(int *)(param_1 + 0x12c54) + 1;
  }
  *(int *)(param_1 + 0x12c50) = *(int *)(param_1 + 0x12c50) + 1;
  iVar2 = *(int *)(param_1 + 0x12c50);
  if (*(int *)(param_1 + 0x12c40) <= *(int *)(param_1 + 0x12c50)) {
    *(undefined4 *)(param_1 + 0x12c50) = 0;
    iVar2 = iVar5;
  }
  lVar3 = (longlong)iVar2;
  FUN_140c9a180(param_2,&local_48);
  puVar1 = (undefined8 *)(param_1 + 0x12040 + lVar3 * 0x30);
  *puVar1 = local_38;
  puVar1[1] = uStack_30;
  puVar1 = (undefined8 *)(param_1 + 0x12050 + lVar3 * 0x30);
  *puVar1 = local_48;
  puVar1[1] = uStack_40;
  *(double *)(param_1 + 0x12060 + lVar3 * 0x30) = param_3;
  *(undefined4 *)(param_1 + 0x12068 + lVar3 * 0x30) = *(undefined4 *)(param_2 + 0xc);
  return 0;
}

