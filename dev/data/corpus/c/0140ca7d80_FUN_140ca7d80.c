
ulonglong FUN_140ca7d80(longlong param_1)

{
  uint uVar1;
  byte bVar2;
  ulonglong in_RAX;
  longlong lVar3;
  int iVar4;
  byte bVar5;
  
  if ((*(char *)(param_1 + 0x1a78) == '\0') || (*(char *)(param_1 + 0x658) == '\0')) {
    return in_RAX & 0xffffffffffffff00;
  }
  iVar4 = 0;
  bVar5 = 1;
  uVar1 = *(uint *)(param_1 + 0xe4);
  if (0 < *(int *)(param_1 + 0x698)) {
    do {
      lVar3 = (longlong)iVar4 * 0x30 + *(longlong *)(param_1 + 0x690);
      if ((*(uint *)(lVar3 + 0x1c) <= uVar1) && (uVar1 < *(uint *)(lVar3 + 0x20))) {
        if (lVar3 != 0) goto LAB_140ca7e00;
        break;
      }
      iVar4 = iVar4 + 1;
    } while (iVar4 < *(int *)(param_1 + 0x698));
  }
LAB_140ca7e45:
  return (ulonglong)bVar5;
LAB_140ca7e00:
  bVar2 = (**(code **)(**(longlong **)(lVar3 + 0x28) + 0x78))();
  iVar4 = iVar4 + 1;
  bVar5 = bVar5 & bVar2;
  if (*(int *)(param_1 + 0x698) <= iVar4) goto LAB_140ca7e45;
  while ((lVar3 = (longlong)iVar4 * 0x30 + *(longlong *)(param_1 + 0x690),
         uVar1 < *(uint *)(lVar3 + 0x1c) || (*(uint *)(lVar3 + 0x20) <= uVar1))) {
    iVar4 = iVar4 + 1;
    if (*(int *)(param_1 + 0x698) <= iVar4) goto LAB_140ca7e45;
  }
  if (lVar3 == 0) goto LAB_140ca7e45;
  goto LAB_140ca7e00;
}

