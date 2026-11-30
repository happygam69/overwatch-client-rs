
// WARNING: Control flow encountered bad instruction data
// WARNING: Instruction at (ram,0x00014068d7df) overlaps instruction at (ram,0x00014068d7de)
// 
// WARNING: Removing unreachable block (ram,0x000140cab6d3)
// WARNING: Removing unreachable block (ram,0x00014068d7e1)
// WARNING: Removing unreachable block (ram,0x00014068d7cd)
// WARNING: Removing unreachable block (ram,0x0001406a6fc9)
// WARNING: Removing unreachable block (ram,0x0001406a7044)
// WARNING: Removing unreachable block (ram,0x0001406a6fda)
// WARNING: Removing unreachable block (ram,0x0001406a6fea)
// WARNING: Removing unreachable block (ram,0x0001406a6fed)
// WARNING: Removing unreachable block (ram,0x00014068d7de)
// WARNING: Removing unreachable block (ram,0x00014069992b)
// WARNING: Removing unreachable block (ram,0x00014068d7e9)
// WARNING: Type propagation algorithm not settling
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_14068d630(undefined8 param_1,longlong param_2,undefined4 param_3)

{
  undefined8 *puVar1;
  int iVar2;
  ulonglong in_RAX;
  longlong lVar3;
  longlong lVar4;
  ulonglong uVar5;
  ulonglong uVar6;
  double *pdVar7;
  int iVar8;
  double *pdVar9;
  bool bVar10;
  longlong lVar11;
  double dVar12;
  uint in_stack_00000010;
  byte abStackX_20 [8];
  undefined8 uStack_48;
  undefined8 uStack_40;
  int iStack_38;
  undefined4 uStack_34;
  undefined8 uStack_30;
  ulonglong uStack_28;
  undefined4 uStack_20;
  undefined4 uStack_1c;
  ulonglong in_stack_ffffffffffffffe8;
  ulonglong in_stack_fffffffffffffff0;
  
  if (*(char *)(param_2 + 0xde0) == '\0') {
    return in_RAX;
  }
  lVar3 = FUN_1407875e0(param_2);
  if (lVar3 == 0) {
    bVar10 = false;
  }
  else {
    bVar10 = 0 < *(int *)(lVar3 + 0x30);
  }
  uVar5 = *(longlong *)(param_2 + 8) + 0x1e2421a4798a328;
  uVar5 = (uVar5 >> 0x22 | uVar5 * 0x40000000) ^ 0xe1379e3cb308170d;
  iStack_38 = (bVar10 ^ 1) + 2;
  FUN_140ce7fc0(param_2 + 0xdf0,uVar5 >> 0x2b | uVar5 << 0x15,param_3,param_3);
  lVar3 = FUN_140786360(param_2);
  if (lVar3 == 0) {
    return 0;
  }
  func_0x000140c7b380(&stack0xffffffffffffffe8,&stack0xfffffffffffffff0,abStackX_20);
  uVar5 = *(ulonglong *)(lVar3 + 0x110 + (ulonglong)in_stack_00000010 * 8);
  uVar6 = uVar5 & in_stack_fffffffffffffff0;
  uVar6 = uVar6 - (uVar6 >> 1 & 0x5555555555555555);
  uVar6 = (uVar6 >> 2 & 0x3333333333333333) + (uVar6 & 0x3333333333333333);
  uVar6 = *(ulonglong *)
           (*(longlong *)(lVar3 + 0x80) +
           ((((uVar6 >> 4) + uVar6 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)in_stack_00000010 + 0x130 + lVar3)) * 8);
  uStack_28 = ((uVar6 >> 0x38 | uVar6 << 8) + 0x4d79452d486f9431 ^
               *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
              (ulonglong)DAT_1438480f3;
  func_0x000140543440();
  uVar5 = (ulonglong)-(int)((uVar5 & in_stack_ffffffffffffffe8) >> (abStackX_20[0] & 0x3f));
                    // WARNING: Bad instruction - Truncating control flow here
  uVar6 = (uStack_28 << 0x2b | uStack_28 >> 0x15) & uVar5;
  if (uVar6 == 0) {
    return uVar5;
  }
  if (bVar10 == false) {
    uStack_28 = *(ulonglong *)(uVar6 + 0x90);
    uStack_20 = *(undefined4 *)(uVar6 + 0x98);
    uStack_1c = *(undefined4 *)(uVar6 + 0x9c);
    uVar5 = func_0x0001407fee70(uVar6,&uStack_28);
    return uVar5;
  }
  lVar3 = *(longlong *)(uVar6 + 0x18);
  if (*(int *)(lVar3 + 0x12034) == 0) {
    return uVar5;
  }
  lVar11 = (longlong)*(int *)(lVar3 + 0x12030) * 0x470 + 0x420 + lVar3;
  if (lVar11 == 0) {
    return (longlong)*(int *)(lVar3 + 0x12030);
  }
  dVar12 = (double)func_0x000140c71860(*(undefined4 *)(lVar11 + 8));
  lVar3 = *(longlong *)(uVar6 + 0x4c0);
  pdVar9 = (double *)0x0;
  iVar8 = 0;
  if (*(int *)(lVar3 + 0x414) < 1) goto LAB_140cab739;
  iVar2 = *(int *)(lVar3 + 0x410);
  if (iVar2 < 0) {
    pdVar7 = pdVar9;
    if (*(int *)(lVar3 + 0x400) <= *(int *)(lVar3 + 0x414)) {
      iVar2 = iVar2 + *(int *)(lVar3 + 0x400);
      goto LAB_140cab64d;
    }
  }
  else {
LAB_140cab64d:
    pdVar7 = (double *)((longlong)iVar2 * 0x10 + lVar3);
  }
  if (((*(uint *)(lVar11 + 8) <= *(uint *)(pdVar7 + 1)) && (*(char *)(lVar3 + 0x12c68) != '\0')) &&
     (iVar2 = FUN_140cac3a0(lVar3,lVar11), iVar2 == 0)) {
    return 0;
  }
  if (*(uint *)(pdVar7 + 1) == *(uint *)(lVar11 + 8)) {
    if (*(int *)(lVar3 + 0x12034) != 0) {
      pdVar9 = (double *)((longlong)*(int *)(lVar3 + 0x12030) * 0x470 + lVar3 + 0x420);
    }
    if (*(uint *)((longlong)pdVar9 + 0xc) <= *(uint *)(lVar11 + 0xc)) {
      if (*(char *)((longlong)pdVar9 + 0x41) == '\0') {
        FUN_140652e70(pdVar9,lVar11);
        *(undefined1 *)((longlong)pdVar9 + 0x41) = 0;
        return 0;
      }
      return 7;
    }
    return 3;
  }
  if (*(uint *)(lVar11 + 8) <= *(uint *)(pdVar7 + 1)) {
    return 2;
  }
  if (dVar12 < *pdVar7 || dVar12 == *pdVar7) {
    return 4;
  }
  if (*(int *)(lVar3 + 0x12034) != 0) {
    pdVar9 = (double *)((longlong)*(int *)(lVar3 + 0x12030) * 0x470 + lVar3 + 0x420);
  }
  if (*(uint *)(lVar11 + 0xc) < *(uint *)((longlong)pdVar9 + 0xc)) {
    return 3;
  }
LAB_140cab739:
  if (*(int *)(lVar3 + 0x414) < *(int *)(lVar3 + 0x400)) {
    *(int *)(lVar3 + 0x414) = *(int *)(lVar3 + 0x414) + 1;
  }
  *(int *)(lVar3 + 0x410) = *(int *)(lVar3 + 0x410) + 1;
  iVar2 = *(int *)(lVar3 + 0x410);
  if (*(int *)(lVar3 + 0x400) <= *(int *)(lVar3 + 0x410)) {
    *(undefined4 *)(lVar3 + 0x410) = 0;
    iVar2 = iVar8;
  }
  *(double *)(lVar3 + (longlong)iVar2 * 0x10) = dVar12;
  *(undefined4 *)(lVar3 + 8 + (longlong)iVar2 * 0x10) = *(undefined4 *)(lVar11 + 8);
  if (*(int *)(lVar3 + 0x12034) < *(int *)(lVar3 + 0x12020)) {
    *(int *)(lVar3 + 0x12034) = *(int *)(lVar3 + 0x12034) + 1;
  }
  *(int *)(lVar3 + 0x12030) = *(int *)(lVar3 + 0x12030) + 1;
  iVar2 = *(int *)(lVar3 + 0x12030);
  if (*(int *)(lVar3 + 0x12020) <= *(int *)(lVar3 + 0x12030)) {
    *(undefined4 *)(lVar3 + 0x12030) = 0;
    iVar2 = iVar8;
  }
  FUN_140652e70(lVar3 + 0x420 + (longlong)iVar2 * 0x470,lVar11);
  *(undefined1 *)((longlong)iVar2 * 0x470 + 0x461 + lVar3) = 0;
  if (*(int *)(lVar3 + 0x12c54) < *(int *)(lVar3 + 0x12c40)) {
    *(int *)(lVar3 + 0x12c54) = *(int *)(lVar3 + 0x12c54) + 1;
  }
  *(int *)(lVar3 + 0x12c50) = *(int *)(lVar3 + 0x12c50) + 1;
  iVar2 = *(int *)(lVar3 + 0x12c50);
  if (*(int *)(lVar3 + 0x12c40) <= *(int *)(lVar3 + 0x12c50)) {
    *(undefined4 *)(lVar3 + 0x12c50) = 0;
    iVar2 = iVar8;
  }
  lVar4 = (longlong)iVar2;
  FUN_140c9a180(lVar11,&uStack_48);
  puVar1 = (undefined8 *)(lVar3 + 0x12040 + lVar4 * 0x30);
  *puVar1 = CONCAT44(uStack_34,iStack_38);
  puVar1[1] = uStack_30;
  puVar1 = (undefined8 *)(lVar3 + 0x12050 + lVar4 * 0x30);
  *puVar1 = uStack_48;
  puVar1[1] = uStack_40;
  *(double *)(lVar3 + 0x12060 + lVar4 * 0x30) = dVar12;
  *(undefined4 *)(lVar3 + 0x12068 + lVar4 * 0x30) = *(undefined4 *)(lVar11 + 0xc);
  return 0;
}

