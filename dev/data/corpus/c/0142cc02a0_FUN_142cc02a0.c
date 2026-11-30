
int FUN_142cc02a0(longlong param_1,longlong param_2)

{
  longlong *plVar1;
  char cVar2;
  undefined8 uVar3;
  int iVar4;
  int iVar5;
  longlong lVar6;
  
  if ((*(short *)(param_2 + 10) == *(short *)(param_1 + 0x194)) &&
     (*(short *)(param_2 + 0x12) == *(short *)(param_1 + 0x194))) {
    iVar5 = *(int *)(param_2 + 4);
    iVar4 = *(int *)(param_2 + 0xc);
    if ((-1 < iVar5) && (iVar5 < *(int *)(param_1 + 0x294))) {
      lVar6 = *(longlong *)(param_1 + 0x288);
      if (((((*(int *)((longlong)iVar5 * 0x1c0 + lVar6) == iVar5) && (-1 < iVar4)) &&
           (iVar4 < *(int *)(param_1 + 0x294))) &&
          ((*(int *)((longlong)iVar4 * 0x1c0 + lVar6) == iVar4 &&
           (*(short *)((longlong)iVar5 * 0x1c0 + 0x198 + lVar6) == *(short *)(param_2 + 8))))) &&
         (*(short *)((longlong)iVar4 * 0x1c0 + 0x198 + lVar6) == *(short *)(param_2 + 0x10))) {
        plVar1 = (longlong *)(param_1 + 0x390);
        if (*(int *)(param_1 + 0x3a4) != -1) {
          iVar5 = *(int *)(param_1 + 0x3a4);
          lVar6 = (longlong)iVar5 * 0xe0;
          *(undefined4 *)(param_1 + 0x3a4) = *(undefined4 *)(*plVar1 + 0xac + lVar6);
          *(int *)(*plVar1 + 0xac + lVar6) = iVar5;
          *(int *)(param_1 + 0x398) = *(int *)(param_1 + 0x398) + 1;
          iVar4 = iVar5 + 1;
          if (iVar5 + 1 < *(int *)(param_1 + 0x3a0)) {
            iVar4 = *(int *)(param_1 + 0x3a0);
          }
          *(int *)(param_1 + 0x3a0) = iVar4;
          if ((iVar5 != -1) &&
             (cVar2 = FUN_142cd8b60(*plVar1 + lVar6,param_1,param_2), cVar2 == '\0')) {
            *(undefined4 *)(lVar6 + 0xac + *plVar1) = *(undefined4 *)(param_1 + 0x3a4);
            *(int *)(param_1 + 0x398) = *(int *)(param_1 + 0x398) + -1;
            *(int *)(param_1 + 0x3a4) = iVar5;
            iVar5 = -1;
          }
          return iVar5;
        }
        iVar5 = *(int *)(param_1 + 0x39c) / 2 + *(int *)(param_1 + 0x39c);
        if (iVar5 < 2) {
          iVar5 = 2;
        }
        uVar3 = func_0x000142cadee0(iVar5 * 0xe0,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
        FUN_142efe950(uVar3,0,(longlong)iVar5 * 0xe0);
                    // WARNING: Subroutine does not return
        FUN_142efe2b0(uVar3,*plVar1,(longlong)*(int *)(param_1 + 0x39c) * 0xe0);
      }
    }
  }
  return -1;
}

