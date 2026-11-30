
void FUN_142cc00d0(longlong param_1,int param_2,int param_3)

{
  longlong *plVar1;
  char cVar2;
  int iVar3;
  bool bVar4;
  char cVar5;
  undefined8 uVar6;
  int iVar7;
  int iVar8;
  longlong lVar9;
  
  cVar5 = *(char *)((longlong)param_2 * 0xc0 + 0x20 + *(longlong *)(param_1 + 0x2b8));
  cVar2 = *(char *)((longlong)param_3 * 0xc0 + 0x20 + *(longlong *)(param_1 + 0x2b8));
  if ((cVar5 == '\x03') || (cVar5 == '\x04')) {
    bVar4 = true;
  }
  else {
    bVar4 = false;
  }
  if ((!bVar4) || (1 < (byte)(cVar2 - 3U))) {
    plVar1 = (longlong *)(param_1 + 0x348);
    iVar8 = param_2;
    if (cVar2 <= cVar5) {
      iVar8 = param_3;
      param_3 = param_2;
    }
    if (*(int *)(param_1 + 0x35c) == -1) {
      iVar8 = *(int *)(param_1 + 0x354) / 2 + *(int *)(param_1 + 0x354);
      if (iVar8 < 2) {
        iVar8 = 2;
      }
      uVar6 = func_0x000142cadee0(iVar8 * 0x58,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
      FUN_142efe950(uVar6,0,(longlong)iVar8 * 0x58);
                    // WARNING: Subroutine does not return
      FUN_142efe2b0(uVar6,*plVar1,(longlong)*(int *)(param_1 + 0x354) * 0x58);
    }
    iVar3 = *(int *)(param_1 + 0x35c);
    lVar9 = (longlong)iVar3 * 0x58;
    *(undefined4 *)(param_1 + 0x35c) = *(undefined4 *)(*plVar1 + 0xc + lVar9);
    *(int *)(*plVar1 + 0xc + lVar9) = iVar3;
    *(int *)(param_1 + 0x350) = *(int *)(param_1 + 0x350) + 1;
    iVar7 = iVar3 + 1;
    if (iVar3 + 1 < *(int *)(param_1 + 0x358)) {
      iVar7 = *(int *)(param_1 + 0x358);
    }
    *(int *)(param_1 + 0x358) = iVar7;
    if ((iVar3 != -1) &&
       (cVar5 = FUN_142cc4f50(*plVar1 + lVar9,param_1,param_3,iVar8), cVar5 == '\0')) {
      *(undefined4 *)(*plVar1 + 0xc + lVar9) = *(undefined4 *)(param_1 + 0x35c);
      *(int *)(param_1 + 0x350) = *(int *)(param_1 + 0x350) + -1;
      *(int *)(param_1 + 0x35c) = iVar3;
    }
  }
  return;
}

