
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_142cc3ea0(ushort param_1)

{
  longlong lVar1;
  int iVar2;
  ulonglong uVar3;
  
  if (((param_1 < 0x3fff) &&
      (lVar1 = *(longlong *)(_DAT_1442a0bc0 + (ulonglong)param_1 * 8), lVar1 != -0x3bc68fe326813956)
      ) && (uVar3 = lVar1 + 0xb3269b88d44d5fb2U ^ 0x77600ba5adcc265c, *(int *)(uVar3 + 0x15c) == 0))
  {
    iVar2 = FUN_142cc02a0(uVar3);
    if (iVar2 != -1) {
      return CONCAT44(CONCAT22(param_1,*(undefined2 *)
                                        ((longlong)iVar2 * 0xe0 + 0xd0 +
                                        *(longlong *)(uVar3 + 0x390))),iVar2);
    }
  }
  return 0xffff0000ffffffff;
}

