// FUN_142401de0 undefined FUN_142401de0(void)
// size 3504
// callers: [{"name": "FUN_14240a970", "address": "14240a970"}, {"name": "FUN_14240c700", "address": "14240c700"}]
// callees: [{"name": "FUN_1405b2d10", "address": "1405b2d10"}, {"name": "FUN_140a8f6e0", "address": "140a8f6e0"}, {"name": "FUN_1424017a0", "address": "1424017a0"}, {"name": "FUN_1426c3d40", "address": "1426c3d40"}, {"name": "FUN_142efe2b0", "address": "142efe2b0"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142401de0(longlong param_1,undefined8 param_2,undefined8 param_3,undefined4 param_4,
                  longlong *param_5)

{
  char *pcVar1;
  longlong *plVar2;
  longlong lVar3;
  longlong lVar4;
  undefined8 uVar5;
  undefined1 *puVar6;
  undefined8 *puVar7;
  ulonglong uVar8;
  ulonglong uVar9;
  ulonglong uVar10;
  undefined1 auStack_198 [32];
  undefined1 **local_178;
  undefined4 local_168;
  longlong local_160;
  longlong *local_158;
  undefined8 local_150;
  undefined8 local_148;
  undefined1 *local_140;
  ulonglong local_138;
  ulonglong local_130;
  undefined1 local_128 [16];
  undefined1 *local_118;
  ulonglong local_110;
  ulonglong local_108;
  undefined1 local_100 [16];
  undefined1 *local_f0;
  ulonglong local_e8;
  ulonglong local_e0;
  undefined1 local_d8 [16];
  undefined1 *local_c8;
  ulonglong local_c0;
  ulonglong local_b8;
  undefined1 local_b0 [16];
  undefined1 *local_a0;
  ulonglong local_98;
  ulonglong local_90;
  undefined1 local_88 [16];
  undefined1 *local_78;
  ulonglong local_70;
  ulonglong local_68;
  undefined1 local_60 [16];
  ulonglong local_50;
  
  local_50 = _DAT_143ac5f40 ^ (ulonglong)auStack_198;
  plVar2 = *(longlong **)(param_1 + 0xb0);
  local_158 = param_5;
  local_168 = param_4;
  local_160 = param_1;
  local_150 = param_3;
  local_148 = param_2;
  if ((plVar2 == (longlong *)0x0) && (*(longlong *)(param_1 + 0xe8) == 0)) {
    lVar3 = param_5[1];
    lVar4 = *param_5;
    uVar9 = lVar3 + 1;
    if (uVar9 < 0x10) {
      local_140 = local_128;
      local_130 = 0x800000000000000f;
    }
    else {
      local_140 = (undefined1 *)func_0x000141bb6660(lVar3 + 2,1);
      local_130 = uVar9 & 0x7fffffffffffffff;
    }
    *local_140 = 0x22;
    if (lVar3 != 0) {
      FUN_142efe2b0(local_140 + 1,lVar4,lVar3);
    }
    local_140[uVar9] = 0;
    uVar8 = (longlong)"\" is not defined." - (longlong)local_140;
    uVar10 = lVar3 + 0x12;
    local_138 = uVar9;
    FUN_1405b2d10(&local_140,uVar10);
    if (uVar8 < local_138) {
      FUN_142efe2b0(local_140 + local_138,local_140 + uVar8,0x11);
    }
    else {
      builtin_strncpy(local_140 + local_138,"\" is not defined.",0x11);
    }
    puVar6 = local_140;
    local_140[uVar10] = 0;
    if ((local_130 & 0x8000000000000000) == 0) {
      local_90 = local_130 & 0x7fffffffffffffff;
      local_a0 = local_140;
      local_140 = local_128;
      local_138 = 0;
      local_130 = 0x800000000000000f;
      local_128[0] = 0;
    }
    else {
      local_138 = uVar10;
      if (uVar10 < 0x10) {
        local_90 = 0x800000000000000f;
        local_a0 = local_88;
      }
      else {
        local_a0 = (undefined1 *)func_0x000141bb6660(lVar3 + 0x13,1);
        local_90 = uVar10 & 0x7fffffffffffffff;
      }
      if (lVar3 + 0x13 != 0) {
        FUN_142efe2b0(local_a0,puVar6,lVar3 + 0x13);
      }
    }
    local_178 = &local_a0;
    local_98 = uVar10;
    FUN_1424017a0(param_1,param_2,local_150,local_168);
    puVar6 = local_140;
    uVar9 = local_130;
    if ((local_90 & 0x8000000000000000) == 0) {
      func_0x000141b328e0(local_a0);
      puVar6 = local_140;
      uVar9 = local_130;
    }
  }
  else {
    if (plVar2 != (longlong *)0x0) {
      puVar7 = (undefined8 *)*plVar2;
      lVar3 = *(longlong *)(param_1 + 0xc0);
      uVar5 = *(undefined8 *)(param_1 + 0xb8);
      uVar9 = lVar3 + 1;
      if (uVar9 < 0x10) {
        local_140 = local_128;
        local_130 = 0x800000000000000f;
      }
      else {
        local_140 = (undefined1 *)func_0x000141bb6660(lVar3 + 2,1);
        local_130 = uVar9 & 0x7fffffffffffffff;
      }
      *local_140 = 0x22;
      if (lVar3 != 0) {
        FUN_142efe2b0(local_140 + 1,uVar5,lVar3);
      }
      local_140[uVar9] = 0;
      uVar10 = (longlong)"\" seems to be defined in \"" - (longlong)local_140;
      uVar8 = lVar3 + 0x1b;
      local_138 = uVar9;
      FUN_1405b2d10(&local_140,uVar8);
      if (uVar10 < local_138) {
        FUN_142efe2b0(local_140 + local_138,local_140 + uVar10,0x1a);
      }
      else {
        builtin_strncpy(local_140 + local_138,"\" seems to be defined in \"",0x1a);
      }
      puVar6 = local_140;
      local_140[uVar8] = 0;
      if ((local_130 & 0x8000000000000000) == 0) {
        local_68 = local_130 & 0x7fffffffffffffff;
        local_78 = local_140;
        local_140 = local_128;
        local_138 = 0;
        local_130 = 0x800000000000000f;
        local_128[0] = 0;
      }
      else {
        lVar3 = lVar3 + 0x1c;
        local_138 = uVar8;
        if (uVar8 < 0x10) {
          local_78 = local_60;
          local_68 = 0x800000000000000f;
        }
        else {
          local_78 = (undefined1 *)func_0x000141bb6660(lVar3,1);
          local_68 = uVar8 & 0x7fffffffffffffff;
        }
        if (lVar3 != 0) {
          FUN_142efe2b0(local_78,puVar6,lVar3);
        }
      }
      local_70 = uVar8;
      puVar7 = (undefined8 *)FUN_140a8f6e0(&local_78,*puVar7,puVar7[1]);
      puVar6 = (undefined1 *)*puVar7;
      if ((longlong)puVar7[2] < 0) {
        uVar9 = puVar7[1];
        lVar3 = uVar9 + 1;
        if (uVar9 < 0x10) {
          local_118 = local_100;
          local_108 = 0x800000000000000f;
        }
        else {
          local_118 = (undefined1 *)func_0x000141bb6660(lVar3,1);
          local_108 = uVar9 & 0x7fffffffffffffff;
        }
        if (lVar3 != 0) {
          FUN_142efe2b0(local_118,puVar6,lVar3);
        }
      }
      else {
        uVar9 = puVar7[1];
        local_108 = puVar7[2] & 0x7fffffffffffffff;
        puVar7[1] = 0;
        *puVar7 = puVar7 + 3;
        puVar7[2] = 0x800000000000000f;
        *(undefined1 *)(puVar7 + 3) = 0;
        local_118 = puVar6;
      }
      uVar8 = uVar9 + 0x1d;
      uVar10 = (longlong)"\", which is not imported by \"" - (longlong)local_118;
      local_110 = uVar9;
      FUN_1405b2d10(&local_118,uVar8);
      if (uVar10 < local_110) {
        FUN_142efe2b0(local_118 + local_110,local_118 + uVar10,0x1d);
      }
      else {
        builtin_strncpy(local_118 + local_110,"\", which is not imported by \"",0x1d);
      }
      puVar6 = local_118;
      local_118[uVar8] = 0;
      if ((local_108 & 0x8000000000000000) == 0) {
        local_e0 = local_108 & 0x7fffffffffffffff;
        local_f0 = local_118;
        local_110 = 0;
        local_108 = 0x800000000000000f;
        local_100[0] = 0;
        local_118 = local_100;
      }
      else {
        lVar3 = uVar9 + 0x1e;
        local_110 = uVar8;
        if (uVar8 < 0x10) {
          local_f0 = local_d8;
          local_e0 = 0x800000000000000f;
        }
        else {
          local_f0 = (undefined1 *)func_0x000141bb6660(lVar3,1);
          local_e0 = uVar8 & 0x7fffffffffffffff;
        }
        if (lVar3 != 0) {
          FUN_142efe2b0(local_f0,puVar6,lVar3);
        }
      }
      lVar3 = *(longlong *)(local_160 + 0x40);
      lVar4 = *(longlong *)(local_160 + 0x38);
      uVar10 = uVar8 + lVar3;
      uVar9 = lVar4 - (longlong)local_f0;
      local_e8 = uVar8;
      FUN_1405b2d10(&local_f0,uVar10);
      if (uVar9 < local_e8) {
        if (lVar3 != 0) {
          FUN_142efe2b0(local_f0 + local_e8,local_f0 + uVar9,lVar3);
        }
      }
      else if (lVar3 != 0) {
        FUN_142efe2b0(local_f0 + local_e8,lVar4,lVar3);
      }
      puVar6 = local_f0;
      local_f0[uVar10] = 0;
      if ((local_e0 & 0x8000000000000000) == 0) {
        local_b8 = local_e0 & 0x7fffffffffffffff;
        local_c8 = local_f0;
        local_e8 = 0;
        local_e0 = 0x800000000000000f;
        local_d8[0] = 0;
        local_f0 = local_d8;
      }
      else {
        lVar3 = uVar10 + 1;
        local_e8 = uVar10;
        if (uVar10 < 0x10) {
          local_c8 = local_b0;
          local_b8 = 0x800000000000000f;
        }
        else {
          local_c8 = (undefined1 *)func_0x000141bb6660(lVar3,1);
          local_b8 = uVar10 & 0x7fffffffffffffff;
        }
        if (lVar3 != 0) {
          FUN_142efe2b0(local_c8,puVar6,lVar3);
        }
      }
      uVar9 = uVar10 + 0x34;
      uVar8 = (longlong)"\".  To use it here, please add the necessary import." - (longlong)local_c8
      ;
      local_c0 = uVar10;
      FUN_1405b2d10(&local_c8,uVar9);
      if (uVar8 < local_c0) {
        FUN_142efe2b0(local_c8 + local_c0,local_c8 + uVar8,0x34);
      }
      else {
        builtin_strncpy(local_c8 + local_c0,"\".  To use it here, please add the necessary import.",
                        0x34);
      }
      puVar6 = local_c8;
      local_c8[uVar9] = 0;
      if ((local_b8 & 0x8000000000000000) == 0) {
        local_90 = local_b8 & 0x7fffffffffffffff;
        local_a0 = local_c8;
        local_c8 = local_b0;
        local_c0 = 0;
        local_b8 = 0x800000000000000f;
        local_b0[0] = 0;
      }
      else {
        lVar3 = uVar10 + 0x35;
        local_c0 = uVar9;
        if (uVar9 < 0x10) {
          local_a0 = local_88;
          local_90 = 0x800000000000000f;
        }
        else {
          local_a0 = (undefined1 *)func_0x000141bb6660(lVar3,1);
          local_90 = uVar9 & 0x7fffffffffffffff;
        }
        if (lVar3 != 0) {
          FUN_142efe2b0(local_a0,puVar6,lVar3);
        }
      }
      param_1 = local_160;
      local_178 = &local_a0;
      local_98 = uVar9;
      FUN_1424017a0(local_160,local_148,local_150,local_168);
      if ((local_90 & 0x8000000000000000) == 0) {
        func_0x000141b328e0(local_a0);
      }
      if ((local_b8 & 0x8000000000000000) == 0) {
        func_0x000141b328e0(local_c8);
      }
      if ((local_e0 & 0x8000000000000000) == 0) {
        func_0x000141b328e0(local_f0);
      }
      if ((local_108 & 0x8000000000000000) == 0) {
        func_0x000141b328e0(local_118);
      }
      if ((local_68 & 0x8000000000000000) == 0) {
        func_0x000141b328e0(local_78);
      }
      if ((local_130 & 0x8000000000000000) == 0) {
        func_0x000141b328e0(local_140);
      }
    }
    if (*(longlong *)(param_1 + 0xe8) == 0) goto LAB_142402b70;
    lVar3 = local_158[1];
    lVar4 = *local_158;
    uVar9 = lVar3 + 1;
    if (uVar9 < 0x10) {
      local_a0 = local_88;
      local_90 = 0x800000000000000f;
    }
    else {
      local_a0 = (undefined1 *)func_0x000141bb6660(lVar3 + 2,1);
      local_90 = uVar9 & 0x7fffffffffffffff;
    }
    *local_a0 = 0x22;
    if (lVar3 != 0) {
      FUN_142efe2b0(local_a0 + 1,lVar4,lVar3);
    }
    local_a0[uVar9] = 0;
    uVar10 = (longlong)"\" is resolved to \"" - (longlong)local_a0;
    uVar8 = lVar3 + 0x13;
    local_98 = uVar9;
    FUN_1405b2d10(&local_a0,uVar8);
    if (uVar10 < local_98) {
      FUN_142efe2b0(local_a0 + local_98,local_a0 + uVar10,0x12);
    }
    else {
      builtin_strncpy(local_a0 + local_98,"\" is resolved to \"",0x12);
    }
    puVar6 = local_a0;
    local_a0[uVar8] = 0;
    if ((local_90 & 0x8000000000000000) == 0) {
      local_108 = local_90 & 0x7fffffffffffffff;
      local_118 = local_a0;
      local_98 = 0;
      local_90 = 0x800000000000000f;
      local_88[0] = 0;
      local_a0 = local_88;
    }
    else {
      local_98 = uVar8;
      if (uVar8 < 0x10) {
        local_118 = local_100;
        local_108 = 0x800000000000000f;
      }
      else {
        local_118 = (undefined1 *)func_0x000141bb6660(lVar3 + 0x14,1);
        local_108 = uVar8 & 0x7fffffffffffffff;
      }
      if (lVar3 != -0x14) {
        FUN_142efe2b0(local_118,puVar6);
      }
    }
    lVar3 = *(longlong *)(param_1 + 0xe8);
    lVar4 = *(longlong *)(param_1 + 0xe0);
    uVar10 = uVar8 + lVar3;
    uVar9 = lVar4 - (longlong)local_118;
    local_110 = uVar8;
    FUN_1405b2d10(&local_118,uVar10);
    if (uVar9 < local_110) {
      if (lVar3 != 0) {
        FUN_142efe2b0(local_118 + local_110,local_118 + uVar9,lVar3);
      }
    }
    else if (lVar3 != 0) {
      FUN_142efe2b0(local_118 + local_110,lVar4,lVar3);
    }
    puVar6 = local_118;
    local_118[uVar10] = 0;
    if ((local_108 & 0x8000000000000000) == 0) {
      local_130 = local_108 & 0x7fffffffffffffff;
      local_140 = local_118;
      local_110 = 0;
      local_108 = 0x800000000000000f;
      local_100[0] = 0;
      local_118 = local_100;
    }
    else {
      local_110 = uVar10;
      if (uVar10 < 0x10) {
        local_140 = local_128;
        local_130 = 0x800000000000000f;
      }
      else {
        local_140 = (undefined1 *)func_0x000141bb6660(uVar10 + 1,1);
        local_130 = uVar10 & 0x7fffffffffffffff;
      }
      if (uVar10 != 0xffffffffffffffff) {
        FUN_142efe2b0(local_140,puVar6);
      }
    }
    uVar9 = uVar10 + 0x78;
    uVar8 = (longlong)
            "\", which is not defined. The innermost scope is searched first in name resolution. Consider using a leading \'.\'(i.e., \"."
            - (longlong)local_140;
    local_138 = uVar10;
    FUN_1405b2d10(&local_140,uVar9);
    if (uVar8 < local_138) {
      FUN_142efe2b0(local_140 + local_138,local_140 + uVar8,0x78);
    }
    else {
      pcVar1 = local_140 + local_138;
      pcVar1[0] = '\"';
      pcVar1[1] = ',';
      pcVar1[2] = ' ';
      pcVar1[3] = 'w';
      pcVar1[4] = 'h';
      pcVar1[5] = 'i';
      pcVar1[6] = 'c';
      pcVar1[7] = 'h';
      pcVar1[8] = ' ';
      pcVar1[9] = 'i';
      pcVar1[10] = 's';
      pcVar1[0xb] = ' ';
      pcVar1[0xc] = 'n';
      pcVar1[0xd] = 'o';
      pcVar1[0xe] = 't';
      pcVar1[0xf] = ' ';
      pcVar1 = local_140 + local_138 + 0x10;
      pcVar1[0] = 'd';
      pcVar1[1] = 'e';
      pcVar1[2] = 'f';
      pcVar1[3] = 'i';
      pcVar1[4] = 'n';
      pcVar1[5] = 'e';
      pcVar1[6] = 'd';
      pcVar1[7] = '.';
      pcVar1[8] = ' ';
      pcVar1[9] = 'T';
      pcVar1[10] = 'h';
      pcVar1[0xb] = 'e';
      pcVar1[0xc] = ' ';
      pcVar1[0xd] = 'i';
      pcVar1[0xe] = 'n';
      pcVar1[0xf] = 'n';
      pcVar1 = local_140 + local_138 + 0x20;
      pcVar1[0] = 'e';
      pcVar1[1] = 'r';
      pcVar1[2] = 'm';
      pcVar1[3] = 'o';
      pcVar1[4] = 's';
      pcVar1[5] = 't';
      pcVar1[6] = ' ';
      pcVar1[7] = 's';
      pcVar1[8] = 'c';
      pcVar1[9] = 'o';
      pcVar1[10] = 'p';
      pcVar1[0xb] = 'e';
      pcVar1[0xc] = ' ';
      pcVar1[0xd] = 'i';
      pcVar1[0xe] = 's';
      pcVar1[0xf] = ' ';
      pcVar1 = local_140 + local_138 + 0x30;
      pcVar1[0] = 's';
      pcVar1[1] = 'e';
      pcVar1[2] = 'a';
      pcVar1[3] = 'r';
      pcVar1[4] = 'c';
      pcVar1[5] = 'h';
      pcVar1[6] = 'e';
      pcVar1[7] = 'd';
      pcVar1[8] = ' ';
      pcVar1[9] = 'f';
      pcVar1[10] = 'i';
      pcVar1[0xb] = 'r';
      pcVar1[0xc] = 's';
      pcVar1[0xd] = 't';
      pcVar1[0xe] = ' ';
      pcVar1[0xf] = 'i';
      pcVar1 = local_140 + local_138 + 0x40;
      pcVar1[0] = 'n';
      pcVar1[1] = ' ';
      pcVar1[2] = 'n';
      pcVar1[3] = 'a';
      pcVar1[4] = 'm';
      pcVar1[5] = 'e';
      pcVar1[6] = ' ';
      pcVar1[7] = 'r';
      pcVar1[8] = 'e';
      pcVar1[9] = 's';
      pcVar1[10] = 'o';
      pcVar1[0xb] = 'l';
      pcVar1[0xc] = 'u';
      pcVar1[0xd] = 't';
      pcVar1[0xe] = 'i';
      pcVar1[0xf] = 'o';
      pcVar1 = local_140 + local_138 + 0x50;
      pcVar1[0] = 'n';
      pcVar1[1] = '.';
      pcVar1[2] = ' ';
      pcVar1[3] = 'C';
      pcVar1[4] = 'o';
      pcVar1[5] = 'n';
      pcVar1[6] = 's';
      pcVar1[7] = 'i';
      pcVar1[8] = 'd';
      pcVar1[9] = 'e';
      pcVar1[10] = 'r';
      pcVar1[0xb] = ' ';
      pcVar1[0xc] = 'u';
      pcVar1[0xd] = 's';
      pcVar1[0xe] = 'i';
      pcVar1[0xf] = 'n';
      pcVar1 = local_140 + local_138 + 0x60;
      pcVar1[0] = 'g';
      pcVar1[1] = ' ';
      pcVar1[2] = 'a';
      pcVar1[3] = ' ';
      pcVar1[4] = 'l';
      pcVar1[5] = 'e';
      pcVar1[6] = 'a';
      pcVar1[7] = 'd';
      pcVar1[8] = 'i';
      pcVar1[9] = 'n';
      pcVar1[10] = 'g';
      pcVar1[0xb] = ' ';
      pcVar1[0xc] = '\'';
      pcVar1[0xd] = '.';
      pcVar1[0xe] = '\'';
      pcVar1[0xf] = '(';
      *(undefined8 *)(local_140 + local_138 + 0x70) = 0x2e22202c2e652e69;
    }
    puVar6 = local_140;
    local_140[uVar9] = 0;
    if ((local_130 & 0x8000000000000000) == 0) {
      local_e0 = local_130 & 0x7fffffffffffffff;
      local_f0 = local_140;
      local_138 = 0;
      local_130 = 0x800000000000000f;
      local_128[0] = 0;
      local_140 = local_128;
    }
    else {
      local_138 = uVar9;
      if (uVar9 < 0x10) {
        local_f0 = local_d8;
        local_e0 = 0x800000000000000f;
      }
      else {
        local_f0 = (undefined1 *)func_0x000141bb6660(uVar10 + 0x79,1);
        local_e0 = uVar9 & 0x7fffffffffffffff;
      }
      if (uVar10 != 0xffffffffffffff87) {
        FUN_142efe2b0(local_f0,puVar6);
      }
    }
    lVar3 = local_158[1];
    lVar4 = *local_158;
    uVar10 = uVar9 + lVar3;
    uVar8 = lVar4 - (longlong)local_f0;
    local_e8 = uVar9;
    FUN_1405b2d10(&local_f0,uVar10);
    if (uVar8 < local_e8) {
      if (lVar3 != 0) {
        FUN_142efe2b0(local_f0 + local_e8,local_f0 + uVar8,lVar3);
      }
    }
    else if (lVar3 != 0) {
      FUN_142efe2b0(local_f0 + local_e8,lVar4,lVar3);
    }
    puVar6 = local_f0;
    local_f0[uVar10] = 0;
    if ((local_e0 & 0x8000000000000000) == 0) {
      local_b8 = local_e0 & 0x7fffffffffffffff;
      local_c8 = local_f0;
      local_e8 = 0;
      local_e0 = 0x800000000000000f;
      local_d8[0] = 0;
      local_f0 = local_d8;
    }
    else {
      local_e8 = uVar10;
      if (uVar10 < 0x10) {
        local_c8 = local_b0;
        local_b8 = 0x800000000000000f;
      }
      else {
        local_c8 = (undefined1 *)func_0x000141bb6660(uVar10 + 1,1);
        local_b8 = uVar10 & 0x7fffffffffffffff;
      }
      if (uVar10 != 0xffffffffffffffff) {
        FUN_142efe2b0(local_c8,puVar6);
      }
    }
    uVar9 = uVar10 + 0x25;
    uVar8 = (longlong)"\") to start from the outermost scope." - (longlong)local_c8;
    local_c0 = uVar10;
    FUN_1405b2d10(&local_c8,uVar9);
    if (uVar8 < local_c0) {
      FUN_142efe2b0(local_c8 + local_c0,local_c8 + uVar8,0x25);
    }
    else {
      builtin_strncpy(local_c8 + local_c0,"\") to start from the outermost scope.",0x25);
    }
    puVar6 = local_c8;
    local_c8[uVar9] = 0;
    if ((local_b8 & 0x8000000000000000) == 0) {
      local_68 = local_b8 & 0x7fffffffffffffff;
      local_78 = local_c8;
      local_c8 = local_b0;
      local_c0 = 0;
      local_b8 = 0x800000000000000f;
      local_b0[0] = 0;
    }
    else {
      local_c0 = uVar9;
      if (uVar9 < 0x10) {
        local_78 = local_60;
        local_68 = 0x800000000000000f;
      }
      else {
        local_78 = (undefined1 *)func_0x000141bb6660(uVar10 + 0x26,1);
        local_68 = uVar9 & 0x7fffffffffffffff;
      }
      if (uVar10 != 0xffffffffffffffda) {
        FUN_142efe2b0(local_78,puVar6);
      }
    }
    local_178 = &local_78;
    local_70 = uVar9;
    FUN_1424017a0(local_160,local_148,local_150,local_168);
    if ((local_68 & 0x8000000000000000) == 0) {
      func_0x000141b328e0(local_78);
    }
    if ((local_b8 & 0x8000000000000000) == 0) {
      func_0x000141b328e0(local_c8);
    }
    if ((local_e0 & 0x8000000000000000) == 0) {
      func_0x000141b328e0(local_f0);
    }
    if ((local_130 & 0x8000000000000000) == 0) {
      func_0x000141b328e0(local_140);
    }
    puVar6 = local_a0;
    uVar9 = local_90;
    if ((local_108 & 0x8000000000000000) == 0) {
      func_0x000141b328e0(local_118);
      puVar6 = local_a0;
      uVar9 = local_90;
    }
  }
  if ((uVar9 & 0x8000000000000000) == 0) {
    func_0x000141b328e0(puVar6);
  }
LAB_142402b70:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_50 ^ (ulonglong)auStack_198);
}

