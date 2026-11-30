
void FUN_142cd95f0(longlong param_1,longlong param_2,undefined4 param_3)

{
  int iVar1;
  uint uVar2;
  uint uVar3;
  longlong *plVar4;
  int iVar5;
  longlong lVar6;
  longlong lVar7;
  longlong lVar8;
  longlong lVar9;
  
  plVar4 = *(longlong **)(param_2 + 0x168);
  if (plVar4 != (longlong *)0x0) {
    (**(code **)(*plVar4 + 0x10))
              (plVar4,CONCAT26(*(undefined2 *)(param_2 + 0x194),
                               CONCAT24(*(undefined2 *)(param_1 + 0xd0),param_3)));
  }
  switch(*(undefined1 *)(param_1 + 0xa4)) {
  case 1:
    iVar5 = *(int *)(param_1 + 0xa8);
    *(undefined4 *)((longlong)iVar5 * 0x60 + *(longlong *)(param_2 + 0x3a8)) =
         *(undefined4 *)(param_2 + 0x3bc);
    *(int *)(param_2 + 0x3b0) = *(int *)(param_2 + 0x3b0) + -1;
    *(int *)(param_2 + 0x3bc) = iVar5;
    break;
  case 2:
    iVar5 = *(int *)(param_1 + 0xa8);
    *(undefined4 *)((longlong)iVar5 * 0x110 + *(longlong *)(param_2 + 0x3c0)) =
         *(undefined4 *)(param_2 + 0x3d4);
    *(int *)(param_2 + 0x3c8) = *(int *)(param_2 + 0x3c8) + -1;
    *(int *)(param_2 + 0x3d4) = iVar5;
    break;
  case 3:
    iVar5 = *(int *)(param_1 + 0xa8);
    *(undefined4 *)(*(longlong *)(param_2 + 0x3d8) + (longlong)iVar5 * 4) =
         *(undefined4 *)(param_2 + 0x3ec);
    *(int *)(param_2 + 0x3e0) = *(int *)(param_2 + 0x3e0) + -1;
    *(int *)(param_2 + 0x3ec) = iVar5;
    break;
  case 4:
    iVar5 = *(int *)(param_1 + 0xa8);
    *(undefined4 *)((longlong)iVar5 * 0x120 + *(longlong *)(param_2 + 0x3f0)) =
         *(undefined4 *)(param_2 + 0x404);
    *(int *)(param_2 + 0x3f8) = *(int *)(param_2 + 0x3f8) + -1;
    *(int *)(param_2 + 0x404) = iVar5;
    break;
  case 5:
    iVar5 = *(int *)(param_1 + 0xa8);
    *(undefined4 *)((longlong)iVar5 * 0x1d0 + *(longlong *)(param_2 + 0x408)) =
         *(undefined4 *)(param_2 + 0x41c);
    *(int *)(param_2 + 0x410) = *(int *)(param_2 + 0x410) + -1;
    *(int *)(param_2 + 0x41c) = iVar5;
    break;
  case 6:
    iVar5 = *(int *)(param_1 + 0xa8);
    *(undefined4 *)((longlong)iVar5 * 0x2e0 + *(longlong *)(param_2 + 0x420)) =
         *(undefined4 *)(param_2 + 0x434);
    *(int *)(param_2 + 0x428) = *(int *)(param_2 + 0x428) + -1;
    *(int *)(param_2 + 0x434) = iVar5;
    break;
  case 7:
    iVar5 = *(int *)(param_1 + 0xa8);
    *(undefined4 *)((longlong)iVar5 * 0x310 + *(longlong *)(param_2 + 0x438)) =
         *(undefined4 *)(param_2 + 0x44c);
    *(int *)(param_2 + 0x440) = *(int *)(param_2 + 0x440) + -1;
    *(int *)(param_2 + 0x44c) = iVar5;
    break;
  case 8:
    iVar5 = *(int *)(param_1 + 0xa8);
    *(undefined4 *)((longlong)iVar5 * 0x180 + *(longlong *)(param_2 + 0x450)) =
         *(undefined4 *)(param_2 + 0x464);
    *(int *)(param_2 + 0x458) = *(int *)(param_2 + 0x458) + -1;
    *(int *)(param_2 + 0x464) = iVar5;
    break;
  case 9:
    iVar5 = *(int *)(param_1 + 0xa8);
    *(undefined4 *)((longlong)iVar5 * 0x200 + *(longlong *)(param_2 + 0x468)) =
         *(undefined4 *)(param_2 + 0x47c);
    *(int *)(param_2 + 0x470) = *(int *)(param_2 + 0x470) + -1;
    *(int *)(param_2 + 0x47c) = iVar5;
  }
  lVar6 = *(longlong *)(param_2 + 0x288);
  iVar5 = *(int *)(param_1 + 0xb0);
  iVar1 = *(int *)(param_1 + 0xbc);
  lVar9 = (longlong)iVar5 * 0x1c0 + lVar6;
  lVar8 = (longlong)iVar1 * 0x1c0 + lVar6;
  FUN_142cb1620(lVar9,param_2,1);
  FUN_142cb1620(lVar8,param_2,1);
  uVar2 = *(uint *)(param_1 + 0xb8);
  plVar4 = (longlong *)(param_2 + 0x390);
  uVar3 = *(uint *)(param_1 + 0xb4);
  if (uVar2 != 0xffffffff) {
    *(uint *)(((longlong)(int)uVar2 >> 1) * 0xe0 + ((ulonglong)(uVar2 & 1) + 0xf) * 0xc + *plVar4) =
         uVar3;
  }
  if (uVar3 != 0xffffffff) {
    *(uint *)(((longlong)(int)uVar3 >> 1) * 0xe0 + (ulonglong)(uVar3 & 1) * 0xc + 0xb8 + *plVar4) =
         uVar2;
  }
  if (*(int *)(param_1 + 0xac) * 2 == *(int *)(lVar9 + 0x160)) {
    *(uint *)(lVar9 + 0x160) = uVar3;
  }
  uVar2 = *(uint *)(param_1 + 0xc4);
  uVar3 = *(uint *)(param_1 + 0xc0);
  if (uVar2 != 0xffffffff) {
    *(uint *)(((longlong)(int)uVar2 >> 1) * 0xe0 + ((ulonglong)(uVar2 & 1) + 0xf) * 0xc + *plVar4) =
         uVar3;
  }
  if (uVar3 != 0xffffffff) {
    *(uint *)(((longlong)(int)uVar3 >> 1) * 0xe0 + (ulonglong)(uVar3 & 1) * 0xc + 0xb8 +
             *(longlong *)(param_2 + 0x390)) = uVar2;
  }
  if (*(int *)(param_1 + 0xac) * 2 + 1 == *(int *)(lVar8 + 0x160)) {
    *(uint *)(lVar8 + 0x160) = uVar3;
  }
  if (*(char *)(param_1 + 0xd2) == '\0') {
    lVar7 = (longlong)iVar1;
    if (*(int *)(lVar9 + 0x15c) < *(int *)(lVar8 + 0x15c)) {
      lVar7 = (longlong)iVar5;
    }
    iVar5 = *(int *)(lVar7 * 0x1c0 + 0x158 + lVar6);
    if (iVar5 != -1) {
      lVar6 = *(longlong *)(param_2 + 0x2b8);
      do {
        FUN_142cf3390(param_2 + 0x1b0,*(undefined4 *)(lVar6 + 0xa4 + (longlong)iVar5 * 0xc0));
        lVar6 = *(longlong *)(param_2 + 0x2b8);
        iVar5 = *(int *)(lVar6 + 0x54 + (longlong)iVar5 * 0xc0);
      } while (iVar5 != -1);
    }
    *(undefined1 *)(param_2 + 400) = 1;
  }
  return;
}

