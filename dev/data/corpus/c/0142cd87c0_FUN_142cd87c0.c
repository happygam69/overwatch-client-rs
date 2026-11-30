
int FUN_142cd87c0(longlong *param_1)

{
  undefined8 uVar1;
  int iVar2;
  int *piVar3;
  int iVar4;
  
  if (*(int *)((longlong)param_1 + 0x14) == -1) {
    iVar4 = *(int *)((longlong)param_1 + 0xc) / 2 + *(int *)((longlong)param_1 + 0xc);
    if (iVar4 < 2) {
      iVar4 = 2;
    }
    uVar1 = func_0x000142cadee0(iVar4 * 0x120,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar1,0,(longlong)iVar4 * 0x120);
                    // WARNING: Subroutine does not return
    FUN_142efe2b0(uVar1,*param_1,(longlong)*(int *)((longlong)param_1 + 0xc) * 0x120);
  }
  iVar4 = *(int *)((longlong)param_1 + 0x14);
  piVar3 = (int *)((longlong)iVar4 * 0x120 + *param_1);
  *(int *)((longlong)param_1 + 0x14) = *piVar3;
  *piVar3 = iVar4;
  *(int *)(param_1 + 1) = (int)param_1[1] + 1;
  iVar2 = iVar4 + 1;
  if (iVar4 + 1 < (int)param_1[2]) {
    iVar2 = (int)param_1[2];
  }
  *(int *)(param_1 + 2) = iVar2;
  return iVar4;
}

