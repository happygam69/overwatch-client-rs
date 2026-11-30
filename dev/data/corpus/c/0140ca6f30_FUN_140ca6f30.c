
undefined8 FUN_140ca6f30(longlong param_1,int *param_2)

{
  int iVar1;
  uint uVar2;
  int iVar3;
  longlong lVar4;
  
  if (*(longlong *)(param_1 + 0x1ad8) == 0) {
    return 0;
  }
  iVar1 = *(int *)(param_1 + 0x698);
  iVar3 = 0;
  uVar2 = param_2[4];
  if (iVar1 < 1) {
    return 0;
  }
  while ((lVar4 = (longlong)iVar3 * 0x30 + *(longlong *)(param_1 + 0x690),
         uVar2 < *(uint *)(lVar4 + 0x1c) || (*(uint *)(lVar4 + 0x20) <= uVar2))) {
    iVar3 = iVar3 + 1;
    if (iVar1 <= iVar3) {
      return 0;
    }
  }
  if (lVar4 == 0) {
    return 0;
  }
  do {
    if ((*(int *)(lVar4 + 8) == *param_2) &&
       (*(longlong *)(lVar4 + 0x10) == *(longlong *)(param_2 + 2))) {
      return *(undefined8 *)(lVar4 + 0x28);
    }
    iVar3 = iVar3 + 1;
    if (iVar1 <= iVar3) {
      return 0;
    }
    while ((lVar4 = (longlong)iVar3 * 0x30 + *(longlong *)(param_1 + 0x690),
           uVar2 < *(uint *)(lVar4 + 0x1c) || (*(uint *)(lVar4 + 0x20) <= uVar2))) {
      iVar3 = iVar3 + 1;
      if (iVar1 <= iVar3) {
        return 0;
      }
    }
  } while (lVar4 != 0);
  return 0;
}

