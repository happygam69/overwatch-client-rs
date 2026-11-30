
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Builds the transform pool and per-cell bodies and shapes for the geometry object

void GeometryFinalize(longlong param_1)

{
  undefined4 *puVar1;
  undefined8 *puVar2;
  float fVar3;
  longlong lVar4;
  bool bVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined4 *puVar8;
  ulonglong uVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  int iVar12;
  longlong lVar13;
  undefined4 *puVar14;
  int *piVar15;
  longlong lVar16;
  longlong lVar17;
  undefined8 *puVar18;
  ulonglong uVar19;
  uint uVar20;
  longlong lVar21;
  ulonglong uVar22;
  int iVar23;
  undefined2 *puVar24;
  int iVar25;
  float fVar26;
  float fVar28;
  undefined8 uVar27;
  float extraout_XMM0_Dc;
  float extraout_XMM0_Dc_00;
  float extraout_XMM0_Dd;
  float fVar29;
  undefined4 extraout_XMM0_Dd_00;
  float fVar30;
  float fVar31;
  float fVar32;
  float fVar33;
  float fVar34;
  float fVar35;
  float fVar36;
  float fVar37;
  undefined4 uVar38;
  undefined1 auStack_218 [32];
  undefined *puStack_1f8;
  undefined8 uStack_1e8;
  undefined8 uStack_1e0;
  int iStack_1d8;
  undefined8 uStack_1c8;
  undefined8 uStack_1c0;
  undefined2 *puStack_1b8;
  longlong lStack_1b0;
  undefined8 uStack_1a8;
  undefined8 uStack_1a0;
  undefined4 uStack_198;
  undefined8 uStack_194;
  int iStack_18c;
  uint uStack_188;
  undefined8 uStack_184;
  undefined4 uStack_17c;
  undefined4 uStack_178;
  undefined8 uStack_174;
  undefined4 uStack_16c;
  undefined8 uStack_168;
  undefined8 uStack_160;
  undefined4 uStack_158;
  undefined4 uStack_154;
  undefined2 uStack_150;
  undefined2 uStack_14e;
  undefined4 uStack_14c;
  undefined4 uStack_148;
  undefined4 uStack_144;
  undefined4 uStack_140;
  undefined8 *puStack_138;
  undefined8 uStack_128;
  undefined8 uStack_120;
  undefined2 local_118;
  undefined4 uStack_114;
  undefined4 uStack_110;
  undefined4 uStack_10c;
  undefined4 uStack_108;
  undefined4 uStack_104;
  undefined4 uStack_100;
  undefined4 uStack_fc;
  undefined4 uStack_f8;
  undefined8 uStack_f4;
  undefined4 uStack_ec;
  undefined4 uStack_e8;
  float fStack_e4;
  undefined4 uStack_e0;
  undefined4 uStack_dc;
  undefined4 uStack_d8;
  undefined4 uStack_d4;
  undefined2 uStack_d0;
  undefined2 uStack_ce;
  undefined2 uStack_cc;
  undefined2 uStack_ca;
  undefined2 uStack_c8;
  undefined4 uStack_c6;
  undefined2 uStack_c2;
  longlong lStack_c0;
  undefined8 uStack_b8;
  undefined8 uStack_b0;
  undefined8 uStack_a8;
  undefined8 uStack_a0;
  undefined4 uStack_98;
  ulonglong local_88;
  
  local_88 = _DAT_143ac5f40 ^ (ulonglong)auStack_218;
  puStack_1b8 = (undefined2 *)FUN_142cee0e0(param_1 + 0x1d0,*(int *)(param_1 + 0x104) * 2);
  iVar23 = 0;
  if (0 < *(int *)(param_1 + 0x104)) {
    lVar16 = 0;
    uStack_1e8 = puStack_1b8;
    do {
      if (*(int *)(param_1 + 0xf4) == -1) {
        iVar25 = *(int *)(param_1 + 0xec);
        iVar12 = iVar25;
        if (iVar25 < 0) {
          iVar12 = iVar25 + 1;
        }
        puStack_1f8 = &DAT_142f7aa00;
        iVar25 = (iVar12 >> 1) + iVar25;
        if (iVar25 < 2) {
          iVar25 = 2;
        }
        puVar8 = (undefined4 *)func_0x000142cadee0(iVar25 * 0x50,0x10,&DAT_142f7aa00,0);
        FUN_142efe950(puVar8,0,(longlong)iVar25 * 0x50);
        iVar12 = *(int *)(param_1 + 0xec);
        if (puVar8 != puVar8 + (longlong)iVar12 * 0x14) {
          puVar14 = puVar8 + 8;
          puVar18 = *(undefined8 **)(param_1 + 0xe0);
          do {
            uVar10 = puVar18[1];
            *(undefined8 *)(puVar14 + -8) = *puVar18;
            *(undefined8 *)(puVar14 + -6) = uVar10;
            uVar10 = puVar18[3];
            *(undefined8 *)(puVar14 + -4) = puVar18[2];
            *(undefined8 *)(puVar14 + -2) = uVar10;
            uVar38 = *(undefined4 *)((longlong)puVar18 + 0x24);
            uVar6 = *(undefined4 *)(puVar18 + 5);
            uVar7 = *(undefined4 *)((longlong)puVar18 + 0x2c);
            *puVar14 = *(undefined4 *)(puVar18 + 4);
            puVar14[1] = uVar38;
            puVar14[2] = uVar6;
            puVar14[3] = uVar7;
            uVar10 = puVar18[7];
            *(undefined8 *)(puVar14 + 4) = puVar18[6];
            *(undefined8 *)(puVar14 + 6) = uVar10;
            puVar14[8] = *(undefined4 *)(puVar18 + 8);
            puVar14[9] = *(undefined4 *)((longlong)puVar18 + 0x44);
            puVar14[10] = *(undefined4 *)(puVar18 + 9);
            puVar14[10] = *(undefined4 *)(puVar18 + 9);
            puVar1 = puVar14 + 0xc;
            puVar14 = puVar14 + 0x14;
            puVar18 = puVar18 + 10;
          } while (puVar1 != puVar8 + (longlong)iVar12 * 0x14);
        }
        iVar12 = *(int *)(param_1 + 0xec);
        lVar13 = (longlong)iVar12;
        lVar21 = (longlong)iVar25 + -1;
        *(int *)(param_1 + 0xf4) = iVar12;
        if (lVar13 < lVar21) {
          piVar15 = puVar8 + lVar13 * 0x14 + 0x12;
          lVar13 = lVar21 - lVar13;
          do {
            iVar12 = iVar12 + 1;
            *piVar15 = iVar12;
            piVar15 = piVar15 + 0x14;
            lVar13 = lVar13 + -1;
          } while (lVar13 != 0);
        }
        puVar8[lVar21 * 0x14 + 0x12] = 0xffffffff;
        func_0x000142cadf00(*(undefined8 *)(param_1 + 0xe0));
        *(undefined4 **)(param_1 + 0xe0) = puVar8;
        *(int *)(param_1 + 0xec) = iVar25;
      }
      iVar12 = *(int *)(param_1 + 0xf4);
      lVar21 = (longlong)iVar12;
      *(undefined4 *)(param_1 + 0xf4) =
           *(undefined4 *)(*(longlong *)(param_1 + 0xe0) + 0x48 + lVar21 * 0x50);
      *(int *)(*(longlong *)(param_1 + 0xe0) + 0x48 + lVar21 * 0x50) = iVar12;
      *(int *)(param_1 + 0xe8) = *(int *)(param_1 + 0xe8) + 1;
      iVar25 = iVar12 + 1;
      if (iVar12 + 1 < *(int *)(param_1 + 0xf0)) {
        iVar25 = *(int *)(param_1 + 0xf0);
      }
      iVar23 = iVar23 + 1;
      *(int *)(param_1 + 0xf0) = iVar25;
      lVar17 = *(longlong *)(param_1 + 0xf8);
      lVar4 = *(longlong *)(param_1 + 0xe0);
      uVar10 = ((undefined8 *)(lVar16 + lVar17))[1];
      puVar18 = (undefined8 *)(lVar4 + lVar21 * 0x50);
      *puVar18 = *(undefined8 *)(lVar16 + lVar17);
      puVar18[1] = uVar10;
      puVar18 = (undefined8 *)(lVar16 + 0x10 + lVar17);
      uVar10 = puVar18[1];
      puVar2 = (undefined8 *)(lVar4 + 0x10 + lVar21 * 0x50);
      *puVar2 = *puVar18;
      puVar2[1] = uVar10;
      puVar8 = (undefined4 *)(lVar16 + 0x20 + lVar17);
      uVar38 = puVar8[1];
      uVar6 = puVar8[2];
      uVar7 = puVar8[3];
      puVar14 = (undefined4 *)(lVar4 + 0x20 + lVar21 * 0x50);
      *puVar14 = *puVar8;
      puVar14[1] = uVar38;
      puVar14[2] = uVar6;
      puVar14[3] = uVar7;
      puVar18 = (undefined8 *)(lVar16 + 0x30 + lVar17);
      uVar10 = puVar18[1];
      puVar2 = (undefined8 *)(lVar4 + 0x30 + lVar21 * 0x50);
      *puVar2 = *puVar18;
      puVar2[1] = uVar10;
      *(undefined4 *)(lVar4 + 0x40 + lVar21 * 0x50) = *(undefined4 *)(lVar16 + 0x40 + lVar17);
      *(undefined4 *)(lVar4 + 0x44 + lVar21 * 0x50) = *(undefined4 *)(lVar16 + 0x44 + lVar17);
      *(undefined4 *)(lVar4 + 0x48 + lVar21 * 0x50) = *(undefined4 *)(lVar16 + 0x48 + lVar17);
      lVar13 = lVar16 + 0x48;
      lVar16 = lVar16 + 0x50;
      *(undefined4 *)(lVar4 + 0x48 + lVar21 * 0x50) = *(undefined4 *)(lVar13 + lVar17);
      *(int *)(*(longlong *)(param_1 + 0xe0) + 0x48 + lVar21 * 0x50) = iVar12;
      *uStack_1e8 = (short)iVar12;
      uStack_1e8 = uStack_1e8 + 1;
    } while (iVar23 < *(int *)(param_1 + 0x104));
  }
  puVar24 = puStack_1b8;
  iVar23 = 0;
  if (0 < *(int *)(param_1 + 0x114)) {
    lVar16 = 0;
    do {
      lVar21 = *(longlong *)(param_1 + 0x108);
      iStack_18c = FUN_142136130((longlong *)(param_1 + 0xb0));
      lVar13 = *(longlong *)(param_1 + 0xb0);
      lVar17 = (longlong)iStack_18c * 0xb0;
      puStack_138 = (undefined8 *)(lVar13 + 0x20 + lVar17);
      *(undefined2 *)(lVar17 + 0x58 + lVar13) = 0;
      uVar10 = ((undefined8 *)(lVar16 + lVar21))[1];
      *(undefined8 *)(lVar17 + lVar13) = *(undefined8 *)(lVar16 + lVar21);
      ((undefined8 *)(lVar17 + lVar13))[1] = uVar10;
      puVar18 = (undefined8 *)(lVar16 + 0x10 + lVar21);
      uVar10 = puVar18[1];
      puVar2 = (undefined8 *)(lVar17 + 0x10 + lVar13);
      *puVar2 = *puVar18;
      puVar2[1] = uVar10;
      puVar18 = (undefined8 *)(lVar16 + 0x20 + lVar21);
      uVar10 = puVar18[1];
      *puStack_138 = *puVar18;
      puStack_138[1] = uVar10;
      puVar18 = (undefined8 *)(lVar16 + 0x30 + lVar21);
      uVar10 = puVar18[1];
      puStack_138[2] = *puVar18;
      puStack_138[3] = uVar10;
      puVar18 = (undefined8 *)(lVar16 + 0x40 + lVar21);
      uVar10 = puVar18[1];
      puStack_138[4] = *puVar18;
      puStack_138[5] = uVar10;
      *(undefined8 *)(lVar17 + 0x90 + lVar13) = *(undefined8 *)(lVar16 + 0x50 + lVar21);
      *(undefined4 *)(lVar17 + 0x98 + lVar13) = *(undefined4 *)(lVar16 + 0x58 + lVar21);
      *(undefined1 *)(lVar17 + 0x9c + lVar13) = *(undefined1 *)(lVar16 + 0x5c + lVar21);
      uVar9 = 0;
      *(undefined8 *)(lVar16 + 0x50 + lVar21) = 0;
      *(undefined4 *)(lVar16 + 0x58 + lVar21) = 0;
      *(undefined1 *)(lVar16 + 0x5c + lVar21) = 0;
      uVar19 = uVar9;
      if (0 < *(int *)(lVar17 + 0x98 + lVar13)) {
        do {
          lVar21 = *(longlong *)(lVar17 + 0x90 + lVar13);
          uVar20 = (int)uVar19 + 1;
          *(undefined2 *)(uVar9 + lVar21) = puVar24[*(ushort *)(uVar9 + lVar21)];
          uVar9 = uVar9 + 2;
          uVar19 = (ulonglong)uVar20;
        } while ((int)uVar20 < *(int *)(lVar17 + 0x98 + lVar13));
      }
      uStack_17c = *(undefined4 *)(param_1 + 0x40);
      uStack_1a8 = 0;
      uStack_150 = 0x20;
      if (*(char *)(param_1 + 0x78) != '\0') {
        uStack_150 = 0x100;
      }
      uStack_178 = *(undefined4 *)(param_1 + 0x44);
      uStack_188 = *(uint *)(param_1 + 0x48);
      uStack_184 = *(undefined8 *)(param_1 + 0x4c);
      uStack_154 = *(undefined4 *)(param_1 + 0x5c);
      uStack_158 = *(undefined4 *)(param_1 + 0x58);
      uStack_14e = *(undefined2 *)(param_1 + 10);
      uStack_1a0 = 0x42c80000;
      uStack_198 = CONCAT22(uStack_198._2_2_,1);
      uStack_194 = 0xffffffffffffffff;
      uStack_14c = 0;
      uStack_174 = 0x3f800000;
      uStack_16c = 0;
      uStack_168 = CONCAT44(*(float *)(param_1 + 0x3c) * 1000.0,0x3f800000);
      uStack_160 = 0x7f7fffff3dcccccd;
      uStack_148 = 0xffff0000;
      uStack_144 = 0x3000100;
      uStack_140 = 0x3f800000;
      uVar10 = ShapeAddToBody(*(undefined8 *)(param_1 + 0xa0),&uStack_1a8);
      *(undefined8 *)(lVar17 + 0x50 + lVar13) = uVar10;
      iVar23 = iVar23 + 1;
      lVar16 = lVar16 + 0x60;
    } while (iVar23 < *(int *)(param_1 + 0x114));
  }
  *(undefined4 *)(param_1 + 0x114) = 0;
  if (*(int *)(param_1 + 0x110) < 0) {
    *(undefined4 *)(param_1 + 0x110) = 0;
    func_0x000142cadf00(*(undefined8 *)(param_1 + 0x108));
    puStack_1f8 = &DAT_142f7aa00;
    uVar10 = func_0x000142cadee0(*(int *)(param_1 + 0x110) * 0x60,0x10,&DAT_142f7aa00,0);
    *(undefined8 *)(param_1 + 0x108) = uVar10;
  }
  iStack_1d8 = 0;
  if (0 < *(int *)(param_1 + 0x124)) {
    lStack_1b0 = 0;
    fVar37 = (float)uStack_1c0;
    uVar38 = uStack_1c0._4_4_;
    uVar10 = uStack_1c8;
    do {
      uVar9 = 0;
      puVar18 = (undefined8 *)(*(longlong *)(param_1 + 0x118) + lStack_1b0);
      if (0xfe < *(int *)(param_1 + 0x224)) {
                    // WARNING: Subroutine does not return
        FUN_142ced8f0(puVar18);
      }
      iVar23 = FUN_1421363a0(param_1 + 200);
      lVar16 = *(longlong *)(param_1 + 200);
      lVar21 = (longlong)iVar23 * 0xb0;
      uStack_1e8 = (undefined2 *)CONCAT44(uStack_1e8._4_4_,iVar23);
      *(undefined2 *)(lVar21 + 0x34 + lVar16) = 0;
      uVar11 = puVar18[1];
      *(undefined8 *)(lVar21 + lVar16) = *puVar18;
      ((undefined8 *)(lVar21 + lVar16))[1] = uVar11;
      uVar11 = puVar18[3];
      puVar2 = (undefined8 *)(lVar21 + 0x10 + lVar16);
      *puVar2 = puVar18[2];
      puVar2[1] = uVar11;
      *(undefined4 *)(lVar21 + 0x20 + lVar16) = *(undefined4 *)(puVar18 + 4);
      *(undefined1 *)(lVar21 + 0x24 + lVar16) = *(undefined1 *)((longlong)puVar18 + 0x24);
      *(undefined4 *)(lVar21 + 0x28 + lVar16) = *(undefined4 *)(puVar18 + 5);
      *(undefined4 *)(lVar21 + 0xa0 + lVar16) = *(undefined4 *)(puVar18 + 0x1e);
      *(undefined1 *)(lVar21 + 0xa4 + lVar16) = 0;
      uVar11 = puVar18[0x19];
      puVar2 = (undefined8 *)(lVar21 + 0x70 + lVar16);
      *puVar2 = puVar18[0x18];
      puVar2[1] = uVar11;
      *(undefined4 *)(lVar21 + 0x80 + lVar16) = *(undefined4 *)(puVar18 + 0x1a);
      *(undefined8 *)(lVar21 + 0x90 + lVar16) = puVar18[0x1c];
      *(undefined4 *)(lVar21 + 0x98 + lVar16) = *(undefined4 *)(puVar18 + 0x1d);
      *(undefined1 *)(lVar21 + 0x9c + lVar16) = *(undefined1 *)((longlong)puVar18 + 0xec);
      puVar18[0x1c] = 0;
      *(undefined4 *)(puVar18 + 0x1d) = 0;
      *(undefined1 *)((longlong)puVar18 + 0xec) = 0;
      uVar19 = uVar9;
      uVar22 = uVar9;
      if (0 < *(int *)(lVar21 + 0x98 + lVar16)) {
        do {
          lVar13 = *(longlong *)(lVar21 + 0x90 + lVar16);
          uVar20 = (int)uVar22 + 1;
          *(undefined2 *)(uVar19 + lVar13) = puVar24[*(ushort *)(uVar19 + lVar13)];
          uVar19 = uVar19 + 2;
          uVar22 = (ulonglong)uVar20;
        } while ((int)uVar20 < *(int *)(lVar21 + 0x98 + lVar16));
      }
      uStack_184 = 0;
      uStack_160 = *(undefined8 *)(param_1 + 0x88);
      uStack_17c = 0x3f800000;
      uStack_174 = 0x10101ffffffff;
      uStack_168 = 0;
      uStack_16c = CONCAT13((char)((uint)uStack_16c >> 0x18),0x10000);
      uStack_188 = uStack_188 & 0xffffff00;
      uStack_1a8 = puVar18[10];
      uStack_1a0 = puVar18[0xb];
      uStack_198 = *(undefined4 *)(puVar18 + 8);
      uStack_194 = *(undefined8 *)((longlong)puVar18 + 0x44);
      iStack_18c = *(int *)((longlong)puVar18 + 0x4c);
      uStack_178 = *(undefined4 *)(param_1 + 0x54);
      uVar11 = OwnerCreateBody(*(undefined2 *)(param_1 + 0x9c),&uStack_1a8);
      *(undefined8 *)(lVar21 + 0x2c + lVar16) = uVar11;
      if (0 < *(int *)(puVar18 + 7)) {
        uVar6 = (float)uStack_1e8;
        do {
          uStack_b8 = 0;
          uStack_b0 = 0;
          fStack_e4 = *(float *)(param_1 + 0x3c) * 1000.0;
          uStack_128 = 0;
          uStack_cc = 0;
          uStack_ec = 0;
          uStack_f8 = *(undefined4 *)(param_1 + 0x44);
          uStack_108 = *(undefined4 *)(param_1 + 0x48);
          uStack_a8 = 0;
          uStack_a0 = 0x3f80000000000000;
          uStack_fc = *(undefined4 *)(param_1 + 0x40);
          uStack_d0 = 0x100;
          uStack_ce = *(undefined2 *)(param_1 + 8);
          uStack_104 = *(undefined4 *)(param_1 + 0x4c);
          uStack_100 = *(undefined4 *)(param_1 + 0x50);
          uStack_ca = *(undefined2 *)(param_1 + 0xa8);
          uStack_d4 = *(undefined4 *)(param_1 + 0x5c);
          uStack_d8 = *(undefined4 *)(param_1 + 0x58);
          uStack_c8 = *(undefined2 *)(param_1 + 0xaa);
          uStack_114 = 0xffffffff;
          uStack_10c = 0xffffffff;
          lVar13 = (longlong)(int)uVar9 * 0x40;
          lStack_c0 = puVar18[6] + lVar13;
          uStack_120 = 0x42c80000;
          local_118 = 1;
          uStack_f4 = 0x3f800000;
          uStack_e8 = 0x3f800000;
          uStack_e0 = 0x3dcccccd;
          uStack_dc = 0x7f7fffff;
          uStack_c6 = 0x100ffff;
          uStack_c2 = 0x200;
          uStack_98 = 0x3f800000;
          uStack_110 = uVar6;
          ShapeAddToBody(*(undefined8 *)(lVar21 + 0x2c + lVar16),&uStack_128);
          FUN_142cd7b20(puVar18[6] + lVar13);
          uVar20 = (int)uVar9 + 1;
          uVar9 = (ulonglong)uVar20;
          puVar24 = puStack_1b8;
        } while ((int)uVar20 < *(int *)(puVar18 + 7));
      }
      func_0x000142cadf00(puVar18[6]);
      if (*(char *)(puVar18 + 0xc) != '\0') {
        uVar11 = func_0x000142cb3e00(*(undefined8 *)(lVar21 + 0x2c + lVar16));
        fVar26 = (float)uVar11 - *(float *)(puVar18 + 0xe);
        fVar28 = (float)((ulonglong)uVar11 >> 0x20) - *(float *)((longlong)puVar18 + 0x74);
        fVar29 = extraout_XMM0_Dd - *(float *)((longlong)puVar18 + 0x7c);
        fVar3 = *(float *)(puVar18 + 0x12);
        uStack_1c8 = puVar18[0x12];
        fVar36 = *(float *)(puVar18 + 0x13);
        uStack_1c0 = puVar18[0x13];
        uStack_1e8 = (undefined2 *)
                     CONCAT44((fVar26 * fVar36 -
                              fVar3 * (extraout_XMM0_Dc - *(float *)(puVar18 + 0xf))) +
                              *(float *)((longlong)puVar18 + 0x84),
                              ((extraout_XMM0_Dc - *(float *)(puVar18 + 0xf)) *
                               *(float *)((longlong)puVar18 + 0x94) - fVar36 * fVar28) +
                              *(float *)(puVar18 + 0x10));
        uStack_1e0 = CONCAT44((fVar29 * *(float *)((longlong)puVar18 + 0x9c) -
                              *(float *)((longlong)puVar18 + 0x9c) * fVar29) +
                              *(float *)((longlong)puVar18 + 0x8c),
                              (fVar28 * fVar3 - *(float *)((longlong)puVar18 + 0x94) * fVar26) +
                              *(float *)(puVar18 + 0x11));
        func_0x000142cb50e0(*(undefined8 *)(lVar21 + 0x2c + lVar16),&uStack_1e8,&uStack_1c8);
      }
      uStack_1e8 = (undefined2 *)puVar18[0x16];
      uStack_1e0 = puVar18[0x17] & 0xffffffff;
      if ((((float)uStack_1e8 != 0.0) ||
          (uStack_1e8._4_4_ = (float)((ulonglong)uStack_1e8 >> 0x20), uStack_1e8._4_4_ != 0.0)) ||
         (uStack_1e0._0_4_ = (float)puVar18[0x17], bVar5 = (float)uStack_1e0 != 0.0, bVar5)) {
        fVar36 = *(float *)(puVar18 + 8);
        fVar26 = *(float *)((longlong)puVar18 + 0x44);
        fVar28 = *(float *)(puVar18 + 9);
        fVar29 = *(float *)((longlong)puVar18 + 0x4c);
        fVar34 = 3.4028235e+38;
        uVar11 = puVar18[0x14];
        uStack_1c0 = 0;
        uStack_1c8._0_4_ = (float)uVar11;
        uStack_1c8._4_4_ = (float)((ulonglong)uVar11 >> 0x20);
        fVar3 = *(float *)((longlong)puVar18 + 0x4c);
        fVar30 = (fVar26 * 0.0 - uStack_1c8._4_4_ * fVar28) + fVar3 * (float)uStack_1c8;
        fVar31 = ((float)uStack_1c8 * fVar28 - fVar36 * 0.0) + fVar3 * uStack_1c8._4_4_;
        fVar32 = (uStack_1c8._4_4_ * fVar36 - (float)uStack_1c8 * fVar26) + fVar3 * 0.0;
        fVar33 = (fVar29 * 0.0 - fVar29 * 0.0) + fVar3 * 0.0;
        fVar3 = *(float *)((longlong)puVar18 + 0x5c);
        fVar35 = (fVar32 * fVar26 - fVar31 * fVar28) * 2.0 + (float)uStack_1c8 +
                 *(float *)(puVar18 + 10);
        fVar28 = (fVar30 * fVar28 - fVar32 * fVar36) * 2.0 + uStack_1c8._4_4_ +
                 *(float *)((longlong)puVar18 + 0x54);
        fVar36 = (fVar31 * fVar36 - fVar30 * fVar26) * 2.0 + 0.0 + *(float *)(puVar18 + 0xb);
        uStack_1c8 = uVar11;
        for (uVar11 = func_0x000142cb3e80(*(undefined8 *)(lVar21 + 0x2c + lVar16));
            (((short)((ulonglong)uVar11 >> 0x30) != -1 || ((int)uVar11 != -1)) ||
            ((short)((ulonglong)uVar11 >> 0x20) != 0)); uVar11 = func_0x000142cb46b0(uVar11)) {
          uStack_1c8 = CONCAT44(fVar28,fVar35);
          uStack_1c0 = CONCAT44((fVar33 * fVar29 - fVar33 * fVar29) * 2.0 + 0.0 + fVar3,fVar36);
          uVar27 = FUN_142cb9a50(uVar11,&uStack_1c8);
          fVar26 = fVar35 - (float)uVar27;
          fVar30 = fVar28 - (float)((ulonglong)uVar27 >> 0x20);
          fVar31 = fVar36 - extraout_XMM0_Dc_00;
          fVar26 = fVar30 * fVar30 + fVar26 * fVar26 + fVar31 * fVar31;
          if (fVar26 < fVar34) {
            fVar34 = fVar26;
            fVar37 = extraout_XMM0_Dc_00;
            uVar38 = extraout_XMM0_Dd_00;
            uVar10 = uVar27;
          }
        }
        fVar3 = *(float *)(param_1 + 0x40);
        uStack_1c0 = CONCAT44(uVar38,fVar37);
        uStack_1e8 = (undefined2 *)CONCAT44(fVar3 * uStack_1e8._4_4_,fVar3 * (float)uStack_1e8);
        uStack_1e0 = CONCAT44(fVar3 * uStack_1e0._4_4_,fVar3 * (float)uStack_1e0);
        uStack_1c8 = uVar10;
        FUN_142cb34f0(*(undefined8 *)(lVar21 + 0x2c + lVar16),&uStack_1e8,&uStack_1c8,1);
      }
      *(int *)(param_1 + 0x224) = *(int *)(param_1 + 0x224) + 1;
      iStack_1d8 = iStack_1d8 + 1;
      lStack_1b0 = lStack_1b0 + 0x100;
    } while (iStack_1d8 < *(int *)(param_1 + 0x124));
  }
  *(undefined4 *)(param_1 + 0x124) = 0;
  if (*(int *)(param_1 + 0x120) < 0) {
    *(undefined4 *)(param_1 + 0x120) = 0;
    func_0x000142cadf00(*(undefined8 *)(param_1 + 0x118));
    puStack_1f8 = &DAT_142f7aa00;
    uVar10 = func_0x000142cadee0(*(int *)(param_1 + 0x120) << 8,0x10,&DAT_142f7aa00,0);
    *(undefined8 *)(param_1 + 0x118) = uVar10;
  }
  *(undefined4 *)(param_1 + 0x104) = 0;
  if (*(int *)(param_1 + 0x100) < 0) {
    *(undefined4 *)(param_1 + 0x100) = 0;
    func_0x000142cadf00(*(undefined8 *)(param_1 + 0xf8));
    puStack_1f8 = &DAT_142f7aa00;
    uVar10 = func_0x000142cadee0(*(int *)(param_1 + 0x100) * 0x50,0x10,&DAT_142f7aa00,0);
    *(undefined8 *)(param_1 + 0xf8) = uVar10;
  }
  FUN_142cee300(param_1 + 0x1d0,puVar24);
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_88 ^ (ulonglong)auStack_218);
}

