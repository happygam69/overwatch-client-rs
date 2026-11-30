
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc2510(longlong param_1,undefined8 *param_2,longlong param_3)

{
  int iVar1;
  longlong lVar2;
  undefined4 uVar3;
  longlong lVar4;
  longlong lVar5;
  longlong lVar6;
  int iVar7;
  undefined4 *puVar8;
  int iVar9;
  int iVar10;
  int *piVar11;
  longlong lVar12;
  uint uVar13;
  uint uVar14;
  longlong lVar15;
  longlong lVar16;
  undefined1 auStack_248 [32];
  int local_228;
  int local_224;
  longlong local_220;
  longlong local_218;
  uint local_210;
  int local_20c;
  longlong local_208;
  longlong local_200;
  longlong local_1f8;
  longlong local_1f0;
  longlong local_1e8;
  longlong local_1e0;
  longlong local_1d8;
  ulonglong local_1d0;
  longlong local_1c8;
  longlong local_1c0;
  undefined8 *local_1b8;
  undefined8 local_1a8;
  undefined8 uStack_1a0;
  undefined8 local_198;
  undefined8 uStack_190;
  undefined4 local_188;
  undefined4 uStack_184;
  undefined4 uStack_180;
  undefined4 uStack_17c;
  undefined4 local_178;
  undefined4 uStack_174;
  undefined4 uStack_170;
  undefined4 uStack_16c;
  longlong local_168;
  longlong local_160;
  int local_158;
  longlong local_150;
  int local_148;
  longlong local_140;
  int local_138;
  undefined1 local_128 [224];
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_248;
  local_1d8 = param_3;
  local_1b8 = param_2;
  if (0x7ffffffe < *(uint *)(param_1 + 0x18c)) {
    func_0x000142cc1820();
    *(undefined4 *)(param_1 + 0x18c) = 0;
  }
  lVar15 = (longlong)*(int *)(param_3 + 0x10c);
  iVar7 = *(int *)(param_1 + 0x358);
  iVar10 = *(int *)(param_1 + 0x3a0);
  iVar9 = *(int *)(param_1 + 0x298) << 2;
  lVar4 = FUN_142cee0e0(param_1 + 0x90,iVar9);
  local_218 = lVar4;
  lVar5 = FUN_142cee0e0(param_1 + 0x90,iVar7 * 4);
  local_1e8 = lVar5;
  local_1e0 = FUN_142cee0e0(param_1 + 0x90,iVar10 * 4);
  lVar6 = FUN_142cee0e0(param_1 + 0x90,iVar9);
  *(int *)(param_1 + 0x18c) = *(int *)(param_1 + 0x18c) + 1;
  local_148 = 0;
  local_228 = 0;
  local_224 = 0;
  local_158 = local_148;
  local_1c0 = lVar15;
  if (0 < lVar15) {
    local_1f0 = 0;
    local_208 = 0;
    local_1f8 = 0;
    local_158 = 0;
    do {
      iVar7 = *(int *)(*(longlong *)(local_1d8 + 0x100) + local_1f0 * 8);
      lVar5 = (longlong)iVar7;
      local_1c8 = lVar5 * 0x1c0 + *(longlong *)(param_1 + 0x288);
      if (*(int *)(local_1c8 + 400) != *(int *)(param_1 + 0x18c)) {
        *(int *)(lVar4 + (longlong)local_158 * 4) = iVar7;
        *(int *)(lVar6 + lVar5 * 4) = local_158;
        local_158 = local_158 + 1;
        *(undefined4 *)(local_1c8 + 400) = *(undefined4 *)(param_1 + 0x18c);
      }
      local_220 = lVar5;
      if (*(char *)(local_1c8 + 0x1ac) == '\0') {
        iVar7 = *(int *)(local_1c8 + 0x158);
        iVar10 = local_158;
        if (iVar7 != -1) {
          local_200 = (longlong)local_158;
          do {
            lVar4 = (longlong)iVar7;
            iVar7 = *(int *)(lVar4 * 0xc0 + 0x54 + *(longlong *)(param_1 + 0x2b8));
            uVar13 = *(uint *)(lVar4 * 0xc0 + 0x48 + *(longlong *)(param_1 + 0x2b8));
            lVar4 = local_218;
            while (local_218 = lVar4, local_20c = iVar7, uVar13 != 0xffffffff) {
              local_1d0 = (ulonglong)(uVar13 & 1);
              iVar9 = (int)uVar13 >> 1;
              puVar8 = (undefined4 *)((longlong)iVar9 * 0x58 + *(longlong *)(param_1 + 0x348));
              local_210 = puVar8[local_1d0 * 3 + 7];
              uVar13 = local_210;
              if ((puVar8[2] != *(int *)(param_1 + 0x18c)) &&
                 (*(char *)((longlong)puVar8 + 0x51) != '\0')) {
                iVar1 = *(int *)((longlong)(int)puVar8[local_1d0 * -3 + 8] * 0xc0 + 0x50 +
                                *(longlong *)(param_1 + 0x2b8));
                lVar16 = (longlong)iVar1;
                lVar15 = lVar16 * 0x1c0 + *(longlong *)(param_1 + 0x288);
                if (((*(char *)(lVar15 + 0x1b3) != '\0') ||
                    (lVar5 = local_220, *(char *)(lVar15 + 0x1ac) != '\0')) &&
                   (FUN_142cc56b0(puVar8,param_1,0,0), iVar7 = local_20c, uVar13 = local_210,
                   lVar5 = local_220, lVar4 = local_218, *(char *)((longlong)puVar8 + 0x52) != '\0')
                   ) {
                  local_228 = local_228 + 1;
                  *(int *)(local_1e8 + local_208 * 4) = iVar9;
                  local_208 = local_208 + 1;
                  puVar8[2] = *(undefined4 *)(param_1 + 0x18c);
                  if (*(int *)(lVar15 + 400) != *(int *)(param_1 + 0x18c)) {
                    *(int *)(local_218 + local_200 * 4) = iVar1;
                    *(int *)(lVar6 + lVar16 * 4) = iVar10;
                    iVar10 = iVar10 + 1;
                    local_200 = local_200 + 1;
                    *(undefined4 *)(lVar15 + 400) = *(undefined4 *)(param_1 + 0x18c);
                  }
                  if ((int)local_1d0 == 0) {
                    *puVar8 = *(undefined4 *)(lVar6 + local_220 * 4);
                    puVar8[1] = *(undefined4 *)(lVar6 + lVar16 * 4);
                  }
                  else {
                    *puVar8 = *(undefined4 *)(lVar6 + lVar16 * 4);
                    puVar8[1] = *(undefined4 *)(lVar6 + local_220 * 4);
                  }
                }
              }
            }
          } while (iVar7 != -1);
        }
        uVar13 = *(uint *)(local_1c8 + 0x160);
        local_148 = local_228;
        local_158 = iVar10;
        if (uVar13 != 0xffffffff) {
          piVar11 = (int *)((longlong)iVar10 * 4 + lVar4);
          do {
            uVar14 = uVar13 & 1;
            iVar7 = (int)uVar13 >> 1;
            lVar4 = (longlong)iVar7 * 0xe0 + *(longlong *)(param_1 + 0x390);
            uVar13 = *(uint *)(lVar4 + 0xb4 + (ulonglong)uVar14 * 0xc);
            if (*(int *)(lVar4 + 0xa0) != *(int *)(param_1 + 0x18c)) {
              iVar9 = *(int *)(lVar4 + (ulonglong)uVar14 * -0xc + 0xbc);
              lVar15 = (longlong)iVar9;
              lVar16 = lVar15 * 0x1c0 + *(longlong *)(param_1 + 0x288);
              if ((*(char *)(lVar16 + 0x1b3) != '\0') || (*(char *)(lVar16 + 0x1ac) != '\0')) {
                local_224 = local_224 + 1;
                *(int *)(local_1e0 + local_1f8 * 4) = iVar7;
                local_1f8 = local_1f8 + 1;
                *(undefined4 *)(lVar4 + 0xa0) = *(undefined4 *)(param_1 + 0x18c);
                if (*(int *)(lVar16 + 400) != *(int *)(param_1 + 0x18c)) {
                  *piVar11 = iVar9;
                  *(int *)(lVar6 + lVar15 * 4) = iVar10;
                  iVar10 = iVar10 + 1;
                  piVar11 = piVar11 + 1;
                  *(undefined4 *)(lVar16 + 400) = *(undefined4 *)(param_1 + 0x18c);
                }
                if (uVar14 == 0) {
                  *(undefined4 *)(lVar4 + 200) = *(undefined4 *)(lVar6 + lVar5 * 4);
                  uVar3 = *(undefined4 *)(lVar6 + lVar15 * 4);
                }
                else {
                  *(undefined4 *)(lVar4 + 200) = *(undefined4 *)(lVar6 + lVar15 * 4);
                  uVar3 = *(undefined4 *)(lVar6 + lVar5 * 4);
                }
                *(undefined4 *)(lVar4 + 0xcc) = uVar3;
              }
            }
            lVar4 = local_218;
            local_158 = iVar10;
          } while (uVar13 != 0xffffffff);
        }
      }
      local_1f0 = local_1f0 + 1;
      lVar5 = local_1e8;
    } while (local_1f0 < local_1c0);
  }
  lVar2 = local_1c0;
  lVar15 = local_1e0;
  lVar12 = 0;
  local_1a8 = *local_1b8;
  uStack_1a0 = local_1b8[1];
  local_198 = local_1b8[2];
  uStack_190 = local_1b8[3];
  local_188 = *(undefined4 *)(local_1b8 + 4);
  uStack_184 = *(undefined4 *)((longlong)local_1b8 + 0x24);
  uStack_180 = *(undefined4 *)(local_1b8 + 5);
  uStack_17c = *(undefined4 *)((longlong)local_1b8 + 0x2c);
  local_178 = *(undefined4 *)(local_1b8 + 6);
  uStack_174 = *(undefined4 *)((longlong)local_1b8 + 0x34);
  uStack_170 = *(undefined4 *)(local_1b8 + 7);
  uStack_16c = *(undefined4 *)((longlong)local_1b8 + 0x3c);
  local_140 = local_1e0;
  local_168 = param_1;
  local_160 = lVar4;
  local_150 = lVar5;
  local_138 = local_224;
  FUN_142cf7a90(local_128,&local_1a8);
  FUN_142cf81d0(local_128);
  FUN_142cf7c10(local_128);
  lVar16 = local_1d8;
  if (0 < lVar2) {
    do {
      lVar4 = (longlong)*(int *)(*(longlong *)(lVar16 + 0x100) + lVar12 * 8) * 0x1c0 +
              *(longlong *)(param_1 + 0x288);
      if (*(char *)(lVar4 + 0x1ac) != '\x02') {
        FUN_142cb3330(lVar4,param_1);
      }
      lVar12 = lVar12 + 1;
      lVar4 = local_218;
    } while (lVar12 < lVar2);
  }
  FUN_142caf970(param_1 + 0x1b0,param_1);
  FUN_142cee300(param_1 + 0x90,lVar6);
  FUN_142cee300(param_1 + 0x90,lVar15);
  FUN_142cee300(param_1 + 0x90,lVar5);
  FUN_142cee300(param_1 + 0x90,lVar4);
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_48 ^ (ulonglong)auStack_248);
}

