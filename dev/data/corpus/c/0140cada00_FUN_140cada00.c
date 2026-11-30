
longlong FUN_140cada00(longlong *param_1,float param_2,float *param_3,char param_4)

{
  ulonglong uVar1;
  ushort uVar2;
  ushort uVar3;
  longlong lVar4;
  int iVar5;
  uint uVar6;
  uint uVar7;
  int *piVar8;
  uint uVar9;
  float fVar10;
  
  if (param_4 == '\0') {
LAB_140cada9a:
    piVar8 = (int *)&DAT_143872cb0;
    uVar7 = 0;
    do {
      uVar6 = *(uint *)((longlong)param_1 + 0x1c);
      iVar5 = *piVar8;
      if (uVar6 < *(uint *)(param_1 + 3)) {
        uVar1 = param_1[1];
        *(uint *)((longlong)param_1 + 0x1c) = uVar6 + 1;
        uVar9 = uVar6 + 1 >> 6;
        if ((uVar6 >> 6 != uVar9) && (uVar9 < *(uint *)(param_1 + 3) + 0x3f >> 6)) {
          param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar9 * 8);
        }
        if ((uVar1 >> ((byte)uVar6 & 0x3f) & 1) != 0) {
          uVar7 = FUN_1406232f0(param_1,iVar5);
          if ((uVar7 >> (iVar5 - 1U & 0x1f) & 1) != 0) {
            uVar7 = uVar7 | (1 << (0x20 - (byte)iVar5 & 0x1f)) + -1 << ((byte)iVar5 & 0x1f);
          }
          goto LAB_140cadb10;
        }
      }
      uVar7 = uVar7 + 1;
      piVar8 = piVar8 + 1;
    } while (uVar7 < 3);
    uVar7 = FUN_1406232f0(param_1,0x20);
LAB_140cadb10:
    fVar10 = param_2 * 32768.0 + 0.5;
    iVar5 = (int)fVar10;
    uVar2 = (ushort)iVar5;
    uVar3 = uVar2 - 1;
    if ((float)iVar5 <= fVar10) {
      uVar3 = uVar2;
    }
    uVar7 = uVar3 + uVar7;
    lVar4 = CONCAT71((uint7)(uint3)(uVar7 >> 8),1);
  }
  else {
    uVar7 = *(uint *)((longlong)param_1 + 0x1c);
    if (uVar7 < *(uint *)(param_1 + 3)) {
      uVar1 = param_1[1];
      *(uint *)((longlong)param_1 + 0x1c) = uVar7 + 1;
      uVar6 = uVar7 + 1 >> 6;
      if ((uVar7 >> 6 != uVar6) && (uVar6 < *(uint *)(param_1 + 3) + 0x3f >> 6)) {
        param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar6 * 8);
      }
      if ((uVar1 >> ((byte)uVar7 & 0x3f) & 1) != 0) goto LAB_140cada9a;
    }
    fVar10 = param_2 * 32768.0 + 0.5;
    iVar5 = (int)fVar10;
    uVar2 = (ushort)iVar5;
    uVar3 = uVar2 - 1;
    if ((float)iVar5 <= fVar10) {
      uVar3 = uVar2;
    }
    uVar7 = (uint)uVar3;
    lVar4 = (ulonglong)(byte)(uVar3 >> 8) << 8;
  }
  *param_3 = (float)(int)uVar7 * 3.0517578e-05;
  return lVar4;
}

