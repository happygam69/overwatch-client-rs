
void FUN_1420333c0(longlong param_1,longlong param_2)

{
  int iVar1;
  int iVar2;
  char cVar3;
  ulonglong uVar4;
  int *piVar5;
  int iVar6;
  bool bVar7;
  
  LOCK();
  bVar7 = *(int *)(param_1 + 0x68) == 0;
  if (bVar7) {
    *(int *)(param_1 + 0x68) = 0x400;
  }
  UNLOCK();
  if (!bVar7) {
    FUN_141c5c3d0(param_1 + 0x68);
  }
  iVar1 = *(int *)(param_1 + 0x78);
  uVar4 = *(longlong *)(param_2 + 8) + 0x1e2421a4798a328;
  uVar4 = (uVar4 >> 0x22 | uVar4 * 0x40000000) ^ 0xe1379e3cb308170d;
  iVar6 = 0;
  iVar2 = *(int *)((uVar4 >> 0x2b | uVar4 << 0x15) + 0x134);
  if (0 < iVar1) {
    piVar5 = *(int **)(param_1 + 0x70);
    do {
      if (*piVar5 == iVar2) goto LAB_14203345b;
      iVar6 = iVar6 + 1;
      piVar5 = piVar5 + 1;
    } while (iVar6 < iVar1);
  }
  cVar3 = FUN_14053bba0(param_1 + 0x70,iVar1 + 1);
  if (cVar3 != '\0') {
    *(int *)(*(longlong *)(param_1 + 0x70) + (longlong)*(int *)(param_1 + 0x78) * 4) = iVar2;
    *(int *)(param_1 + 0x78) = *(int *)(param_1 + 0x78) + 1;
  }
LAB_14203345b:
  LOCK();
  *(undefined4 *)(param_1 + 0x68) = 0;
  UNLOCK();
  return;
}

