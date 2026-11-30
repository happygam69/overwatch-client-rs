
void FUN_140cbc250(longlong param_1,int *param_2)

{
  longlong *plVar1;
  longlong lVar2;
  int iVar3;
  undefined1 auStack_38 [48];
  
  if (*(longlong *)(param_1 + 0x1ad8) != 0) {
    iVar3 = *(int *)(param_1 + 0x698) + -1;
    if (-1 < iVar3) {
      lVar2 = (longlong)iVar3;
      plVar1 = (longlong *)(lVar2 * 0x30 + *(longlong *)(param_1 + 0x690));
      while (((int)plVar1[1] != *param_2 || (plVar1[2] != *(longlong *)(param_2 + 2)))) {
        iVar3 = iVar3 + -1;
        plVar1 = plVar1 + -6;
        lVar2 = lVar2 + -1;
        if (lVar2 < 0) {
          return;
        }
      }
      (**(code **)(*plVar1 + 8))();
      FUN_140ca8c40((longlong *)(param_1 + 0x690),auStack_38,iVar3);
    }
  }
  return;
}

