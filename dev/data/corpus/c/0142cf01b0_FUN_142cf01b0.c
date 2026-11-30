
void FUN_142cf01b0(longlong param_1,longlong param_2)

{
  int *piVar1;
  undefined8 *puVar2;
  int iVar3;
  longlong lVar4;
  undefined8 uVar5;
  longlong lVar6;
  longlong lVar7;
  longlong lVar8;
  longlong lVar9;
  undefined8 *puVar10;
  
  piVar1 = (int *)(param_1 + 0x34);
  lVar4 = *(longlong *)(*(longlong *)(param_2 + 0x20) + 0x28);
  lVar9 = *(longlong *)(lVar4 + 0x40);
  if (*(int *)(*(longlong *)(lVar9 + 0x38) + 0x28) == 5) {
    iVar3 = *piVar1;
    *piVar1 = iVar3 + 2;
    uVar5 = *(undefined8 *)(lVar9 + 0x38);
    puVar10 = (undefined8 *)((longlong)iVar3 * 0x60 + *(longlong *)(param_1 + 8));
    *puVar10 = 0;
    puVar2 = puVar10 + 0xc;
    puVar10[1] = 0;
    puVar10[2] = 0;
    *(undefined4 *)(puVar10 + 3) = 0;
    *puVar2 = 0;
    puVar10[0xd] = 0;
    puVar10[0xe] = 0;
    *(undefined4 *)(puVar10 + 0xf) = 0;
    puVar10[8] = 0;
    puVar10[0x14] = 0;
    puVar10[7] = param_2;
    puVar10[0x13] = uVar5;
    puVar10[9] = 0;
    puVar10[0x15] = 0;
    puVar10[4] = puVar2;
    puVar10[0x10] = puVar10;
    lVar6 = *(longlong *)(param_2 + 0x20);
    lVar7 = *(longlong *)(lVar9 + 0x28);
    lVar8 = *(longlong *)(lVar6 + 0x28);
    puVar10[6] = lVar9;
    *(undefined8 **)(lVar9 + 0x28) = puVar10;
    puVar10[5] = lVar8;
    *(undefined8 **)(lVar8 + 0x30) = puVar10;
    puVar10[0x12] = lVar6;
    *(undefined8 **)(lVar6 + 0x28) = puVar2;
    puVar10[0x11] = lVar7;
    *(undefined8 **)(lVar7 + 0x30) = puVar2;
  }
  FUN_142cf0cc0(param_1 + 0x50,lVar4);
  lVar9 = FUN_142cefd70(param_1,param_2);
  lVar4 = *(longlong *)(lVar9 + 0x40);
  if (*(int *)(*(longlong *)(lVar4 + 0x38) + 0x28) == 5) {
    iVar3 = *piVar1;
    *piVar1 = iVar3 + 2;
    uVar5 = *(undefined8 *)(lVar4 + 0x38);
    puVar10 = (undefined8 *)((longlong)iVar3 * 0x60 + *(longlong *)(param_1 + 8));
    *puVar10 = 0;
    puVar2 = puVar10 + 0xc;
    puVar10[1] = 0;
    puVar10[2] = 0;
    *(undefined4 *)(puVar10 + 3) = 0;
    *puVar2 = 0;
    puVar10[0xd] = 0;
    puVar10[0xe] = 0;
    *(undefined4 *)(puVar10 + 0xf) = 0;
    puVar10[8] = 0;
    puVar10[0x14] = 0;
    puVar10[7] = param_2;
    puVar10[0x13] = uVar5;
    puVar10[9] = 0;
    puVar10[0x15] = 0;
    puVar10[4] = puVar2;
    puVar10[0x10] = puVar10;
    lVar6 = *(longlong *)(param_2 + 0x20);
    lVar7 = *(longlong *)(lVar4 + 0x28);
    lVar8 = *(longlong *)(lVar6 + 0x28);
    puVar10[6] = lVar4;
    *(undefined8 **)(lVar4 + 0x28) = puVar10;
    puVar10[5] = lVar8;
    *(undefined8 **)(lVar8 + 0x30) = puVar10;
    puVar10[0x12] = lVar6;
    *(undefined8 **)(lVar6 + 0x28) = puVar2;
    puVar10[0x11] = lVar7;
    *(undefined8 **)(lVar7 + 0x30) = puVar2;
    *(undefined8 **)(lVar9 + 0x40) = puVar10;
  }
  else {
    *(undefined8 *)(lVar9 + 0x40) = *(undefined8 *)(param_2 + 0x20);
  }
  return;
}

