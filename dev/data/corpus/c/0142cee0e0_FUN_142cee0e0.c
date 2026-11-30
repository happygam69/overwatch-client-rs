
longlong FUN_142cee0e0(longlong *param_1,int param_2)

{
  longlong *plVar1;
  undefined8 uVar2;
  longlong lVar3;
  int iVar4;
  longlong *plVar5;
  uint uVar6;
  
  iVar4 = *(int *)((longlong)param_1 + 0x24);
  plVar1 = param_1 + 4;
  if ((int)*plVar1 == iVar4) {
    iVar4 = iVar4 + (iVar4 >> 1);
    *(int *)((longlong)param_1 + 0x24) = iVar4;
    uVar2 = func_0x000142cadee0(iVar4 * 0x10,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
                    // WARNING: Subroutine does not return
    FUN_142efe2b0(uVar2,param_1[3],(longlong)(int)*plVar1 << 4);
  }
  uVar6 = param_2 + 0xfU & 0xfffffff0;
  plVar5 = (longlong *)((longlong)(int)*plVar1 * 0x10 + param_1[3]);
  *(uint *)(plVar5 + 1) = uVar6;
  if (*(int *)((longlong)param_1 + 0x14) < (int)((int)param_1[1] + uVar6)) {
    if (DAT_1442a1771 == '\0') {
      DAT_1442a1771 = '\x01';
    }
    lVar3 = func_0x000142cadee0(param_2,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    *plVar5 = lVar3;
    *(undefined1 *)((longlong)plVar5 + 0xc) = 1;
  }
  else {
    *plVar5 = (longlong)(int)param_1[1] + *param_1;
    *(undefined1 *)((longlong)plVar5 + 0xc) = 0;
    *(uint *)(param_1 + 1) = (int)param_1[1] + uVar6;
  }
  *(int *)((longlong)param_1 + 0xc) = *(int *)((longlong)param_1 + 0xc) + uVar6;
  iVar4 = *(int *)((longlong)param_1 + 0xc);
  if (*(int *)((longlong)param_1 + 0xc) < (int)param_1[2]) {
    iVar4 = (int)param_1[2];
  }
  *(int *)plVar1 = (int)*plVar1 + 1;
  *(int *)(param_1 + 2) = iVar4;
  return *plVar5;
}

