
void FUN_142cfcfc0(longlong *param_1)

{
  undefined8 uVar1;
  longlong lVar2;
  longlong *plVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  
  plVar3 = (longlong *)param_1[2];
  if (plVar3 == (longlong *)0x0) {
    iVar4 = *(int *)((longlong)param_1 + 0xc);
    if ((int)param_1[1] == iVar4) {
      iVar4 = (iVar4 >> 1) + iVar4;
      if (iVar4 < 8) {
        iVar4 = 8;
      }
      uVar1 = func_0x000142cadee0(iVar4 * 8,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
                    // WARNING: Subroutine does not return
      FUN_142efe2b0(uVar1,*param_1,(longlong)*(int *)((longlong)param_1 + 0xc) << 3);
    }
    plVar3 = (longlong *)(*param_1 + (longlong)(int)param_1[1] * 8);
    *(int *)(param_1 + 1) = (int)param_1[1] + 1;
    lVar2 = func_0x000142cadee0(*(int *)((longlong)param_1 + 0x1c) * (int)param_1[3],0x10,
                                &DAT_142f7aa00,0,&DAT_142f7aa00);
    iVar6 = 0;
    *plVar3 = lVar2;
    iVar4 = *(int *)((longlong)param_1 + 0x1c);
    if (0 < iVar4 + -1) {
      do {
        iVar5 = iVar6 + 1;
        *(longlong *)((longlong)((int)param_1[3] * iVar6) + *plVar3) =
             (longlong)(iVar5 * (int)param_1[3]) + *plVar3;
        iVar4 = *(int *)((longlong)param_1 + 0x1c);
        iVar6 = iVar5;
      } while (iVar5 < iVar4 + -1);
    }
    *(undefined8 *)((longlong)((iVar4 + -1) * (int)param_1[3]) + *plVar3) = 0;
    plVar3 = (longlong *)*plVar3;
    param_1[2] = (longlong)plVar3;
  }
  param_1[2] = *plVar3;
  return;
}

