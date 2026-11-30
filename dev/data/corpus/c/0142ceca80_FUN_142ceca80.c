
int FUN_142ceca80(longlong *param_1,longlong *param_2)

{
  uint uVar1;
  uint uVar2;
  ulonglong uVar3;
  ulonglong uVar4;
  longlong lVar5;
  longlong lVar6;
  
  uVar3 = param_2[2] * param_1[1];
  lVar5 = SUB168(SEXT816(param_2[2]) * SEXT816(param_1[1]),8);
  uVar4 = param_1[2] * param_2[1];
  lVar6 = SUB168(SEXT816(param_1[2]) * SEXT816(param_2[1]),8);
  uVar1 = (uint)((ulonglong)param_2[2] >> 0x20);
  uVar2 = (uint)((ulonglong)param_1[2] >> 0x20);
  if (lVar5 <= lVar6) {
    if (lVar6 <= lVar5) {
      if (uVar4 <= uVar3 && uVar3 - uVar4 != 0) goto LAB_142cecafa;
      if (uVar4 <= uVar3) {
        uVar3 = param_2[2] * *param_1;
        lVar5 = SUB168(SEXT816(param_2[2]) * SEXT816(*param_1),8);
        uVar4 = param_1[2] * *param_2;
        lVar6 = SUB168(SEXT816(param_1[2]) * SEXT816(*param_2),8);
        if (lVar5 < lVar6) goto LAB_142cecafa;
        if (lVar5 <= lVar6) {
          if (uVar3 < uVar4) goto LAB_142cecafa;
          if (uVar3 - uVar4 == 0) {
            return 0;
          }
        }
      }
    }
    return ((int)(uVar1 ^ uVar2) >> 0x1f) * -2 + -1;
  }
LAB_142cecafa:
  return ((uVar1 ^ uVar2) >> 0x1f ^ 1) * 2 + -1;
}

