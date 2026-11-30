
void FUN_140cad1c0(longlong *param_1,int param_2,int *param_3,int param_4,char param_5)

{
  ulonglong uVar1;
  int iVar2;
  uint uVar3;
  byte bVar4;
  uint uVar5;
  uint uVar6;
  uint uVar7;
  uint uVar8;
  int *piVar9;
  
  if (param_5 == '\0') {
LAB_140cad236:
    uVar3 = *(uint *)(param_1 + 3);
    uVar6 = *(uint *)((longlong)param_1 + 0x1c);
    if (uVar6 < uVar3) {
      uVar1 = param_1[1];
      uVar7 = uVar6 + 1;
      *(uint *)((longlong)param_1 + 0x1c) = uVar7;
      uVar5 = uVar7 >> 6;
      if ((uVar6 >> 6 != uVar5) && (uVar5 < uVar3 + 0x3f >> 6)) {
        param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar5 * 8);
      }
      if ((uVar1 >> ((byte)uVar6 & 0x3f) & 1) != 0) {
        uVar6 = 0;
        piVar9 = (int *)&DAT_143872ce0;
        do {
          iVar2 = *piVar9;
          if (uVar7 < uVar3) {
            uVar1 = param_1[1];
            uVar8 = uVar7 + 1;
            bVar4 = (byte)uVar7;
            uVar5 = uVar8 >> 6;
            *(uint *)((longlong)param_1 + 0x1c) = uVar8;
            if ((uVar7 >> 6 != uVar5) && (uVar5 < uVar3 + 0x3f >> 6)) {
              param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar5 * 8);
            }
            uVar7 = uVar8;
            if ((uVar1 >> (bVar4 & 0x3f) & 1) != 0) {
              uVar3 = FUN_1406232f0(param_1,iVar2);
              if ((uVar3 >> (iVar2 - 1U & 0x1f) & 1) != 0) {
                uVar3 = uVar3 | (1 << (0x20 - (byte)iVar2 & 0x1f)) + -1 << ((byte)iVar2 & 0x1f);
              }
              *param_3 = param_4 - uVar3;
              return;
            }
          }
          uVar6 = uVar6 + 1;
          piVar9 = piVar9 + 1;
          if (1 < uVar6) {
            iVar2 = FUN_1406232f0(param_1,0x20);
            *param_3 = param_4 - iVar2;
            return;
          }
        } while( true );
      }
    }
    *param_3 = -1;
  }
  else {
    uVar3 = *(uint *)((longlong)param_1 + 0x1c);
    if (uVar3 < *(uint *)(param_1 + 3)) {
      uVar1 = param_1[1];
      *(uint *)((longlong)param_1 + 0x1c) = uVar3 + 1;
      uVar6 = uVar3 + 1 >> 6;
      if ((uVar3 >> 6 != uVar6) && (uVar6 < *(uint *)(param_1 + 3) + 0x3f >> 6)) {
        param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar6 * 8);
      }
      if ((uVar1 >> ((byte)uVar3 & 0x3f) & 1) != 0) goto LAB_140cad236;
    }
    *param_3 = param_2;
  }
  return;
}

