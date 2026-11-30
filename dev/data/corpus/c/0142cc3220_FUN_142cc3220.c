
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc3220(longlong param_1,undefined1 (*param_2) [16],undefined4 param_3,undefined4 param_4
                  ,undefined1 param_5)

{
  float fVar1;
  short sVar2;
  longlong lVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  uint uVar6;
  int iVar7;
  ulonglong uVar8;
  short *psVar9;
  undefined1 *puVar10;
  longlong lVar11;
  short *psVar12;
  longlong lVar13;
  longlong lVar14;
  undefined1 auVar15 [16];
  undefined1 auVar16 [16];
  undefined1 auVar17 [16];
  undefined1 auVar18 [16];
  float fVar19;
  float fVar20;
  float fVar21;
  float fVar22;
  undefined1 auStack_218 [32];
  int iStack_1f8;
  longlong lStack_1f0;
  longlong lStack_1e8;
  undefined1 auStack_1e0 [8];
  longlong lStack_1d8;
  undefined1 auStack_1c8 [8];
  float fStack_1c0;
  float fStack_1bc;
  uint uStack_1b8;
  uint uStack_1b4;
  uint uStack_1b0;
  uint uStack_1ac;
  undefined1 auStack_1a8 [16];
  undefined4 uStack_198;
  undefined4 uStack_194;
  undefined1 uStack_190;
  undefined1 uStack_18f;
  undefined1 uStack_18e;
  undefined1 auStack_188 [8];
  undefined1 auStack_180 [8];
  undefined1 auStack_178 [192];
  undefined8 uStack_b8;
  undefined8 uStack_b0;
  undefined4 uStack_88;
  undefined2 uStack_84;
  undefined2 uStack_82;
  undefined4 uStack_80;
  undefined2 uStack_7c;
  undefined2 uStack_7a;
  short sStack_78;
  ulonglong local_68;
  
  local_68 = _DAT_143ac5f40 ^ (ulonglong)auStack_218;
  FUN_142cfd1c0(auStack_188);
  if (*(char *)(param_1 + 400) != '\0') {
    FUN_142cfd1c0(&lStack_1e8);
    FUN_142caf970(param_1 + 0x1b0,param_1);
    *(undefined1 *)(param_1 + 400) = 0;
  }
  _auStack_1c8 = *param_2;
  fVar19 = auStack_1c8._0_4_;
  fVar20 = auStack_1c8._4_4_;
  fVar21 = auStack_1c8._8_4_;
  fVar22 = auStack_1c8._12_4_;
  auVar15 = divps(_DAT_142fa62f0,_auStack_1c8);
  uStack_18e = param_5;
  uStack_18f = *(undefined1 *)(param_1 + 0x4c4);
  uStack_190 = *(undefined1 *)(param_1 + 0x4c5);
  uStack_1b8 = auVar15._0_4_ & -(uint)(1.17549435e-35 < ABS(fVar19));
  uStack_1b4 = auVar15._4_4_ & -(uint)(1.17549435e-35 < ABS(fVar20));
  uStack_1b0 = auVar15._8_4_ & -(uint)(1.17549435e-35 < ABS(fVar21));
  uStack_1ac = auVar15._12_4_ & -(uint)(1.17549435e-35 < ABS(fVar22));
  fVar1 = *(float *)(param_1 + 0x198);
  auVar15._0_4_ = fVar1 * fVar19;
  auVar15._4_4_ = fVar1 * fVar20;
  auVar15._8_4_ = fVar1 * fVar21;
  auVar15._12_4_ = fVar1 * fVar22;
  auStack_1a8 = minps(auVar15,_DAT_1435ecac0);
  uStack_198 = param_3;
  uStack_194 = param_4;
  FUN_142cfd1c0(auStack_1e0);
  FUN_142cc0b50(param_1);
  uVar8 = FUN_142cfd1e0(auStack_1e0);
  if (*(char *)(param_1 + 0x192) != '\0') {
    auVar16._4_4_ = -(uint)(0.0 < fVar20);
    auVar16._0_4_ = -(uint)(0.0 < fVar19);
    auVar16._8_4_ = -(uint)(0.0 < fVar21);
    auVar16._12_4_ = -(uint)(0.0 < fVar22);
    uVar6 = movmskps((int)uVar8,auVar16);
    uVar8 = (ulonglong)uVar6;
    if (uVar6 == 0xf) {
      FUN_142cfd1c0(&lStack_1f0);
      FUN_142cc1c80(param_1,auStack_1c8);
      iVar7 = FUN_142cfd1e0(&lStack_1f0);
      fVar19 = (float)auStack_1c8._0_4_;
      fVar20 = (float)auStack_1c8._4_4_;
      fVar21 = fStack_1c0;
      fVar22 = fStack_1bc;
      goto LAB_142cc3584;
    }
  }
  iVar7 = (int)uVar8;
  if (*(longlong *)(param_1 + 0x160) != 0) {
    lStack_1f0 = (longlong)*(int *)(param_1 + 0x358);
    iStack_1f8 = 0;
    if (0 < lStack_1f0) {
      lVar11 = 0;
      do {
        lVar3 = *(longlong *)(param_1 + 0x348);
        if (*(int *)(lVar11 + 0xc + lVar3) == iStack_1f8) {
          lStack_1e8 = *(longlong *)(param_1 + 0x2b8);
          uVar8 = (ulonglong)*(int *)(lVar11 + 0x20 + lVar3);
          lStack_1d8 = (longlong)*(int *)(lVar11 + 0x14 + lVar3) * 0xc0;
          lVar14 = uVar8 * 0xc0 + lStack_1e8;
          if ((*(char *)(lStack_1d8 + 0xb0 + lStack_1e8) == '\x01') &&
             (*(char *)(lVar14 + 0xb0) == '\x01')) {
            lVar13 = (longlong)*(int *)(lVar11 + 0x38 + lVar3);
            uVar8 = *(ulonglong *)(lVar11 + 0x30 + lVar3);
            if (0 < lVar13) {
              psVar12 = (short *)(uVar8 + 0xf6);
              puVar10 = auStack_180 + -uVar8;
              do {
                uStack_88 = *(undefined4 *)(lVar11 + 0x14 + lVar3);
                sStack_78 = *psVar12;
                uStack_82 = *(undefined2 *)(param_1 + 0x194);
                uStack_b8 = *(undefined8 *)(psVar12 + -0x1b);
                uStack_b0 = *(undefined8 *)(psVar12 + -0x17);
                uStack_84 = *(undefined2 *)(lStack_1d8 + 0xa8 + lStack_1e8);
                iVar7 = 0;
                uStack_80 = *(undefined4 *)(lVar11 + 0x20 + lVar3);
                uStack_7c = *(undefined2 *)(lVar14 + 0xa8);
                uStack_7a = uStack_82;
                if (0 < sStack_78) {
                  sVar2 = psVar12[-1];
                  psVar9 = psVar12 + -0x6b;
                  do {
                    iVar7 = iVar7 + 1;
                    uVar4 = *(undefined8 *)(psVar9 + -0x10);
                    uVar5 = *(undefined8 *)(psVar9 + -0xc);
                    *(undefined4 *)((longlong)psVar9 + (longlong)(puVar10 + 4)) =
                         *(undefined4 *)(psVar9 + -6);
                    *(short *)((longlong)psVar9 + (longlong)(puVar10 + 8)) = *psVar9;
                    *(undefined8 *)((longlong)psVar9 + (longlong)(puVar10 + -0x18)) = uVar4;
                    ((undefined8 *)((longlong)psVar9 + (longlong)(puVar10 + -0x18)))[1] = uVar5;
                    *(undefined8 *)((longlong)psVar9 + (longlong)(puVar10 + -4)) = 0;
                    *(undefined4 *)((longlong)psVar9 + (longlong)(puVar10 + -8)) = 0;
                    *(short *)((longlong)psVar9 + (longlong)(puVar10 + 10)) = sVar2;
                    *(undefined1 *)((longlong)psVar9 + (longlong)(puVar10 + 0xc)) = 0;
                    psVar9 = psVar9 + 0x18;
                  } while (iVar7 < sStack_78);
                }
                uVar8 = (**(code **)(**(longlong **)(param_1 + 0x160) + 8))
                                  (*(longlong **)(param_1 + 0x160),auStack_178,1);
                psVar12 = psVar12 + 0x80;
                puVar10 = puVar10 + -0x100;
                lVar13 = lVar13 + -1;
              } while (lVar13 != 0);
            }
          }
        }
        iVar7 = (int)uVar8;
        iStack_1f8 = iStack_1f8 + 1;
        lVar11 = lVar11 + 0x58;
        lStack_1f0 = lStack_1f0 + -1;
      } while (lStack_1f0 != 0);
      lStack_1f0 = 0;
    }
  }
LAB_142cc3584:
  if ((*(char *)(param_1 + 0x4c6) != '\0') &&
     (auVar17._4_4_ = -(uint)(0.0 < fVar20), auVar17._0_4_ = -(uint)(0.0 < fVar19),
     auVar17._8_4_ = -(uint)(0.0 < fVar21), auVar17._12_4_ = -(uint)(0.0 < fVar22),
     iVar7 = movmskps(iVar7,auVar17), iVar7 == 0xf)) {
    FUN_142cfd1c0(&lStack_1e8);
    FUN_142cc2ae0(param_1,auStack_1c8);
    iVar7 = FUN_142cfd1e0(&lStack_1e8);
    fVar19 = (float)auStack_1c8._0_4_;
    fVar20 = (float)auStack_1c8._4_4_;
    fVar21 = fStack_1c0;
    fVar22 = fStack_1bc;
  }
  auVar18._4_4_ = -(uint)(0.0 < fVar20);
  auVar18._0_4_ = -(uint)(0.0 < fVar19);
  auVar18._8_4_ = -(uint)(0.0 < fVar21);
  auVar18._12_4_ = -(uint)(0.0 < fVar22);
  iVar7 = movmskps(iVar7,auVar18);
  if (iVar7 == 0xf) {
    *(uint *)(param_1 + 0x198) = uStack_1b8;
  }
  FUN_142cf3330(param_1 + 0x1b0);
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_68 ^ (ulonglong)auStack_218);
}

