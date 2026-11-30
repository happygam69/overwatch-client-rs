
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc4320(ulonglong param_1)

{
  longlong lVar1;
  int iVar2;
  ulonglong uVar3;
  
  if (((((ushort)(param_1 >> 0x30) < 0x3fff) &&
       (lVar1 = *(longlong *)(_DAT_1442a0bc0 + (param_1 >> 0x30) * 8), lVar1 != -0x3bc68fe326813956)
       ) && (uVar3 = lVar1 + 0xb3269b88d44d5fb2U ^ 0x77600ba5adcc265c, *(int *)(uVar3 + 0x15c) == 0)
      ) && ((iVar2 = (int)param_1, -1 < iVar2 && (iVar2 < *(int *)(uVar3 + 0x2ac))))) {
    lVar1 = *(longlong *)(uVar3 + 0x2a0) + (longlong)iVar2 * 0x50;
    if ((*(int *)(lVar1 + 0x20) == iVar2) &&
       ((*(short *)(lVar1 + 0x34) == (short)(param_1 >> 0x20) && (iVar2 != -1)))) {
      FUN_142cd44c0(lVar1,uVar3);
      *(undefined4 *)(*(longlong *)(uVar3 + 0x2a0) + 0x20 + (longlong)iVar2 * 0x50) =
           *(undefined4 *)(uVar3 + 0x2b4);
      *(int *)(uVar3 + 0x2a8) = *(int *)(uVar3 + 0x2a8) + -1;
      *(int *)(uVar3 + 0x2b4) = iVar2;
    }
  }
  return;
}

