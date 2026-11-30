
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_1409a0330(undefined8 param_1,longlong param_2,undefined8 param_3)

{
  char cVar1;
  uint uVar2;
  undefined4 uVar3;
  undefined8 uVar4;
  ulonglong uVar5;
  uint uVar6;
  undefined1 *puVar7;
  longlong lVar8;
  undefined1 auStack_1c8 [32];
  uint local_1a8;
  undefined1 auStack_1a4 [4];
  longlong lStack_1a0;
  undefined1 auStack_198 [32];
  undefined8 auStack_178 [30];
  undefined1 auStack_88 [32];
  undefined1 auStack_68 [32];
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_1c8;
  uVar5 = 0;
  local_1a8 = 0;
  func_0x000142388ab0(param_2,&local_1a8);
  if (((local_1a8 & 0xffffff) == 0x6c6870) && ((local_1a8 & 0xff000000) == 0x5000000)) {
    puVar7 = auStack_68;
    lVar8 = 0x20;
    do {
      auStack_1a4[0] = 0;
      func_0x000142388a30(param_2,auStack_1a4);
      *puVar7 = auStack_1a4[0];
      puVar7 = puVar7 + 1;
      lVar8 = lVar8 + -1;
    } while (lVar8 != 0);
    local_1a8 = 0;
    func_0x000142388ab0(param_2,&local_1a8);
    uVar6 = *(uint *)(param_2 + 0x18);
    if (uVar6 == 0xffffffff) {
      uVar6 = (uint)(*(char *)(param_2 + 0x20) != '\0') + *(int *)(param_2 + 0x14);
    }
    FUN_142388b30(param_2,auStack_198,0x20);
    if (DAT_1439b5ab8 != '\0') {
      uVar4 = func_0x000141fd8340();
      cVar1 = func_0x000141c23360(auStack_198,uVar4,0x20);
      if (cVar1 == '\0') goto LAB_1409a06b8;
    }
    uVar2 = local_1a8;
    if ((*(uint *)(param_2 + 0x18) <= *(uint *)(param_2 + 0x14)) &&
       (local_1a8 == *(uint *)(param_2 + 0x14) - uVar6)) {
      lStack_1a0 = 0;
      local_1a8 = 0;
      func_0x000142388c60(param_2,&lStack_1a0,&local_1a8,0);
      auStack_178[0] = 0xffffffffffffffff;
      FUN_1409a29e0(auStack_178,&DAT_143059ad8,0x20);
      FUN_1426aca30(auStack_178,(ulonglong)uVar6 + lStack_1a0,uVar2);
      FUN_1409a0ba0(auStack_178,auStack_88);
      cVar1 = func_0x000141c23360(auStack_68,auStack_88,0x20);
      if (cVar1 != '\0') {
        local_1a8 = 0;
        func_0x000142388ab0(param_2,&local_1a8);
        if (local_1a8 == 0x208) {
          local_1a8 = 0;
          func_0x000142388ab0(param_2,&local_1a8);
          uVar2 = func_0x000141c6b880();
          uVar6 = local_1a8;
          if (local_1a8 == uVar2) {
            lStack_1a0 = 0;
            func_0x000142388af0(param_2,&lStack_1a0);
            if ((DAT_1439b5ae0 == '\0') || (lStack_1a0 == _DAT_144159380)) {
              FUN_1409e95e0(param_1,param_2);
            }
            else {
              if (DAT_14386506b != '\0') {
                if ((_DAT_143865068 & 0xffffff) != 0) {
                  do {
                    uVar6 = (uint)uVar5 + 1;
                    (&DAT_14386506c)[uVar5] =
                         (&DAT_14386506c)[uVar5] ^
                         *(byte *)((ulonglong)((uint)uVar5 & 7) + 0x143865060);
                    uVar5 = (ulonglong)uVar6;
                  } while (uVar6 < (_DAT_143865068 & 0xffffff));
                }
                _DAT_143865068 = _DAT_143865068 & 0xffffff;
              }
              FUN_141bb96d0(param_3,&DAT_14386506c);
            }
          }
          else {
            uVar3 = func_0x000141c6b880();
            if (DAT_143865043 != '\0') {
              if ((_DAT_143865040 & 0xffffff) != 0) {
                do {
                  uVar2 = (uint)uVar5 + 1;
                  (&DAT_143865044)[uVar5] =
                       (&DAT_143865044)[uVar5] ^
                       *(byte *)((ulonglong)((uint)uVar5 & 7) + 0x143865038);
                  uVar5 = (ulonglong)uVar2;
                } while (uVar2 < (_DAT_143865040 & 0xffffff));
              }
              _DAT_143865040 = _DAT_143865040 & 0xffffff;
            }
            FUN_141bb96d0(param_3,&DAT_143865044,uVar6,uVar3);
          }
        }
        else {
          if (DAT_14386501b != '\0') {
            if ((_DAT_143865018 & 0xffffff) != 0) {
              do {
                uVar6 = (uint)uVar5 + 1;
                (&DAT_14386501c)[uVar5] =
                     (&DAT_14386501c)[uVar5] ^ *(byte *)((ulonglong)((uint)uVar5 & 7) + 0x143865010)
                ;
                uVar5 = (ulonglong)uVar6;
              } while (uVar6 < (_DAT_143865018 & 0xffffff));
            }
            _DAT_143865018 = _DAT_143865018 & 0xffffff;
          }
          FUN_141bb96d0(param_3,&DAT_14386501c,local_1a8,0x208);
        }
      }
    }
  }
LAB_1409a06b8:
  FUN_1426c3d40(local_48 ^ (ulonglong)auStack_1c8);
  return;
}

