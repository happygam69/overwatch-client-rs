// ===== sub_142cd4bc0 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Normalises the entry quaternion and publishes the new velocity */

void MoveCharacterController(float *param_1,longlong param_2,float *param_3)

{
  float fVar1;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  undefined8 uVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  uint uVar14;
  int iVar15;
  longlong lVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  undefined1 auStack_78 [32];
  float local_58;
  float fStack_54;
  float fStack_50;
  float fStack_4c;
  float local_48;
  float fStack_44;
  float fStack_40;
  float fStack_3c;
  float local_38;
  float fStack_34;
  float fStack_30;
  float fStack_2c;
  float local_28;
  float fStack_24;
  float fStack_20;
  float fStack_1c;
  ulonglong local_18;
  
  fVar13 = _UNK_1430a4bfc;
  fVar12 = _UNK_1430a4bf8;
  fVar11 = _UNK_1430a4bf4;
  fVar10 = _DAT_1430a4bf0;
  local_18 = _DAT_143ac5f40 ^ (ulonglong)auStack_78;
  fVar5 = param_3[4];
  fVar6 = param_3[5];
  fVar7 = param_3[6];
  fVar8 = param_3[7];
  auVar2._4_4_ = -(uint)(param_3[1] == param_1[5]);
  auVar2._0_4_ = -(uint)(*param_3 == param_1[4]);
  auVar2._8_4_ = -(uint)(param_3[2] == param_1[6]);
  auVar2._12_4_ = -(uint)(param_3[3] == param_1[7]);
  uVar14 = movmskps((int)local_18,auVar2);
  fVar17 = _DAT_142f7aae4 / SQRT(fVar8 * fVar8 + fVar7 * fVar7 + fVar6 * fVar6 + fVar5 * fVar5);
  if ((char)(uVar14 & 7) == '\a') {
    auVar3._4_4_ = -(uint)(param_1[1] == fVar6);
    auVar3._0_4_ = -(uint)(*param_1 == fVar5);
    auVar3._8_4_ = -(uint)(param_1[2] == fVar7);
    auVar3._12_4_ = -(uint)(param_1[3] == fVar8);
    iVar15 = movmskps(uVar14 & 7,auVar3);
    if ((iVar15 == 0xf) ||
       (auVar4._4_4_ = -(uint)(param_1[1] == fVar17 * fVar6),
       auVar4._0_4_ = -(uint)(*param_1 == fVar17 * fVar5),
       auVar4._8_4_ = -(uint)(param_1[2] == fVar17 * fVar7),
       auVar4._12_4_ = -(uint)(param_1[3] == fVar17 * fVar8), iVar15 = movmskps(iVar15,auVar4),
       iVar15 == 0xf)) goto LAB_142cd4d7d;
  }
  fVar1 = param_1[9];
  *param_1 = fVar17 * fVar5;
  param_1[1] = fVar17 * fVar6;
  param_1[2] = fVar17 * fVar7;
  param_1[3] = fVar17 * fVar8;
  uVar9 = *(undefined8 *)(param_3 + 2);
  *(undefined8 *)(param_1 + 4) = *(undefined8 *)param_3;
  *(undefined8 *)(param_1 + 6) = uVar9;
  fVar5 = param_3[4];
  fVar6 = param_3[5];
  fVar7 = param_3[6];
  fVar8 = param_3[7];
  fVar19 = fVar6 + fVar6;
  fVar20 = fVar7 + fVar7;
  fVar17 = (fVar5 + fVar5) * fVar5;
  fVar18 = (fVar8 + fVar8) * fVar8;
  local_58 = (fVar10 - (float)((uint)(fVar19 * fVar6) & _DAT_1430a4b40)) -
             (float)((uint)(fVar20 * fVar7) & _DAT_1430a4b40);
  fStack_44 = (fVar11 - (float)((uint)fVar17 & _UNK_1430a4b44)) -
              (float)((uint)(fVar20 * fVar7) & _UNK_1430a4b44);
  fStack_30 = (fVar12 - (float)((uint)fVar17 & _UNK_1430a4b48)) -
              (float)((uint)(fVar19 * fVar6) & _UNK_1430a4b48);
  fStack_4c = (fVar13 - (float)((uint)fVar18 & _UNK_1430a4b4c)) -
              (float)((uint)fVar18 & _UNK_1430a4b4c);
  fStack_34 = (fVar5 + fVar5) * fVar8;
  local_38 = fVar19 * fVar8 + fVar20 * fVar5;
  fStack_54 = fVar20 * fVar8 + fVar19 * fVar5;
  fStack_40 = fStack_34 + fVar20 * fVar6;
  fStack_50 = fVar20 * fVar5 - fVar19 * fVar8;
  local_48 = fVar19 * fVar5 - fVar20 * fVar8;
  fStack_34 = fVar20 * fVar6 - fStack_34;
  local_28 = *param_3;
  fStack_24 = param_3[1];
  fStack_20 = param_3[2];
  fStack_1c = param_3[3];
  fStack_3c = fStack_4c;
  fStack_2c = fStack_4c;
  for (; fVar1 != -NAN;
      fVar1 = *(float *)(*(longlong *)(param_2 + 0x2b8) + 0x54 + (longlong)(int)fVar1 * 0xc0)) {
    lVar16 = *(longlong *)(param_2 + 0x2b8) + (longlong)(int)fVar1 * 0xc0;
    ShapeBoundsDispatch(lVar16,param_2,&local_58);
    if (*(int *)(lVar16 + 0xa4) != -1) {
      FUN_142cf32d0(param_2 + 0x1b0,*(int *)(lVar16 + 0xa4),lVar16,*(undefined4 *)(lVar16 + 0x88));
    }
  }
  *(undefined1 *)(param_2 + 400) = 1;
LAB_142cd4d7d:
  FUN_1426c3d40(local_18 ^ (ulonglong)auStack_78);
  return;
}


