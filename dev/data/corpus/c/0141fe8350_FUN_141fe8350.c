
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_141fe8350(undefined8 param_1,longlong param_2,ulonglong param_3,ulonglong *param_4)

{
  int iVar1;
  undefined8 uVar2;
  uint uVar3;
  uint uVar4;
  ulonglong uVar5;
  undefined1 auStack_108 [32];
  undefined4 *local_e8;
  undefined4 uStack_e0;
  undefined4 *puStack_d8;
  undefined4 uStack_d0;
  undefined4 uStack_c8;
  undefined8 local_b8;
  undefined4 local_b0;
  undefined4 auStack_ac [2];
  int iStack_a4;
  undefined1 auStack_a0 [8];
  undefined4 local_98;
  undefined4 local_94;
  undefined4 local_90;
  undefined1 local_8c [36];
  undefined1 local_68 [16];
  ulonglong local_58;
  
  local_58 = _DAT_143ac5f40 ^ (ulonglong)auStack_108;
  if (param_3 < 0x58) {
    if (DAT_143a7ed3b != '\0') {
      uVar5 = 0;
      if ((_DAT_143a7ed38 & 0xffffff) != 0) {
        do {
          uVar3 = (uint)uVar5 + 1;
          (&DAT_143a7ed3c)[uVar5] =
               (&DAT_143a7ed3c)[uVar5] ^ *(byte *)((ulonglong)((uint)uVar5 & 7) + 0x143a7ed30);
          uVar5 = (ulonglong)uVar3;
        } while (uVar3 < (_DAT_143a7ed38 & 0xffffff));
      }
      _DAT_143a7ed38 = _DAT_143a7ed38 & 0xffffff;
    }
    FUN_141fe2e70(&DAT_143a7ed3c,param_3);
  }
  else {
    *param_4 = param_3;
    uVar3 = *(uint *)(param_2 + 0x50);
    if ((uVar3 & 0xffffff) != 0x747267) {
      uVar4 = uVar3 >> 0x18 | (uVar3 & 0xff0000) >> 8 | (uVar3 & 0xff00) << 8;
      *(uint *)(param_2 + 0x50) = uVar4 | uVar3 << 0x18;
      if (uVar4 == 0x747267) {
        if ((uVar3 & 0xff) == 0xe) {
          local_98 = 0x4d42444b;
          local_94 = 1;
          local_90 = 0x20;
          func_0x000142e48540(param_2,local_8c,0x20);
          FUN_142e48220(param_1,param_2,local_68,0x10);
          local_b8 = 0;
          iVar1 = func_0x0001426c7bfd(&local_b8,&DAT_143360d60,0,0);
          if (-1 < iVar1) {
            local_e8 = (undefined4 *)((ulonglong)local_e8 & 0xffffffff00000000);
            iVar1 = func_0x0001426c7c09(local_b8,L"ChainingMode",L"ChainingModeCBC",0x20);
            if (-1 < iVar1) {
              local_e8 = &local_b0;
              uStack_e0 = 0;
              local_b0 = 0;
              func_0x0001426c7c03(local_b8,L"ObjectLength",auStack_ac,4);
              uVar2 = func_0x000141b1ab00(auStack_ac[0]);
              uStack_e0 = 0;
              local_e8 = &local_b0;
              func_0x0001426c7c03(local_b8,L"BlockLength",&iStack_a4,4);
              puStack_d8 = &local_98;
              uStack_c8 = 0;
              uStack_d0 = 0x2c;
              uStack_e0 = auStack_ac[0];
              local_e8 = (undefined4 *)uVar2;
              func_0x0001426c7c1b(local_b8,0,L"KeyDataBlob",auStack_a0);
                    // WARNING: Subroutine does not return
              FUN_141bb00e0(iStack_a4 + (int)param_3 + -0x59 & ~(iStack_a4 - 1U));
            }
          }
        }
        else {
          if (DAT_143a7edab != '\0') {
            uVar5 = 0;
            if ((_DAT_143a7eda8 & 0xffffff) != 0) {
              do {
                uVar4 = (uint)uVar5 + 1;
                (&DAT_143a7edac)[uVar5] =
                     (&DAT_143a7edac)[uVar5] ^ *(byte *)((ulonglong)((uint)uVar5 & 7) + 0x143a7eda0)
                ;
                uVar5 = (ulonglong)uVar4;
              } while (uVar4 < (_DAT_143a7eda8 & 0xffffff));
            }
            _DAT_143a7eda8 = _DAT_143a7eda8 & 0xffffff;
          }
          FUN_141fe2e70(&DAT_143a7edac,uVar3 & 0xff);
        }
      }
      else {
        if (DAT_143a7ed7b != '\0') {
          uVar5 = 0;
          if ((_DAT_143a7ed78 & 0xffffff) != 0) {
            do {
              uVar3 = (uint)uVar5 + 1;
              (&DAT_143a7ed7c)[uVar5] =
                   (&DAT_143a7ed7c)[uVar5] ^ *(byte *)((ulonglong)((uint)uVar5 & 7) + 0x143a7ed70);
              uVar5 = (ulonglong)uVar3;
            } while (uVar3 < (_DAT_143a7ed78 & 0xffffff));
          }
          _DAT_143a7ed78 = _DAT_143a7ed78 & 0xffffff;
        }
        FUN_141fe2e70(&DAT_143a7ed7c);
      }
    }
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_58 ^ (ulonglong)auStack_108);
}

