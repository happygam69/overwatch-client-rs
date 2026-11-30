
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cb67a0(longlong param_1,int *param_2)

{
  undefined8 uVar1;
  int iVar2;
  longlong lVar3;
  uint uVar4;
  longlong lVar5;
  ulonglong uVar6;
  undefined1 local_28 [32];
  
  if (*(longlong *)(param_1 + 0x1ad8) != 0) {
    iVar2 = *(int *)(param_1 + 0x698) + -1;
    if (-1 < iVar2) {
      lVar5 = (longlong)iVar2;
      lVar3 = lVar5 * 0x30 + *(longlong *)(param_1 + 0x690);
      do {
        if ((*(int *)(lVar3 + 8) == *param_2) &&
           (*(longlong *)(lVar3 + 0x10) == *(longlong *)(param_2 + 2))) {
          *(int *)(lVar3 + 0x20) = param_2[4];
          break;
        }
        lVar3 = lVar3 + -0x30;
        lVar5 = lVar5 + -1;
      } while (-1 < lVar5);
    }
    func_0x000141bb8e80(local_28);
    uVar1 = *(undefined8 *)(param_2 + 2);
    if (DAT_143872cfb != '\0') {
      uVar6 = 0;
      if ((_DAT_143872cf8 & 0xffffff) != 0) {
        do {
          uVar4 = (uint)uVar6 + 1;
          (&DAT_143872cfc)[uVar6] = (&DAT_143872cfc)[uVar6] ^ (&DAT_143872cf0)[(uint)uVar6 & 7];
          uVar6 = (ulonglong)uVar4;
        } while (uVar4 < (_DAT_143872cf8 & 0xffffff));
      }
      _DAT_143872cf8 = _DAT_143872cf8 & 0xffffff;
    }
    FUN_141bb96d0(local_28,&DAT_143872cfc,uVar1);
    func_0x000141bb8ea0(local_28);
  }
  return;
}