// ===== sub_142cd4610 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void FUN_142cd4610(float *param_1,float *param_2,longlong param_3,float *param_4)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  uint uVar3;
  uint uVar4;
  uint uVar5;
  char cVar6;
  uint uVar7;
  undefined1 *puVar8;
  uint uVar9;
  uint uVar10;
  int iVar11;
  undefined4 uVar12;
  ulonglong uVar13;
  longlong lVar14;
  ulonglong uVar15;
  longlong lVar16;
  float *pfVar17;
  longlong lVar18;
  undefined8 *puVar19;
  float *pfVar20;
  uint uVar21;
  uint uVar22;
  undefined1 auVar23 [16];
  undefined1 auVar24 [16];
  float fVar25;
  float fVar26;
  float fVar27;
  float fVar28;
  float fVar29;
  float fVar30;
  float fVar31;
  float fVar32;
  undefined1 auVar33 [16];
  float fVar34;
  float fVar35;
  float fVar36;
  float fVar37;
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
  uint uStack_130;
  uint uStack_12c;
  undefined8 auStack_128 [4];
  float fStack_108;
  float fStack_104;
  float fStack_100;
  float fStack_fc;
  undefined1 auStack_f8 [16];
  float fStack_e8;
  float fStack_e4;
  float fStack_e0;
  float fStack_dc;
  float fStack_d8;
  float fStack_d4;
  float fStack_d0;
  float fStack_cc;
  float fStack_c8;
  float fStack_c4;
  float fStack_c0;
  float fStack_bc;
  undefined1 auStack_b8 [16];
  float fStack_a8;
  float fStack_a4;
  float fStack_a0;
  float fStack_9c;
  undefined8 uStack_98;
  undefined8 uStack_90;
  ulonglong local_88;
  
  local_88 = _DAT_143ac5f40 ^ (ulonglong)auStack_2a8;
  local_228 = *param_1;
  fStack_224 = param_1[1];
  fStack_220 = param_1[2];
  fStack_21c = param_1[3];
  fVar34 = *param_4;
  fVar35 = param_4[1];
  fVar36 = param_4[2];
  fVar37 = param_4[3];
  fVar31 = fStack_224 + fStack_224;
  fVar32 = fStack_220 + fStack_220;
  fVar25 = local_228 * (local_228 + local_228);
  fVar26 = fStack_21c * (fStack_21c + fStack_21c);
  uStack_1d8 = *(undefined8 *)(param_1 + 4);
  uStack_1d0 = *(undefined8 *)(param_1 + 6);
  fStack_108 = (_DAT_1430a4bf0 - (float)((uint)(fStack_224 * fVar31) & _DAT_1430a4b40)) -
               (float)((uint)(fStack_220 * fVar32) & _DAT_1430a4b40);
  fStack_e0 = (_UNK_1430a4bf8 - (float)((uint)fVar25 & _UNK_1430a4b48)) -
              (float)((uint)(fStack_224 * fVar31) & _UNK_1430a4b48);
  fStack_fc = (_UNK_1430a4bfc - (float)((uint)fVar26 & _UNK_1430a4b4c)) -
              (float)((uint)fVar26 & _UNK_1430a4b4c);
  fVar26 = (local_228 + local_228) * fStack_21c;
  fStack_e8 = fVar31 * fStack_21c + fVar32 * local_228;
  fStack_104 = fVar32 * fStack_21c + fVar31 * local_228;
  fStack_100 = fVar32 * local_228 - fVar31 * fStack_21c;
  fStack_e4 = fVar32 * fStack_224 - fVar26;
  auStack_f8._4_4_ =
       (_UNK_1430a4bf4 - (float)((uint)fVar25 & _UNK_1430a4b44)) -
       (float)((uint)(fStack_220 * fVar32) & _UNK_1430a4b44);
  auStack_f8._0_4_ = fVar31 * local_228 - fVar32 * fStack_21c;
  auStack_f8._8_4_ = fVar26 + fVar32 * fStack_224;
  auStack_f8._12_4_ = fStack_fc;
  fVar25 = param_1[9];
  fStack_c8 = fStack_108;
  fStack_a0 = fStack_e0;
  fStack_dc = fStack_fc;
  fStack_bc = fStack_fc;
  fStack_9c = fStack_fc;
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
  fStack_d8 = fVar34;
  fStack_d4 = fVar35;
  fStack_d0 = fVar36;
  fStack_cc = fVar37;
  uStack_98 = uStack_1d8;
  uStack_90 = uStack_1d0;
  while (fVar25 != -NAN) {
    lVar14 = (longlong)(int)fVar25 * 0xc0;
    FUN_142cb9110(*(longlong *)(param_3 + 0x2b8) + lVar14,param_3,&fStack_c8,&fStack_108);
    lVar16 = *(longlong *)(param_3 + 0x2b8) + lVar14;
    if (*(int *)(lVar16 + 0xa4) != -1) {
      FUN_142cf32d0(param_3 + 0x1b0,*(int *)(lVar16 + 0xa4),lVar16,*(undefined4 *)(lVar16 + 0x88));
    }
    fVar25 = *(float *)(*(longlong *)(param_3 + 0x2b8) + 0x54 + lVar14);
  }
  lVar14 = param_3 + 0x1b0;
  FUN_142caf970(lVar14,param_3);
  uVar5 = _UNK_142f817ac;
  uVar4 = _UNK_142f817a8;
  uVar3 = _UNK_142f817a4;
  uVar22 = _DAT_142f817a0;
  auVar33._4_4_ = _UNK_14306ad24;
  auVar33._0_4_ = _DAT_14306ad20;
  auVar33._8_4_ = _UNK_14306ad28;
  auVar33._12_4_ = _UNK_14306ad2c;
  puStack_138 = auStack_1b8;
  fVar34 = fVar34 - (float)uStack_1d8;
  fVar35 = fVar35 - uStack_1d8._4_4_;
  fVar36 = fVar36 - (float)uStack_1d0;
  fVar37 = fVar37 - uStack_1d0._4_4_;
  uVar15 = 0;
  fStack_278 = param_1[9];
  uVar21 = 0x20;
  uStack_130 = 0x20;
  iVar11 = 0;
  uStack_12c = 0;
  uVar13 = uVar15;
  fVar25 = _DAT_142f84a00;
  fVar26 = _UNK_142f84a04;
  fVar31 = _UNK_142f84a08;
  fVar32 = _UNK_142f84a0c;
  if (fStack_278 != -NAN) {
    do {
      lVar14 = (longlong)(int)fStack_278 * 0xc0 + *(longlong *)(param_3 + 0x2b8);
      uVar9 = *(uint *)(lVar14 + 0x48);
      lStack_268 = lVar14;
      if (uVar9 != 0xffffffff) {
        iStack_274 = (int)*(uint *)(lVar14 + 0xa4) >> 2;
        lStack_260 = (ulonglong)(*(uint *)(lVar14 + 0xa4) & 3) * 5;
        do {
          uVar10 = uVar9 & 1;
          lVar16 = (longlong)((int)uVar9 >> 1) * 0x58 + *(longlong *)(param_3 + 0x348);
          lVar18 = (longlong)*(int *)(lVar16 + (ulonglong)uVar10 * -0xc + 0x20) * 0xc0 +
                   *(longlong *)(param_3 + 0x2b8);
          iVar11 = (int)*(uint *)(lVar18 + 0xa4) >> 2;
          uVar7 = *(uint *)(lVar18 + 0xa4) & 3;
          if ((iStack_274 < 0) || (*(int *)(param_3 + 0x1e8 + lStack_260 * 8) <= iStack_274)) {
            pfVar17 = (float *)&DAT_1442a0a40;
            _DAT_1442a0a40 = fVar25;
            fRam00000001442a0a44 = fVar26;
            fRam00000001442a0a48 = fVar31;
            fRam00000001442a0a4c = fVar32;
            _DAT_1442a0a50 = fVar25;
            fRam00000001442a0a54 = fVar26;
            fRam00000001442a0a58 = fVar31;
            fRam00000001442a0a5c = fVar32;
          }
          else {
            pfVar17 = (float *)((longlong)iStack_274 * 0x40 +
                               *(longlong *)(param_3 + 0x1e0 + lStack_260 * 8));
          }
          if ((iVar11 < 0) || (*(int *)(param_3 + 0x1e8 + (ulonglong)uVar7 * 0x28) <= iVar11)) {
            pfVar20 = (float *)&DAT_1442a0a40;
            fVar27 = fVar25;
            fVar28 = fVar26;
            fVar29 = fVar31;
            fVar30 = fVar32;
            _DAT_1442a0a40 = fVar25;
            fRam00000001442a0a44 = fVar26;
            fRam00000001442a0a48 = fVar31;
            fRam00000001442a0a4c = fVar32;
            _DAT_1442a0a50 = fVar25;
            fRam00000001442a0a54 = fVar26;
            fRam00000001442a0a58 = fVar31;
            fRam00000001442a0a5c = fVar32;
          }
          else {
            pfVar20 = (float *)((longlong)iVar11 * 0x40 +
                               *(longlong *)(param_3 + 0x1e0 + (ulonglong)uVar7 * 0x28));
            fVar27 = *pfVar20;
            fVar28 = pfVar20[1];
            fVar29 = pfVar20[2];
            fVar30 = pfVar20[3];
          }
          auVar23._0_4_ = pfVar20[4] - *pfVar17;
          auVar23._4_4_ = pfVar20[5] - pfVar17[1];
          auVar23._8_4_ = pfVar20[6] - pfVar17[2];
          auVar23._12_4_ = pfVar20[7] - pfVar17[3];
          auVar1._4_4_ = pfVar17[5] - fVar28;
          auVar1._0_4_ = pfVar17[4] - fVar27;
          auVar1._8_4_ = pfVar17[6] - fVar29;
          auVar1._12_4_ = pfVar17[7] - fVar30;
          uVar7 = movmskps(uVar7 * 5,auVar23 | auVar1);
          if ((uVar7 & 7) == 0) {
            if ((*(char *)(lVar14 + 0xb2) != '\0') &&
               (((*(short *)(pfStack_270 + 0xc) == -1 || (*(char *)(lVar18 + 0xb0) != '\x02')) ||
                (*(short *)(pfStack_270 + 0xc) !=
                 *(short *)(*(longlong *)(param_3 + 0x2a0) + 0x30 +
                           (longlong)*(int *)(lVar18 + 0x50) * 0x50))))) {
              ShapeWorldTransform(lVar18,auStack_128,param_3);
              uStack_218 = CONCAT44(_UNK_142f84a04,_DAT_142f84a00);
              uStack_210 = CONCAT44(_UNK_142f84a0c,_UNK_142f84a08);
              pfStack_280 = &fStack_248;
              uStack_1f8 = _DAT_14306ad20;
              uStack_1f4 = _UNK_14306ad24;
              uStack_1f0 = _UNK_14306ad28;
              uStack_1ec = _UNK_14306ad2c;
              uStack_1e8 = 0;
              if (uVar10 == 0) {
                puStack_288 = auStack_128;
                puVar19 = &uStack_1d8;
                fStack_248 = (float)(uVar22 ^ (uint)fVar34);
                fStack_244 = (float)(uVar3 ^ (uint)fVar35);
                fStack_240 = (float)(uVar4 ^ (uint)fVar36);
                fStack_23c = (float)(uVar5 ^ (uint)fVar37);
              }
              else {
                puStack_288 = &uStack_1d8;
                puVar19 = auStack_128;
                fStack_248 = fVar34;
                fStack_244 = fVar35;
                fStack_240 = fVar36;
                fStack_23c = fVar37;
              }
              uStack_208 = uStack_218;
              uStack_200 = uStack_210;
              cVar6 = FUN_142cc5600(lVar16,&uStack_218,param_3,puVar19);
              if (cVar6 != '\0') {
                auVar2._4_4_ = uStack_1f4;
                auVar2._0_4_ = uStack_1f8;
                auVar2._8_4_ = uStack_1f0;
                auVar2._12_4_ = uStack_1ec;
                auVar33 = minps(auVar33,auVar2);
              }
              goto LAB_142cd4a80;
            }
          }
          else {
            uVar7 = (uint)uVar13;
            puVar8 = puStack_138;
            if ((uint)uVar13 == uVar21) {
              uStack_130 = uVar21 * 2;
              puStack_288 = (undefined8 *)&DAT_142f7aa00;
              puVar8 = (undefined1 *)func_0x000142cadee0(uVar21 << 3,0x10,&DAT_142f7aa00,0);
              FUN_142efe2b0(puVar8,puStack_138,(longlong)(int)uStack_12c << 2);
              lVar14 = lStack_268;
              uVar7 = uStack_12c;
              if (puStack_138 != auStack_1b8) {
                FUN_142cadf00();
                lVar14 = lStack_268;
                uVar7 = uStack_12c;
              }
            }
            puStack_138 = puVar8;
            *(int *)(puStack_138 + (longlong)(int)uVar7 * 4) = (int)uVar9 >> 1;
            uStack_12c = uStack_12c + 1;
LAB_142cd4a80:
            uVar13 = (ulonglong)uStack_12c;
            fVar25 = _DAT_142f84a00;
            fVar26 = _UNK_142f84a04;
            fVar31 = _UNK_142f84a08;
            fVar32 = _UNK_142f84a0c;
            uVar21 = uStack_130;
          }
          uVar9 = *(uint *)(lVar16 + 0x1c + (ulonglong)uVar10 * 0xc);
        } while (uVar9 != 0xffffffff);
      }
      iVar11 = (int)uVar13;
      lVar14 = (longlong)(int)fStack_278 * 0xc0;
      fStack_278 = *(float *)(lVar14 + 0x54 + *(longlong *)(param_3 + 0x2b8));
    } while (fStack_278 != -NAN);
    fStack_278 = -NAN;
    param_1 = pfStack_270;
    param_2 = pfStack_258;
  }
  uVar12 = (undefined4)lVar14;
  uVar13 = uVar15;
  if (0 < iVar11) {
    do {
      lVar14 = param_3;
      FUN_142cc09b0(param_3,*(undefined4 *)(puStack_138 + uVar15));
      uVar12 = (undefined4)lVar14;
      uVar22 = (int)uVar13 + 1;
      uVar15 = uVar15 + 4;
      uVar13 = (ulonglong)uVar22;
    } while ((int)uVar22 < (int)uStack_12c);
  }
  fVar25 = fVar34 * auVar33._0_4_ + (float)uStack_1d8;
  fVar34 = fVar35 * auVar33._4_4_ + uStack_1d8._4_4_;
  fVar35 = fVar36 * auVar33._8_4_ + (float)uStack_1d0;
  fVar36 = fVar37 * auVar33._12_4_ + uStack_1d0._4_4_;
  auVar24._4_4_ = -(uint)((float)((uint)fVar34 & (uint)_UNK_143083294) == _UNK_143083294);
  auVar24._0_4_ = -(uint)((float)((uint)fVar25 & (uint)_DAT_143083290) == _DAT_143083290);
  auVar24._8_4_ = -(uint)((float)((uint)fVar35 & (uint)_UNK_143083298) == _UNK_143083298);
  auVar24._12_4_ = -(uint)((float)((uint)fVar36 & (uint)_UNK_14308329c) == _UNK_14308329c);
  uVar22 = movmskps(uVar12,auVar24);
  fStack_238 = fVar25;
  fStack_234 = fVar34;
  fStack_230 = fVar35;
  fStack_22c = fVar36;
  if ((uVar22 & 7) == 0) {
    MoveCharacterController(param_1,param_3,&fStack_238);
    *param_2 = fVar25;
    param_2[1] = fVar34;
    param_2[2] = fVar35;
    param_2[3] = fVar36;
  }
  else {
    fVar25 = param_1[5];
    fVar34 = param_1[6];
    fVar35 = param_1[7];
    *param_2 = param_1[4];
    param_2[1] = fVar25;
    param_2[2] = fVar34;
    param_2[3] = fVar35;
  }
  if (puStack_138 != auStack_1b8) {
    FUN_142cadf00();
  }
  FUN_1426c3d40(local_88 ^ (ulonglong)auStack_2a8);
  return;
}


