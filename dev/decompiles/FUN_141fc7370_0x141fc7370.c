
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_141fc7370(longlong *param_1)

{
  int iVar1;
  undefined8 *puVar2;
  undefined **ppuVar3;
  uint uVar4;
  ulonglong uVar6;
  undefined1 auStack_218 [32];
  undefined8 *puStack_1f8;
  undefined8 *puStack_1f0;
  undefined *puStack_1e8;
  undefined8 uStack_1e0;
  undefined4 uStack_1d8;
  undefined4 uStack_1d4;
  undefined8 uStack_1d0;
  undefined8 uStack_1c8;
  undefined4 uStack_1c0;
  undefined4 uStack_1bc;
  undefined8 uStack_1b8;
  undefined8 uStack_1b0;
  undefined4 uStack_1a8;
  undefined8 uStack_1a4;
  undefined4 uStack_19c;
  undefined8 uStack_198;
  undefined8 uStack_190;
  undefined4 uStack_188;
  undefined4 uStack_184;
  undefined4 uStack_180;
  undefined8 uStack_17c;
  undefined8 uStack_174;
  undefined4 uStack_16c;
  undefined4 uStack_168;
  undefined8 uStack_160;
  undefined8 uStack_158;
  undefined2 uStack_150;
  undefined8 uStack_14c;
  undefined8 uStack_144;
  undefined8 uStack_13c;
  undefined8 uStack_134;
  undefined8 uStack_128;
  undefined4 uStack_120;
  undefined4 uStack_11c;
  undefined4 local_118;
  undefined4 uStack_114;
  undefined4 uStack_110;
  undefined4 uStack_10c;
  undefined4 uStack_108;
  undefined1 uStack_104;
  undefined1 auStack_103 [235];
  ulonglong local_18;
  ulonglong uVar5;
  
  local_18 = _DAT_143ac5f40 ^ (ulonglong)auStack_218;
  if ((param_1 != (longlong *)0x0) &&
     (puVar2 = (undefined8 *)(*(code *)0x38433ce)(0xe0), puVar2 != (undefined8 *)0x0)) {
    FUN_142efe950(puVar2,0,0xd8);
    puVar2[0x1b] = param_1;
    puStack_1f8 = puVar2 + 0x13;
    iVar1 = (**(code **)(*param_1 + 0x60))(param_1,PTR_DAT_143a7b168,_DAT_143a7b170,0);
    if (-1 < iVar1) {
      puStack_1f8 = (undefined8 *)(ulonglong)_DAT_143a7b170;
      puStack_1f0 = puVar2 + 0x19;
      iVar1 = (**(code **)(*(longlong *)puVar2[0x1b] + 0x58))
                        ((longlong *)puVar2[0x1b],&PTR_s_POSITION_1433601f0,1,PTR_DAT_143a7b168);
      if (-1 < iVar1) {
        uVar6 = 0;
        ppuVar3 = &PTR_DAT_143a7b180;
        uVar5 = uVar6;
        do {
          puStack_1f8 = puVar2 + uVar5 + 6;
          iVar1 = (**(code **)(*(longlong *)puVar2[0x1b] + 0x78))
                            ((longlong *)puVar2[0x1b],*ppuVar3,*(undefined4 *)(ppuVar3 + 1),0);
          if (iVar1 < 0) goto LAB_141fc7750;
          uVar4 = (int)uVar5 + 1;
          uVar5 = (ulonglong)uVar4;
          ppuVar3 = ppuVar3 + 2;
        } while ((int)uVar4 < 4);
        ppuVar3 = &PTR_DAT_143a7b1d0;
        do {
          puStack_1f8 = puVar2 + uVar6 + 10;
          iVar1 = (**(code **)(*(longlong *)puVar2[0x1b] + 0x78))
                            ((longlong *)puVar2[0x1b],*ppuVar3,*(undefined4 *)(ppuVar3 + 1),0);
          if (iVar1 < 0) goto LAB_141fc7750;
          uVar4 = (int)uVar6 + 1;
          uVar6 = (ulonglong)uVar4;
          ppuVar3 = ppuVar3 + 2;
        } while ((int)uVar4 < 8);
        puStack_1f8 = puVar2 + 0x12;
        iVar1 = (**(code **)(*(longlong *)puVar2[0x1b] + 0x78))
                          ((longlong *)puVar2[0x1b],PTR_DAT_143a7b1c0,_DAT_143a7b1c8,0);
        if (-1 < iVar1) {
          uStack_128 = 0;
          FUN_142efe950(auStack_103,0,0xe3);
          uStack_120 = 1;
          uStack_11c = 2;
          local_118 = 6;
          uStack_110 = 2;
          uStack_10c = 1;
          uStack_108 = 1;
          uStack_114 = 1;
          uStack_104 = 0xf;
          iVar1 = (**(code **)(*(longlong *)puVar2[0x1b] + 0xa0))
                            ((longlong *)puVar2[0x1b],&uStack_128,puVar2 + 0x15);
          if (-1 < iVar1) {
            uStack_11c = 5;
            iVar1 = (**(code **)(*(longlong *)puVar2[0x1b] + 0xa0))
                              ((longlong *)puVar2[0x1b],&uStack_128,puVar2 + 0x16);
            if (-1 < iVar1) {
              uStack_198 = 0x300000014;
              uStack_190 = 0x300000003;
              uStack_16c = 0;
              uStack_168 = 0x7f7fffff;
              uStack_17c = 0;
              uStack_174 = 0;
              uStack_188 = 0;
              uStack_184 = 0x10;
              uStack_180 = 1;
              iVar1 = (**(code **)(*(longlong *)puVar2[0x1b] + 0xb8))
                                ((longlong *)puVar2[0x1b],&uStack_198,puVar2 + 0x17);
              if (-1 < iVar1) {
                uStack_1a4 = 0;
                uStack_1b8 = 0;
                uStack_1b0 = 0;
                uStack_19c = 0;
                uStack_1c0 = 3;
                uStack_1bc = 1;
                uStack_1a8 = 1;
                iVar1 = (**(code **)(*(longlong *)puVar2[0x1b] + 0xb0))
                                  ((longlong *)puVar2[0x1b],&uStack_1c0,puVar2 + 0x14);
                if (-1 < iVar1) {
                  uStack_160 = 0;
                  uStack_158 = 8;
                  uStack_150 = 0xffff;
                  uStack_14c = 0x100000001;
                  uStack_144 = 0x800000001;
                  uStack_13c = 0x100000001;
                  uStack_134 = 0x800000001;
                  iVar1 = (**(code **)(*(longlong *)puVar2[0x1b] + 0xa8))
                                    ((longlong *)puVar2[0x1b],&uStack_160,puVar2 + 0x18);
                  if (-1 < iVar1) {
                    uStack_1d8 = 0x20;
                    uStack_1d4 = 1;
                    uStack_1d0 = 1;
                    uStack_1c8 = 0;
                    puStack_1e8 = &DAT_143360220;
                    uStack_1e0 = 0;
                    iVar1 = (**(code **)(*(longlong *)puVar2[0x1b] + 0x18))
                                      ((longlong *)puVar2[0x1b],&uStack_1d8,&puStack_1e8,
                                       puVar2 + 0x1a);
                    if (-1 < iVar1) {
                      *puVar2 = FUN_141fc6010;
                      puVar2[1] = FUN_141fc6d30;
                      goto LAB_141fc772c;
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
LAB_141fc7750:
    FUN_141fc6d30(puVar2);
  }
LAB_141fc772c:
  FUN_1426c3d40(local_18 ^ (ulonglong)auStack_218);
  return;
}

