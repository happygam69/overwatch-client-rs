
longlong FUN_140cb1a30(longlong *param_1)

{
  longlong lVar1;
  undefined8 *puVar2;
  int iVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  iVar5 = (int)param_1[1] + 1;
  iVar6 = *(int *)((longlong)param_1 + 0xc) * 2;
  iVar3 = iVar6 >> 1;
  if (iVar5 <= iVar3) {
    puVar2 = (undefined8 *)((longlong)(int)param_1[1] * 0x20 + *param_1);
    *puVar2 = 0;
    puVar2[1] = 0;
    puVar2[2] = 0;
    puVar2[3] = 0;
    iVar6 = (int)param_1[1];
    *(int *)(param_1 + 1) = iVar6 + 1;
    return (longlong)iVar6 * 0x20 + *param_1;
  }
  iVar4 = iVar5;
  if ((iVar3 != 0) && (iVar4 = iVar3 + (iVar6 >> 2), iVar4 < iVar5)) {
    iVar4 = iVar5;
  }
  lVar1 = func_0x000141c23490(&PTR_PTR_143a01d18,iVar4 << 5,1);
  if (lVar1 == 0) {
    lVar1 = *param_1;
    iVar4 = *(int *)((longlong)param_1 + 0xc) * 2 >> 1;
    if (lVar1 == 0) {
      return 0;
    }
  }
  iVar6 = (int)param_1[1];
  if (iVar4 < (int)param_1[1]) {
    iVar6 = iVar4;
  }
                    // WARNING: Subroutine does not return
  FUN_142efe2b0(lVar1,*param_1,(longlong)iVar6 << 5);
}

