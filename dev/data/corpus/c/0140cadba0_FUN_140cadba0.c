
void FUN_140cadba0(longlong *param_1,float param_2,float *param_3,ulonglong param_4,char param_5)

{
  uint uVar1;
  ulonglong uVar2;
  uint uVar3;
  int *piVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  uint *puVar8;
  float fVar9;
  
  if ((param_4 & 1) == 0) {
    fVar9 = 0.00390625;
  }
  else {
    fVar9 = 0.0009765625;
  }
  if (param_5 != '\0') {
    uVar3 = *(uint *)((longlong)param_1 + 0x1c);
    if (*(uint *)(param_1 + 3) <= uVar3) {
LAB_140cadc26:
      *param_3 = param_2;
      return;
    }
    uVar2 = param_1[1];
    *(uint *)((longlong)param_1 + 0x1c) = uVar3 + 1;
    uVar6 = uVar3 + 1 >> 6;
    if ((uVar3 >> 6 != uVar6) && (uVar6 < *(uint *)(param_1 + 3) + 0x3f >> 6)) {
      param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar6 * 8);
    }
    if ((uVar2 >> ((byte)uVar3 & 0x3f) & 1) == 0) goto LAB_140cadc26;
  }
  puVar8 = (uint *)((longlong)param_1 + 0x1c);
  uVar6 = 0;
  uVar3 = *(uint *)(param_1 + 3);
  if ((param_4 & 0xe) == 0) {
    piVar4 = (int *)&DAT_143872c80;
    do {
      uVar1 = *puVar8;
      iVar5 = *piVar4;
      if (uVar1 < uVar3) {
        uVar2 = param_1[1];
        *puVar8 = uVar1 + 1;
        uVar7 = uVar1 + 1 >> 6;
        if ((uVar1 >> 6 != uVar7) && (uVar7 < uVar3 + 0x3f >> 6)) {
          param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar7 * 8);
        }
        if ((uVar2 >> ((byte)uVar1 & 0x3f) & 1) != 0) goto LAB_140cadd41;
      }
      uVar6 = uVar6 + 1;
      piVar4 = piVar4 + 1;
    } while (uVar6 < 3);
  }
  else {
    piVar4 = (int *)&DAT_143872c90;
    do {
      uVar1 = *puVar8;
      iVar5 = *piVar4;
      if (uVar1 < uVar3) {
        uVar2 = param_1[1];
        *puVar8 = uVar1 + 1;
        uVar7 = uVar1 + 1 >> 6;
        if ((uVar1 >> 6 != uVar7) && (uVar7 < uVar3 + 0x3f >> 6)) {
          param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar7 * 8);
        }
        if ((uVar2 >> ((byte)uVar1 & 0x3f) & 1) != 0) goto LAB_140cadd41;
      }
      uVar6 = uVar6 + 1;
      piVar4 = piVar4 + 1;
    } while (uVar6 < 3);
  }
  uVar3 = FUN_1406232f0(param_1,0x20);
LAB_140cadcae:
  *param_3 = (float)(int)uVar3 * fVar9 + param_2;
  return;
LAB_140cadd41:
  uVar3 = FUN_1406232f0(param_1,iVar5);
  if ((uVar3 >> (iVar5 - 1U & 0x1f) & 1) != 0) {
    uVar3 = uVar3 | (1 << (0x20 - (byte)iVar5 & 0x1f)) + -1 << ((byte)iVar5 & 0x1f);
  }
  goto LAB_140cadcae;
}

