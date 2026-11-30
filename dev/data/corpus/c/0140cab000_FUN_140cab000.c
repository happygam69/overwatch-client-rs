
ulonglong FUN_140cab000(longlong *param_1)

{
  uint uVar1;
  uint uVar2;
  ulonglong uVar3;
  ulonglong uVar4;
  uint uVar5;
  ulonglong uVar6;
  uint *puVar7;
  uint uVar8;
  ulonglong uVar9;
  
  puVar7 = (uint *)&DAT_143872b10;
  uVar5 = 0;
  do {
    uVar1 = *(uint *)((longlong)param_1 + 0x1c);
    uVar2 = *puVar7;
    if (uVar1 < *(uint *)(param_1 + 3)) {
      uVar6 = param_1[1];
      *(uint *)((longlong)param_1 + 0x1c) = uVar1 + 1;
      uVar8 = uVar1 + 1 >> 6;
      if ((uVar1 >> 6 != uVar8) && (uVar8 < *(uint *)(param_1 + 3) + 0x3f >> 6)) {
        param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar8 * 8);
      }
      if ((uVar6 >> ((byte)uVar1 & 0x3f) & 1) != 0) goto FUN_1406232f0;
    }
    uVar5 = uVar5 + 1;
    puVar7 = puVar7 + 1;
  } while (uVar5 < 2);
  uVar2 = 0x20;
FUN_1406232f0:
  uVar5 = *(uint *)(param_1 + 3);
  uVar1 = *(uint *)((longlong)param_1 + 0x1c);
  uVar6 = (ulonglong)uVar2;
  if ((uVar5 <= uVar1) || (uVar2 == 0)) {
    return 0;
  }
  uVar4 = 0x40 - (ulonglong)(uVar1 & 0x3f);
  if (uVar6 < uVar4) {
    uVar4 = uVar6;
  }
  uVar9 = 0xffffffffffffffffU >> (0x40 - (byte)uVar4 & 0x3f) &
          (ulonglong)param_1[1] >> (sbyte)(uVar1 & 0x3f);
  if (uVar6 - uVar4 == 0) {
    *(uint *)((longlong)param_1 + 0x1c) = uVar1 + uVar2;
    uVar2 = uVar1 + uVar2 >> 6;
    if (uVar1 >> 6 == uVar2) {
      return uVar9;
    }
    if (uVar5 + 0x3f >> 6 <= uVar2) {
      return uVar9;
    }
    uVar3 = *(ulonglong *)(*param_1 + (ulonglong)uVar2 * 8);
  }
  else {
    uVar8 = (uVar1 >> 6) + 1;
    if (uVar8 < uVar5 + 0x3f >> 6) {
      uVar3 = *(ulonglong *)(*param_1 + (ulonglong)uVar8 * 8);
    }
    else {
      uVar3 = 0;
    }
    uVar9 = uVar9 | ((1L << ((byte)(uVar6 - uVar4) & 0x3f)) - 1U & uVar3) << ((byte)uVar4 & 0x3f);
    *(uint *)((longlong)param_1 + 0x1c) = uVar1 + uVar2;
  }
  param_1[1] = uVar3;
  return uVar9;
}

