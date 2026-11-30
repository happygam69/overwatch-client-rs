
longlong FUN_140ca6e70(longlong param_1,longlong param_2,uint param_3)

{
  int iVar1;
  int iVar2;
  longlong lVar3;
  
  if ((param_2 != 0) && (*(longlong *)(param_1 + 0x1ad8) != 0)) {
    iVar1 = *(int *)(param_1 + 0x698);
    iVar2 = 0;
    if (0 < iVar1) {
      do {
        lVar3 = (longlong)iVar2 * 0x30 + *(longlong *)(param_1 + 0x690);
        if ((*(uint *)(lVar3 + 0x1c) <= param_3) && (param_3 < *(uint *)(lVar3 + 0x20))) {
          if (lVar3 == 0) {
            return 0;
          }
          do {
            if (*(longlong *)(lVar3 + 0x28) == param_2) {
              return lVar3;
            }
            iVar2 = iVar2 + 1;
            if (iVar1 <= iVar2) {
              return 0;
            }
            while ((lVar3 = (longlong)iVar2 * 0x30 + *(longlong *)(param_1 + 0x690),
                   param_3 < *(uint *)(lVar3 + 0x1c) || (*(uint *)(lVar3 + 0x20) <= param_3))) {
              iVar2 = iVar2 + 1;
              if (iVar1 <= iVar2) {
                return 0;
              }
            }
          } while (lVar3 != 0);
          return 0;
        }
        iVar2 = iVar2 + 1;
      } while (iVar2 < iVar1);
    }
  }
  return 0;
}

