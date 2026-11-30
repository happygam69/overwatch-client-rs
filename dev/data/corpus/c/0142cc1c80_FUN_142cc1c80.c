
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc1c80(longlong param_1,undefined8 *param_2)

{
  longlong *plVar1;
  undefined4 uVar2;
  int *piVar3;
  int *piVar4;
  longlong lVar5;
  longlong lVar6;
  undefined8 uVar7;
  longlong lVar8;
  int iVar9;
  int iVar10;
  uint uVar11;
  longlong lVar12;
  undefined4 *puVar13;
  int iVar14;
  longlong lVar15;
  ulonglong uVar16;
  uint uVar17;
  longlong lVar18;
  undefined1 auStack_188 [32];
  undefined *local_168;
  int local_158;
  uint local_154;
  int local_150;
  int local_14c;
  uint local_148;
  int local_144;
  int *local_140;
  longlong local_138;
  longlong local_130;
  int local_128;
  undefined2 uStack_124;
  undefined2 uStack_122;
  int *local_120;
  longlong local_118;
  longlong local_110;
  longlong local_108;
  longlong local_100;
  longlong local_f8;
  longlong local_f0;
  longlong local_e8;
  longlong local_e0;
  undefined8 *local_d8;
  undefined8 local_c8;
  undefined8 uStack_c0;
  undefined8 local_b8;
  undefined8 uStack_b0;
  undefined4 local_a8;
  undefined4 uStack_a4;
  undefined4 uStack_a0;
  undefined4 uStack_9c;
  undefined4 local_98;
  undefined4 uStack_94;
  undefined4 uStack_90;
  undefined4 uStack_8c;
  longlong local_88;
  int *local_80;
  int local_78;
  longlong local_70;
  int local_68;
  longlong local_60;
  int local_58;
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_188;
  local_148 = *(uint *)(param_1 + 0x18c);
  local_d8 = param_2;
  if (0x7ffffffe < local_148) {
    func_0x000142cc1820();
    *(undefined4 *)(param_1 + 0x18c) = 0;
    local_148 = 0;
  }
  *(undefined4 *)(param_1 + 0x188) = 0;
  local_118 = 0;
  piVar3 = (int *)FUN_142cee0e0(param_1 + 0x90,*(int *)(param_1 + 0x290) << 2);
  iVar10 = *(int *)(param_1 + 0x358);
  iVar14 = *(int *)(param_1 + 0x3a0);
  iVar9 = *(int *)(param_1 + 0x298) << 2;
  local_140 = piVar3;
  piVar4 = (int *)FUN_142cee0e0(param_1 + 0x90,iVar9);
  local_120 = piVar4;
  lVar5 = FUN_142cee0e0(param_1 + 0x90,iVar10 * 4);
  local_f0 = lVar5;
  local_110 = FUN_142cee0e0(param_1 + 0x90,iVar14 * 4);
  lVar6 = FUN_142cee0e0(param_1 + 0x90,iVar9);
  local_108 = (longlong)*(int *)(param_1 + 0x48c);
  if (0 < local_108) {
    local_e8 = 0;
    do {
      iVar10 = *(int *)(*(longlong *)(param_1 + 0x480) + local_e8 * 4);
      if ((((iVar10 != -1) &&
           (lVar8 = (longlong)iVar10 * 0x1c0 + *(longlong *)(param_1 + 0x288),
           *(uint *)(lVar8 + 400) <= local_148)) && (*(char *)(lVar8 + 0x1af) != '\0')) &&
         (*(char *)(lVar8 + 0x1b6) == '\0')) {
        uVar16 = 1;
        local_150 = 0;
        local_100 = 0;
        local_14c = 0;
        *local_140 = iVar10;
        *piVar4 = iVar10;
        *(undefined4 *)(lVar6 + (longlong)iVar10 * 4) = 0;
        *(int *)(param_1 + 0x18c) = *(int *)(param_1 + 0x18c) + 1;
        local_f8 = 0;
        lVar18 = 1;
        local_130 = 1;
        *(undefined4 *)(lVar8 + 400) = *(undefined4 *)(param_1 + 0x18c);
        local_158 = 1;
        do {
          iVar14 = local_158;
          local_154 = (int)uVar16 - 1;
          iVar10 = local_140[(uVar16 & 0xffffffff) - 1];
          local_138 = (longlong)iVar10;
          lVar8 = (uVar16 & 0xffffffff) - 1;
          lVar12 = local_138 * 0x1c0 + *(longlong *)(param_1 + 0x288);
          local_e0 = lVar12;
          if ((*(int *)(lVar12 + 0x194) == -1) &&
             (plVar1 = *(longlong **)(param_1 + 0x178), plVar1 != (longlong *)0x0)) {
            uStack_124 = *(undefined2 *)(lVar12 + 0x198);
            uStack_122 = *(undefined2 *)(param_1 + 0x194);
            local_128 = iVar10;
            (**(code **)(*plVar1 + 8))(plVar1,CONCAT26(uStack_122,CONCAT24(uStack_124,iVar10)));
          }
          lVar5 = local_f0;
          piVar4 = local_120;
          local_144 = *(int *)(lVar12 + 0x158);
          *(undefined1 *)(lVar12 + 0x1ae) = 0;
          *(undefined4 *)(lVar12 + 0x194) = 0xffffffff;
          if (local_144 != -1) {
            do {
              uVar11 = *(uint *)((longlong)local_144 * 0xc0 + 0x48 + *(longlong *)(param_1 + 0x2b8))
              ;
              lVar18 = local_130;
              while (local_130 = lVar18, uVar11 != 0xffffffff) {
                uVar17 = uVar11 & 1;
                iVar10 = (int)uVar11 >> 1;
                puVar13 = (undefined4 *)((longlong)iVar10 * 0x58 + *(longlong *)(param_1 + 0x348));
                uVar11 = puVar13[(ulonglong)uVar17 * 3 + 7];
                if ((puVar13[2] != *(int *)(param_1 + 0x18c)) &&
                   (*(char *)((longlong)puVar13 + 0x51) != '\0')) {
                  if (puVar13[0x13] == -1) {
                    puVar13[0x13] = *(undefined4 *)(param_1 + 0x49c);
                    iVar9 = *(int *)(param_1 + 0x498);
                    if (*(int *)(param_1 + 0x49c) == iVar9) {
                      local_168 = &DAT_142f7aa00;
                      iVar9 = iVar9 + (iVar9 >> 1);
                      if (iVar9 < 2) {
                        iVar9 = 2;
                      }
                      *(int *)(param_1 + 0x498) = iVar9;
                      uVar7 = func_0x000142cadee0(iVar9 * 4,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
                      FUN_142efe2b0(uVar7,*(undefined8 *)(param_1 + 0x490),
                                    (longlong)*(int *)(param_1 + 0x49c) << 2);
                    }
                    *(int *)(*(longlong *)(param_1 + 0x490) +
                            (longlong)*(int *)(param_1 + 0x49c) * 4) = iVar10;
                    *(int *)(param_1 + 0x49c) = *(int *)(param_1 + 0x49c) + 1;
                  }
                  if (*(char *)((longlong)puVar13 + 0x52) != '\0') {
                    local_150 = local_150 + 1;
                    *(int *)(local_f0 + local_100 * 4) = iVar10;
                    local_100 = local_100 + 1;
                    puVar13[2] = *(undefined4 *)(param_1 + 0x18c);
                    iVar10 = *(int *)((longlong)(int)puVar13[(ulonglong)uVar17 * -3 + 8] * 0xc0 +
                                      0x50 + *(longlong *)(param_1 + 0x2b8));
                    lVar12 = (longlong)iVar10;
                    lVar15 = lVar12 * 0x1c0 + *(longlong *)(param_1 + 0x288);
                    if (*(int *)(lVar15 + 400) != *(int *)(param_1 + 0x18c)) {
                      if (*(char *)(lVar15 + 0x1ac) != '\x02') {
                        local_154 = local_154 + 1;
                        local_140[lVar8] = iVar10;
                        lVar8 = lVar8 + 1;
                      }
                      local_120[lVar18] = iVar10;
                      *(int *)(lVar12 * 4 + lVar6) = iVar14;
                      iVar14 = iVar14 + 1;
                      *(undefined4 *)(lVar15 + 400) = *(undefined4 *)(param_1 + 0x18c);
                      local_158 = iVar14;
                      local_130 = lVar18 + 1;
                    }
                    if (uVar17 == 0) {
                      *puVar13 = *(undefined4 *)(lVar6 + local_138 * 4);
                      uVar2 = *(undefined4 *)(lVar12 * 4 + lVar6);
                    }
                    else {
                      *puVar13 = *(undefined4 *)(lVar12 * 4 + lVar6);
                      uVar2 = *(undefined4 *)(lVar6 + local_138 * 4);
                    }
                    puVar13[1] = uVar2;
                    lVar18 = local_130;
                  }
                }
              }
              local_144 = *(int *)((longlong)local_144 * 0xc0 + 0x54 +
                                  *(longlong *)(param_1 + 0x2b8));
            } while (local_144 != -1);
            local_144 = -1;
            lVar12 = local_e0;
          }
          uVar11 = *(uint *)(lVar12 + 0x160);
          if (uVar11 == 0xffffffff) {
            uVar16 = (ulonglong)local_154;
          }
          else {
            uVar16 = (ulonglong)(int)local_154;
            piVar3 = local_140 + uVar16;
            do {
              uVar17 = uVar11 & 1;
              iVar10 = (int)uVar11 >> 1;
              lVar8 = (longlong)iVar10 * 0xe0 + *(longlong *)(param_1 + 0x390);
              uVar11 = *(uint *)(lVar8 + 0xb4 + (ulonglong)uVar17 * 0xc);
              if (*(int *)(lVar8 + 0xa0) != *(int *)(param_1 + 0x18c)) {
                iVar14 = *(int *)(lVar8 + (ulonglong)uVar17 * -0xc + 0xbc);
                lVar15 = (longlong)iVar14;
                lVar12 = lVar15 * 0x1c0 + *(longlong *)(param_1 + 0x288);
                if (*(char *)(lVar12 + 0x1af) != '\0') {
                  local_14c = local_14c + 1;
                  *(int *)(local_110 + local_f8 * 4) = iVar10;
                  local_f8 = local_f8 + 1;
                  *(undefined4 *)(lVar8 + 0xa0) = *(undefined4 *)(param_1 + 0x18c);
                  if (*(int *)(lVar12 + 400) != *(int *)(param_1 + 0x18c)) {
                    if (*(char *)(lVar12 + 0x1ac) != '\x02') {
                      uVar16 = (ulonglong)((int)uVar16 + 1);
                      *piVar3 = iVar14;
                      piVar3 = piVar3 + 1;
                    }
                    local_120[lVar18] = iVar14;
                    *(int *)(lVar15 * 4 + lVar6) = local_158;
                    local_158 = local_158 + 1;
                    lVar18 = lVar18 + 1;
                    *(undefined4 *)(lVar12 + 400) = *(undefined4 *)(param_1 + 0x18c);
                  }
                  if (uVar17 == 0) {
                    *(undefined4 *)(lVar8 + 200) = *(undefined4 *)(lVar6 + local_138 * 4);
                    uVar2 = *(undefined4 *)(lVar15 * 4 + lVar6);
                  }
                  else {
                    *(undefined4 *)(lVar8 + 200) = *(undefined4 *)(lVar15 * 4 + lVar6);
                    uVar2 = *(undefined4 *)(lVar6 + local_138 * 4);
                  }
                  *(undefined4 *)(lVar8 + 0xcc) = uVar2;
                }
              }
              local_130 = lVar18;
            } while (uVar11 != 0xffffffff);
          }
        } while (0 < (int)uVar16);
        local_c8 = *local_d8;
        uStack_c0 = local_d8[1];
        local_b8 = local_d8[2];
        uStack_b0 = local_d8[3];
        local_a8 = *(undefined4 *)(local_d8 + 4);
        uStack_a4 = *(undefined4 *)((longlong)local_d8 + 0x24);
        uStack_a0 = *(undefined4 *)(local_d8 + 5);
        uStack_9c = *(undefined4 *)((longlong)local_d8 + 0x2c);
        local_98 = *(undefined4 *)(local_d8 + 6);
        uStack_94 = *(undefined4 *)((longlong)local_d8 + 0x34);
        uStack_90 = *(undefined4 *)(local_d8 + 7);
        uStack_8c = *(undefined4 *)((longlong)local_d8 + 0x3c);
        local_68 = local_150;
        local_60 = local_110;
        local_58 = local_14c;
        local_80 = local_120;
        local_70 = local_f0;
        local_88 = param_1;
        local_78 = local_158;
        lVar8 = FUN_142cede40(param_1 + 8,0xe0,0);
        FUN_142cf7a90(lVar8,&local_c8);
        *(longlong *)(lVar8 + 0xd0) = local_118;
        local_118 = lVar8;
        (**(code **)(**(longlong **)(param_1 + 0x170) + 0x20))
                  (*(longlong **)(param_1 + 0x170),&SUB_142cf91e0,lVar8);
      }
      local_e8 = local_e8 + 1;
      piVar3 = local_140;
    } while (local_e8 < local_108);
  }
  (**(code **)(**(longlong **)(param_1 + 0x170) + 0x30))();
  *(undefined4 *)(param_1 + 0x48c) = 0;
  if (*(int *)(param_1 + 0x488) < 0) {
    *(undefined4 *)(param_1 + 0x488) = 0;
    func_0x000142cadf00(*(undefined8 *)(param_1 + 0x480));
    local_168 = &DAT_142f7aa00;
    uVar7 = func_0x000142cadee0(*(int *)(param_1 + 0x488) << 2,0x10,&DAT_142f7aa00,0);
    *(undefined8 *)(param_1 + 0x480) = uVar7;
  }
  FUN_142cfd1c0(&local_108);
  lVar8 = local_118;
  while (lVar8 != 0) {
    lVar18 = *(longlong *)(lVar8 + 0xd0);
    FUN_142cf7c80(lVar8);
    FUN_142cf7e50(lVar8);
    FUN_142cf7c10(lVar8);
    func_0x000142cee060(param_1 + 8,lVar8,0xe0,0);
    lVar8 = lVar18;
  }
  lVar8 = param_1 + 0x90;
  FUN_142cee300(lVar8,lVar6);
  FUN_142cee300(lVar8,local_110);
  FUN_142cee300(lVar8,lVar5);
  FUN_142cee300(lVar8,piVar4);
  FUN_142cee300(lVar8,piVar3);
  FUN_142cfd1c0(&local_108);
  FUN_142caf970(param_1 + 0x1b0,param_1);
  FUN_142cee2b0(lVar8);
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_48 ^ (ulonglong)auStack_188);
}

