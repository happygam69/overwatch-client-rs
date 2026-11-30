
// Marks the page table closed and invalidates every populated slot

void PageCacheClose(longlong param_1)

{
  longlong lVar1;
  longlong lVar2;
  longlong lVar3;
  uint uVar4;
  ulonglong uVar5;
  
  lVar1 = *(longlong *)(param_1 + 0x30);
  if ((lVar1 != 0) && (*(char *)(lVar1 + 0x30) == '\0')) {
    func_0x000142694c20(lVar1 + 0x10);
    uVar5 = 0;
    *(undefined1 *)(lVar1 + 0x30) = 1;
    if (*(int *)(lVar1 + 8) != 0) {
      do {
        lVar3 = uVar5 * 0x70;
        lVar2 = *(longlong *)(lVar1 + 0x28);
        if (*(char *)(lVar3 + 0x2c + lVar2) != '\0') {
          if (*(char *)(lVar3 + 0x2e + lVar2) == '\0') {
            *(undefined8 *)(lVar3 + 8 + lVar2) = 0;
            *(undefined8 *)(lVar3 + 0x10 + lVar2) = 0;
            *(undefined4 *)(lVar3 + 0x28 + lVar2) = 0;
            *(undefined1 *)(lVar3 + 0x2c + lVar2) = 0;
          }
          else {
            *(undefined1 *)(lVar3 + 0x2d + lVar2) = 1;
          }
        }
        uVar4 = (int)uVar5 + 1;
        uVar5 = (ulonglong)uVar4;
      } while (uVar4 < *(uint *)(lVar1 + 8));
    }
    FUN_142694c50(lVar1 + 0x10);
  }
  return;
}

