
longlong FUN_140cad850(longlong *param_1,float param_2,float *param_3,char param_4)

{
  ulonglong uVar1;
  short sVar2;
  short sVar3;
  ushort uVar4;
  longlong lVar5;
  int iVar6;
  uint uVar7;
  uint uVar8;
  int *piVar9;
  uint uVar10;
  float fVar11;
  
  if (param_4 == '\0') {
LAB_140cad8e8:
    piVar9 = (int *)&DAT_143872ca0;
    uVar8 = 0;
    do {
      uVar7 = *(uint *)((longlong)param_1 + 0x1c);
      iVar6 = *piVar9;
      if (uVar7 < *(uint *)(param_1 + 3)) {
        uVar1 = param_1[1];
        *(uint *)((longlong)param_1 + 0x1c) = uVar7 + 1;
        uVar10 = uVar7 + 1 >> 6;
        if ((uVar7 >> 6 != uVar10) && (uVar10 < *(uint *)(param_1 + 3) + 0x3f >> 6)) {
          param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar10 * 8);
        }
        if ((uVar1 >> ((byte)uVar7 & 0x3f) & 1) != 0) {
          uVar8 = FUN_1406232f0(param_1,iVar6);
          if ((uVar8 >> (iVar6 - 1U & 0x1f) & 1) != 0) {
            uVar8 = uVar8 | (1 << (0x20 - (byte)iVar6 & 0x1f)) + -1 << ((byte)iVar6 & 0x1f);
          }
          goto LAB_140cad961;
        }
      }
      uVar8 = uVar8 + 1;
      piVar9 = piVar9 + 1;
    } while (uVar8 < 3);
    uVar4 = FUN_1406232f0(param_1,0x10);
    uVar8 = (uint)uVar4;
LAB_140cad961:
    fVar11 = param_2 * 4096.0 + 0.5;
    iVar6 = (int)fVar11;
    sVar2 = (short)iVar6;
    sVar3 = sVar2 + -1;
    if ((float)iVar6 <= fVar11) {
      sVar3 = sVar2;
    }
    iVar6 = (int)sVar3 + (int)(short)uVar8;
    lVar5 = CONCAT71((uint7)(uint3)(int3)(char)(uVar8 >> 8),1);
  }
  else {
    uVar8 = *(uint *)((longlong)param_1 + 0x1c);
    if (uVar8 < *(uint *)(param_1 + 3)) {
      uVar1 = param_1[1];
      *(uint *)((longlong)param_1 + 0x1c) = uVar8 + 1;
      uVar7 = uVar8 + 1 >> 6;
      if ((uVar8 >> 6 != uVar7) && (uVar7 < *(uint *)(param_1 + 3) + 0x3f >> 6)) {
        param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar7 * 8);
      }
      if ((uVar1 >> ((byte)uVar8 & 0x3f) & 1) != 0) goto LAB_140cad8e8;
    }
    fVar11 = param_2 * 4096.0 + 0.5;
    iVar6 = (int)fVar11;
    sVar2 = (short)iVar6;
    sVar3 = sVar2 + -1;
    if ((float)iVar6 <= fVar11) {
      sVar3 = sVar2;
    }
    iVar6 = (int)sVar3;
    lVar5 = (ulonglong)(uint3)(int3)(char)((ushort)sVar3 >> 8) << 8;
  }
  *param_3 = (float)iVar6 * 0.00024414062;
  return lVar5;
}

