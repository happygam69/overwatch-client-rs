
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc4150(ulonglong param_1)

{
  longlong lVar1;
  int *piVar2;
  int iVar3;
  ulonglong uVar4;
  
  if (((((ushort)(param_1 >> 0x30) < 0x3fff) &&
       (lVar1 = *(longlong *)(_DAT_1442a0bc0 + (param_1 >> 0x30) * 8), lVar1 != -0x3bc68fe326813956)
       ) && (uVar4 = lVar1 + 0xb3269b88d44d5fb2U ^ 0x77600ba5adcc265c, *(int *)(uVar4 + 0x15c) == 0)
      ) && ((iVar3 = (int)param_1, -1 < iVar3 && (iVar3 < *(int *)(uVar4 + 0x294))))) {
    piVar2 = (int *)(*(longlong *)(uVar4 + 0x288) + (longlong)iVar3 * 0x1c0);
    if ((*piVar2 == iVar3) && (((short)piVar2[0x66] == (short)(param_1 >> 0x20) && (iVar3 != -1))))
    {
      FUN_142cb0be0(piVar2,uVar4);
      *(undefined4 *)((longlong)iVar3 * 0x1c0 + *(longlong *)(uVar4 + 0x288)) =
           *(undefined4 *)(uVar4 + 0x29c);
      *(int *)(uVar4 + 0x290) = *(int *)(uVar4 + 0x290) + -1;
      *(int *)(uVar4 + 0x29c) = iVar3;
    }
  }
  return;
}

