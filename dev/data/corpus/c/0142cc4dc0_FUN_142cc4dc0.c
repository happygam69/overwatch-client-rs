
int FUN_142cc4dc0(longlong *param_1)

{
  undefined8 uVar1;
  int iVar2;
  int iVar3;
  
  if (*(int *)((longlong)param_1 + 0x14) == -1) {
    iVar3 = *(int *)((longlong)param_1 + 0xc) / 2 + *(int *)((longlong)param_1 + 0xc);
    if (iVar3 < 2) {
      iVar3 = 2;
    }
    uVar1 = func_0x000142cadee0(iVar3 * 0x18,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(uVar1,0,(longlong)iVar3 * 0x18);
                    // WARNING: Subroutine does not return
    FUN_142efe2b0(uVar1,*param_1,(longlong)*(int *)((longlong)param_1 + 0xc) * 0x18);
  }
  iVar3 = *(int *)((longlong)param_1 + 0x14);
  *(undefined4 *)((longlong)param_1 + 0x14) = *(undefined4 *)(*param_1 + (longlong)iVar3 * 0x18);
  *(int *)(*param_1 + (longlong)iVar3 * 0x18) = iVar3;
  *(int *)(param_1 + 1) = (int)param_1[1] + 1;
  iVar2 = iVar3 + 1;
  if (iVar3 + 1 < (int)param_1[2]) {
    iVar2 = (int)param_1[2];
  }
  *(int *)(param_1 + 2) = iVar2;
  return iVar3;
}

