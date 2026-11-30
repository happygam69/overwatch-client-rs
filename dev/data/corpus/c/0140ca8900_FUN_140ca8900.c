
void FUN_140ca8900(longlong param_1,undefined4 param_2)

{
  longlong lVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  
  iVar4 = *(int *)(param_1 + 0x10a8) + 1;
  iVar5 = *(int *)(param_1 + 0x10ac) * 2;
  iVar2 = iVar5 >> 1;
  if (iVar4 <= iVar2) {
    *(undefined4 *)(*(longlong *)(param_1 + 0x10a0) + (longlong)*(int *)(param_1 + 0x10a8) * 4) =
         param_2;
    *(int *)(param_1 + 0x10a8) = *(int *)(param_1 + 0x10a8) + 1;
    return;
  }
  iVar3 = iVar4;
  if ((iVar2 != 0) && (iVar3 = iVar2 + (iVar5 >> 2), iVar3 < iVar4)) {
    iVar3 = iVar4;
  }
  lVar1 = func_0x000141c23490(&PTR_PTR_143a01d18,iVar3 * 4,1);
  if (lVar1 == 0) {
    lVar1 = *(longlong *)(param_1 + 0x10a0);
    iVar3 = *(int *)(param_1 + 0x10ac) * 2 >> 1;
    if (lVar1 == 0) {
      return;
    }
  }
  iVar5 = *(int *)(param_1 + 0x10a8);
  if (iVar3 < *(int *)(param_1 + 0x10a8)) {
    iVar5 = iVar3;
  }
                    // WARNING: Subroutine does not return
  FUN_142efe2b0(lVar1,*(undefined8 *)(param_1 + 0x10a0),(longlong)iVar5 << 2);
}

