
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cfc490(longlong param_1,longlong param_2,longlong param_3,float *param_4,
                  undefined1 param_5)

{
  float *pfVar1;
  char cVar2;
  char cVar3;
  int iVar4;
  longlong lVar5;
  undefined4 *puVar6;
  int iVar7;
  longlong lVar8;
  int iVar9;
  longlong lVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  float fVar21;
  float fVar22;
  float fVar23;
  undefined1 auStack_1a8 [32];
  float *local_188;
  undefined2 local_180;
  float *local_178;
  float *local_170;
  float *pfStack_168;
  undefined1 uStack_160;
  char local_158;
  undefined2 local_156;
  int local_154;
  longlong local_150;
  longlong local_148;
  longlong local_140;
  float local_138;
  float fStack_134;
  float fStack_130;
  float fStack_12c;
  float local_128;
  float fStack_124;
  float fStack_120;
  float fStack_11c;
  float local_118;
  float fStack_114;
  float fStack_110;
  float fStack_10c;
  float local_108;
  float local_104;
  float fStack_100;
  float fStack_fc;
  undefined4 uStack_f8;
  undefined4 uStack_f4;
  float local_e8;
  float fStack_e4;
  float fStack_e0;
  float fStack_dc;
  float local_d8;
  float fStack_d4;
  float fStack_d0;
  float fStack_cc;
  ulonglong local_c8;
  
  local_c8 = _DAT_143ac5f40 ^ (ulonglong)auStack_1a8;
  lVar8 = (longlong)*(int *)(param_3 + 0x14) * 0xc0 + *(longlong *)(param_2 + 0x2b8);
  local_158 = *(char *)(lVar8 + 0x20);
  lVar10 = (longlong)*(int *)(param_3 + 0x20) * 0xc0 + *(longlong *)(param_2 + 0x2b8);
  local_150 = CONCAT44(local_150._4_4_,*(undefined4 *)(lVar8 + 0x24));
  local_154 = *(int *)(lVar10 + 0x24);
  cVar3 = *(char *)(lVar10 + 0x20);
  local_148 = param_3;
  local_140 = lVar10;
  FUN_142cb8b80(lVar8,&local_138,param_2);
  FUN_142cb8b80(lVar10,&local_e8,param_2);
  cVar2 = local_158;
  local_156 = *(undefined2 *)(lVar10 + 0xaa);
  if ((local_158 == '\x03') || (local_158 == '\x04')) {
    if (cVar3 == '\0') {
      FUN_142cfcba0(param_1,param_2,param_3,param_4);
      if (*(int *)(param_1 + 0x30) != 0) {
        pfVar1 = (float *)((longlong)local_154 * 0x20 + *(longlong *)(param_2 + 0x2d0));
        fVar15 = *pfVar1;
        fVar16 = pfVar1[1];
        fVar17 = pfVar1[2];
        fVar18 = pfVar1[3];
        fVar11 = fStack_cc * fVar15 + (fVar17 * fStack_d4 - fVar16 * fStack_d0);
        fVar12 = fStack_cc * fVar16 + (fVar15 * fStack_d0 - fVar17 * local_d8);
        fVar13 = fStack_cc * fVar17 + (fVar16 * local_d8 - fVar15 * fStack_d4);
        fVar14 = fStack_cc * fVar18 + (fVar18 * fStack_cc - fVar18 * fStack_cc);
        fVar19 = fVar12 * local_d8 - fVar11 * fStack_d4;
        fVar12 = fVar13 * fStack_d4 - fVar12 * fStack_d0;
        fVar11 = fVar11 * fStack_d0 - fVar13 * local_d8;
        fVar13 = fVar14 * fStack_cc - fVar14 * fStack_cc;
        local_138 = (fVar12 + fVar12 + fVar15 + local_e8) - local_138;
        fStack_134 = (fVar11 + fVar11 + fVar16 + fStack_e4) - fStack_134;
        fStack_130 = (fVar19 + fVar19 + fVar17 + fStack_e0) - fStack_130;
        fStack_12c = (fVar13 + fVar13 + fVar18 + fStack_dc) - fStack_12c;
        fVar15 = fStack_11c * local_138 + (fStack_134 * fStack_120 - fStack_130 * fStack_124);
        fVar17 = fStack_11c * fStack_134 + (fStack_130 * local_128 - local_138 * fStack_120);
        fVar18 = fStack_11c * fStack_130 + (local_138 * fStack_124 - fStack_134 * local_128);
        fVar11 = fStack_11c * fStack_12c + (fStack_12c * fStack_11c - fStack_12c * fStack_11c);
        fVar16 = fVar15 * fStack_124 - fVar17 * local_128;
        fVar17 = fVar17 * fStack_120 - fVar18 * fStack_124;
        fVar15 = fVar18 * local_128 - fVar15 * fStack_120;
        fVar18 = fVar11 * fStack_11c - fVar11 * fStack_11c;
        local_108 = *(float *)((longlong)local_154 * 0x20 + 0x10 + *(longlong *)(param_2 + 0x2d0));
        local_178 = &local_138;
        local_180 = local_156;
        local_188 = &local_118;
        local_104 = -NAN;
        local_118 = fVar17 + fVar17 + local_138;
        fStack_114 = fVar15 + fVar15 + fStack_134;
        fStack_110 = fVar16 + fVar16 + fStack_130;
        fStack_10c = fVar18 + fVar18 + fStack_12c;
        local_170 = param_4;
        cVar3 = FUN_142cfa3f0(param_1,param_2,param_3,lVar8);
LAB_142cfc9e8:
        if (cVar3 != '\0') {
          if ((cVar2 == '\x04') && (0 < *(int *)(param_2 + 0x4c0))) {
            fVar16 = 0.0;
            fVar15 = 0.0;
            local_150 = (longlong)(int)local_150 * 0x50 + *(longlong *)(param_2 + 0x330);
            iVar9 = 0;
            local_154 = 0;
            if (0 < *(int *)(param_3 + 0x38)) {
              lVar8 = 0;
              do {
                lVar5 = local_150;
                lVar10 = *(longlong *)(param_3 + 0x30);
                iVar7 = 0;
                if (0 < *(short *)(lVar8 + 0xf6 + lVar10)) {
                  puVar6 = (undefined4 *)(lVar10 + 0x14 + lVar8);
                  do {
                    iVar4 = func_0x000142ccf510(lVar5,*puVar6);
                    if (iVar4 < *(int *)(param_2 + 0x4c0)) {
                      iVar9 = iVar9 + 1;
                      fVar16 = fVar16 + *(float *)(*(longlong *)(param_2 + 0x4b8) +
                                                  (longlong)iVar4 * 8);
                      fVar15 = fVar15 + *(float *)(*(longlong *)(param_2 + 0x4b8) + 4 +
                                                  (longlong)iVar4 * 8);
                    }
                    iVar7 = iVar7 + 1;
                    puVar6 = puVar6 + 0xc;
                    param_3 = local_148;
                  } while (iVar7 < *(short *)(lVar8 + 0xf6 + lVar10));
                }
                local_154 = local_154 + 1;
                lVar8 = lVar8 + 0x100;
              } while (local_154 < *(int *)(param_3 + 0x38));
              if (0 < iVar9) {
                fVar15 = (1.0 / (float)iVar9) * fVar15;
                *(float *)(param_3 + 0x40) =
                     SQRT((1.0 / (float)iVar9) * *(float *)(local_140 + 100) * fVar16);
                if (fVar15 <= *(float *)(local_140 + 0x68)) {
                  fVar15 = *(float *)(local_140 + 0x68);
                }
                *(float *)(param_3 + 0x44) = fVar15;
              }
            }
          }
          goto LAB_142cfcb63;
        }
      }
    }
    else if (cVar3 == '\x01') {
      FUN_142cfcba0(param_1,param_2,param_3,param_4);
      if (*(int *)(param_1 + 0x30) != 0) {
        lVar5 = (longlong)local_154;
        lVar10 = *(longlong *)(param_2 + 0x2e8);
        pfVar1 = (float *)(lVar10 + lVar5 * 0x30);
        fVar15 = *pfVar1;
        fVar16 = pfVar1[1];
        fVar17 = pfVar1[2];
        fVar18 = pfVar1[3];
        fVar11 = (fVar17 * fStack_d4 - fVar16 * fStack_d0) + fVar15 * fStack_cc;
        fVar12 = (fVar15 * fStack_d0 - fVar17 * local_d8) + fVar16 * fStack_cc;
        fVar13 = (fVar16 * local_d8 - fVar15 * fStack_d4) + fVar17 * fStack_cc;
        fVar14 = (fVar18 * fStack_cc - fVar18 * fStack_cc) + fVar18 * fStack_cc;
        fVar19 = fVar12 * local_d8 - fVar11 * fStack_d4;
        fVar21 = fVar13 * fStack_d4 - fVar12 * fStack_d0;
        fVar22 = fVar11 * fStack_d0 - fVar13 * local_d8;
        fVar23 = fVar14 * fStack_cc - fVar14 * fStack_cc;
        pfVar1 = (float *)(lVar10 + 0x10 + lVar5 * 0x30);
        fVar11 = *pfVar1;
        fVar12 = pfVar1[1];
        fVar13 = pfVar1[2];
        fVar14 = pfVar1[3];
        local_118 = (fVar21 + fVar21 + fVar15 + local_e8) - local_138;
        fStack_114 = (fVar22 + fVar22 + fVar16 + fStack_e4) - fStack_134;
        fStack_110 = (fVar19 + fVar19 + fVar17 + fStack_e0) - fStack_130;
        fStack_10c = (fVar23 + fVar23 + fVar18 + fStack_dc) - fStack_12c;
        fVar15 = (fStack_114 * fStack_120 - fStack_110 * fStack_124) + local_118 * fStack_11c;
        fVar16 = (fStack_110 * local_128 - local_118 * fStack_120) + fStack_114 * fStack_11c;
        fVar17 = (local_118 * fStack_124 - fStack_114 * local_128) + fStack_110 * fStack_11c;
        fVar18 = (fStack_10c * fStack_11c - fStack_10c * fStack_11c) + fStack_10c * fStack_11c;
        fVar21 = fVar15 * fStack_124 - fVar16 * local_128;
        fVar22 = fVar16 * fStack_120 - fVar17 * fStack_124;
        fVar23 = fVar17 * local_128 - fVar15 * fStack_120;
        fVar20 = fVar18 * fStack_11c - fVar18 * fStack_11c;
        fVar15 = (fVar13 * fStack_d4 - fVar12 * fStack_d0) + fVar11 * fStack_cc;
        fVar16 = (fVar11 * fStack_d0 - fVar13 * local_d8) + fVar12 * fStack_cc;
        fVar17 = (fVar12 * local_d8 - fVar11 * fStack_d4) + fVar13 * fStack_cc;
        fVar18 = (fVar14 * fStack_cc - fVar14 * fStack_cc) + fVar14 * fStack_cc;
        fVar19 = fVar16 * local_d8 - fVar15 * fStack_d4;
        fVar16 = fVar17 * fStack_d4 - fVar16 * fStack_d0;
        fVar15 = fVar15 * fStack_d0 - fVar17 * local_d8;
        fVar17 = fVar18 * fStack_cc - fVar18 * fStack_cc;
        local_138 = (fVar16 + fVar16 + fVar11 + local_e8) - local_138;
        fStack_134 = (fVar15 + fVar15 + fVar12 + fStack_e4) - fStack_134;
        fStack_130 = (fVar19 + fVar19 + fVar13 + fStack_e0) - fStack_130;
        fStack_12c = (fVar17 + fVar17 + fVar14 + fStack_dc) - fStack_12c;
        local_118 = fVar22 + fVar22 + local_118;
        fStack_114 = fVar23 + fVar23 + fStack_114;
        fStack_110 = fVar21 + fVar21 + fStack_110;
        fStack_10c = fVar20 + fVar20 + fStack_10c;
        fVar15 = (fStack_134 * fStack_120 - fStack_130 * fStack_124) + local_138 * fStack_11c;
        fVar17 = (fStack_130 * local_128 - local_138 * fStack_120) + fStack_134 * fStack_11c;
        fVar18 = (local_138 * fStack_124 - fStack_134 * local_128) + fStack_130 * fStack_11c;
        fVar11 = (fStack_12c * fStack_11c - fStack_12c * fStack_11c) + fStack_12c * fStack_11c;
        fVar16 = fVar15 * fStack_124 - fVar17 * local_128;
        fVar17 = fVar17 * fStack_120 - fVar18 * fStack_124;
        fVar15 = fVar18 * local_128 - fVar15 * fStack_120;
        fVar18 = fVar11 * fStack_11c - fVar11 * fStack_11c;
        uStack_f8 = *(undefined4 *)(lVar10 + 0x20 + lVar5 * 0x30);
        local_178 = &local_138;
        local_180 = local_156;
        local_188 = &local_118;
        uStack_f4 = 0xffffffff;
        local_108 = fVar17 + fVar17 + local_138;
        local_104 = fVar15 + fVar15 + fStack_134;
        fStack_100 = fVar16 + fVar16 + fStack_130;
        fStack_fc = fVar18 + fVar18 + fStack_12c;
        local_170 = param_4;
        cVar3 = FUN_142cf99b0(param_1,param_2,param_3,lVar8);
        goto LAB_142cfc9e8;
      }
    }
    else {
      if (cVar3 != '\x02') goto LAB_142cfcb5d;
      FUN_142cfcba0(param_1,param_2,param_3,param_4);
      if (*(int *)(param_1 + 0x30) != 0) {
        local_e8 = local_e8 - local_138;
        fStack_e4 = fStack_e4 - fStack_134;
        fStack_e0 = fStack_e0 - fStack_130;
        fStack_dc = fStack_dc - fStack_12c;
        local_128 = -local_128;
        fStack_124 = -fStack_124;
        fStack_120 = -fStack_120;
        uStack_160 = param_5;
        local_170 = &local_138;
        local_178 = &local_118;
        local_188 = (float *)((longlong)local_154 * 0x50 + *(longlong *)(param_2 + 0x300));
        local_180 = local_156;
        fVar15 = fStack_11c * local_e8 + (fStack_e0 * fStack_124 - fStack_120 * fStack_e4);
        fVar16 = fStack_11c * fStack_e4 + (local_e8 * fStack_120 - local_128 * fStack_e0);
        fVar17 = fStack_11c * fStack_e0 + (fStack_e4 * local_128 - fStack_124 * local_e8);
        fVar18 = fStack_11c * fStack_dc + (fStack_dc * fStack_11c - fStack_11c * fStack_dc);
        fVar11 = fVar16 * local_128 - fVar15 * fStack_124;
        fVar16 = fVar17 * fStack_124 - fVar16 * fStack_120;
        fVar15 = fVar15 * fStack_120 - fVar17 * local_128;
        fVar17 = fVar18 * fStack_11c - fVar18 * fStack_11c;
        local_118 = fVar16 + fVar16 + local_e8;
        fStack_114 = fVar15 + fVar15 + fStack_e4;
        fStack_110 = fVar11 + fVar11 + fStack_e0;
        fStack_10c = fVar17 + fVar17 + fStack_dc;
        local_108 = fStack_11c * local_d8 + fStack_cc * local_128 + -fStack_120 * fStack_d4 +
                    fStack_124 * fStack_d0;
        local_104 = fStack_120 * local_d8 + fStack_cc * fStack_124 + fStack_11c * fStack_d4 +
                    -local_128 * fStack_d0;
        fStack_100 = -fStack_124 * local_d8 + fStack_cc * fStack_120 + local_128 * fStack_d4 +
                     fStack_11c * fStack_d0;
        fStack_fc = -local_128 * local_d8 + fStack_cc * fStack_11c + -fStack_124 * fStack_d4 +
                    -fStack_120 * fStack_d0;
        pfStack_168 = param_4;
        cVar3 = FUN_142cf9ec0(param_1,param_2,param_3,lVar8);
        goto LAB_142cfc9e8;
      }
    }
    if (*(longlong *)(param_3 + 0x30) != 0) {
      if (param_4 != (float *)0x0) {
        func_0x000142694c20(param_4);
      }
      if (*(longlong *)(param_3 + 0x30) != 0) {
        func_0x000142cc0a40(param_2,*(longlong *)(param_3 + 0x30),*(undefined4 *)(param_3 + 0x38));
        *(undefined8 *)(param_3 + 0x30) = 0;
      }
      if (param_4 != (float *)0x0) {
        func_0x000142694c50(param_4);
      }
    }
  }
LAB_142cfcb5d:
  *(undefined4 *)(param_3 + 0x38) = 0;
LAB_142cfcb63:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_c8 ^ (ulonglong)auStack_1a8);
}

