
void FUN_142cc53a0(longlong param_1,longlong param_2)

{
  longlong *plVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  longlong lVar5;
  longlong lVar6;
  
  uVar2 = *(uint *)(param_1 + 0x18);
  uVar3 = *(uint *)(param_1 + 0x1c);
  lVar6 = (longlong)*(int *)(param_1 + 0x14) * 0xc0 + *(longlong *)(param_2 + 0x2b8);
  lVar5 = (longlong)*(int *)(param_1 + 0x20) * 0xc0 + *(longlong *)(param_2 + 0x2b8);
  plVar1 = (longlong *)(param_2 + 0x348);
  if (uVar2 != 0xffffffff) {
    *(uint *)(((longlong)(int)uVar2 >> 1) * 0x58 + (ulonglong)(uVar2 & 1) * 0xc + 0x1c + *plVar1) =
         uVar3;
  }
  if (uVar3 != 0xffffffff) {
    *(uint *)(((longlong)(int)uVar3 >> 1) * 0x58 + ((ulonglong)(uVar3 & 1) + 2) * 0xc + *plVar1) =
         uVar2;
  }
  if (*(int *)(param_1 + 0xc) * 2 == *(int *)(lVar6 + 0x48)) {
    *(uint *)(lVar6 + 0x48) = uVar3;
  }
  *(int *)(lVar6 + 0x4c) = *(int *)(lVar6 + 0x4c) + -1;
  uVar2 = *(uint *)(param_1 + 0x24);
  uVar3 = *(uint *)(param_1 + 0x28);
  if (uVar2 != 0xffffffff) {
    *(uint *)(((longlong)(int)uVar2 >> 1) * 0x58 + (ulonglong)(uVar2 & 1) * 0xc + 0x1c + *plVar1) =
         uVar3;
  }
  if (uVar3 != 0xffffffff) {
    *(uint *)(((longlong)(int)uVar3 >> 1) * 0x58 + ((ulonglong)(uVar3 & 1) + 2) * 0xc +
             *(longlong *)(param_2 + 0x348)) = uVar2;
  }
  if (*(int *)(param_1 + 0xc) * 2 + 1 == *(int *)(lVar5 + 0x48)) {
    *(uint *)(lVar5 + 0x48) = uVar3;
  }
  *(int *)(lVar5 + 0x4c) = *(int *)(lVar5 + 0x4c) + -1;
  if (0 < *(int *)(param_1 + 0x38)) {
    func_0x000142cc0a40(param_2,*(undefined8 *)(param_1 + 0x30));
    *(undefined8 *)(param_1 + 0x30) = 0;
    *(undefined4 *)(param_1 + 0x38) = 0;
  }
  iVar4 = *(int *)(param_1 + 0x3c);
  if (*(char *)(param_1 + 0x50) == '\0') {
    *(undefined4 *)(*(longlong *)(param_2 + 0x360) + (longlong)iVar4 * 0x18) =
         *(undefined4 *)(param_2 + 0x374);
    *(int *)(param_2 + 0x368) = *(int *)(param_2 + 0x368) + -1;
    *(int *)(param_2 + 0x374) = iVar4;
  }
  else {
    FUN_142cfa930((longlong)iVar4 * 0x40 + *(longlong *)(param_2 + 0x378),param_2);
    iVar4 = *(int *)(param_1 + 0x3c);
    *(undefined4 *)((longlong)iVar4 * 0x40 + *(longlong *)(param_2 + 0x378)) =
         *(undefined4 *)(param_2 + 0x38c);
    *(int *)(param_2 + 0x380) = *(int *)(param_2 + 0x380) + -1;
    *(int *)(param_2 + 0x38c) = iVar4;
  }
  if (*(int *)(param_1 + 0x4c) != -1) {
    *(undefined4 *)(*(longlong *)(param_2 + 0x490) + (longlong)*(int *)(param_1 + 0x4c) * 4) =
         0xffffffff;
    *(undefined4 *)(param_1 + 0x4c) = 0xffffffff;
  }
  return;
}

