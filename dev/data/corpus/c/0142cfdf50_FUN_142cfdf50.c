
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cfdf50(longlong param_1,longlong param_2,longlong param_3,longlong param_4,
                  undefined1 param_5)

{
  undefined2 uVar1;
  undefined1 auVar2 [16];
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  char cVar9;
  uint uVar10;
  undefined8 *puVar11;
  undefined8 *puVar12;
  undefined8 uVar13;
  undefined8 *puVar14;
  longlong lVar15;
  float *pfVar16;
  longlong lVar17;
  undefined1 auVar18 [16];
  undefined1 auStack_308 [32];
  longlong local_2e8;
  float *local_2e0;
  float *local_2d8;
  undefined1 *local_2d0;
  undefined1 *local_2c8;
  undefined1 local_2c0;
  undefined2 local_2b8;
  float *local_2b0;
  longlong local_2a8;
  float *local_2a0;
  undefined8 local_298 [2];
  undefined8 local_288;
  undefined4 uStack_27c;
  uint local_278;
  undefined8 local_258;
  undefined4 uStack_24c;
  uint local_248;
  undefined8 local_228;
  undefined4 uStack_21c;
  uint local_218;
  undefined8 local_1f8;
  undefined4 local_1ec;
  uint local_1e8;
  undefined4 local_1c8;
  undefined4 uStack_1c4;
  undefined4 uStack_1c0;
  undefined4 uStack_1bc;
  undefined4 local_1b8;
  undefined4 uStack_1b4;
  undefined4 uStack_1b0;
  undefined4 uStack_1ac;
  undefined8 local_1a8;
  undefined8 local_198 [2];
  undefined8 local_188;
  undefined4 uStack_17c;
  undefined4 local_178;
  undefined8 local_158;
  undefined4 uStack_14c;
  undefined4 local_148;
  undefined8 local_128;
  undefined4 uStack_11c;
  undefined4 local_118;
  undefined8 local_f8;
  undefined4 local_ec;
  undefined4 local_e8;
  undefined4 local_c8;
  undefined4 uStack_c4;
  undefined4 uStack_c0;
  undefined4 uStack_bc;
  undefined4 local_b8;
  undefined4 uStack_b4;
  undefined4 uStack_b0;
  undefined4 uStack_ac;
  undefined8 local_a8;
  undefined1 local_98 [32];
  undefined1 local_78 [32];
  ulonglong local_58;
  
  local_58 = _DAT_143ac5f40 ^ (ulonglong)auStack_308;
  local_1c8 = 0;
  uStack_1c4 = 0;
  uStack_1c0 = 0;
  uStack_1bc = 0;
  local_1b8 = 0;
  uStack_1b4 = 0;
  uStack_1b0 = 0;
  uStack_1ac = 0;
  puVar11 = (undefined8 *)(longlong)*(int *)(param_3 + 0x20);
  lVar17 = 2;
  pfVar16 = (float *)((longlong)*(int *)(param_3 + 0x14) * 0xc0 + *(longlong *)(param_2 + 0x2b8));
  local_1a8 = 0;
  uStack_27c = 0;
  local_2b0 = (float *)((longlong)puVar11 * 0xc0 + *(longlong *)(param_2 + 0x2b8));
  local_288 = 0;
  local_278 = 0x10000;
  uStack_24c = 0;
  local_258 = 0;
  local_248 = 0x10000;
  uStack_21c = 0;
  local_228 = 0;
  local_218 = 0x10000;
  local_1ec = 0;
  local_1f8 = 0;
  local_1e8 = 0x10000;
  if (*(int *)(param_3 + 0x38) == 1) {
    lVar15 = 2;
    puVar12 = *(undefined8 **)(param_3 + 0x30);
    puVar14 = local_298;
    do {
      uVar13 = puVar12[1];
      uVar6 = puVar12[2];
      uVar7 = puVar12[3];
      puVar11 = puVar12 + 0x10;
      *puVar14 = *puVar12;
      puVar14[1] = uVar13;
      uVar13 = puVar12[4];
      uVar8 = puVar12[5];
      puVar14[2] = uVar6;
      puVar14[3] = uVar7;
      uVar6 = puVar12[6];
      uVar7 = puVar12[7];
      puVar14[4] = uVar13;
      puVar14[5] = uVar8;
      uVar13 = puVar12[8];
      uVar8 = puVar12[9];
      puVar14[6] = uVar6;
      puVar14[7] = uVar7;
      uVar6 = puVar12[10];
      uVar7 = puVar12[0xb];
      puVar14[8] = uVar13;
      puVar14[9] = uVar8;
      uVar13 = puVar12[0xc];
      uVar8 = puVar12[0xd];
      puVar14[10] = uVar6;
      puVar14[0xb] = uVar7;
      uVar6 = puVar12[0xe];
      uVar7 = puVar12[0xf];
      puVar14[0xc] = uVar13;
      puVar14[0xd] = uVar8;
      puVar14[0xe] = uVar6;
      puVar14[0xf] = uVar7;
      lVar15 = lVar15 + -1;
      puVar12 = puVar11;
      puVar14 = puVar14 + 0x10;
    } while (lVar15 != 0);
    local_278 = local_278 & 0xffff;
    local_248 = local_248 & 0xffff;
    local_218 = local_218 & 0xffff;
    local_1e8 = local_1e8 & 0xffff;
  }
  auVar18._0_4_ = local_2b0[4] - *pfVar16;
  auVar18._4_4_ = local_2b0[5] - pfVar16[1];
  auVar18._8_4_ = local_2b0[6] - pfVar16[2];
  auVar18._12_4_ = local_2b0[7] - pfVar16[3];
  auVar2._4_4_ = pfVar16[5] - local_2b0[1];
  auVar2._0_4_ = pfVar16[4] - *local_2b0;
  auVar2._8_4_ = pfVar16[6] - local_2b0[2];
  auVar2._12_4_ = pfVar16[7] - local_2b0[3];
  uVar10 = movmskps((int)puVar11,auVar18 | auVar2);
  local_2a8 = param_1;
  local_2a0 = pfVar16;
  if ((uVar10 & 7) == 0) {
    local_188 = 0;
    local_158 = 0;
    local_128 = 0;
    local_f8 = 0;
    local_c8 = 0;
    uStack_c4 = 0;
    uStack_c0 = 0;
    uStack_bc = 0;
    local_b8 = 0;
    uStack_b4 = 0;
    uStack_b0 = 0;
    uStack_ac = 0;
    local_a8 = 0;
    uStack_17c = 0;
    local_178 = 0x10000;
    uStack_14c = 0;
    local_148 = 0x10000;
    uStack_11c = 0;
    local_118 = 0x10000;
    local_ec = 0;
    local_e8 = 0x10000;
    FUN_142cb8b80(pfVar16,local_78,param_2);
    FUN_142cb8b80(local_2b0,local_98,param_2);
    uVar1 = *(undefined2 *)((longlong)pfVar16 + 0xaa);
    local_2b8 = *(undefined2 *)((longlong)local_2b0 + 0xaa);
    local_2e8 = local_2a8 + 0x10;
    local_2c0 = param_5;
    local_2c8 = local_98;
    local_2d0 = local_78;
    local_2d8 = local_2b0;
    local_2e0 = local_2a0;
    cVar9 = FUN_142cfd280(param_2,local_298,local_198,local_2a8 + 4);
    if (cVar9 != '\0') {
      if (*(longlong *)(param_3 + 0x30) == 0) {
        if (param_4 == 0) {
          uVar13 = func_0x000142cbe740(param_2,1);
          *(undefined8 *)(param_3 + 0x30) = uVar13;
        }
        else {
          func_0x000142694c20(param_4);
          uVar13 = func_0x000142cbe740(param_2,1);
          *(undefined8 *)(param_3 + 0x30) = uVar13;
          func_0x000142694c50(param_4);
        }
      }
      local_a8._0_6_ = CONCAT24(local_2b8,(undefined4)local_a8);
      local_178 = CONCAT22(local_178._2_2_,uVar1);
      local_148 = CONCAT22(local_148._2_2_,uVar1);
      local_118 = CONCAT22(local_118._2_2_,uVar1);
      local_e8 = CONCAT22(local_e8._2_2_,uVar1);
      puVar11 = *(undefined8 **)(param_3 + 0x30);
      puVar12 = local_198;
      do {
        uVar13 = puVar12[1];
        *puVar11 = *puVar12;
        puVar11[1] = uVar13;
        uVar13 = puVar12[3];
        puVar11[2] = puVar12[2];
        puVar11[3] = uVar13;
        uVar13 = puVar12[5];
        puVar11[4] = puVar12[4];
        puVar11[5] = uVar13;
        uVar13 = puVar12[7];
        puVar11[6] = puVar12[6];
        puVar11[7] = uVar13;
        uVar13 = puVar12[9];
        puVar11[8] = puVar12[8];
        puVar11[9] = uVar13;
        uVar13 = puVar12[0xb];
        puVar11[10] = puVar12[10];
        puVar11[0xb] = uVar13;
        uVar3 = *(undefined4 *)((longlong)puVar12 + 100);
        uVar4 = *(undefined4 *)(puVar12 + 0xd);
        uVar5 = *(undefined4 *)((longlong)puVar12 + 0x6c);
        *(undefined4 *)(puVar11 + 0xc) = *(undefined4 *)(puVar12 + 0xc);
        *(undefined4 *)((longlong)puVar11 + 100) = uVar3;
        *(undefined4 *)(puVar11 + 0xd) = uVar4;
        *(undefined4 *)((longlong)puVar11 + 0x6c) = uVar5;
        uVar13 = puVar12[0xf];
        puVar11[0xe] = puVar12[0xe];
        puVar11[0xf] = uVar13;
        lVar17 = lVar17 + -1;
        puVar11 = puVar11 + 0x10;
        puVar12 = puVar12 + 0x10;
      } while (lVar17 != 0);
      *(undefined4 *)(param_3 + 0x38) = 1;
      goto LAB_142cfe347;
    }
    if (*(longlong *)(param_3 + 0x30) != 0) {
      if (param_4 != 0) {
        func_0x000142694c20(param_4);
      }
      if (*(longlong *)(param_3 + 0x30) != 0) {
        func_0x000142cc0a40(param_2,*(longlong *)(param_3 + 0x30),1);
        *(undefined8 *)(param_3 + 0x30) = 0;
      }
      goto LAB_142cfe0f8;
    }
  }
  else if (*(longlong *)(param_3 + 0x30) != 0) {
    if (param_4 != 0) {
      func_0x000142694c20(param_4);
    }
    if (*(longlong *)(param_3 + 0x30) != 0) {
      func_0x000142cc0a40(param_2,*(longlong *)(param_3 + 0x30),1);
      *(undefined8 *)(param_3 + 0x30) = 0;
    }
LAB_142cfe0f8:
    if (param_4 != 0) {
      func_0x000142694c50(param_4);
    }
  }
  *(undefined4 *)(param_3 + 0x38) = 0;
LAB_142cfe347:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_58 ^ (ulonglong)auStack_308);
}

