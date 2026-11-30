
ulonglong FUN_140cac260(longlong param_1,uint param_2)

{
  int iVar1;
  ulonglong in_RAX;
  int iVar2;
  int iVar3;
  ulonglong uVar4;
  
  iVar1 = *(int *)(param_1 + 0x414);
  if (iVar1 == 0) goto LAB_140cac2d7;
  iVar3 = *(int *)(param_1 + 0x410);
  in_RAX = 0;
  iVar2 = iVar3;
  if (iVar3 < 0) {
    uVar4 = in_RAX;
    if (*(int *)(param_1 + 0x400) <= iVar1) {
      iVar2 = iVar3 + *(int *)(param_1 + 0x400);
      goto LAB_140cac299;
    }
  }
  else {
LAB_140cac299:
    uVar4 = (longlong)iVar2 * 0x10 + param_1;
  }
  if (*(uint *)(uVar4 + 8) < param_2) {
LAB_140cac2d7:
    return in_RAX & 0xffffffffffffff00;
  }
  iVar3 = (iVar3 - iVar1) + 1;
  if (iVar3 < 0) {
    if (iVar1 < *(int *)(param_1 + 0x400)) goto LAB_140cac2cb;
    iVar3 = iVar3 + *(int *)(param_1 + 0x400);
  }
  in_RAX = (longlong)iVar3 * 0x10 + param_1;
LAB_140cac2cb:
  return CONCAT71((int7)(in_RAX >> 8),*(uint *)(in_RAX + 8) <= param_2);
}

