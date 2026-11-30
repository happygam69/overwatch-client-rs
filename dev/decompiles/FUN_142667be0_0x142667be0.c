
// WARNING: Type propagation algorithm not settling
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142667be0(longlong param_1,char *param_2,longlong param_3,undefined8 *param_4)

{
  longlong lVar1;
  longlong lVar2;
  longlong lVar3;
  longlong lVar4;
  longlong lVar5;
  code *pcVar6;
  undefined8 uVar7;
  char *pcVar8;
  undefined1 *puVar9;
  undefined4 uVar10;
  int iVar11;
  undefined4 *puVar12;
  ulonglong uVar13;
  ulonglong uVar14;
  undefined1 *puVar15;
  longlong lVar16;
  uint uVar17;
  ulonglong uVar18;
  uint uVar19;
  ulonglong uVar20;
  ulonglong uVar21;
  longlong *plVar22;
  undefined8 uStack_510;
  undefined1 auStack_508 [32];
  char *local_4e8 [2];
  undefined4 local_4d8 [4];
  longlong local_4c8 [2];
  undefined8 *local_4b8;
  char *local_4b0;
  undefined8 local_4a8;
  longlong local_4a0;
  uint local_498;
  uint local_494;
  uint local_490;
  uint local_48c;
  uint local_488;
  undefined4 local_484;
  uint local_480;
  undefined8 local_47c;
  undefined4 local_474;
  undefined4 local_470;
  undefined4 local_46c;
  undefined4 local_468;
  uint local_458 [9];
  undefined1 local_434;
  uint local_430;
  undefined4 local_42c;
  undefined4 local_428;
  undefined4 local_424;
  undefined4 local_420;
  undefined4 local_41c;
  undefined4 local_418;
  undefined1 local_414;
  uint local_410;
  undefined4 local_40c;
  undefined4 local_408;
  undefined4 local_404;
  undefined4 local_400;
  undefined4 local_3fc;
  undefined4 local_3f8;
  undefined1 local_3f4;
  uint local_3f0;
  undefined4 local_3ec;
  undefined4 local_3e8;
  undefined4 local_3e4;
  undefined4 local_3e0;
  undefined4 local_3dc;
  undefined4 local_3d8;
  undefined1 local_3d4;
  uint local_3d0;
  undefined4 local_3cc;
  undefined4 local_3c8;
  undefined4 local_3c4;
  undefined4 local_3c0;
  undefined4 local_3bc;
  undefined4 local_3b8;
  undefined1 local_3b4;
  uint local_3b0;
  undefined4 local_3ac;
  undefined4 local_3a8;
  undefined4 local_3a4;
  undefined4 local_3a0;
  undefined4 local_39c;
  undefined4 local_398;
  undefined1 local_394;
  uint local_390;
  undefined4 local_38c;
  undefined4 local_388;
  undefined4 local_384;
  undefined4 local_380;
  undefined4 local_37c;
  undefined4 local_378;
  undefined1 local_374;
  uint local_370;
  undefined4 local_36c;
  undefined4 local_368;
  undefined4 local_364;
  undefined4 local_360;
  undefined4 local_35c;
  undefined4 local_358;
  undefined1 local_354;
  ulonglong local_58;
  
  puVar15 = auStack_508;
  local_58 = _DAT_143ac5f40 ^ (ulonglong)&local_4b8;
  uStack_510 = 0x142667c3b;
  local_4b8 = param_4;
  local_4b0 = param_2;
  local_4a8 = param_3;
  local_4a0 = param_1;
  puVar12 = (undefined4 *)
            (**(code **)(**(longlong **)(param_1 + 0x10) + 0x18))
                      (*(longlong **)(param_1 + 0x10),0xc0,8);
  if (puVar12 == (undefined4 *)0x0) {
    puVar12 = (undefined4 *)0x0;
  }
  else {
    uStack_510 = 0x142667c59;
    FUN_142efe950(puVar12,0,0xc0);
    uStack_510 = 0x142667c5e;
    uVar10 = func_0x00014267fcb0();
    *puVar12 = uVar10;
    *(undefined8 *)(puVar12 + 2) = 0;
    *(undefined8 *)(puVar12 + 4) = 0;
    *(undefined8 *)(puVar12 + 6) = 0;
    *(undefined8 *)(puVar12 + 8) = 0;
    *(undefined8 *)(puVar12 + 10) = 0;
    *(undefined8 *)(puVar12 + 0xc) = 0;
    *(undefined8 *)(puVar12 + 0xe) = 0;
    *(undefined1 *)(puVar12 + 0x10) = 0;
    *(undefined8 *)(puVar12 + 0x12) = 0;
    *(undefined8 *)(puVar12 + 0x14) = 0;
    puVar12[0x16] = 0;
    *(undefined8 *)(puVar12 + 0x18) = 0;
    *(undefined8 *)(puVar12 + 0x1a) = 0;
    *(undefined8 *)(puVar12 + 0x1c) = 0;
    *(undefined8 *)(puVar12 + 0x1e) = 0;
    *(undefined8 *)(puVar12 + 0x20) = 0;
    *(undefined8 *)(puVar12 + 0x22) = 0;
    *(undefined8 *)(puVar12 + 0x24) = 0;
    *(undefined8 *)(puVar12 + 0x26) = 0;
    *(undefined8 *)(puVar12 + 0x28) = 0;
    *(undefined8 *)(puVar12 + 0x2a) = 0;
    *(undefined8 *)(puVar12 + 0x2c) = 0;
  }
  lVar5 = local_4a0;
  pcVar8 = local_4b0;
  uVar14 = 0;
  uVar13 = uVar14;
  uVar21 = uVar14;
  if (*(int *)(param_3 + 0xb0) == 0) {
LAB_142667e26:
    if (*(longlong *)(param_3 + 0x88) == 0) {
      plVar22 = (longlong *)0x0;
    }
    else {
      plVar22 = *(longlong **)(*(longlong *)(param_3 + 0x88) + 8);
      if (plVar22 != (longlong *)0x0) {
        uStack_510 = 0x142667e44;
        (**(code **)(*plVar22 + 8))(plVar22);
      }
    }
    *(longlong **)(puVar12 + 4) = plVar22;
    if (*(longlong *)(param_3 + 0x90) == 0) {
      plVar22 = (longlong *)0x0;
    }
    else {
      plVar22 = *(longlong **)(*(longlong *)(param_3 + 0x90) + 8);
      if (plVar22 != (longlong *)0x0) {
        uStack_510 = 0x142667e6b;
        (**(code **)(*plVar22 + 8))(plVar22);
      }
    }
    *(longlong **)(puVar12 + 6) = plVar22;
    if (*(longlong *)(param_3 + 0x98) == 0) {
      plVar22 = (longlong *)0x0;
    }
    else {
      plVar22 = *(longlong **)(*(longlong *)(param_3 + 0x98) + 8);
      if (plVar22 != (longlong *)0x0) {
        uStack_510 = 0x142667e92;
        (**(code **)(*plVar22 + 8))(plVar22);
      }
    }
    *(longlong **)(puVar12 + 8) = plVar22;
    if (*(longlong *)(param_3 + 0xa0) == 0) {
      plVar22 = (longlong *)0x0;
    }
    else {
      plVar22 = *(longlong **)(*(longlong *)(param_3 + 0xa0) + 8);
      if (plVar22 != (longlong *)0x0) {
        uStack_510 = 0x142667eb9;
        (**(code **)(*plVar22 + 8))(plVar22);
      }
    }
    *(longlong **)(puVar12 + 10) = plVar22;
    if (*(longlong *)(param_3 + 0xa8) == 0) {
      plVar22 = (longlong *)0x0;
    }
    else {
      plVar22 = *(longlong **)(*(longlong *)(param_3 + 0xa8) + 8);
      if (plVar22 != (longlong *)0x0) {
        uStack_510 = 0x142667ee0;
        (**(code **)(*plVar22 + 8))(plVar22);
      }
    }
    *(longlong **)(puVar12 + 0xc) = plVar22;
    puVar9 = auStack_508;
    if (*(int *)(param_3 + 200) != 0) {
      if (plVar22 != (longlong *)0x0) {
        uStack_510 = 0x142667f04;
        (**(code **)(*plVar22 + 0x10))(plVar22);
        *(undefined8 *)(puVar12 + 0xc) = 0;
      }
      uVar19 = *(uint *)(param_3 + 200);
      lVar5 = *(longlong *)(param_3 + 0xa8);
      uVar13 = (ulonglong)uVar19 * 0x18 + 0xf;
      if (uVar13 <= (ulonglong)uVar19 * 0x18) {
        uVar13 = 0xffffffffffffff0;
      }
      uVar13 = uVar13 & 0xfffffffffffffff0;
      uStack_510 = 0x142667f3c;
      __chkstk();
      lVar1 = -uVar13;
      puVar15 = auStack_508 + lVar1;
      uVar17 = 0;
      if (uVar19 != 0) {
        do {
          lVar2 = *(longlong *)(param_3 + 0xd0);
          uVar19 = (int)uVar14 + 1;
          *(undefined4 *)((longlong)&local_4b8 + uVar14 * 0x18 + lVar1) =
               *(undefined4 *)(lVar2 + uVar14 * 0x18);
          *(undefined8 *)((longlong)&local_4b0 + uVar14 * 0x18 + lVar1) =
               *(undefined8 *)(lVar2 + 8 + uVar14 * 0x18);
          *(undefined4 *)((longlong)&local_4a8 + uVar14 * 0x18 + lVar1) =
               *(undefined4 *)(lVar2 + 0x10 + uVar14 * 0x18);
          *(undefined1 *)((longlong)&local_4a8 + uVar14 * 0x18 + lVar1 + 4) =
               *(undefined1 *)(lVar2 + 0x14 + uVar14 * 0x18);
          *(undefined1 *)((longlong)&local_4a8 + uVar14 * 0x18 + lVar1 + 5) =
               *(undefined1 *)(lVar2 + 0x15 + uVar14 * 0x18);
          *(undefined1 *)((longlong)&local_4a8 + uVar14 * 0x18 + lVar1 + 6) =
               *(undefined1 *)(lVar2 + 0x16 + uVar14 * 0x18);
          uVar17 = *(uint *)(param_3 + 200);
          uVar14 = (ulonglong)uVar19;
        } while (uVar19 < uVar17);
      }
      plVar22 = *(longlong **)(param_1 + 0x60);
      uVar10 = *(undefined4 *)(lVar5 + 0x30);
      *(undefined4 **)((longlong)local_4c8 + lVar1 + 8) = puVar12 + 0xc;
      *(undefined8 *)((longlong)local_4c8 + lVar1) = 0;
      pcVar6 = *(code **)(*plVar22 + 0x70);
      *(undefined4 *)((longlong)local_4d8 + lVar1 + 8) = *(undefined4 *)(param_3 + 0xe8);
      *(undefined4 *)((longlong)local_4d8 + lVar1) = *(undefined4 *)(param_3 + 0xd8);
      *(undefined8 *)((longlong)local_4d8 + lVar1 + -8) = *(undefined8 *)(param_3 + 0xe0);
      *(uint *)((longlong)local_4e8 + lVar1) = uVar17;
      uVar7 = *(undefined8 *)(lVar5 + 0x28);
      *(undefined8 *)(auStack_508 + lVar1 + -8) = 0x142667fee;
      iVar11 = (*pcVar6)(plVar22,uVar7,uVar10);
      puVar9 = auStack_508 + lVar1;
      if (iVar11 < 0) {
        if (iVar11 == -0x7785fffb) {
          pcVar6 = *(code **)(**(longlong **)(param_1 + 0x60) + 0x138);
          *(undefined8 *)(auStack_508 + lVar1 + -8) = 0x142668006;
          iVar11 = (*pcVar6)();
        }
        *(undefined8 *)(auStack_508 + lVar1 + -8) = 0x142668011;
        func_0x000142630700(&local_4b8,iVar11);
        *(char **)((longlong)local_4d8 + lVar1 + -8) = "CreateGeometryShaderWithStreamOutput Failed"
        ;
        *(undefined8 **)((longlong)local_4e8 + lVar1) = local_4b8;
        goto LAB_142667dfa;
      }
    }
    puVar15 = puVar9;
    local_458[0] = (uint)*(byte *)(param_3 + 8);
    local_458[1] = (uint)*(byte *)(param_3 + 9);
    local_458[2] = (uint)*(byte *)(param_3 + 10);
    local_458[3] = *(uint *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0xb) * 4);
    local_458[4] = *(uint *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0xc) * 4);
    local_458[5] = *(uint *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0xd) * 4);
    local_458[6] = *(uint *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0xe) * 4);
    local_458[7] = *(uint *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0xf) * 4);
    local_458[8] = *(uint *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0x10) * 4);
    local_434 = *(undefined1 *)(param_3 + 0x11);
    local_430 = (uint)*(byte *)(param_3 + 0x12);
    local_42c = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x13) * 4);
    local_428 = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x14) * 4);
    local_424 = *(undefined4 *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0x15) * 4);
    local_420 = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x16) * 4);
    local_41c = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x17) * 4);
    local_418 = *(undefined4 *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0x18) * 4);
    local_414 = *(undefined1 *)(param_3 + 0x19);
    local_410 = (uint)*(byte *)(param_3 + 0x1a);
    local_40c = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x1b) * 4);
    local_408 = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x1c) * 4);
    local_404 = *(undefined4 *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0x1d) * 4);
    local_400 = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x1e) * 4);
    local_3fc = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x1f) * 4);
    local_3f8 = *(undefined4 *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0x20) * 4);
    local_3f4 = *(undefined1 *)(param_3 + 0x21);
    local_3f0 = (uint)*(byte *)(param_3 + 0x22);
    local_3ec = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x23) * 4);
    local_3e8 = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x24) * 4);
    local_3e4 = *(undefined4 *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0x25) * 4);
    local_3e0 = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x26) * 4);
    local_3dc = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x27) * 4);
    local_3d8 = *(undefined4 *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0x28) * 4);
    local_3d4 = *(undefined1 *)(param_3 + 0x29);
    local_3d0 = (uint)*(byte *)(param_3 + 0x2a);
    local_3cc = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x2b) * 4);
    local_3c8 = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x2c) * 4);
    local_3c4 = *(undefined4 *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0x2d) * 4);
    local_3c0 = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x2e) * 4);
    local_3bc = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x2f) * 4);
    local_3b8 = *(undefined4 *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0x30) * 4);
    local_3b4 = *(undefined1 *)(param_3 + 0x31);
    local_3b0 = (uint)*(byte *)(param_3 + 0x32);
    local_3ac = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x33) * 4);
    local_3a8 = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x34) * 4);
    local_3a4 = *(undefined4 *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0x35) * 4);
    local_3a0 = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x36) * 4);
    local_39c = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x37) * 4);
    local_398 = *(undefined4 *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0x38) * 4);
    local_394 = *(undefined1 *)(param_3 + 0x39);
    local_390 = (uint)*(byte *)(param_3 + 0x3a);
    local_38c = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x3b) * 4);
    local_388 = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x3c) * 4);
    local_384 = *(undefined4 *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0x3d) * 4);
    local_380 = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x3e) * 4);
    local_37c = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x3f) * 4);
    local_378 = *(undefined4 *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0x40) * 4);
    local_374 = *(undefined1 *)(param_3 + 0x41);
    local_370 = (uint)*(byte *)(param_3 + 0x42);
    local_36c = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x43) * 4);
    plVar22 = *(longlong **)(param_1 + 0x60);
    local_368 = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x44) * 4);
    local_364 = *(undefined4 *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0x45) * 4);
    local_360 = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x46) * 4);
    local_35c = *(undefined4 *)(&UNK_143496aa0 + (ulonglong)*(byte *)(param_3 + 0x47) * 4);
    local_358 = *(undefined4 *)(&UNK_143496ae8 + (ulonglong)*(byte *)(param_3 + 0x48) * 4);
    local_354 = *(undefined1 *)(param_3 + 0x49);
    pcVar6 = *(code **)(*plVar22 + 0xa0);
    *(undefined8 *)(puVar15 + -8) = 0x142668443;
    iVar11 = (*pcVar6)(plVar22,local_458,puVar12 + 0x12);
    if (iVar11 < 0) {
      if (iVar11 == -0x7785fffb) {
        pcVar6 = *(code **)(**(longlong **)(param_1 + 0x60) + 0x138);
        *(undefined8 *)(puVar15 + -8) = 0x14266845b;
        iVar11 = (*pcVar6)();
      }
      *(undefined8 *)(puVar15 + -8) = 0x142668466;
      func_0x000142630700(&local_4b8,iVar11);
      *(char **)(puVar15 + 0x28) = "CreateBlendState Failed";
      *(undefined8 **)(puVar15 + 0x20) = local_4b8;
    }
    else {
      local_488 = *(uint *)(param_3 + 0x58);
      local_484 = *(undefined4 *)(param_3 + 0x54);
      local_498 = 3 - (*(char *)(param_3 + 0x4c) != '\0');
      local_494 = *(uint *)(&UNK_143496b00 + (ulonglong)*(byte *)(param_3 + 0x4e) * 4);
      local_490 = (uint)*(byte *)(param_3 + 0x4f);
      local_48c = *(uint *)(param_3 + 0x50);
      plVar22 = *(longlong **)(param_1 + 0x60);
      local_480 = (uint)(*(char *)(param_3 + 0x5c) == '\0');
      local_47c = 1;
      local_474 = 0;
      pcVar6 = *(code **)(*plVar22 + 0xb0);
      *(undefined8 *)(puVar15 + -8) = 0x1426684ea;
      iVar11 = (*pcVar6)(plVar22,&local_498,puVar12 + 0x14);
      if (iVar11 < 0) {
        if (iVar11 == -0x7785fffb) {
          pcVar6 = *(code **)(**(longlong **)(param_1 + 0x60) + 0x138);
          *(undefined8 *)(puVar15 + -8) = 0x142668502;
          iVar11 = (*pcVar6)();
        }
        *(undefined8 *)(puVar15 + -8) = 0x14266850d;
        func_0x000142630700(&local_4b8,iVar11);
        *(char **)(puVar15 + 0x28) = "CreateRasterizerState Failed";
        *(undefined8 **)(puVar15 + 0x20) = local_4b8;
      }
      else {
        local_498 = (uint)*(byte *)(param_3 + 0x60);
        local_494 = (uint)(*(char *)(param_3 + 0x61) != '\0');
        local_490 = *(uint *)(&UNK_143496a78 + (ulonglong)*(byte *)(param_3 + 0x62) * 4);
        local_48c = (uint)*(byte *)(param_3 + 100);
        local_488 = (uint)*(ushort *)(param_3 + 0x65);
        local_484 = *(undefined4 *)(&UNK_143496b28 + (ulonglong)*(byte *)(param_3 + 0x68) * 4);
        local_480 = *(uint *)(&UNK_143496b28 + (ulonglong)*(byte *)(param_3 + 0x69) * 4);
        local_47c = CONCAT44(*(undefined4 *)
                              (&UNK_143496a78 + (ulonglong)*(byte *)(param_3 + 0x67) * 4),
                             *(undefined4 *)
                              (&UNK_143496b28 + (ulonglong)*(byte *)(param_3 + 0x6a) * 4));
        local_474 = *(undefined4 *)(&UNK_143496b28 + (ulonglong)*(byte *)(param_3 + 0x6c) * 4);
        local_470 = *(undefined4 *)(&UNK_143496b28 + (ulonglong)*(byte *)(param_3 + 0x6d) * 4);
        local_46c = *(undefined4 *)(&UNK_143496b28 + (ulonglong)*(byte *)(param_3 + 0x6e) * 4);
        local_468 = *(undefined4 *)(&UNK_143496a78 + (ulonglong)*(byte *)(param_3 + 0x6b) * 4);
        *(undefined1 *)(puVar12 + 0x10) = *(undefined1 *)(param_3 + 99);
        plVar22 = *(longlong **)(param_1 + 0x60);
        pcVar6 = *(code **)(*plVar22 + 0xa8);
        *(undefined8 *)(puVar15 + -8) = 0x1426685f6;
        iVar11 = (*pcVar6)(plVar22,&local_498,puVar12 + 0xe);
        if (-1 < iVar11) {
          if (*(byte *)(param_3 + 0xc0) == 5) {
            iVar11 = *(int *)(param_3 + 0xc4) + 0x20;
          }
          else {
            iVar11 = *(int *)(&UNK_143496b10 + (ulonglong)*(byte *)(param_3 + 0xc0) * 4);
          }
          puVar12[0x16] = iVar11;
          if (*(longlong *)(param_3 + 0x88) != 0) {
            *(undefined8 *)(puVar12 + 0x18) = *(undefined8 *)(*(longlong *)(param_3 + 0x88) + 0x18);
            *(undefined8 *)(puVar12 + 0x1a) = *(undefined8 *)(*(longlong *)(param_3 + 0x88) + 0x20);
          }
          if (*(longlong *)(param_3 + 0x90) != 0) {
            *(undefined8 *)(puVar12 + 0x1e) = *(undefined8 *)(*(longlong *)(param_3 + 0x90) + 0x10);
            *(undefined8 *)(puVar12 + 0x1c) = *(undefined8 *)(*(longlong *)(param_3 + 0x90) + 0x18);
            *(undefined8 *)(puVar12 + 0x20) = *(undefined8 *)(*(longlong *)(param_3 + 0x90) + 0x20);
          }
          if (*(longlong *)(param_3 + 0xa0) != 0) {
            *(undefined8 *)(puVar12 + 0x22) = *(undefined8 *)(*(longlong *)(param_3 + 0xa0) + 0x18);
            *(undefined8 *)(puVar12 + 0x24) = *(undefined8 *)(*(longlong *)(param_3 + 0xa0) + 0x20);
          }
          if (*(longlong *)(param_3 + 0x98) != 0) {
            *(undefined8 *)(puVar12 + 0x26) = *(undefined8 *)(*(longlong *)(param_3 + 0x98) + 0x18);
            *(undefined8 *)(puVar12 + 0x28) = *(undefined8 *)(*(longlong *)(param_3 + 0x98) + 0x20);
          }
          if (*(longlong *)(param_3 + 0xa8) != 0) {
            *(undefined8 *)(puVar12 + 0x2a) = *(undefined8 *)(*(longlong *)(param_3 + 0xa8) + 0x18);
            *(undefined8 *)(puVar12 + 0x2c) = *(undefined8 *)(*(longlong *)(param_3 + 0xa8) + 0x20);
          }
          *param_4 = puVar12;
          param_2[0] = '\0';
          param_2[1] = '\0';
          param_2[4] = '\0';
          param_2[5] = '\0';
          param_2[6] = '\0';
          param_2[7] = '\0';
          goto LAB_14266873d;
        }
        if (iVar11 == -0x7785fffb) {
          pcVar6 = *(code **)(**(longlong **)(param_1 + 0x60) + 0x138);
          *(undefined8 *)(puVar15 + -8) = 0x14266860e;
          iVar11 = (*pcVar6)();
        }
        *(undefined8 *)(puVar15 + -8) = 0x142668619;
        func_0x000142630700(&local_4b8,iVar11);
        *(char **)(puVar15 + 0x28) = "CreateDepthStencilState Failed";
        *(undefined8 **)(puVar15 + 0x20) = local_4b8;
      }
    }
  }
  else {
    do {
      lVar1 = *(longlong *)(*(longlong *)(param_3 + 0xb8) + uVar13 * 8);
      lVar2 = *(longlong *)(lVar1 + 8);
      uVar18 = uVar14;
      uVar20 = uVar21;
      if (*(int *)(lVar2 + 0xc) != 0) {
        do {
          lVar3 = *(longlong *)(lVar2 + 0x10);
          uVar21 = (ulonglong)((int)uVar20 + 1);
          lVar16 = uVar18 * 0x20;
          lVar4 = *(longlong *)(lVar16 + 0x10 + lVar3);
          if (lVar4 == 0) {
            *(undefined **)(local_458 + uVar20 * 8) = &DAT_14349310c;
            uVar19 = *(uint *)(lVar16 + lVar3);
          }
          else {
            *(longlong *)(local_458 + uVar20 * 8) = lVar4;
            uVar19 = *(uint *)(lVar16 + 0x18 + lVar3);
          }
          local_458[uVar20 * 8 + 2] = uVar19;
          local_458[uVar20 * 8 + 3] =
               *(uint *)(&DAT_1434965d0 + (ulonglong)*(byte *)(lVar16 + 4 + lVar3) * 4);
          local_458[uVar20 * 8 + 4] = **(uint **)(lVar1 + 8);
          local_458[uVar20 * 8 + 5] = *(uint *)(lVar16 + 8 + lVar3);
          uVar17 = (int)uVar18 + 1;
          uVar19 = (uint)(*(char *)(lVar2 + 8) != '\0');
          local_458[uVar20 * 8 + 6] = uVar19;
          local_458[uVar20 * 8 + 7] = uVar19;
          param_3 = local_4a8;
          uVar18 = (ulonglong)uVar17;
          uVar20 = uVar21;
        } while (uVar17 < *(uint *)(lVar2 + 0xc));
      }
      uVar19 = (int)uVar13 + 1;
      uVar13 = (ulonglong)uVar19;
    } while (uVar19 < *(uint *)(param_3 + 0xb0));
    local_4e8[1] = (char *)(puVar12 + 2);
    local_4e8[0] = (char *)(ulonglong)*(uint *)(*(longlong *)(param_3 + 0x88) + 0x30);
    uStack_510 = 0x142667dc2;
    iVar11 = (**(code **)(**(longlong **)(local_4a0 + 0x60) + 0x58))
                       (*(longlong **)(local_4a0 + 0x60),local_458,uVar21,
                        *(undefined8 *)(*(longlong *)(param_3 + 0x88) + 0x28));
    param_4 = local_4b8;
    param_1 = lVar5;
    param_2 = pcVar8;
    if (-1 < iVar11) goto LAB_142667e26;
    if (iVar11 == -0x7785fffb) {
      uStack_510 = 0x142667dda;
      iVar11 = (**(code **)(**(longlong **)(lVar5 + 0x60) + 0x138))();
    }
    uStack_510 = 0x142667de5;
    func_0x000142630700(&local_4b0,iVar11);
    local_4e8[1] = "CreateInputLayout Failed";
    local_4e8[0] = local_4b0;
  }
LAB_142667dfa:
  *(undefined8 *)(puVar15 + -8) = 0x142667e12;
  FUN_142636320(param_1,param_2,2,"pm_dx11::Device::CreateRenderPipeline");
  *(undefined8 *)(puVar15 + -8) = 0x142667e1d;
  FUN_14266baa0(param_1,puVar12);
LAB_14266873d:
  uVar14 = local_58 ^ (ulonglong)&local_4b8;
  *(undefined8 *)(puVar15 + -8) = 0x14266874f;
  FUN_1426c3d40(uVar14);
  return;
}

