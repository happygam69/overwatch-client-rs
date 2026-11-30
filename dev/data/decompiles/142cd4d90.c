// ===== sub_142cd4d90 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_142cd4d90(ulonglong param_1)

{
  uint uVar1;
  longlong lVar2;
  int iVar3;
  longlong lVar4;
  ulonglong uVar5;
  
  if (((((ushort)(param_1 >> 0x30) < 0x3fff) && (iVar3 = (int)param_1, iVar3 != -1)) &&
      (uVar5 = *(longlong *)(_DAT_1442a0bc0 + (param_1 >> 0x30) * 8) + 0xb3269b88d44d5fb2U ^
               0x77600ba5adcc265c, uVar5 != 0)) &&
     ((-1 < iVar3 && (iVar3 < *(int *)(uVar5 + 0x2ac))))) {
    lVar4 = (longlong)iVar3 * 0x50;
    if ((*(int *)(*(longlong *)(uVar5 + 0x2a0) + 0x20 + lVar4) == iVar3) &&
       (((short)(param_1 >> 0x20) == *(short *)(*(longlong *)(uVar5 + 0x2a0) + 0x34 + lVar4) &&
        (*(int *)(uVar5 + 0x15c) == 0)))) {
      lVar2 = *(longlong *)(uVar5 + 0x2a0);
      if (*(char *)(uVar5 + 400) != '\0') {
        FUN_142caf970(uVar5 + 0x1b0,uVar5);
        *(undefined1 *)(uVar5 + 400) = 0;
      }
      for (iVar3 = *(int *)(lVar2 + lVar4 + 0x24); iVar3 != -1;
          iVar3 = *(int *)(*(longlong *)(uVar5 + 0x2b8) + 0x54 + (longlong)iVar3 * 0xc0)) {
        for (uVar1 = *(uint *)(*(longlong *)(uVar5 + 0x2b8) + 0x48 + (longlong)iVar3 * 0xc0);
            uVar1 != 0xffffffff; uVar1 = *(uint *)(lVar4 + 0x1c + (ulonglong)(uVar1 & 1) * 0xc)) {
          lVar4 = ((longlong)(int)uVar1 >> 1) * 0x58 + *(longlong *)(uVar5 + 0x348);
          FUN_142cc56b0(lVar4,uVar5,0,0);
        }
      }
    }
  }
  return;
}


