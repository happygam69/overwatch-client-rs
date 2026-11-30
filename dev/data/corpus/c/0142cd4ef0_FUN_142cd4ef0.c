
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_142cd4ef0(ulonglong param_1,undefined8 param_2)

{
  uint uVar1;
  int iVar2;
  longlong lVar3;
  ulonglong uVar4;
  
  if (((((ushort)(param_1 >> 0x30) < 0x3fff) && (iVar2 = (int)param_1, iVar2 != -1)) &&
      (uVar4 = *(longlong *)(_DAT_1442a0bc0 + (param_1 >> 0x30) * 8) + 0xb3269b88d44d5fb2U ^
               0x77600ba5adcc265c, uVar4 != 0)) &&
     ((-1 < iVar2 && (iVar2 < *(int *)(uVar4 + 0x2ac))))) {
    lVar3 = (longlong)iVar2 * 0x50;
    if ((*(int *)(*(longlong *)(uVar4 + 0x2a0) + 0x20 + lVar3) == iVar2) &&
       (((short)(param_1 >> 0x20) == *(short *)(*(longlong *)(uVar4 + 0x2a0) + 0x34 + lVar3) &&
        (*(int *)(uVar4 + 0x15c) == 0)))) {
      uVar1 = FUN_142cd4350(*(longlong *)(uVar4 + 0x2a0) + lVar3,uVar4,param_2);
      if (uVar1 != 0xffffffff) {
        return ((ulonglong)
                *(ushort *)((longlong)(int)uVar1 * 0xc0 + 0xa8 + *(longlong *)(uVar4 + 0x2b8)) |
               (param_1 >> 0x30) << 0x10) << 0x20 | (ulonglong)uVar1;
      }
    }
  }
  return 0xffff0000ffffffff;
}

