
void FUN_142033310(longlong param_1,longlong param_2,longlong param_3)

{
  undefined4 uVar1;
  char cVar2;
  ulonglong uVar3;
  bool bVar4;
  
  if ((*(byte *)(param_2 + 0x248) & 0x80) == 0) {
    LOCK();
    bVar4 = *(int *)(param_1 + 0x40) == 0;
    if (bVar4) {
      *(int *)(param_1 + 0x40) = 0x400;
    }
    UNLOCK();
    if (!bVar4) {
      FUN_141c5c3d0(param_1 + 0x40);
    }
    if (*(char *)(param_3 + 0x5b3) != '\x01') {
      uVar3 = *(longlong *)(param_3 + 8) + 0x1e2421a4798a328;
      *(undefined1 *)(param_3 + 0x5b3) = 1;
      uVar3 = (uVar3 >> 0x22 | uVar3 * 0x40000000) ^ 0xe1379e3cb308170d;
      uVar1 = *(undefined4 *)((uVar3 >> 0x2b | uVar3 << 0x15) + 0x134);
      cVar2 = FUN_14053bba0(param_1 + 0x48,*(int *)(param_1 + 0x50) + 1);
      if (cVar2 != '\0') {
        *(undefined4 *)(*(longlong *)(param_1 + 0x48) + (longlong)*(int *)(param_1 + 0x50) * 4) =
             uVar1;
        *(int *)(param_1 + 0x50) = *(int *)(param_1 + 0x50) + 1;
      }
    }
    LOCK();
    *(undefined4 *)(param_1 + 0x40) = 0;
    UNLOCK();
  }
  return;
}

