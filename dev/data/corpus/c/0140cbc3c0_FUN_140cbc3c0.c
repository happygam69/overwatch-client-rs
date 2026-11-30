
void FUN_140cbc3c0(longlong *param_1,int *param_2)

{
  longlong *plVar1;
  longlong lVar2;
  int iVar3;
  
  if (param_1[0x35b] != 0) {
    iVar3 = (int)param_1[0x12d] + -1;
    if (-1 < iVar3) {
      lVar2 = (longlong)iVar3;
      plVar1 = (longlong *)(lVar2 * 0x40 + param_1[300]);
      do {
        if (((int)plVar1[1] == *param_2) && (plVar1[2] == *(longlong *)(param_2 + 2))) {
          (**(code **)(*plVar1 + 8))();
          FUN_140ca6870(param_1 + 300,iVar3,1);
          break;
        }
        iVar3 = iVar3 + -1;
        plVar1 = plVar1 + -8;
        lVar2 = lVar2 + -1;
      } while (-1 < lVar2);
    }
    (**(code **)(*param_1 + 0x68))(param_1,1);
  }
  return;
}

