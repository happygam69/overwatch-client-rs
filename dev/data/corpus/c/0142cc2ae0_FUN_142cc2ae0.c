
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc2ae0(longlong param_1,float *param_2)

{
  float fVar1;
  char cVar2;
  longlong lVar3;
  bool bVar4;
  longlong lVar5;
  undefined1 auVar6 [16];
  undefined1 uVar7;
  int iVar8;
  longlong lVar9;
  longlong lVar10;
  int iVar11;
  int iVar12;
  int *piVar13;
  int iVar14;
  longlong lVar15;
  longlong *plVar16;
  uint uVar17;
  uint uVar18;
  ulonglong uVar19;
  longlong lVar20;
  undefined1 auVar21 [16];
  undefined1 auStack_2b8 [32];
  char local_298;
  longlong local_290;
  longlong local_288;
  undefined1 local_280 [8];
  longlong local_278;
  longlong local_270;
  longlong local_268;
  longlong local_260;
  float *local_258;
  float local_218;
  undefined4 uStack_214;
  undefined2 uStack_210;
  undefined1 uStack_20e;
  uint5 uStack_20d;
  float local_208;
  float fStack_204;
  float fStack_200;
  float fStack_1fc;
  uint local_1f8;
  uint uStack_1f4;
  uint uStack_1f0;
  uint uStack_1ec;
  undefined4 local_1e8;
  undefined4 uStack_1e4;
  undefined4 uStack_1e0;
  undefined4 uStack_1dc;
  undefined8 local_1d8;
  longlong lStack_1d0;
  longlong local_1c8;
  int *local_1c0;
  int local_1b8;
  int *local_1b0;
  int local_1a8;
  undefined8 local_1a0;
  undefined4 local_198;
  int local_188 [36];
  int local_f8 [32];
  ulonglong local_78;
  
  local_78 = _DAT_143ac5f40 ^ (ulonglong)auStack_2b8;
  iVar8 = *(int *)(param_1 + 0x188);
  lVar15 = (longlong)iVar8;
  local_258 = param_2;
  lVar9 = FUN_142cee0e0(param_1 + 0x90,iVar8 * 4);
  local_288 = lVar9;
  lVar10 = FUN_142cee0e0(param_1 + 0x90,iVar8);
  local_290 = lVar10;
  local_278 = lVar15;
  FUN_142efe950(lVar9,0,lVar15 * 4);
  FUN_142efe950(lVar10,0,lVar15 * 4);
  auVar6 = _DAT_142fa62f0;
  do {
    if (*(int *)(param_1 + 0x188) != 0) {
      lVar15 = FUN_142cee0e0(param_1 + 0x90);
      iVar8 = 8;
      if (0x200 < *(int *)(param_1 + 0x188)) {
        iVar8 = *(int *)(param_1 + 0x188) + 0x3f;
        iVar8 = (int)((iVar8 >> 0x1f & 0x3fU) + iVar8) >> 6;
      }
      FUN_142694c30(local_280);
      iVar12 = 0;
      plVar16 = (longlong *)(lVar15 + 0x18);
      uVar19 = 0;
      do {
        iVar11 = *(int *)(param_1 + 0x188);
        if (iVar11 <= iVar12) break;
        iVar14 = iVar12 + iVar8;
        *(int *)(plVar16 + 1) = iVar12;
        plVar16[-3] = param_1;
        plVar16[-2] = (longlong)local_280;
        *plVar16 = local_288;
        iVar12 = iVar14;
        if (iVar11 < iVar14) {
          iVar12 = iVar11;
        }
        plVar16[-1] = local_290;
        *(int *)((longlong)plVar16 + 0xc) = iVar12;
        (**(code **)(**(longlong **)(param_1 + 0x170) + 0x18))
                  (*(longlong **)(param_1 + 0x170),&LAB_142cc0a30,lVar15 + uVar19 * 0x28);
        uVar18 = (int)uVar19 + 1;
        uVar19 = (ulonglong)uVar18;
        plVar16 = plVar16 + 5;
      } while ((int)uVar18 < 0x40);
      (**(code **)(**(longlong **)(param_1 + 0x170) + 0x30))();
      tls_callback_0(local_280);
      FUN_142cee300(param_1 + 0x90,lVar15);
      lVar15 = local_278;
      lVar10 = local_290;
    }
    bVar4 = false;
    local_268 = 0;
    if (lVar15 < 1) {
LAB_142cc2fe6:
      uVar7 = 1;
      goto LAB_142cc2fe8;
    }
    lVar9 = 0;
    local_270 = 0;
    do {
      lVar3 = local_268;
      if (*(char *)(lVar10 + local_268) != '\0') {
        local_1a8 = 0;
        lVar10 = 0;
        local_1b8 = 1;
        lVar20 = 1;
        local_188[0] = *(int *)(*(longlong *)(param_1 + 0x180) + local_268 * 4);
        local_298 = *(char *)((longlong)local_188[0] * 0x1c0 + 0x1b2 +
                             *(longlong *)(param_1 + 0x288));
        iVar8 = *(int *)((longlong)local_188[0] * 0x1c0 + 0x158 + *(longlong *)(param_1 + 0x288));
        lVar5 = lVar9;
joined_r0x000142cc2d0d:
        if (iVar8 != -1) {
          local_260 = (longlong)iVar8 * 0xc0;
          uVar18 = *(uint *)(*(longlong *)(param_1 + 0x2b8) + 0x48 + local_260);
joined_r0x000142cc2d40:
          do {
            do {
              if ((uVar18 == 0xffffffff) || (0x1f < lVar10)) goto LAB_142cc2e1a;
              uVar17 = uVar18 & 1;
              iVar8 = (int)uVar18 >> 1;
              piVar13 = (int *)((longlong)iVar8 * 0x58 + *(longlong *)(param_1 + 0x348));
              uVar18 = piVar13[(ulonglong)uVar17 * 3 + 7];
            } while (piVar13[0xe] == 0);
          } while (*(char *)((longlong)piVar13[(ulonglong)uVar17 * -3 + 8] * 0xc0 + 0xb0 +
                            *(longlong *)(param_1 + 0x2b8)) != '\x01');
          iVar12 = *(int *)((longlong)piVar13[(ulonglong)uVar17 * -3 + 8] * 0xc0 + 0x50 +
                           *(longlong *)(param_1 + 0x2b8));
          cVar2 = *(char *)((longlong)iVar12 * 0x1c0 + 0x1ac + *(longlong *)(param_1 + 0x288));
          if (local_298 == '\0') {
            if (cVar2 != '\x02') goto joined_r0x000142cc2d40;
          }
          else if (cVar2 == '\0') goto joined_r0x000142cc2d40;
          if (uVar17 == 0) {
            iVar11 = 0;
            iVar14 = local_1b8;
          }
          else {
            iVar11 = local_1b8;
            iVar14 = 0;
          }
          *piVar13 = iVar11;
          local_1a8 = local_1a8 + 1;
          piVar13[1] = iVar14;
          local_1b8 = local_1b8 + 1;
          local_f8[lVar10] = iVar8;
          lVar10 = lVar10 + 1;
          local_188[lVar20] = iVar12;
          lVar20 = lVar20 + 1;
          goto joined_r0x000142cc2d40;
        }
        uStack_210 = 0;
        uStack_214 = 0x14;
        uStack_20e = 0;
        fVar1 = *(float *)(local_288 + local_268 * 4);
        local_1a0 = 0;
        local_198 = 0;
        local_1e8 = 0x3f800000;
        uStack_1e4 = 0x3f800000;
        uStack_1e0 = 0x3f800000;
        uStack_1dc = 0x3f800000;
        local_208 = (1.0 - fVar1) * *local_258;
        fStack_204 = (1.0 - fVar1) * local_258[1];
        fStack_200 = (1.0 - fVar1) * local_258[2];
        fStack_1fc = (1.0 - fVar1) * local_258[3];
        local_218 = local_258[0xc];
        local_1c0 = local_188;
        local_1b0 = local_f8;
        auVar21._4_4_ = fStack_204;
        auVar21._0_4_ = local_208;
        auVar21._8_4_ = fStack_200;
        auVar21._12_4_ = fStack_1fc;
        auVar21 = divps(auVar6,auVar21);
        local_1f8 = auVar21._0_4_ & -(uint)(1.17549435e-35 < ABS(local_208));
        uStack_1f4 = auVar21._4_4_ & -(uint)(1.17549435e-35 < ABS(fStack_204));
        uStack_1f0 = auVar21._8_4_ & -(uint)(1.17549435e-35 < ABS(fStack_200));
        uStack_1ec = auVar21._12_4_ & -(uint)(1.17549435e-35 < ABS(fStack_1fc));
        local_1d8 = CONCAT44(0x14,local_218);
        lStack_1d0 = (ulonglong)uStack_20d << 0x18;
        local_1c8 = param_1;
        lVar9 = FUN_142cede40(param_1 + 8,0xe0,0);
        FUN_142cf7a90(lVar9,&local_208);
        *(longlong *)(lVar9 + 0xd0) = lVar5;
        local_270 = lVar9;
        (**(code **)(**(longlong **)(param_1 + 0x170) + 0x28))
                  (*(longlong **)(param_1 + 0x170),&LAB_142cf99a0,lVar9);
        bVar4 = true;
        lVar10 = local_290;
      }
      local_268 = lVar3 + 1;
    } while (local_268 < lVar15);
    if (lVar9 != 0) {
      (**(code **)(**(longlong **)(param_1 + 0x170) + 0x30))();
    }
    if (!bVar4) goto LAB_142cc2fe6;
    while (lVar9 != 0) {
                    // WARNING: Read-only address (ram,0x000142fa62f0) is written
      lVar3 = *(longlong *)(lVar9 + 0xd0);
      FUN_142cf7e50(lVar9);
      FUN_142cf7c10(lVar9);
      func_0x000142cee060(param_1 + 8,lVar9,0xe0,0);
      lVar9 = lVar3;
    }
                    // WARNING: Read-only address (ram,0x000142fa62f0) is written
    lVar9 = 0;
    do {
      if (*(char *)(lVar10 + lVar9) != '\0') {
        FUN_142cb3330((longlong)*(int *)(*(longlong *)(param_1 + 0x180) + lVar9 * 4) * 0x1c0 +
                      *(longlong *)(param_1 + 0x288),param_1);
      }
      lVar9 = lVar9 + 1;
    } while (lVar9 < lVar15);
    FUN_142caf970(param_1 + 0x1b0,param_1);
  } while (*(char *)(param_1 + 0x191) == '\0');
  uVar7 = 0;
LAB_142cc2fe8:
  *(undefined1 *)(param_1 + 0x192) = uVar7;
  FUN_142cee300(param_1 + 0x90,lVar10);
  FUN_142cee300(param_1 + 0x90,local_288);
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_78 ^ (ulonglong)auStack_2b8);
LAB_142cc2e1a:
  iVar8 = *(int *)(*(longlong *)(param_1 + 0x2b8) + 0x54 + local_260);
  lVar15 = local_278;
  lVar5 = local_270;
  goto joined_r0x000142cc2d0d;
}

