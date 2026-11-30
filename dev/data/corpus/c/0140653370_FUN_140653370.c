
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

longlong FUN_140653370(longlong *param_1)

{
  undefined8 *puVar1;
  longlong lVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  iVar6 = (int)param_1[1] + 1;
  iVar5 = *(int *)((longlong)param_1 + 0xc) * 2;
  iVar3 = iVar5 >> 1;
  if (iVar6 <= iVar3) {
    puVar1 = (undefined8 *)(*param_1 + (longlong)(int)param_1[1] * 0xc);
    *puVar1 = 0;
    *(undefined4 *)(puVar1 + 1) = 0;
    *(undefined4 *)puVar1 = _DAT_1441880e8;
    iVar5 = (int)param_1[1];
    *(int *)(param_1 + 1) = iVar5 + 1;
    return *param_1 + (longlong)iVar5 * 0xc;
  }
  iVar4 = iVar6;
  if ((iVar3 != 0) && (iVar4 = iVar3 + (iVar5 >> 2), iVar4 < iVar6)) {
    iVar4 = iVar6;
  }
  lVar2 = func_0x000141c23490(&PTR_PTR_143a01d18,iVar4 * 0xc,1);
  if (lVar2 == 0) {
    lVar2 = *param_1;
    iVar4 = *(int *)((longlong)param_1 + 0xc) * 2 >> 1;
    if (lVar2 == 0) {
      return 0;
    }
  }
  iVar5 = (int)param_1[1];
  if (iVar4 < (int)param_1[1]) {
    iVar5 = iVar4;
  }
                    // WARNING: Subroutine does not return
  FUN_142efe2b0(lVar2,*param_1,(longlong)iVar5 * 0xc);
}

