
uint FUN_142cf3150(longlong *param_1,undefined8 param_2,int param_3,undefined8 param_4,uint param_5)

{
  int iVar1;
  undefined8 uVar2;
  int iVar3;
  
  iVar1 = FUN_142cbb720(param_1 + (longlong)(int)param_5 * 5 + 6,param_2,(longlong)param_3);
  *(int *)(param_1 + 0x1a) = (int)param_1[0x1a] + 1;
  iVar3 = (int)param_1[1];
  param_5 = iVar1 << 2 | param_5;
  if (*(int *)((longlong)param_1 + 0xc) == iVar3) {
    iVar3 = iVar3 + (iVar3 >> 1);
    if (iVar3 < 2) {
      iVar3 = 2;
    }
    *(int *)(param_1 + 1) = iVar3;
    uVar2 = func_0x000142cadee0(iVar3 * 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
                    // WARNING: Subroutine does not return
    FUN_142efe2b0(uVar2,*param_1,(longlong)*(int *)((longlong)param_1 + 0xc) << 2);
  }
  *(uint *)(*param_1 + (longlong)*(int *)((longlong)param_1 + 0xc) * 4) = param_5;
  *(int *)((longlong)param_1 + 0xc) = *(int *)((longlong)param_1 + 0xc) + 1;
  return param_5;
}

