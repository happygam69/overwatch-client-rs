
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cd4610(float *param_1,float *param_2,longlong param_3,float *param_4)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  char cVar3;
  uint uVar4;
  undefined8 uVar5;
  uint uVar6;
  int iVar7;
  undefined4 uVar8;
  ulonglong uVar9;
  longlong lVar10;
  ulonglong uVar11;
  longlong lVar12;
  float *pfVar13;
  longlong lVar14;
  undefined8 *puVar15;
  float *pfVar16;
  int iVar17;
  uint uVar18;
  undefined1 auVar19 [16];
  float fVar20;
  float fVar21;
  float fVar22;
  float fVar23;
  undefined1 auVar24 [16];
  float fVar25;
  float fVar26;
  float fVar27;
  float fVar28;
  undefined1 auStack_2a8 [32];
  undefined8 *puStack_288;
  float *pfStack_280;
  float fStack_278;
  int iStack_274;
  float *pfStack_270;
  longlong lStack_268;
  longlong lStack_260;
  float *pfStack_258;
  float fStack_248;
  float fStack_244;
  float fStack_240;
  float fStack_23c;
  float fStack_238;
  float fStack_234;
  float fStack_230;
  float fStack_22c;
  float local_228;
  float fStack_224;
  float fStack_220;
  float fStack_21c;
  undefined8 uStack_218;
  undefined8 uStack_210;
  undefined8 uStack_208;
  undefined8 uStack_200;
  undefined4 uStack_1f8;
  undefined4 uStack_1f4;
  undefined4 uStack_1f0;
  undefined4 uStack_1ec;
  undefined8 uStack_1e8;
  undefined8 uStack_1d8;
  undefined8 uStack_1d0;
  float local_1c8;
  float fStack_1c4;
  float fStack_1c0;
  float fStack_1bc;
  undefined1 auStack_1b8 [128];
  undefined1 *puStack_138;
  int iStack_130;
  uint uStack_12c;
  undefined8 auStack_128 [4];
  float fStack_108;
  float fStack_104;
  float fStack_100;
  undefined4 uStack_fc;
  undefined1 auStack_f8 [16];
  float fStack_e8;
  float fStack_e4;
  float fStack_e0;
  undefined4 uStack_dc;
  float fStack_d8;
  float fStack_d4;
  float fStack_d0;
  float fStack_cc;
  float fStack_c8;
  float fStack_c4;
  float fStack_c0;
  undefined4 uStack_bc;
  undefined1 auStack_b8 [16];
  float fStack_a8;
  float fStack_a4;
  float fStack_a0;
  undefined4 uStack_9c;
  undefined8 uStack_98;
  undefined8 uStack_90;
  ulonglong local_88;
  
  local_88 = _DAT_143ac5f40 ^ (ulonglong)auStack_2a8;
  local_228 = *param_1;
  fStack_224 = param_1[1];
  fStack_220 = param_1[2];
  fStack_21c = param_1[3];
  fVar25 = *param_4;
  fVar26 = param_4[1];
  fVar27 = param_4[2];
  fVar28 = param_4[3];
  fVar21 = fStack_224 + fStack_224;
  fVar22 = fStack_220 + fStack_220;
  fVar20 = local_228 * (local_228 + local_228);
  uStack_1d8 = *(undefined8 *)(param_1 + 4);
  uStack_1d0 = *(undefined8 *)(param_1 + 6);
  fStack_108 = (1.0 - fStack_224 * fVar21) - fStack_220 * fVar22;
  fStack_e0 = (1.0 - fVar20) - fStack_224 * fVar21;
  uStack_fc = 0;
  fVar23 = (local_228 + local_228) * fStack_21c;
  fStack_e8 = fVar21 * fStack_21c + fVar22 * local_228;
  fStack_104 = fVar22 * fStack_21c + fVar21 * local_228;
  fStack_100 = fVar22 * local_228 - fVar21 * fStack_21c;
  fStack_e4 = fVar22 * fStack_224 - fVar23;
  auStack_f8._4_4_ = (1.0 - fVar20) - fStack_220 * fVar22;
  auStack_f8._0_4_ = fVar21 * local_228 - fVar22 * fStack_21c;
  auStack_f8._8_4_ = fVar23 + fVar22 * fStack_224;
  auStack_f8._12_4_ = 0;
  fVar20 = param_1[9];
  fStack_c8 = fStack_108;
  fStack_a0 = fStack_e0;
  uStack_dc = uStack_fc;
  uStack_bc = uStack_fc;
  uStack_9c = uStack_fc;
  fStack_a8 = fStack_e8;
  fStack_c4 = fStack_104;
  fStack_c0 = fStack_100;
  fStack_a4 = fStack_e4;
  auStack_b8 = auStack_f8;
  pfStack_270 = param_1;
  pfStack_258 = param_2;
  local_1c8 = local_228;
  fStack_1c4 = fStack_224;
  fStack_1c0 = fStack_220;
  fStack_1bc = fStack_21c;
  fStack_d8 = fVar25;
  fStack_d4 = fVar26;
  fStack_d0 = fVar27;
  fStack_cc = fVar28;
  uStack_98 = uStack_1d8;
  uStack_90 = uStack_1d0;
  while (fVar20 != -NAN) {
                    // WARNING: Read-only address (ram,0x00014306ad20) is written
    lVar10 = (longlong)(int)fVar20 * 0xc0;
    FUN_142cb9110(*(longlong *)(param_3 + 0x2b8) + lVar10,param_3,&fStack_c8,&fStack_108);
    lVar12 = *(longlong *)(param_3 + 0x2b8) + lVar10;
    if (*(int *)(lVar12 + 0xa4) != -1) {
      FUN_142cf32d0(param_3 + 0x1b0,*(int *)(lVar12 + 0xa4),lVar12,*(undefined4 *)(lVar12 + 0x88));
    }
    fVar20 = *(float *)(*(longlong *)(param_3 + 0x2b8) + 0x54 + lVar10);
  }
                    // WARNING: Read-only address (ram,0x00014306ad20) is written
  lVar10 = param_3 + 0x1b0;
  FUN_142caf970(lVar10,param_3);
  puStack_138 = auStack_1b8;
  fVar25 = fVar25 - (float)uStack_1d8;
  fVar26 = fVar26 - uStack_1d8._4_4_;
  fVar27 = fVar27 - (float)uStack_1d0;
  fVar28 = fVar28 - uStack_1d0._4_4_;
  uVar11 = 0;
  fStack_278 = param_1[9];
  iVar17 = 0x20;
  iStack_130 = 0x20;
  iVar7 = 0;
  uStack_12c = 0;
  uVar9 = uVar11;
  auVar24 = _DAT_14306ad20;
  if (fStack_278 != -NAN) {
    do {
      lVar10 = (longlong)(int)fStack_278 * 0xc0 + *(longlong *)(param_3 + 0x2b8);
      uVar18 = *(uint *)(lVar10 + 0x48);
      lStack_268 = lVar10;
      if (uVar18 != 0xffffffff) {
        iStack_274 = (int)*(uint *)(lVar10 + 0xa4) >> 2;
        lStack_260 = (ulonglong)(*(uint *)(lVar10 + 0xa4) & 3) * 5;
        do {
          fVar23 = 0.0;
          fVar22 = 0.0;
          fVar21 = 0.0;
          fVar20 = 0.0;
          uVar6 = uVar18 & 1;
          lVar12 = (longlong)((int)uVar18 >> 1) * 0x58 + *(longlong *)(param_3 + 0x348);
          lVar14 = (longlong)*(int *)(lVar12 + (ulonglong)uVar6 * -0xc + 0x20) * 0xc0 +
                   *(longlong *)(param_3 + 0x2b8);
          iVar7 = (int)*(uint *)(lVar14 + 0xa4) >> 2;
          uVar4 = *(uint *)(lVar14 + 0xa4) & 3;
          if ((iStack_274 < 0) || (*(int *)(param_3 + 0x1e8 + lStack_260 * 8) <= iStack_274)) {
            _DAT_1442a0a40 = 0;
            uRam00000001442a0a44 = 0;
            uRam00000001442a0a48 = 0;
            uRam00000001442a0a4c = 0;
            pfVar13 = (float *)&DAT_1442a0a40;
            _DAT_1442a0a50 = 0;
            uRam00000001442a0a54 = 0;
            uRam00000001442a0a58 = 0;
            uRam00000001442a0a5c = 0;
          }
          else {
            pfVar13 = (float *)((longlong)iStack_274 * 0x40 +
                               *(longlong *)(param_3 + 0x1e0 + lStack_260 * 8));
          }
          if ((iVar7 < 0) || (*(int *)(param_3 + 0x1e8 + (ulonglong)uVar4 * 0x28) <= iVar7)) {
            _DAT_1442a0a40 = 0;
            uRam00000001442a0a44 = 0;
            uRam00000001442a0a48 = 0;
            uRam00000001442a0a4c = 0;
            pfVar16 = (float *)&DAT_1442a0a40;
            _DAT_1442a0a50 = 0;
            uRam00000001442a0a54 = 0;
            uRam00000001442a0a58 = 0;
            uRam00000001442a0a5c = 0;
          }
          else {
            pfVar16 = (float *)((longlong)iVar7 * 0x40 +
                               *(longlong *)(param_3 + 0x1e0 + (ulonglong)uVar4 * 0x28));
            fVar20 = *pfVar16;
            fVar21 = pfVar16[1];
            fVar22 = pfVar16[2];
            fVar23 = pfVar16[3];
          }
          auVar19._0_4_ = pfVar16[4] - *pfVar13;
          auVar19._4_4_ = pfVar16[5] - pfVar13[1];
          auVar19._8_4_ = pfVar16[6] - pfVar13[2];
          auVar19._12_4_ = pfVar16[7] - pfVar13[3];
          auVar1._4_4_ = pfVar13[5] - fVar21;
          auVar1._0_4_ = pfVar13[4] - fVar20;
          auVar1._8_4_ = pfVar13[6] - fVar22;
          auVar1._12_4_ = pfVar13[7] - fVar23;
          uVar4 = movmskps(uVar4 * 5,auVar19 | auVar1);
          if ((uVar4 & 7) == 0) {
            if ((*(char *)(lVar10 + 0xb2) != '\0') &&
               (((*(short *)(pfStack_270 + 0xc) == -1 || (*(char *)(lVar14 + 0xb0) != '\x02')) ||
                (*(short *)(pfStack_270 + 0xc) !=
                 *(short *)(*(longlong *)(param_3 + 0x2a0) + 0x30 +
                           (longlong)*(int *)(lVar14 + 0x50) * 0x50))))) {
              FUN_142cb8b80(lVar14,auStack_128,param_3);
              pfStack_280 = &fStack_248;
              uStack_218 = 0;
              uStack_210 = 0;
              uStack_208 = 0;
              uStack_200 = 0;
              uStack_1f8 = 0x3f800000;
              uStack_1f4 = 0x3f800000;
              uStack_1f0 = 0x3f800000;
              uStack_1ec = 0x3f800000;
              uStack_1e8 = 0;
              if (uVar6 == 0) {
                puStack_288 = auStack_128;
                puVar15 = &uStack_1d8;
                fStack_248 = -fVar25;
                fStack_244 = -fVar26;
                fStack_240 = -fVar27;
                fStack_23c = -fVar28;
              }
              else {
                puStack_288 = &uStack_1d8;
                puVar15 = auStack_128;
                fStack_248 = fVar25;
                fStack_244 = fVar26;
                fStack_240 = fVar27;
                fStack_23c = fVar28;
              }
              cVar3 = FUN_142cc5600(lVar12,&uStack_218,param_3,puVar15);
              if (cVar3 != '\0') {
                auVar2._4_4_ = uStack_1f4;
                auVar2._0_4_ = uStack_1f8;
                auVar2._8_4_ = uStack_1f0;
                auVar2._12_4_ = uStack_1ec;
                auVar24 = minps(auVar24,auVar2);
              }
              goto LAB_142cd4a80;
            }
          }
          else {
            if ((int)uVar9 == iVar17) {
              iStack_130 = iVar17 * 2;
              puStack_288 = (undefined8 *)&DAT_142f7aa00;
              uVar5 = func_0x000142cadee0(iVar17 << 3,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
              FUN_142efe2b0(uVar5,puStack_138,(longlong)(int)uStack_12c << 2);
            }
            *(int *)(puStack_138 + (longlong)(int)uVar9 * 4) = (int)uVar18 >> 1;
            uStack_12c = uStack_12c + 1;
LAB_142cd4a80:
            uVar9 = (ulonglong)uStack_12c;
            iVar17 = iStack_130;
          }
          uVar18 = *(uint *)(lVar12 + 0x1c + (ulonglong)uVar6 * 0xc);
        } while (uVar18 != 0xffffffff);
      }
      iVar7 = (int)uVar9;
      lVar10 = (longlong)(int)fStack_278 * 0xc0;
      fStack_278 = *(float *)(lVar10 + 0x54 + *(longlong *)(param_3 + 0x2b8));
    } while (fStack_278 != -NAN);
    fStack_278 = -NAN;
    param_1 = pfStack_270;
    param_2 = pfStack_258;
  }
  uVar8 = (undefined4)lVar10;
  uVar9 = uVar11;
  if (0 < iVar7) {
    do {
      lVar10 = param_3;
      FUN_142cc09b0(param_3,*(undefined4 *)(puStack_138 + uVar11));
      uVar8 = (undefined4)lVar10;
      uVar18 = (int)uVar9 + 1;
      uVar11 = uVar11 + 4;
      uVar9 = (ulonglong)uVar18;
    } while ((int)uVar18 < (int)uStack_12c);
  }
  fVar20 = fVar25 * auVar24._0_4_ + (float)uStack_1d8;
  fVar25 = fVar26 * auVar24._4_4_ + uStack_1d8._4_4_;
  fVar26 = fVar27 * auVar24._8_4_ + (float)uStack_1d0;
  fVar27 = fVar28 * auVar24._12_4_ + uStack_1d0._4_4_;
  auVar24._4_4_ = -(uint)((float)((uint)fVar25 & 0x7f800000) == INFINITY);
  auVar24._0_4_ = -(uint)((float)((uint)fVar20 & 0x7f800000) == INFINITY);
  auVar24._8_4_ = -(uint)((float)((uint)fVar26 & 0x7f800000) == INFINITY);
  auVar24._12_4_ = -(uint)((float)((uint)fVar27 & 0x7f800000) == INFINITY);
  uVar18 = movmskps(uVar8,auVar24);
  fStack_238 = fVar20;
  fStack_234 = fVar25;
  fStack_230 = fVar26;
  fStack_22c = fVar27;
  if ((uVar18 & 7) == 0) {
    MoveCharacterController(param_1,param_3,&fStack_238);
    *param_2 = fVar20;
    param_2[1] = fVar25;
    param_2[2] = fVar26;
    param_2[3] = fVar27;
  }
  else {
    fVar20 = param_1[5];
    fVar25 = param_1[6];
    fVar26 = param_1[7];
    *param_2 = param_1[4];
    param_2[1] = fVar20;
    param_2[2] = fVar25;
    param_2[3] = fVar26;
  }
  if (puStack_138 != auStack_1b8) {
    func_0x000142cadf00();
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_88 ^ (ulonglong)auStack_2a8);
}

