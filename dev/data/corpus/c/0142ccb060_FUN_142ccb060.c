
void FUN_142ccb060(longlong *param_1,uint param_2)

{
  longlong lVar1;
  ulonglong uVar2;
  uint uVar3;
  ulonglong uVar4;
  ulonglong uVar5;
  int iVar6;
  
  if ((param_2 & param_2 - 1) != 0) {
    param_2 = (int)param_2 >> 1 | param_2;
    param_2 = (int)param_2 >> 2 | param_2;
    param_2 = (int)param_2 >> 4 | param_2;
    param_2 = (int)param_2 >> 8 | param_2;
    param_2 = ((int)param_2 >> 0x10 | param_2) + 1;
  }
  *(uint *)(param_1 + 4) = param_2;
  lVar1 = func_0x000142cadee0(param_2 * 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  iVar6 = (int)param_1[4];
  uVar5 = 0;
  param_1[3] = lVar1;
  uVar2 = uVar5;
  uVar4 = uVar5;
  if (0 < iVar6) {
    do {
      uVar3 = (int)uVar4 + 1;
      *(undefined4 *)(uVar2 + param_1[3]) = 0xffffffff;
      iVar6 = (int)param_1[4];
      uVar2 = uVar2 + 4;
      uVar4 = (ulonglong)uVar3;
    } while ((int)uVar3 < iVar6);
  }
  if (iVar6 == 0) {
    *param_1 = 0;
    param_1[1] = 0;
    *(undefined4 *)(param_1 + 2) = 0;
    *(undefined4 *)((longlong)param_1 + 0x14) = 0xffffffff;
  }
  else {
    lVar1 = func_0x000142cadee0(iVar6 << 5,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    FUN_142efe950(lVar1,0,(longlong)iVar6 << 5);
    *param_1 = lVar1;
    *(int *)((longlong)param_1 + 0xc) = iVar6;
    *(undefined4 *)(param_1 + 1) = 0;
    param_1[2] = 0;
    uVar2 = uVar5;
    if (0 < iVar6 + -1) {
      do {
        uVar3 = (int)uVar2 + 1;
        *(uint *)(uVar5 + 0x10 + *param_1) = uVar3;
        iVar6 = *(int *)((longlong)param_1 + 0xc);
        uVar5 = uVar5 + 0x20;
        uVar2 = (ulonglong)uVar3;
      } while ((int)uVar3 < iVar6 + -1);
    }
    *(undefined4 *)((longlong)iVar6 * 0x20 + -0x10 + *param_1) = 0xffffffff;
  }
  return;
}

