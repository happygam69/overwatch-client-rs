
longlong * FUN_142cede40(longlong *param_1,int param_2,char param_3)

{
  longlong lVar1;
  int iVar2;
  longlong *plVar3;
  longlong lVar4;
  undefined8 *puVar5;
  undefined8 *puVar6;
  int iVar7;
  ulonglong uVar8;
  ulonglong uVar9;
  
  if (param_2 == 0) {
    return (longlong *)0x0;
  }
  if ((0x500 < param_2) && (param_3 != '\0')) {
    plVar3 = (longlong *)func_0x000142cadee0(param_2,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    return plVar3;
  }
  uVar9 = (ulonglong)*(byte *)((longlong)param_2 + 0x1442a1270);
  plVar3 = (longlong *)param_1[uVar9 + 2];
  if (plVar3 == (longlong *)0x0) {
    if ((int)param_1[1] == *(int *)((longlong)param_1 + 0xc)) {
      lVar1 = *param_1;
      iVar7 = *(int *)((longlong)param_1 + 0xc) + 0x80;
      *(int *)((longlong)param_1 + 0xc) = iVar7;
      lVar4 = func_0x000142cadee0(iVar7 * 0x10,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
      *param_1 = lVar4;
                    // WARNING: Subroutine does not return
      FUN_142efe2b0(lVar4,lVar1,(longlong)(int)param_1[1] << 4);
    }
    iVar7 = *(int *)(&UNK_1435ed140 + uVar9 * 4);
    plVar3 = (longlong *)((longlong)(int)param_1[1] * 0x10 + *param_1);
    *(int *)(param_1 + 1) = (int)param_1[1] + 1;
    iVar2 = (int)(0x5000 / (longlong)iVar7);
    *(int *)(plVar3 + 1) = iVar7;
    *(int *)((longlong)plVar3 + 0xc) = iVar2;
    puVar5 = (undefined8 *)func_0x000142cadee0(iVar2 * iVar7,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    *plVar3 = (longlong)puVar5;
    if (0 < (int)(iVar2 - 1U)) {
      uVar8 = (ulonglong)(iVar2 - 1U);
      puVar6 = puVar5;
      do {
        puVar5 = (undefined8 *)((longlong)puVar6 + (longlong)iVar7);
        *puVar6 = puVar5;
        uVar8 = uVar8 - 1;
        puVar6 = puVar5;
      } while (uVar8 != 0);
    }
    *puVar5 = 0;
    param_1[uVar9 + 2] = *(longlong *)*plVar3;
    plVar3 = (longlong *)*plVar3;
  }
  else {
    param_1[uVar9 + 2] = *plVar3;
  }
  return plVar3;
}

