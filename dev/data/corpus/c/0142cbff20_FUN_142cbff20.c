
int FUN_142cbff20(longlong param_1,undefined8 param_2)

{
  longlong *plVar1;
  int iVar2;
  undefined8 uVar3;
  int iVar4;
  longlong lVar5;
  int iVar6;
  
  plVar1 = (longlong *)(param_1 + 0x288);
  iVar6 = *(int *)(param_1 + 0x294);
  if (*(int *)(param_1 + 0x29c) == -1) {
    iVar6 = iVar6 / 2 + iVar6;
    if (iVar6 < 2) {
      iVar6 = 2;
    }
    uVar3 = func_0x000142cadee0(iVar6 * 0x1c0,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar3,0,(longlong)iVar6 * 0x1c0);
                    // WARNING: Subroutine does not return
    FUN_142efe2b0(uVar3,*plVar1,(longlong)*(int *)(param_1 + 0x294) * 0x1c0);
  }
  iVar2 = *(int *)(param_1 + 0x29c);
  lVar5 = (longlong)iVar2 * 0x1c0;
  *(undefined4 *)(param_1 + 0x29c) = *(undefined4 *)(*plVar1 + lVar5);
  *(int *)(*plVar1 + lVar5) = iVar2;
  *(int *)(param_1 + 0x290) = *(int *)(param_1 + 0x290) + 1;
  iVar4 = iVar2 + 1;
  if (iVar2 + 1 < *(int *)(param_1 + 0x298)) {
    iVar4 = *(int *)(param_1 + 0x298);
  }
  *(int *)(param_1 + 0x298) = iVar4;
  FUN_142cb0700(*plVar1 + lVar5,param_1,param_2);
  if (iVar6 < *(int *)(param_1 + 0x294)) {
    uVar3 = func_0x000142cadee0(*(int *)(param_1 + 0x294) * 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
                    // WARNING: Subroutine does not return
    FUN_142efe2b0(uVar3,*(undefined8 *)(param_1 + 0x180),(longlong)iVar6);
  }
  return iVar2;
}

