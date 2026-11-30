
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

ulonglong FUN_140f773b0(undefined2 *param_1,longlong *param_2,uint *param_3)

{
  int iVar1;
  ulonglong uVar2;
  undefined8 uVar3;
  uint uVar4;
  ulonglong local_res10 [2];
  ulonglong local_res20;
  
  uVar2 = (**(code **)(*param_2 + 0x28))(param_2,&local_res20);
  if ((int)uVar2 < 0) {
    *(longlong *)(param_1 + 4) = (longlong)(int)uVar2;
    *param_1 = 0x203;
    uVar3 = func_0x000141c27010(uVar2 & 0xffffffff);
    if (DAT_14388315b != '\0') {
      uVar2 = 0;
      if ((_DAT_143883158 & 0xffffff) != 0) {
        do {
          uVar4 = (uint)uVar2 + 1;
          (&DAT_14388315c)[uVar2] =
               (&DAT_14388315c)[uVar2] ^ *(byte *)((ulonglong)((uint)uVar2 & 7) + 0x143883150);
          uVar2 = (ulonglong)uVar4;
        } while (uVar4 < (_DAT_143883158 & 0xffffff));
      }
      _DAT_143883158 = _DAT_143883158 & 0xffffff;
    }
    uVar2 = FUN_1409ea710(param_1 + 0xc,&DAT_14388315c,uVar3);
    return uVar2 & 0xffffffffffffff00;
  }
  if (local_res20 < 0x101) {
    *(undefined8 *)(param_1 + 4) = 6;
  }
  else {
    uVar2 = 0;
    local_res10[0] = 0;
    iVar1 = (**(code **)(*param_2 + 0x48))(param_2,param_3,0x101,local_res10);
    if (iVar1 < 0) {
      *(longlong *)(param_1 + 4) = (longlong)iVar1;
      *param_1 = 0x203;
      uVar3 = func_0x000141c27010(iVar1);
      if (DAT_14388319b != '\0') {
        if ((_DAT_143883198 & 0xffffff) != 0) {
          do {
            uVar4 = (uint)uVar2 + 1;
            (&DAT_14388319c)[uVar2] =
                 (&DAT_14388319c)[uVar2] ^ *(byte *)((ulonglong)((uint)uVar2 & 7) + 0x143883190);
            uVar2 = (ulonglong)uVar4;
          } while (uVar4 < (_DAT_143883198 & 0xffffff));
        }
        _DAT_143883198 = _DAT_143883198 & 0xffffff;
      }
      uVar2 = FUN_1409ea710(param_1 + 0xc,&DAT_14388319c,uVar3);
      return uVar2 & 0xffffffffffffff00;
    }
    if (local_res10[0] < 0x101) {
      *param_1 = 0x202;
      *(undefined8 *)(param_1 + 4) = 6;
      if (DAT_1438831db != '\0') {
        if ((_DAT_1438831d8 & 0xffffff) != 0) {
          do {
            uVar4 = (uint)uVar2 + 1;
            (&DAT_1438831dc)[uVar2] =
                 (&DAT_1438831dc)[uVar2] ^ *(byte *)((ulonglong)((uint)uVar2 & 7) + 0x1438831d0);
            uVar2 = (ulonglong)uVar4;
          } while (uVar4 < (_DAT_1438831d8 & 0xffffff));
        }
        _DAT_1438831d8 = _DAT_1438831d8 & 0xffffff;
      }
      uVar2 = FUN_1409ea710(param_1 + 0xc,&DAT_1438831dc);
      return uVar2 & 0xffffffffffffff00;
    }
    uVar4 = *param_3 & 0xffffff;
    uVar2 = (ulonglong)uVar4;
    if (uVar4 == 0x707270) {
      if ((char)(*param_3 >> 0x18) == '\v') {
        uVar4 = param_3[0xe] - 1;
        uVar2 = (ulonglong)uVar4;
        if (uVar4 < 1000) {
          return CONCAT71((uint7)(uint3)(uVar4 >> 8),1);
        }
        *(undefined8 *)(param_1 + 4) = 0xf;
      }
      else {
        *(undefined8 *)(param_1 + 4) = 3;
      }
    }
    else {
      *(undefined8 *)(param_1 + 4) = 2;
    }
  }
  *param_1 = 0x202;
  return uVar2 & 0xffffffffffffff00;
}

