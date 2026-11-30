
void FUN_142cc1450(longlong param_1,undefined8 *param_2)

{
  undefined8 *puVar1;
  int iVar2;
  longlong lVar3;
  undefined8 uVar4;
  longlong lVar5;
  
  iVar2 = *(int *)(param_1 + 0xa08);
  if (*(int *)(param_1 + 0xa0c) == iVar2) {
    *(int *)(param_1 + 0xa08) = iVar2 * 2;
    uVar4 = func_0x000142cadee0(iVar2 * 0xa0,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
                    // WARNING: Subroutine does not return
    FUN_142efe2b0(uVar4,*(undefined8 *)(param_1 + 0xa00),(longlong)*(int *)(param_1 + 0xa0c) * 0x50)
    ;
  }
  lVar5 = (longlong)*(int *)(param_1 + 0xa0c);
  uVar4 = param_2[1];
  lVar3 = *(longlong *)(param_1 + 0xa00);
  puVar1 = (undefined8 *)(lVar3 + lVar5 * 0x50);
  *puVar1 = *param_2;
  puVar1[1] = uVar4;
  uVar4 = param_2[3];
  puVar1 = (undefined8 *)(lVar3 + 0x10 + lVar5 * 0x50);
  *puVar1 = param_2[2];
  puVar1[1] = uVar4;
  uVar4 = param_2[5];
  puVar1 = (undefined8 *)(lVar3 + 0x20 + lVar5 * 0x50);
  *puVar1 = param_2[4];
  puVar1[1] = uVar4;
  uVar4 = param_2[7];
  puVar1 = (undefined8 *)(lVar3 + 0x30 + lVar5 * 0x50);
  *puVar1 = param_2[6];
  puVar1[1] = uVar4;
  uVar4 = param_2[9];
  puVar1 = (undefined8 *)(lVar3 + 0x40 + lVar5 * 0x50);
  *puVar1 = param_2[8];
  puVar1[1] = uVar4;
  *(int *)(param_1 + 0xa0c) = *(int *)(param_1 + 0xa0c) + 1;
  return;
}

