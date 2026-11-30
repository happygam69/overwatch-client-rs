
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_141feb350(longlong param_1,longlong *param_2)

{
  int iVar1;
  longlong lVar2;
  longlong lVar3;
  ulonglong *puVar4;
  undefined *puVar5;
  ulonglong uVar6;
  ulonglong uVar7;
  uint uVar8;
  ulonglong uVar9;
  bool bVar10;
  undefined1 auStack_d8 [32];
  longlong local_b8 [2];
  undefined1 local_a8 [16];
  undefined8 local_98;
  uint uStack_90;
  uint uStack_8c;
  uint uStack_88;
  uint uStack_84;
  undefined4 uStack_80;
  undefined4 uStack_7c;
  int iStack_6c;
  undefined4 uStack_68;
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_d8;
  uVar9 = 0;
  local_b8[0] = 0;
  iVar1 = (**(code **)(*param_2 + 0x48))(param_2,local_a8,0x58,local_b8);
  if (iVar1 < 0) {
    if (DAT_143a7ef43 != '\0') {
      if ((_DAT_143a7ef40 & 0xffffff) != 0) {
        do {
          uVar8 = (uint)uVar9 + 1;
          (&DAT_143a7ef44)[uVar9] =
               (&DAT_143a7ef44)[uVar9] ^ *(byte *)((ulonglong)((uint)uVar9 & 7) + 0x143a7ef38);
          uVar9 = (ulonglong)uVar8;
        } while (uVar8 < (_DAT_143a7ef40 & 0xffffff));
      }
      _DAT_143a7ef40 = _DAT_143a7ef40 & 0xffffff;
    }
    FUN_141fe2e70(&DAT_143a7ef44,iVar1);
    goto LAB_141feb681;
  }
  if (local_b8[0] != 0x58) {
    if (DAT_143a7ef8b != '\0') {
      if ((_DAT_143a7ef88 & 0xffffff) != 0) {
        do {
          uVar8 = (uint)uVar9 + 1;
          (&DAT_143a7ef8c)[uVar9] =
               (&DAT_143a7ef8c)[uVar9] ^ *(byte *)((ulonglong)((uint)uVar9 & 7) + 0x143a7ef80);
          uVar9 = (ulonglong)uVar8;
        } while (uVar8 < (_DAT_143a7ef88 & 0xffffff));
      }
      _DAT_143a7ef88 = _DAT_143a7ef88 & 0xffffff;
    }
    FUN_141fe2e70(&DAT_143a7ef8c,0x58);
    goto LAB_141feb681;
  }
  iVar1 = FUN_141feb9e0(param_1,local_a8);
  if (iVar1 != 0) goto LAB_141feb681;
  *(undefined8 *)(param_1 + 0x268) = local_98;
  if (DAT_143a7efd3 != '\0') {
    uVar6 = uVar9;
    if ((_DAT_143a7efd0 & 0xffffff) != 0) {
      do {
        uVar8 = (uint)uVar6 + 1;
        (&DAT_143a7efd4)[uVar6] =
             (&DAT_143a7efd4)[uVar6] ^ *(byte *)((ulonglong)((uint)uVar6 & 7) + 0x143a7efc8);
        uVar6 = (ulonglong)uVar8;
      } while (uVar8 < (_DAT_143a7efd0 & 0xffffff));
    }
    _DAT_143a7efd0 = _DAT_143a7efd0 & 0xffffff;
  }
  lVar2 = FUN_141feb190(param_1,param_2,uStack_8c,&DAT_143a7efd4);
  *(longlong *)(param_1 + 0x60) = lVar2;
  if (lVar2 == 0) goto LAB_141feb681;
  if (uStack_90 != 0) {
    *(undefined4 *)(param_1 + 0x8c) = 0;
    uVar8 = uStack_90 >> 3;
    *(undefined2 *)(param_1 + 0x80) = 0x10;
    if (uVar8 < 2) {
      uVar8 = 2;
    }
    uVar8 = uVar8 - 1 >> 1 | uVar8 - 1;
    uVar8 = uVar8 >> 2 | uVar8;
    uVar8 = uVar8 >> 4 | uVar8;
    uVar8 = uVar8 >> 8 | uVar8;
    iVar1 = (uVar8 | uVar8 >> 0x10) + 1;
    *(int *)(param_1 + 0x88) = iVar1;
    lVar3 = (**(code **)(*(longlong *)(param_1 + 0x98) + 0x30))
                      ((longlong *)(param_1 + 0x98),iVar1 * 8,1);
    *(longlong *)(param_1 + 0x90) = lVar3;
    if ((lVar3 != 0) && (uVar6 = uVar9, uVar7 = uVar9, 0 < *(int *)(param_1 + 0x88))) {
      do {
        uVar8 = (int)uVar7 + 1;
        *(undefined8 *)(uVar6 + *(longlong *)(param_1 + 0x90)) = 0;
        uVar6 = uVar6 + 8;
        uVar7 = (ulonglong)uVar8;
      } while ((int)uVar8 < *(int *)(param_1 + 0x88));
    }
    do {
      FUN_141fe79a0(param_1 + 0x78,lVar2,lVar2,0);
      lVar2 = lVar2 + 0x1e;
      uStack_90 = uStack_90 - 1;
    } while (uStack_90 != 0);
  }
  if (lVar2 - *(longlong *)(param_1 + 0x60) == (ulonglong)uStack_8c) {
    if (uStack_84 == 0) {
      FUN_141fe82b0(param_1 + 0x160,8,1,8);
    }
    else {
      if (DAT_143a7f043 != '\0') {
        uVar6 = uVar9;
        if ((_DAT_143a7f040 & 0xffffff) != 0) {
          do {
            uVar8 = (uint)uVar6 + 1;
            (&DAT_143a7f044)[uVar6] =
                 (&DAT_143a7f044)[uVar6] ^ *(byte *)((ulonglong)((uint)uVar6 & 7) + 0x143a7f038);
            uVar6 = (ulonglong)uVar8;
          } while (uVar8 < (_DAT_143a7f040 & 0xffffff));
        }
        _DAT_143a7f040 = _DAT_143a7f040 & 0xffffff;
      }
      puVar4 = (ulonglong *)FUN_141feb190(param_1,param_2,uStack_84,&DAT_143a7f044);
      *(ulonglong **)(param_1 + 0x68) = puVar4;
      if (puVar4 == (ulonglong *)0x0) goto LAB_141feb681;
      uVar8 = uStack_88 >> 3;
      if (uVar8 < 2) {
        uVar8 = 2;
      }
      uVar8 = uVar8 - 1 >> 1 | uVar8 - 1;
      uVar8 = uVar8 >> 2 | uVar8;
      uVar8 = uVar8 >> 4 | uVar8;
      uVar8 = uVar8 >> 8 | uVar8;
      FUN_141fe82b0(param_1 + 0x160,(uVar8 >> 0x10 | uVar8) + 1,1,8);
      uVar8 = _DAT_143a7f058;
      for (; _DAT_143a7f058 = uVar8, uStack_88 != 0; uStack_88 = uStack_88 - 1) {
        uVar6 = *puVar4 + (longlong)puVar4;
        if (*puVar4 == 0) {
          uVar6 = uVar9;
        }
        *puVar4 = uVar6;
        FUN_141fe79a0(param_1 + 0x160,puVar4 + 1,puVar4,0);
        puVar4 = puVar4 + (ulonglong)*(ushort *)((longlong)puVar4 + 0x24) * 4 + 5;
        uVar8 = _DAT_143a7f058;
      }
      if ((longlong)puVar4 - *(longlong *)(param_1 + 0x68) != (ulonglong)uStack_84) {
        DAT_143a7f05b = (char)(uVar8 >> 0x18);
        bVar10 = DAT_143a7f05b != '\0';
        if (bVar10) {
          if ((uVar8 & 0xffffff) != 0) {
            do {
              uVar8 = (uint)uVar9 + 1;
              (&DAT_143a7f05c)[uVar9] =
                   (&DAT_143a7f05c)[uVar9] ^ *(byte *)((ulonglong)((uint)uVar9 & 7) + 0x143a7f050);
              uVar9 = (ulonglong)uVar8;
            } while (uVar8 < (_DAT_143a7f058 & 0xffffff));
          }
          _DAT_143a7f058 = _DAT_143a7f058 & 0xffffff;
        }
        puVar5 = &DAT_143a7f05c;
        goto LAB_141feb657;
      }
    }
    if (iStack_6c == 0) {
      *(undefined4 *)(param_1 + 0x50) = uStack_68;
      if (DAT_143a7f0fb != '\0') {
        uVar6 = uVar9;
        if ((_DAT_143a7f0f8 & 0xffffff) != 0) {
          do {
            uVar8 = (uint)uVar6 + 1;
            (&DAT_143a7f0fc)[uVar6] =
                 (&DAT_143a7f0fc)[uVar6] ^ *(byte *)((ulonglong)((uint)uVar6 & 7) + 0x143a7f0f0);
            uVar6 = (ulonglong)uVar8;
          } while (uVar8 < (_DAT_143a7f0f8 & 0xffffff));
        }
        _DAT_143a7f0f8 = _DAT_143a7f0f8 & 0xffffff;
      }
      lVar2 = FUN_141feb190(param_1,param_2,uStack_68,&DAT_143a7f0fc);
      *(longlong *)(param_1 + 0x58) = lVar2;
      if (lVar2 == 0) goto LAB_141feb681;
      *(undefined4 *)(param_1 + 0x264) = uStack_80;
      if (DAT_143a7f113 != '\0') {
        uVar6 = uVar9;
        if ((_DAT_143a7f110 & 0xffffff) != 0) {
          do {
            uVar8 = (uint)uVar6 + 1;
            (&DAT_143a7f114)[uVar6] =
                 (&DAT_143a7f114)[uVar6] ^ *(byte *)((ulonglong)((uint)uVar6 & 7) + 0x143a7f108);
            uVar6 = (ulonglong)uVar8;
          } while (uVar8 < (_DAT_143a7f110 & 0xffffff));
        }
        _DAT_143a7f110 = _DAT_143a7f110 & 0xffffff;
      }
      lVar2 = FUN_141feb190(param_1,param_2,uStack_7c,&DAT_143a7f114);
      *(longlong *)(param_1 + 0x70) = lVar2;
      if ((lVar2 == 0) || (iVar1 = (**(code **)(*param_2 + 0x40))(param_2), iVar1 != 0))
      goto LAB_141feb681;
      if (DAT_143a7f13b != '\0') {
        if ((_DAT_143a7f138 & 0xffffff) != 0) {
          do {
            uVar8 = (uint)uVar9 + 1;
            (&DAT_143a7f13c)[uVar9] =
                 (&DAT_143a7f13c)[uVar9] ^ *(byte *)((ulonglong)((uint)uVar9 & 7) + 0x143a7f130);
            uVar9 = (ulonglong)uVar8;
          } while (uVar8 < (_DAT_143a7f138 & 0xffffff));
        }
        _DAT_143a7f138 = _DAT_143a7f138 & 0xffffff;
      }
      puVar5 = &DAT_143a7f13c;
    }
    else {
      if (DAT_143a7f0ab != '\0') {
        if ((_DAT_143a7f0a8 & 0xffffff) != 0) {
          do {
            uVar8 = (uint)uVar9 + 1;
            (&DAT_143a7f0ac)[uVar9] =
                 (&DAT_143a7f0ac)[uVar9] ^ *(byte *)((ulonglong)((uint)uVar9 & 7) + 0x143a7f0a0);
            uVar9 = (ulonglong)uVar8;
          } while (uVar8 < (_DAT_143a7f0a8 & 0xffffff));
        }
        _DAT_143a7f0a8 = _DAT_143a7f0a8 & 0xffffff;
      }
      puVar5 = &DAT_143a7f0ac;
    }
  }
  else {
    if (DAT_143a7efeb != '\0') {
      if ((_DAT_143a7efe8 & 0xffffff) != 0) {
        do {
          uVar8 = (uint)uVar9 + 1;
          (&DAT_143a7efec)[uVar9] =
               (&DAT_143a7efec)[uVar9] ^ *(byte *)((ulonglong)((uint)uVar9 & 7) + 0x143a7efe0);
          uVar9 = (ulonglong)uVar8;
        } while (uVar8 < (_DAT_143a7efe8 & 0xffffff));
      }
      _DAT_143a7efe8 = _DAT_143a7efe8 & 0xffffff;
    }
    puVar5 = &DAT_143a7efec;
  }
LAB_141feb657:
  FUN_141fe2e70(puVar5);
LAB_141feb681:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_48 ^ (ulonglong)auStack_d8);
}

