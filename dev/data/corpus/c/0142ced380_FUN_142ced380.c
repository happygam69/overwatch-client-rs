
bool FUN_142ced380(longlong *param_1,longlong *param_2)

{
  ulonglong uVar1;
  ulonglong uVar2;
  longlong lVar3;
  longlong lVar4;
  bool bVar5;
  
  bVar5 = (uint)((ulonglong)param_1[2] >> 0x3f) != -(int)(param_2[2] >> 0x3f);
  uVar1 = param_2[2] * param_1[1];
  lVar3 = SUB168(SEXT816(param_2[2]) * SEXT816(param_1[1]),8);
  uVar2 = param_1[2] * param_2[1];
  lVar4 = SUB168(SEXT816(param_1[2]) * SEXT816(param_2[1]),8);
  if (lVar3 <= lVar4) {
    if (lVar3 < lVar4) {
      return bVar5;
    }
    if (uVar1 < uVar2 || uVar1 - uVar2 == 0) {
      if (uVar1 < uVar2) {
        return bVar5;
      }
      uVar1 = param_2[2] * *param_1;
      lVar3 = SUB168(SEXT816(param_2[2]) * SEXT816(*param_1),8);
      uVar2 = param_1[2] * *param_2;
      lVar4 = SUB168(SEXT816(param_1[2]) * SEXT816(*param_2),8);
      if (lVar4 <= lVar3) {
        if (lVar4 < lVar3) {
          return bVar5;
        }
        if (uVar2 <= uVar1) {
          return (uVar2 <= uVar1 && uVar1 - uVar2 != 0) && bVar5;
        }
      }
    }
  }
  return (bool)((byte)((byte)((ulonglong)param_1[2] >> 0x38) ^ (byte)((ulonglong)param_2[2] >> 0x38)
                      ) >> 7 ^ 1);
}

