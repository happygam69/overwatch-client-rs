
ulonglong FUN_140ca7b70(longlong param_1,int param_2,uint param_3)

{
  int iVar1;
  uint uVar2;
  ulonglong in_RAX;
  longlong lVar3;
  
  if (*(longlong *)(param_1 + 0x1ad8) != 0) {
    iVar1 = *(int *)(param_1 + 0x698);
    in_RAX = 0;
    if (0 < iVar1) {
      do {
        lVar3 = (longlong)(int)in_RAX * 0x30 + *(longlong *)(param_1 + 0x690);
        if ((*(uint *)(lVar3 + 0x1c) <= param_3) && (param_3 < *(uint *)(lVar3 + 0x20))) {
          if (lVar3 != 0) {
            while( true ) {
              if (*(int *)(*(longlong *)(lVar3 + 0x28) + 0x10) == param_2) {
                return CONCAT71((int7)(in_RAX >> 8),1);
              }
              uVar2 = (int)in_RAX + 1;
              in_RAX = (ulonglong)uVar2;
              if (iVar1 <= (int)uVar2) break;
              while( true ) {
                lVar3 = (longlong)(int)in_RAX * 0x30 + *(longlong *)(param_1 + 0x690);
                if ((*(uint *)(lVar3 + 0x1c) <= param_3) && (param_3 < *(uint *)(lVar3 + 0x20)))
                break;
                uVar2 = (int)in_RAX + 1;
                in_RAX = (ulonglong)uVar2;
                if (iVar1 <= (int)uVar2) {
                  return (ulonglong)(uint3)(uVar2 >> 8) << 8;
                }
              }
              if (lVar3 == 0) {
                return in_RAX & 0xffffffffffffff00;
              }
            }
          }
          break;
        }
        uVar2 = (int)in_RAX + 1;
        in_RAX = (ulonglong)uVar2;
      } while ((int)uVar2 < iVar1);
    }
  }
  return in_RAX & 0xffffffffffffff00;
}

