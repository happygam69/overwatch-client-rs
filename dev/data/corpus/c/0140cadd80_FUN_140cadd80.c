
void FUN_140cadd80(longlong *param_1,undefined4 *param_2,undefined4 *param_3,byte param_4,
                  char param_5)

{
  float fVar1;
  uint uVar2;
  ulonglong uVar3;
  uint uVar4;
  int *piVar5;
  int iVar6;
  uint uVar7;
  uint uVar8;
  uint *puVar9;
  float fVar10;
  
  if (param_5 != '\0') {
    uVar4 = *(uint *)((longlong)param_1 + 0x1c);
    if (*(uint *)(param_1 + 3) <= uVar4) {
LAB_140cadde5:
      *param_3 = *param_2;
      param_3[1] = param_2[1];
      param_3[2] = param_2[2];
      return;
    }
    uVar3 = param_1[1];
    *(uint *)((longlong)param_1 + 0x1c) = uVar4 + 1;
    uVar7 = uVar4 + 1 >> 6;
    if ((uVar4 >> 6 != uVar7) && (uVar7 < *(uint *)(param_1 + 3) + 0x3f >> 6)) {
      param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar7 * 8);
    }
    if ((uVar3 >> ((byte)uVar4 & 0x3f) & 1) == 0) goto LAB_140cadde5;
  }
  FUN_140cadba0(param_1,*param_2,param_3,param_4,1);
  FUN_140cadba0(param_1,param_2[1],param_3 + 1,param_4,1);
  fVar1 = (float)param_2[2];
  if ((param_4 & 1) == 0) {
    fVar10 = 0.00390625;
  }
  else {
    fVar10 = 0.0009765625;
  }
  uVar4 = *(uint *)((longlong)param_1 + 0x1c);
  if (uVar4 < *(uint *)(param_1 + 3)) {
    uVar3 = param_1[1];
    *(uint *)((longlong)param_1 + 0x1c) = uVar4 + 1;
    uVar7 = uVar4 + 1 >> 6;
    if ((uVar4 >> 6 != uVar7) && (uVar7 < *(uint *)(param_1 + 3) + 0x3f >> 6)) {
      param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar7 * 8);
    }
    if ((uVar3 >> ((byte)uVar4 & 0x3f) & 1) != 0) {
      puVar9 = (uint *)((longlong)param_1 + 0x1c);
      uVar7 = 0;
      uVar4 = *(uint *)(param_1 + 3);
      if ((param_4 & 0xe) == 0) {
        piVar5 = (int *)&DAT_143872c80;
        do {
          uVar2 = *puVar9;
          iVar6 = *piVar5;
          if (uVar2 < uVar4) {
            uVar3 = param_1[1];
            *puVar9 = uVar2 + 1;
            uVar8 = uVar2 + 1 >> 6;
            if ((uVar2 >> 6 != uVar8) && (uVar8 < uVar4 + 0x3f >> 6)) {
              param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar8 * 8);
            }
            if ((uVar3 >> ((byte)uVar2 & 0x3f) & 1) != 0) goto LAB_140cadd41;
          }
          uVar7 = uVar7 + 1;
          piVar5 = piVar5 + 1;
        } while (uVar7 < 3);
      }
      else {
        piVar5 = (int *)&DAT_143872c90;
        do {
          uVar2 = *puVar9;
          iVar6 = *piVar5;
          if (uVar2 < uVar4) {
            uVar3 = param_1[1];
            *puVar9 = uVar2 + 1;
            uVar8 = uVar2 + 1 >> 6;
            if ((uVar2 >> 6 != uVar8) && (uVar8 < uVar4 + 0x3f >> 6)) {
              param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar8 * 8);
            }
            if ((uVar3 >> ((byte)uVar2 & 0x3f) & 1) != 0) goto LAB_140cadd41;
          }
          uVar7 = uVar7 + 1;
          piVar5 = piVar5 + 1;
        } while (uVar7 < 3);
      }
      uVar4 = FUN_1406232f0(param_1,0x20);
      goto LAB_140cadcae;
    }
  }
  param_3[2] = fVar1;
  return;
LAB_140cadd41:
  uVar4 = FUN_1406232f0(param_1,iVar6);
  if ((uVar4 >> (iVar6 - 1U & 0x1f) & 1) != 0) {
    uVar4 = uVar4 | (1 << (0x20 - (byte)iVar6 & 0x1f)) + -1 << ((byte)iVar6 & 0x1f);
  }
LAB_140cadcae:
  param_3[2] = (float)(int)uVar4 * fVar10 + fVar1;
  return;
}

