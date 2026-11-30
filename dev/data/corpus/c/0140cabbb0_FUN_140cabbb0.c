
void FUN_140cabbb0(longlong param_1,undefined8 *param_2,undefined8 *param_3,undefined8 *param_4,
                  undefined8 *param_5,double param_6)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  double *pdVar5;
  double *pdVar6;
  
  pdVar6 = (double *)0x0;
  *param_2 = 0;
  *param_3 = 0;
  *param_4 = 0;
  *param_5 = 0;
  iVar4 = *(int *)(param_1 + 0x414);
  if (iVar4 < 1) {
    return;
  }
  pdVar5 = pdVar6;
  iVar2 = -1;
  do {
    iVar3 = (int)pdVar5;
    iVar1 = *(int *)(param_1 + 0x410) - iVar3;
    if (iVar1 < 0) {
      pdVar5 = pdVar6;
      if (*(int *)(param_1 + 0x400) <= iVar4) {
        iVar1 = iVar1 + *(int *)(param_1 + 0x400);
        goto LAB_140cabc1d;
      }
    }
    else {
LAB_140cabc1d:
      pdVar5 = (double *)((longlong)iVar1 * 0x10 + param_1);
    }
    iVar1 = iVar3;
    if (*pdVar5 < param_6) {
      iVar1 = iVar2;
    }
    if (*pdVar5 <= param_6) {
      iVar2 = *(int *)(param_1 + 0x410) - iVar3;
      if (iVar2 < 0) {
        pdVar5 = pdVar6;
        if (*(int *)(param_1 + 0x400) <= iVar4) {
          iVar2 = iVar2 + *(int *)(param_1 + 0x400);
          goto LAB_140cabc5e;
        }
      }
      else {
LAB_140cabc5e:
        pdVar5 = (double *)((longlong)iVar2 * 0x10 + param_1);
      }
      *param_2 = pdVar5;
      pdVar5 = pdVar6;
      if (*(int *)(param_1 + 0x12034) != 0) {
        iVar3 = *(int *)(param_1 + 0x12030) - iVar3;
        if (iVar3 < 0) {
          if (*(int *)(param_1 + 0x12034) < *(int *)(param_1 + 0x12020)) goto LAB_140cabca9;
          iVar3 = iVar3 + *(int *)(param_1 + 0x12020);
        }
        pdVar5 = (double *)((longlong)iVar3 * 0x470 + 0x420 + param_1);
      }
LAB_140cabca9:
      *param_4 = pdVar5;
      break;
    }
    pdVar5 = (double *)(ulonglong)(iVar3 + 1U);
    iVar2 = iVar1;
  } while ((int)(iVar3 + 1U) < iVar4);
  if (iVar1 < 0) {
    return;
  }
  pdVar5 = pdVar6;
  if (*(int *)(param_1 + 0x414) != 0) {
    iVar4 = *(int *)(param_1 + 0x410) - iVar1;
    if (iVar4 < 0) {
      if (*(int *)(param_1 + 0x414) < *(int *)(param_1 + 0x400)) goto LAB_140cabce8;
      iVar4 = iVar4 + *(int *)(param_1 + 0x400);
    }
    pdVar5 = (double *)((longlong)iVar4 * 0x10 + param_1);
  }
LAB_140cabce8:
  *param_3 = pdVar5;
  if (*(int *)(param_1 + 0x12034) != 0) {
    iVar1 = *(int *)(param_1 + 0x12030) - iVar1;
    if (iVar1 < 0) {
      if (*(int *)(param_1 + 0x12034) < *(int *)(param_1 + 0x12020)) goto LAB_140cabd22;
      iVar1 = iVar1 + *(int *)(param_1 + 0x12020);
    }
    pdVar6 = (double *)((longlong)iVar1 * 0x470 + 0x420 + param_1);
  }
LAB_140cabd22:
  *param_5 = pdVar6;
  return;
}

