
void FUN_142cc1390(longlong param_1,undefined8 *param_2)

{
  int iVar1;
  undefined8 uVar2;
  
  iVar1 = *(int *)(param_1 + 0x108);
  if (*(int *)(param_1 + 0x10c) == iVar1) {
    *(int *)(param_1 + 0x108) = iVar1 * 2;
    uVar2 = func_0x000142cadee0(iVar1 << 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
                    // WARNING: Subroutine does not return
    FUN_142efe2b0(uVar2,*(undefined8 *)(param_1 + 0x100),(longlong)*(int *)(param_1 + 0x10c) << 3);
  }
  *(undefined8 *)(*(longlong *)(param_1 + 0x100) + (longlong)*(int *)(param_1 + 0x10c) * 8) =
       *param_2;
  *(int *)(param_1 + 0x10c) = *(int *)(param_1 + 0x10c) + 1;
  return;
}

