
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc4230(ulonglong param_1)

{
  longlong lVar1;
  int iVar2;
  ulonglong uVar3;
  
  if (((((ushort)(param_1 >> 0x30) < 0x3fff) &&
       (lVar1 = *(longlong *)(_DAT_1442a0bc0 + (param_1 >> 0x30) * 8), lVar1 != -0x3bc68fe326813956)
       ) && (uVar3 = lVar1 + 0xb3269b88d44d5fb2U ^ 0x77600ba5adcc265c, *(int *)(uVar3 + 0x15c) == 0)
      ) && ((iVar2 = (int)param_1, -1 < iVar2 && (iVar2 < *(int *)(uVar3 + 0x39c))))) {
    lVar1 = *(longlong *)(uVar3 + 0x390) + (longlong)iVar2 * 0xe0;
    if ((*(int *)(lVar1 + 0xac) == iVar2) &&
       ((*(short *)(lVar1 + 0xd0) == (short)(param_1 >> 0x20) && (iVar2 != -1)))) {
      FUN_142cd95f0(lVar1,uVar3,param_1 & 0xffffffff);
      *(undefined4 *)(*(longlong *)(uVar3 + 0x390) + 0xac + (longlong)iVar2 * 0xe0) =
           *(undefined4 *)(uVar3 + 0x3a4);
      *(int *)(uVar3 + 0x398) = *(int *)(uVar3 + 0x398) + -1;
      *(int *)(uVar3 + 0x3a4) = iVar2;
    }
  }
  return;
}

