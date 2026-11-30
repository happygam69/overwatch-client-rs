
ulonglong FUN_142ceca20(longlong *param_1,longlong *param_2)

{
  longlong lVar1;
  longlong lVar2;
  ulonglong uVar3;
  
  lVar1 = param_2[2];
  lVar2 = param_1[2];
  uVar3 = lVar2 * param_2[1];
  if ((SUB168(SEXT816(lVar1) * SEXT816(param_1[1]),8) ==
       SUB168(SEXT816(lVar2) * SEXT816(param_2[1]),8)) && (lVar1 * param_1[1] - uVar3 == 0)) {
    uVar3 = lVar2 * *param_2;
    if ((SUB168(SEXT816(lVar1) * SEXT816(*param_1),8) ==
         SUB168(SEXT816(lVar2) * SEXT816(*param_2),8)) && (lVar1 * *param_1 - uVar3 == 0)) {
      return CONCAT71((int7)(uVar3 >> 8),1);
    }
  }
  return uVar3 & 0xffffffffffffff00;
}

