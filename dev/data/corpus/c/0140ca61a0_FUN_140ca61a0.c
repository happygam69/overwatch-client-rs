
// WARNING: Control flow encountered bad instruction data
// WARNING: Instruction at (ram,0x000140ca6368) overlaps instruction at (ram,0x000140ca6367)
// 
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140ca61a0(longlong param_1,float param_2,float param_3,undefined8 param_4)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  char *pcVar4;
  ulonglong uVar5;
  ulonglong uVar6;
  ulonglong uVar7;
  undefined8 *puVar8;
  float *pfVar9;
  int iVar10;
  bool bVar11;
  bool bVar12;
  float fVar13;
  undefined8 uVar14;
  undefined8 extraout_XMM0_Qb;
  float fVar15;
  float fVar18;
  float fVar19;
  undefined1 auVar16 [16];
  undefined1 auVar17 [16];
  float fVar20;
  float fVar21;
  float fVar22;
  float fVar23;
  float fVar24;
  float fVar25;
  float fVar26;
  float in_XMM3_Dc;
  float in_XMM3_Dd;
  undefined1 auVar27 [16];
  undefined1 auVar28 [16];
  float in_XMM5_Da;
  float in_XMM5_Db;
  float in_XMM5_Dc;
  float in_XMM5_Dd;
  float unaff_XMM6_Da;
  float fVar29;
  undefined4 unaff_XMM6_Db;
  undefined4 unaff_XMM6_Dc;
  undefined4 unaff_XMM6_Dd;
  undefined4 unaff_XMM7_Da;
  undefined4 unaff_XMM7_Db;
  undefined4 unaff_XMM7_Dc;
  undefined4 unaff_XMM7_Dd;
  float fVar30;
  float fVar31;
  float fVar32;
  float unaff_XMM13_Da;
  undefined8 uStack_1c8;
  undefined *puStack_1c0;
  undefined1 auStack_1b8 [32];
  undefined2 auStack_198 [2];
  uint uStack_194;
  byte abStack_190 [8];
  float fStack_188;
  undefined4 uStack_184;
  undefined8 uStack_180;
  undefined4 uStack_178;
  undefined4 uStack_174;
  undefined8 uStack_170;
  ulonglong auStack_168 [2];
  undefined4 uStack_158;
  float fStack_154;
  undefined4 uStack_150;
  undefined4 uStack_14c;
  undefined8 uStack_148;
  undefined8 uStack_140;
  undefined1 uStack_138;
  undefined8 uStack_134;
  undefined4 uStack_12c;
  undefined4 uStack_128;
  undefined4 uStack_124;
  undefined2 uStack_120;
  undefined4 uStack_11e;
  undefined1 uStack_11a;
  undefined8 uStack_118;
  ulonglong uStack_110;
  undefined8 uStack_108;
  undefined8 uStack_100;
  undefined2 uStack_f8;
  undefined8 uStack_f4;
  undefined4 uStack_ec;
  undefined4 uStack_e8;
  undefined4 uStack_e4;
  undefined4 uStack_e0;
  undefined4 uStack_dc;
  undefined8 uStack_d8;
  undefined8 uStack_d0;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined4 local_b8;
  undefined4 uStack_b4;
  undefined2 uStack_b0;
  undefined2 uStack_ae;
  undefined2 uStack_ac;
  undefined2 uStack_aa;
  undefined4 uStack_a8;
  undefined2 uStack_a4;
  undefined1 uStack_a2;
  undefined1 uStack_a1;
  undefined4 uStack_98;
  float fStack_94;
  undefined4 uStack_90;
  undefined4 uStack_8c;
  float fStack_88;
  float fStack_84;
  undefined4 uStack_80;
  undefined4 uStack_7c;
  float fStack_78;
  ulonglong local_68;
  
  fVar22 = (float)((ulonglong)param_4 >> 0x20);
  fVar21 = (float)param_4;
  puVar8 = (undefined8 *)auStack_1b8;
  local_68 = _DAT_143ac5f40 ^ (ulonglong)auStack_1b8;
  if ((*(char *)(param_1 + 0x1a74) != '\0') || (*(longlong *)(param_1 + 0x1ad8) == 0))
  goto LAB_140ca65e0;
  puStack_1c0 = (undefined *)0x140ca61f6;
  FUN_140ca6e20();
  if ((param_2 < 0.05) || (param_3 < 0.0)) goto LAB_140ca65e0;
  uVar6 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
  uVar6 = (uVar6 >> 0x22 | uVar6 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar7 = uVar6 >> 0x2b | uVar6 << 0x15;
  puStack_1c0 = (undefined *)0x140ca6278;
  func_0x000142001f80(&fStack_188,&uStack_178,abStack_190,&uStack_194);
  uVar6 = *(ulonglong *)(uVar7 + 0x110 + (ulonglong)uStack_194 * 8);
  uVar5 = uVar6 & CONCAT44(uStack_174,uStack_178);
  pfVar9 = (float *)((uVar6 & CONCAT44(uStack_184,fStack_188)) >> (abStack_190[0] & 0x3f));
  uVar5 = uVar5 - (uVar5 >> 1 & 0x5555555555555555);
  uVar6 = (uVar5 >> 2 & 0x3333333333333333) + (uVar5 & 0x3333333333333333);
  uVar6 = *(ulonglong *)
           (*(longlong *)(uVar7 + 0x80) +
           ((((uVar6 >> 4) + uVar6 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)uStack_194 + 0x130 + uVar7)) * 8);
  bVar11 = false;
  auStack_168[0] =
       ((uVar6 >> 0x38 | uVar6 << 8) + 0x4d79452d486f9431 ^ *(ulonglong *)(_DAT_143b79598 + 0x198) ^
       0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^ (ulonglong)DAT_1438480f3;
  bVar12 = auStack_168[0] == 0;
  puStack_1c0 = (undefined *)0x140ca635b;
  pcVar4 = (char *)func_0x000140543440(auStack_168);
  if (bVar11 || bVar12) {
    if (bVar11 || (bool)(bVar12 & 1U)) {
      if (bVar11 || (bool)(bVar12 & 1U)) {
LAB_140ca6396_5:
        puStack_1c0 = &UNK_140ca63a7;
        uVar14 = func_0x000142cbcec0(*(undefined8 *)(param_1 + 0x1ad8));
        fVar21 = *(float *)(param_1 + 0x440) * 0.5 - *(float *)(param_1 + 0x448);
        *(float *)(param_1 + 0x1a70) = fVar21;
        puStack_1c0 = &UNK_140ca63db;
        func_0x00014202f800(*(undefined8 *)(param_1 + 0x240),auStack_198);
        fStack_154 = fVar21 + (float)((ulonglong)uVar14 >> 0x20);
        uStack_148 = 0;
        uStack_140 = 0x3f80000000000000;
        uStack_110 = (auStack_168[0] << 0x2b | auStack_168[0] >> 0x15) & (longlong)-(int)pfVar9;
        uStack_134 = 0;
        uStack_12c = 0x3f800000;
        uStack_128 = 0x3f800000;
        uStack_124 = 0xffffffff;
        uStack_11e = 1;
        uStack_118 = 0;
        uStack_11a = 1;
        uStack_138 = 1;
        uStack_120 = 0x100;
        puStack_1c0 = &UNK_140ca647d;
        uStack_158 = (int)uVar14;
        uStack_150 = (int)extraout_XMM0_Qb;
        uStack_14c = (int)((ulonglong)extraout_XMM0_Qb >> 0x20);
        uVar14 = FUN_142cc3d90(auStack_198[0],&uStack_158);
        *(undefined8 *)(param_1 + 0x1a68) = uVar14;
        if (param_3 <= 0.1) {
          uStack_d8 = 0x3f8000003f800000;
          uStack_d0 = 0;
          uStack_98 = 0;
          fVar21 = 0.0;
          uStack_90 = 0;
          uStack_8c = 0;
          uStack_108 = 0;
          uStack_100 = 0x42c80000;
          uStack_f8 = 1;
          uStack_f4 = 0xffffffffffffffff;
          uStack_ec = 0xffffffff;
          uStack_ac = 0;
          uStack_dc = 0x3f800000;
          uStack_c8 = 0x3f800000;
          uStack_c0 = 0x7f7fffff3dcccccd;
          local_b8 = 0x41200000;
          uStack_b4 = 0x3f333333;
          uStack_a8 = 0xffff0000;
          uStack_a4 = 0x100;
          uStack_a1 = 0;
          fStack_88 = param_2;
        }
        else {
          uStack_178 = 0;
          fVar21 = param_3 * -0.5;
          uStack_170 = 0;
          fStack_188 = 0.0;
          uStack_180 = 0;
          puStack_1c0 = (undefined *)0x140ca64d0;
          func_0x000140ca4120(&uStack_108);
          uVar14 = *(undefined8 *)(param_1 + 0x1a68);
          fStack_88 = fStack_188;
          uStack_80 = (undefined4)uStack_180;
          uStack_7c = uStack_180._4_4_;
          uStack_98 = uStack_178;
          uStack_90 = (undefined4)uStack_170;
          uStack_8c = uStack_170._4_4_;
          fStack_84 = param_3 * 0.5;
          fStack_78 = param_2;
        }
        uStack_ae = 0x1100;
        uStack_b0 = 0x2000;
        uStack_aa = 0x8d;
        uStack_a2 = _DAT_14414e45c != 2;
        uStack_e4 = 0xbf800000;
        uStack_e8 = 0;
        uStack_e0 = 0;
        puStack_1c0 = (undefined *)0x140ca65c8;
        fStack_94 = fVar21;
        FUN_142cb3940(uVar14,&uStack_108);
LAB_140ca65e0:
                    // WARNING: Subroutine does not return
        puStack_1c0 = (undefined *)0x140ca65ec;
        FUN_1426c3d40(local_68 ^ (ulonglong)auStack_1b8);
      }
      *pcVar4 = *pcVar4 + (char)pcVar4;
    }
    puStack_1c0 = (undefined *)0x140ca636c;
    func_0x000140ca94e2();
    puStack_1c0 = (undefined *)0xffffffffffffff80;
    puVar8 = &uStack_1c8;
    uStack_1c8 = 0xffffffffffffff91;
    param_1 = 0x42267741;
    func_0x000140ca7b6f();
  }
  else {
    if (bVar11 || bVar12) {
      *pcVar4 = *pcVar4 + (char)pcVar4;
      goto code_r0x000140ca6396;
    }
    if (!bVar11 && !bVar12) goto LAB_140ca6396_5;
    puStack_1c0 = (undefined *)0x140ca637b;
    func_0x000140ca7b6f();
  }
  pcVar4 = (char *)*puVar8;
  iVar10 = (int)param_1 + 0x1a;
  if (iVar10 != 0) {
    fVar13 = fVar21 * in_XMM5_Da + fVar22 * in_XMM5_Db + in_XMM3_Dc * in_XMM5_Dc;
    in_XMM5_Da = in_XMM5_Da - fVar13 * fVar21;
    in_XMM5_Db = in_XMM5_Db - fVar13 * fVar22;
    in_XMM5_Dc = in_XMM5_Dc - fVar13 * in_XMM3_Dc;
    in_XMM5_Dd = in_XMM5_Dd - fVar13 * in_XMM3_Dd;
    *(float *)(puVar8 + 9) = in_XMM5_Da;
    *(float *)((longlong)puVar8 + 0x4c) = in_XMM5_Db;
    *(float *)(puVar8 + 10) = in_XMM5_Dc;
    *(float *)((longlong)puVar8 + 0x54) = in_XMM5_Dd;
    auVar27._4_4_ = in_XMM5_Dc;
    auVar27._0_4_ = in_XMM5_Dc;
    auVar27._8_4_ = in_XMM5_Dc;
    auVar27._12_4_ = in_XMM5_Dc;
    auVar16._4_12_ = auVar27._4_12_;
    auVar16._0_4_ = in_XMM5_Dc * in_XMM5_Dc;
    fVar21 = in_XMM5_Db * in_XMM5_Db + in_XMM5_Da * in_XMM5_Da + auVar16._0_4_;
    if (1.17549435e-36 <= fVar21) {
      auVar2._4_4_ = fVar21;
      auVar2._0_4_ = fVar21;
      auVar2._8_4_ = fVar21;
      auVar2._12_4_ = fVar21;
      auVar27 = rsqrtps(auVar16,auVar2);
      fVar22 = auVar27._0_4_;
      fVar13 = auVar27._4_4_;
      fVar30 = auVar27._8_4_;
      fVar31 = auVar27._12_4_;
      fVar22 = (3.0 - fVar22 * fVar22 * fVar21) * fVar22 * 0.5;
      in_XMM5_Da = in_XMM5_Da * fVar22;
      in_XMM5_Db = in_XMM5_Db * (3.0 - fVar13 * fVar13 * fVar21) * fVar13 * 0.5;
      in_XMM5_Dc = in_XMM5_Dc * (3.0 - fVar30 * fVar30 * fVar21) * fVar30 * 0.5;
      in_XMM5_Dd = in_XMM5_Dd * (3.0 - fVar31 * fVar31 * fVar21) * fVar31 * 0.5;
      fVar21 = fVar21 * fVar22;
    }
    else {
      fVar21 = -1.0;
    }
    fVar22 = *(float *)(puVar8 + 0x1f);
    fVar13 = fVar22;
    if ((0.0 < fVar22) && (fVar13 = fVar21, fVar21 <= fVar22)) {
      fVar13 = fVar22;
    }
    in_XMM5_Da = fVar21 * in_XMM5_Da;
    in_XMM5_Db = fVar21 * in_XMM5_Db;
    in_XMM5_Dc = fVar21 * in_XMM5_Dc;
    in_XMM5_Dd = fVar21 * in_XMM5_Dd;
    fVar30 = fVar13 * *(float *)(puVar8 + 0xb) - in_XMM5_Da;
    fVar31 = fVar13 * *(float *)((longlong)puVar8 + 0x5c) - in_XMM5_Db;
    fVar32 = fVar13 * *(float *)(puVar8 + 0xc) - in_XMM5_Dc;
    fVar22 = fVar31 * fVar31 + fVar30 * fVar30 + fVar32 * fVar32;
    if (1.17549435e-36 < fVar22) {
      *(undefined4 *)(puVar8 + 0x19) = unaff_XMM7_Da;
      *(undefined4 *)((longlong)puVar8 + 0xcc) = unaff_XMM7_Db;
      *(undefined4 *)(puVar8 + 0x1a) = unaff_XMM7_Dc;
      *(undefined4 *)((longlong)puVar8 + 0xd4) = unaff_XMM7_Dd;
      auVar27 = rsqrtss(ZEXT416((uint)fVar22),ZEXT416((uint)fVar22));
      fVar29 = auVar27._0_4_;
      fVar22 = fVar22 * (3.0 - fVar22 * fVar29 * fVar29) * fVar29 * 0.5;
      if ((0.0 < fVar22) && (0.0 < fVar13)) {
        fVar29 = unaff_XMM6_Da * unaff_XMM13_Da;
        fVar22 = fVar29 / fVar22;
        auVar28._4_4_ = unaff_XMM6_Db;
        auVar28._0_4_ = fVar22;
        auVar28._8_4_ = unaff_XMM6_Dc;
        auVar28._12_4_ = unaff_XMM6_Dd;
        if (1.0 <= fVar22) {
          auVar28._0_4_ = 0x3f800000;
        }
        if (auVar28._0_4_ <= 0.0) {
          auVar3._12_4_ = 0;
          auVar3._0_12_ = auVar28._4_12_;
          auVar28 = auVar3 << 0x20;
        }
        fVar22 = auVar28._0_4_;
        fVar30 = fVar22 * fVar30 + in_XMM5_Da;
        fVar31 = fVar22 * fVar31 + in_XMM5_Db;
        fVar32 = fVar22 * fVar32 + in_XMM5_Dc;
        fVar22 = fVar22 * (fVar13 * *(float *)((longlong)puVar8 + 100) - in_XMM5_Dd) + in_XMM5_Dd;
        if ((1.1920929e-07 < fVar21) &&
           (0.0 < *(float *)((longlong)puVar8 + 0x5c) * in_XMM5_Db +
                  *(float *)(puVar8 + 0xb) * in_XMM5_Da + *(float *)(puVar8 + 0xc) * in_XMM5_Dc)) {
          fVar15 = fVar30 * fVar30;
          fVar18 = fVar31 * fVar31;
          auVar17._8_4_ = fVar32 * fVar32;
          auVar17._4_4_ = auVar17._8_4_;
          auVar17._0_4_ = auVar17._8_4_;
          auVar17._12_4_ = auVar17._8_4_;
          fVar23 = fVar18 + fVar15 + auVar17._8_4_;
          fVar24 = fVar18 + fVar15 + auVar17._8_4_;
          fVar25 = fVar18 + fVar15 + auVar17._8_4_;
          fVar26 = fVar18 + fVar15 + auVar17._8_4_;
          auVar1._4_4_ = fVar24;
          auVar1._0_4_ = fVar23;
          auVar1._8_4_ = fVar25;
          auVar1._12_4_ = fVar26;
          auVar27 = rsqrtps(auVar17,auVar1);
          fVar15 = auVar27._0_4_;
          fVar18 = auVar27._4_4_;
          fVar19 = auVar27._8_4_;
          fVar20 = auVar27._12_4_;
          if (fVar13 - fVar21 <= fVar29) {
            fVar29 = fVar13 - fVar21;
          }
          fVar29 = fVar29 + fVar21;
          fVar30 = fVar30 * (3.0 - fVar15 * fVar15 * fVar23) * fVar15 * 0.5 * fVar29;
          fVar31 = fVar31 * (3.0 - fVar18 * fVar18 * fVar24) * fVar18 * 0.5 * fVar29;
          fVar32 = fVar32 * (3.0 - fVar19 * fVar19 * fVar25) * fVar19 * 0.5 * fVar29;
          fVar22 = fVar22 * (3.0 - fVar20 * fVar20 * fVar26) * fVar20 * 0.5 * fVar29;
        }
        *(float *)(puVar8 + 5) = fVar30 - in_XMM5_Da;
        *(float *)((longlong)puVar8 + 0x2c) = fVar31 - in_XMM5_Db;
        *(float *)(puVar8 + 6) = fVar32 - in_XMM5_Dc;
        *(float *)((longlong)puVar8 + 0x34) = fVar22 - in_XMM5_Dd;
        *puVar8 = 0x140cb4533;
        FUN_140c9f300(iVar10,puVar8 + 7);
        fVar21 = pfVar9[1];
        fVar22 = pfVar9[2];
        *(float *)(puVar8 + 7) = *(float *)(puVar8 + 7) + (fVar30 - in_XMM5_Da) * *pfVar9;
        *(float *)((longlong)puVar8 + 0x3c) =
             *(float *)((longlong)puVar8 + 0x3c) + *(float *)((longlong)puVar8 + 0x2c) * fVar21;
        *(float *)(puVar8 + 8) = *(float *)(puVar8 + 8) + *(float *)(puVar8 + 6) * fVar22;
        *(float *)((longlong)puVar8 + 0x44) =
             *(float *)((longlong)puVar8 + 0x44) + *(float *)((longlong)puVar8 + 0x34);
        *puVar8 = &LAB_140cb4584;
        FUN_140ca2740(iVar10,puVar8 + 7);
      }
    }
    return;
  }
code_r0x000140ca6396:
  *(uint *)(pcVar4 + 0x48aab874) = *(uint *)(pcVar4 + 0x48aab874) ^ 0xffffff8b;
                    // WARNING: Bad instruction - Truncating control flow here
  halt_baddata();
}

