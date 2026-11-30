// ===== sub_142cbb260 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

ulonglong FUN_142cbb260(ulonglong param_1)

{
  ulonglong uVar1;
  int iVar2;
  longlong lVar3;
  ulonglong uVar4;
  
  uVar1 = param_1 >> 0x30;
  if (((ushort)(param_1 >> 0x30) < 0x3fff) && (iVar2 = (int)param_1, iVar2 != -1)) {
    lVar3 = uVar1 * 8;
    uVar1 = 0x77600ba5adcc265c;
    uVar4 = *(longlong *)(_DAT_1442a0bc0 + lVar3) + 0xb3269b88d44d5fb2U ^ 0x77600ba5adcc265c;
    if ((uVar4 != 0) && ((-1 < iVar2 && (iVar2 < *(int *)(uVar4 + 0x2c4))))) {
      uVar1 = *(ulonglong *)(uVar4 + 0x2b8);
      lVar3 = (longlong)iVar2 * 0xc0;
      if ((*(int *)(lVar3 + 0xa0 + uVar1) == iVar2) &&
         ((short)(param_1 >> 0x20) == *(short *)(lVar3 + 0xa8 + uVar1))) {
        return (ulonglong)*(byte *)(lVar3 + 0xb2 + uVar1);
      }
    }
  }
  return uVar1 & 0xffffffffffffff00;
}


