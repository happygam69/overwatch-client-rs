
void FUN_142cee2b0(undefined8 *param_1)

{
  undefined8 uVar1;
  int iVar2;
  
  if (*(int *)((longlong)param_1 + 0x14) < *(int *)(param_1 + 2)) {
    func_0x000142cadf00(*param_1);
    iVar2 = (*(int *)(param_1 + 2) >> 1) + *(int *)(param_1 + 2);
    *(int *)((longlong)param_1 + 0x14) = iVar2;
    uVar1 = func_0x000142cadee0(iVar2,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    *param_1 = uVar1;
  }
  return;
}

