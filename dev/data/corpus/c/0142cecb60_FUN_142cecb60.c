
undefined4 FUN_142cecb60(int *param_1,int *param_2,longlong *param_3)

{
  longlong lVar1;
  undefined1 auVar2 [16];
  longlong lVar3;
  ulonglong uVar4;
  ulonglong uVar5;
  undefined4 uVar6;
  ulonglong uVar7;
  longlong lVar8;
  ulonglong uVar9;
  
  lVar1 = param_3[2];
  lVar3 = param_3[1] - param_1[1] * lVar1;
  lVar8 = (longlong)(*param_2 - *param_1);
  uVar4 = lVar3 * lVar8;
  uVar7 = SUB168(SEXT816(lVar3) * SEXT816(lVar8),8);
  lVar3 = *param_3 - *param_1 * lVar1;
  lVar8 = (longlong)(param_2[1] - param_1[1]);
  auVar2 = SEXT816(lVar3) * SEXT816(lVar8);
  uVar5 = lVar3 * lVar8;
  uVar9 = (uVar4 & 0xffffffff) + (ulonglong)~(uint)uVar5 + 1;
  uVar5 = (uVar5 >> 0x20 ^ 0xffffffff) + (uVar9 >> 0x20) + (uVar4 >> 0x20);
  uVar4 = (ulonglong)~auVar2._8_4_ + (uVar5 >> 0x20) + (uVar7 & 0xffffffff);
  uVar7 = (~auVar2._8_8_ & 0xffffffff00000000) + (uVar4 & 0xffffffff00000000) +
          (uVar7 & 0xffffffff00000000);
  uVar4 = uVar7 | uVar4 & 0xffffffff;
  if ((longlong)uVar7 < 0) {
    uVar6 = 1;
    if (lVar1 < 0) {
      uVar6 = 0xffffffff;
    }
    return uVar6;
  }
  if (((longlong)uVar4 < 1) &&
     ((uVar4 != 0 || ((uVar5 & 0xffffffff) == 0 && (uVar9 & 0xffffffff) == 0)))) {
    return 0;
  }
  uVar6 = 0xffffffff;
  if (lVar1 < 0) {
    uVar6 = 1;
  }
  return uVar6;
}

