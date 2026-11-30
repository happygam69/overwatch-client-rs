
void FUN_142cd00c0(longlong param_1,undefined4 *param_2)

{
  int iVar1;
  undefined8 uVar2;
  
  iVar1 = *(int *)(param_1 + 0x208);
  if (*(int *)(param_1 + 0x20c) == iVar1) {
    *(int *)(param_1 + 0x208) = iVar1 * 2;
    uVar2 = func_0x000142cadee0(iVar1 * 8,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
                    // WARNING: Subroutine does not return
    FUN_142efe2b0(uVar2,*(undefined8 *)(param_1 + 0x200),(longlong)*(int *)(param_1 + 0x20c) << 2);
  }
  *(undefined4 *)(*(longlong *)(param_1 + 0x200) + (longlong)*(int *)(param_1 + 0x20c) * 4) =
       *param_2;
  *(int *)(param_1 + 0x20c) = *(int *)(param_1 + 0x20c) + 1;
  return;
}

