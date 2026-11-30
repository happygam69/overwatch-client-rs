// FUN_14209dbc0 undefined FUN_14209dbc0(void)
// size 37
// callers: []
// callees: []


// WARNING: Instruction at (ram,0x00014209fb3b) overlaps instruction at (ram,0x00014209fb3a)
// 
// WARNING: Removing unreachable block (ram,0x00014209dc7e)
// WARNING: Removing unreachable block (ram,0x00014209dc8e)
// WARNING: Removing unreachable block (ram,0x00014209dc91)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_14209dbc0(int *param_1,longlong param_2,longlong param_3)

{
  float *pfVar1;
  undefined1 auVar2 [16];
  short sVar3;
  int iVar4;
  undefined4 uVar5;
  longlong lVar6;
  longlong lVar7;
  undefined8 uVar8;
  float fVar9;
  float fVar10;
  undefined2 *puVar11;
  char cVar12;
  uint uVar13;
  undefined4 uVar14;
  longlong lVar15;
  char *pcVar16;
  ulonglong uVar17;
  ulonglong uVar18;
  uint *puVar19;
  ulonglong *puVar20;
  uint *puVar21;
  ulonglong uVar22;
  longlong lVar23;
  int iVar24;
  ulonglong uVar25;
  undefined2 **ppuVar26;
  undefined2 **ppuVar27;
  undefined2 *puVar28;
  longlong in_R10;
  ulonglong uVar29;
  undefined2 uVar30;
  longlong lVar31;
  bool bVar32;
  undefined4 uVar33;
  undefined4 uVar34;
  float fVar35;
  float fVar36;
  float fVar37;
  float fVar38;
  float fVar39;
  float fVar40;
  float fVar41;
  float fVar42;
  undefined1 in_XMM2 [16];
  undefined1 auVar43 [16];
  float fVar44;
  float fVar45;
  float fVar46;
  float fVar47;
  float in_XMM4_Da;
  float in_XMM4_Db;
  float fVar48;
  float in_XMM4_Dc;
  float fVar49;
  float in_XMM4_Dd;
  float fVar50;
  float fVar51;
  float fVar52;
  float unaff_XMM11_Da;
  float fVar53;
  float fVar54;
  float fVar55;
  float fVar56;
  float fVar57;
  float fVar58;
  float unaff_XMM12_Da;
  float unaff_XMM12_Db;
  float unaff_XMM12_Dc;
  float unaff_XMM12_Dd;
  float unaff_XMM13_Da;
  float unaff_XMM13_Db;
  float unaff_XMM13_Dc;
  float unaff_XMM13_Dd;
  float unaff_XMM14_Da;
  float unaff_XMM14_Db;
  float unaff_XMM14_Dc;
  float unaff_XMM14_Dd;
  float unaff_XMM15_Da;
  uint auStackX_8 [2];
  byte abStackX_20 [8];
  undefined2 *puStack_f8;
  undefined1 auStack_f0 [32];
  undefined2 uStack_d0;
  ulonglong uStack_b8;
  longlong lStack_b0;
  ulonglong uStack_a8;
  undefined4 uStack_a0;
  undefined4 uStack_9c;
  undefined8 uStack_98;
  longlong lStack_90;
  float fStack_80;
  undefined2 local_5f [19];
  
  puVar28 = local_5f;
  ppuVar27 = &puStack_f8;
  ppuVar26 = &puStack_f8;
  if (*param_1 == -1) {
    return;
  }
  if (*(char *)(param_2 + 8) != '\0') {
                    // WARNING: Subroutine does not return
    FUN_1407a2610(param_2 + 0xc);
  }
  uVar17 = (*(ulonglong *)(param_2 + 0x18) ^ 0x73cc01350b9bc072) + 0x704e4dbd364c5bd3;
  uVar29 = 0;
  uVar18 = uVar17 >> 0x26 | uVar17 * 0x4000000;
  lVar15 = (ulonglong)(param_1[4] & 0xfff) * 0x10;
  iVar24 = *(int *)(lVar15 + 0x18317a531d116c14 + uVar18);
  uVar17 = uVar29;
  if (iVar24 != 0) {
    puVar19 = *(uint **)(lVar15 + 0x18317a531d116c0c + uVar18);
    puVar21 = puVar19 + (ulonglong)(iVar24 - 1) * 4;
    for (; puVar19 <= puVar21; puVar19 = puVar19 + 4) {
      if (*puVar19 == param_1[4]) {
        uVar17 = *(ulonglong *)(puVar19 + 2);
        break;
      }
    }
  }
  if (uVar17 == 0) {
    return;
  }
  func_0x000142063ad0(&uStack_a8,&uStack_a0,abStackX_20,auStackX_8);
  lVar15 = 0x3333333333333333;
  uVar30 = 0x5555;
  uVar18 = *(ulonglong *)(uVar17 + 0x110 + (ulonglong)auStackX_8[0] * 8);
  uVar22 = uVar18 & CONCAT44(uStack_9c,uStack_a0);
  uVar25 = (uVar18 & uStack_a8) >> (abStackX_20[0] & 0x3f);
  iVar24 = (int)uVar25;
  uVar22 = uVar22 - (uVar22 >> 1 & 0x5555555555555555);
  uVar18 = (uVar22 >> 2 & 0x3333333333333333) + (uVar22 & 0x3333333333333333);
  uVar18 = *(ulonglong *)
            (*(longlong *)(uVar17 + 0x80) +
            ((((uVar18 >> 4) + uVar18 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)((ulonglong)auStackX_8[0] + 0x130 + uVar17)) * 8);
  puVar20 = &uStack_b8;
  uStack_b8 = ((uVar18 >> 0x38 | uVar18 << 8) + 0x4d79452d486f9431 ^
               *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
              (ulonglong)DAT_1438480f3;
  bVar32 = (longlong)uStack_b8 < 0;
  pcVar16 = (char *)func_0x000140543440();
  puVar11 = puStack_f8;
  if (bVar32) {
    if (bVar32) goto LAB_14209dddb;
    cVar12 = (char)uVar25;
    ppuVar26 = (undefined2 **)auStack_f0;
    puStack_f8 = (undefined2 *)0x14209ddb1;
    uVar13 = func_0x0001420b283e();
    param_1 = (int *)(ulonglong)((int)param_1 + 0xbdb8746a);
    uVar25 = CONCAT71((int7)(uVar25 >> 8),cVar12 + 'f');
    puVar28 = puVar11;
    if (-0x22 < (char)(cVar12 + 'E')) {
      uVar18 = (ulonglong)uVar13;
      *(undefined1 *)(puVar11 + 0x781bae4) = *(undefined1 *)(puVar11 + 0x781bae4);
      puVar19 = (uint *)((longlong)(param_1 + 10) + (longlong)puVar20);
      *puVar19 = *puVar19 << 0x18 | *puVar19 >> 8;
LAB_14209fb46:
      uVar14 = *(undefined4 *)(puVar11 + 0x42);
      uVar33 = *(undefined4 *)(puVar11 + 0x44);
      uVar34 = *(undefined4 *)(puVar11 + 0x46);
      fVar55 = unaff_XMM11_Da * unaff_XMM15_Da;
      *(float *)(puVar11 + 0x40) = fVar55;
      *(undefined4 *)(puVar11 + 0x42) = uVar14;
      *(undefined4 *)(puVar11 + 0x44) = uVar33;
      *(undefined4 *)(puVar11 + 0x46) = uVar34;
      do {
        *(float *)(puVar11 + 0xd0) = fVar55;
        *(undefined4 *)(puVar11 + 0xd2) = uVar14;
        *(undefined4 *)(puVar11 + 0xd4) = uVar33;
        *(undefined4 *)(puVar11 + 0xd6) = uVar34;
        uVar14 = *(undefined4 *)(puVar11 + 0xd0);
        *(undefined4 *)(puVar11 + 0xc0) = uVar14;
        *(undefined4 *)(puVar11 + 0xc2) = uVar14;
        *(undefined4 *)(puVar11 + 0xc4) = uVar14;
        *(undefined4 *)(puVar11 + 0xc6) = uVar14;
        *(float *)(puVar11 + 0x48) = unaff_XMM13_Da;
        *(float *)(puVar11 + 0x4a) = unaff_XMM13_Db;
        *(float *)(puVar11 + 0x4c) = unaff_XMM13_Dc;
        *(float *)(puVar11 + 0x4e) = unaff_XMM13_Dd;
        *(float *)(puVar11 + 0x50) = in_XMM4_Da;
        *(float *)(puVar11 + 0x52) = in_XMM4_Db;
        *(float *)(puVar11 + 0x54) = in_XMM4_Dc;
        *(float *)(puVar11 + 0x56) = in_XMM4_Dd;
        uStack_a0 = 2;
        uStack_d0 = 0xffff;
        puStack_f8 = (undefined2 *)0x14209fbb1;
        cVar12 = FUN_142caf6c0(in_R10,puVar11 + 0x48,&uStack_a0);
        lVar31 = lVar15;
        lVar15 = param_3;
LAB_14209fbb1:
        if (cVar12 != '\0') {
          *(undefined8 *)(puVar11 + -0xc) = uStack_98;
          *puVar11 = (short)uVar18;
          puVar11[1] = (short)uVar29;
          puVar11[2] = uVar30;
          uVar8 = *(undefined8 *)(*(longlong *)(puVar11 + -0x40) + 0x480);
          *(longlong *)(puVar11 + -8) = lVar31;
          *(longlong *)(puVar11 + -4) = lVar15;
          puStack_f8 = (undefined2 *)0x14209fbe6;
          cVar12 = (**(code **)(puVar11 + -0x3c))(puVar11 + -0x38,uVar8);
          if (cVar12 == '\0') goto LAB_14209fc2d;
        }
        uVar13 = (int)param_1 + 1;
        param_1 = (int *)(ulonglong)uVar13;
        lStack_b0 = lStack_b0 + 0x40;
        if (*(int *)(uVar17 + 0x38) <= (int)uVar13) {
LAB_14209fc2d:
                    // WARNING: Subroutine does not return
          puStack_f8 = (undefined2 *)0x14209fc3c;
          FUN_1426c3d40(*(ulonglong *)(puVar11 + 0xd8) ^ (ulonglong)auStack_f0);
        }
        lVar15 = 0;
        fVar55 = *(float *)(puVar11 + 8);
        fVar51 = *(float *)(puVar11 + 0x10);
        uVar29 = 1;
        uStack_98 = 0;
        iVar24 = *(int *)(uVar17 + 0x28);
        uVar30 = 0;
        if ((int)uVar13 < iVar24) {
          lVar31 = *(longlong *)(uVar17 + 8) + lStack_b0;
          uVar18 = (ulonglong)*(short *)(lVar31 + 0x30);
          uStack_98 = *(undefined8 *)(lVar31 + 0x28);
          uVar29 = (ulonglong)*(ushort *)(lVar31 + 0x32);
          uVar30 = *(undefined2 *)(lVar31 + 0x34);
          if (*(short *)(lVar31 + 0x30) == -1) {
            fVar54 = *(float *)(puVar11 + 0x28);
            uVar14 = *(undefined4 *)(puVar11 + 0x2a);
            uVar33 = *(undefined4 *)(puVar11 + 0x2c);
            uVar34 = *(undefined4 *)(puVar11 + 0x2e);
            *(float *)(puVar11 + 0x48) = unaff_XMM12_Da;
            *(float *)(puVar11 + 0x4a) = unaff_XMM12_Db;
            *(float *)(puVar11 + 0x4c) = unaff_XMM12_Dc;
            *(float *)(puVar11 + 0x4e) = unaff_XMM12_Dd;
            *(float *)(puVar11 + 0x50) = unaff_XMM14_Da;
            *(float *)(puVar11 + 0x52) = unaff_XMM14_Db;
            *(float *)(puVar11 + 0x54) = unaff_XMM14_Dc;
            *(float *)(puVar11 + 0x56) = unaff_XMM14_Dd;
          }
          else {
            *(undefined4 *)(puVar11 + 0xd2) = 0xffffffff;
            lVar6 = *(longlong *)(lStack_90 + 0x20);
            auVar2 = *(undefined1 (*) [16])(lVar6 + uVar18 * 0x30);
            fVar49 = auVar2._0_4_;
            fVar9 = auVar2._4_4_;
            fVar48 = auVar2._8_4_;
            fVar10 = auVar2._12_4_;
            auVar43 = rcpps(in_XMM2,*(undefined1 (*) [16])(lVar6 + 0x10 + uVar18 * 0x30));
            pfVar1 = (float *)(lVar6 + 0x20 + uVar18 * 0x30);
            fVar50 = unaff_XMM12_Da - *pfVar1;
            fVar51 = fVar51 - pfVar1[1];
            fVar55 = fVar55 - pfVar1[2];
            fVar52 = fStack_80 - pfVar1[3];
            pfVar1 = (float *)(lVar6 + 0x10 + uVar18 * 0x30);
            fVar53 = (2.0 - auVar43._0_4_ * *pfVar1) * auVar43._0_4_;
            fVar56 = (2.0 - auVar43._4_4_ * pfVar1[1]) * auVar43._4_4_;
            fVar57 = (2.0 - auVar43._8_4_ * pfVar1[2]) * auVar43._8_4_;
            fVar58 = (2.0 - auVar43._12_4_ * pfVar1[3]) * auVar43._12_4_;
            fVar35 = (fVar51 * fVar48 - fVar55 * fVar9) + fVar10 * fVar50;
            fVar37 = (fVar55 * fVar49 - fVar50 * fVar48) + fVar10 * fVar51;
            fVar39 = (fVar50 * fVar9 - fVar51 * fVar49) + fVar10 * fVar55;
            fVar41 = (fVar52 * fVar10 - fVar52 * fVar10) + fVar10 * fVar52;
            pfVar1 = (float *)(lVar6 + 0x20 + uVar18 * 0x30);
            fVar44 = unaff_XMM14_Da - *pfVar1;
            fVar45 = unaff_XMM14_Db - pfVar1[1];
            fVar46 = unaff_XMM14_Dc - pfVar1[2];
            fVar47 = unaff_XMM14_Dd - pfVar1[3];
            in_XMM2._0_8_ = auVar2._4_8_;
            in_XMM2._8_4_ = fVar49;
            in_XMM2._12_4_ = fVar10;
            fVar36 = (fVar45 * fVar48 - fVar46 * fVar9) + fVar44 * fVar10;
            fVar38 = (fVar46 * fVar49 - fVar44 * fVar48) + fVar45 * fVar10;
            fVar40 = (fVar44 * fVar9 - fVar45 * fVar49) + fVar46 * fVar10;
            fVar42 = (fVar47 * fVar10 - fVar47 * fVar10) + fVar47 * fVar10;
            fVar54 = fVar53;
            if ((fVar57 < fVar53 || fVar56 < fVar53) &&
               (fVar54 = fVar56, fVar57 < fVar56 || fVar53 < fVar56)) {
              fVar54 = fVar57;
            }
            uVar14 = *(undefined4 *)(puVar11 + 0xd2);
            uVar33 = *(undefined4 *)(puVar11 + 0xd4);
            uVar34 = *(undefined4 *)(puVar11 + 0xd6);
            fVar54 = fVar54 * unaff_XMM15_Da;
            *(float *)(puVar11 + 0x48) =
                 ((fVar37 * fVar48 - fVar39 * fVar9) * 2.0 + fVar50) * fVar53;
            *(float *)(puVar11 + 0x4a) =
                 ((fVar39 * fVar49 - fVar35 * fVar48) * 2.0 + fVar51) * fVar56;
            *(float *)(puVar11 + 0x4c) =
                 ((fVar35 * fVar9 - fVar37 * fVar49) * 2.0 + fVar55) * fVar57;
            *(float *)(puVar11 + 0x4e) =
                 ((fVar41 * fVar10 - fVar41 * fVar10) * 2.0 + fVar52) * fVar58;
            *(float *)(puVar11 + 0x50) =
                 ((fVar38 * fVar48 - fVar40 * fVar9) * 2.0 + fVar44) * fVar53;
            *(float *)(puVar11 + 0x52) =
                 ((fVar40 * fVar49 - fVar36 * fVar48) * 2.0 + fVar45) * fVar56;
            *(float *)(puVar11 + 0x54) =
                 ((fVar36 * fVar9 - fVar38 * fVar49) * 2.0 + fVar46) * fVar57;
            *(float *)(puVar11 + 0x56) =
                 ((fVar42 * fVar10 - fVar42 * fVar10) * 2.0 + fVar47) * fVar58;
            *(float *)(puVar11 + 0xd0) = fVar54;
            *(undefined4 *)(puVar11 + 0xd2) = uVar14;
            *(undefined4 *)(puVar11 + 0xd4) = uVar33;
            *(undefined4 *)(puVar11 + 0xd6) = uVar34;
          }
          *(float *)(puVar11 + 0x58) = fVar54;
          *(undefined4 *)(puVar11 + 0x5a) = uVar14;
          *(undefined4 *)(puVar11 + 0x5c) = uVar33;
          *(undefined4 *)(puVar11 + 0x5e) = uVar34;
          puStack_f8 = (undefined2 *)0x14209f41e;
          cVar12 = FUN_142cca320(puVar11 + 0x48,lVar31);
          goto LAB_14209fbb1;
        }
        iVar4 = *(int *)(uVar17 + 0x2c);
        lVar31 = lVar15;
        if ((int)uVar13 < iVar24 + iVar4) {
          lVar15 = (longlong)(int)(uVar13 - iVar24) * 0x50 + *(longlong *)(uVar17 + 0x10);
          uVar18 = (ulonglong)*(short *)(lVar15 + 0x40);
          uStack_98 = *(undefined8 *)(lVar15 + 0x38);
          uVar29 = (ulonglong)*(ushort *)(lVar15 + 0x42);
          uVar30 = *(undefined2 *)(lVar15 + 0x44);
          if (*(short *)(lVar15 + 0x40) == -1) {
            fVar54 = *(float *)(puVar11 + 0x28);
            uVar14 = *(undefined4 *)(puVar11 + 0x2a);
            uVar33 = *(undefined4 *)(puVar11 + 0x2c);
            uVar34 = *(undefined4 *)(puVar11 + 0x2e);
            *(float *)(puVar11 + 0x48) = unaff_XMM12_Da;
            *(float *)(puVar11 + 0x4a) = unaff_XMM12_Db;
            *(float *)(puVar11 + 0x4c) = unaff_XMM12_Dc;
            *(float *)(puVar11 + 0x4e) = unaff_XMM12_Dd;
            *(float *)(puVar11 + 0x50) = unaff_XMM14_Da;
            *(float *)(puVar11 + 0x52) = unaff_XMM14_Db;
            *(float *)(puVar11 + 0x54) = unaff_XMM14_Dc;
            *(float *)(puVar11 + 0x56) = unaff_XMM14_Dd;
          }
          else {
            *(undefined4 *)(puVar11 + 0xd2) = 0xffffffff;
            lVar6 = *(longlong *)(lStack_90 + 0x20);
            auVar2 = *(undefined1 (*) [16])(lVar6 + uVar18 * 0x30);
            fVar49 = auVar2._0_4_;
            fVar9 = auVar2._4_4_;
            fVar48 = auVar2._8_4_;
            fVar10 = auVar2._12_4_;
            auVar43 = rcpps(in_XMM2,*(undefined1 (*) [16])(lVar6 + 0x10 + uVar18 * 0x30));
            pfVar1 = (float *)(lVar6 + 0x20 + uVar18 * 0x30);
            fVar50 = unaff_XMM12_Da - *pfVar1;
            fVar51 = fVar51 - pfVar1[1];
            fVar55 = fVar55 - pfVar1[2];
            fVar52 = fStack_80 - pfVar1[3];
            pfVar1 = (float *)(lVar6 + 0x10 + uVar18 * 0x30);
            fVar53 = (2.0 - auVar43._0_4_ * *pfVar1) * auVar43._0_4_;
            fVar56 = (2.0 - auVar43._4_4_ * pfVar1[1]) * auVar43._4_4_;
            fVar57 = (2.0 - auVar43._8_4_ * pfVar1[2]) * auVar43._8_4_;
            fVar58 = (2.0 - auVar43._12_4_ * pfVar1[3]) * auVar43._12_4_;
            fVar35 = (fVar51 * fVar48 - fVar55 * fVar9) + fVar50 * fVar10;
            fVar37 = (fVar55 * fVar49 - fVar50 * fVar48) + fVar51 * fVar10;
            fVar39 = (fVar50 * fVar9 - fVar51 * fVar49) + fVar55 * fVar10;
            fVar41 = (fVar52 * fVar10 - fVar52 * fVar10) + fVar52 * fVar10;
            pfVar1 = (float *)(lVar6 + 0x20 + uVar18 * 0x30);
            fVar44 = unaff_XMM14_Da - *pfVar1;
            fVar45 = unaff_XMM14_Db - pfVar1[1];
            fVar46 = unaff_XMM14_Dc - pfVar1[2];
            fVar47 = unaff_XMM14_Dd - pfVar1[3];
            in_XMM2._0_8_ = auVar2._4_8_;
            in_XMM2._8_4_ = fVar49;
            in_XMM2._12_4_ = fVar10;
            fVar36 = (fVar45 * fVar48 - fVar46 * fVar9) + fVar44 * fVar10;
            fVar38 = (fVar46 * fVar49 - fVar44 * fVar48) + fVar45 * fVar10;
            fVar40 = (fVar44 * fVar9 - fVar45 * fVar49) + fVar46 * fVar10;
            fVar42 = (fVar47 * fVar10 - fVar47 * fVar10) + fVar47 * fVar10;
            fVar54 = fVar53;
            if ((fVar57 < fVar53 || fVar56 < fVar53) &&
               (fVar54 = fVar56, fVar57 < fVar56 || fVar53 < fVar56)) {
              fVar54 = fVar57;
            }
            uVar14 = *(undefined4 *)(puVar11 + 0xd2);
            uVar33 = *(undefined4 *)(puVar11 + 0xd4);
            uVar34 = *(undefined4 *)(puVar11 + 0xd6);
            fVar54 = fVar54 * unaff_XMM15_Da;
            *(float *)(puVar11 + 0x48) =
                 ((fVar37 * fVar48 - fVar39 * fVar9) * 2.0 + fVar50) * fVar53;
            *(float *)(puVar11 + 0x4a) =
                 ((fVar39 * fVar49 - fVar35 * fVar48) * 2.0 + fVar51) * fVar56;
            *(float *)(puVar11 + 0x4c) =
                 ((fVar35 * fVar9 - fVar37 * fVar49) * 2.0 + fVar55) * fVar57;
            *(float *)(puVar11 + 0x4e) =
                 ((fVar41 * fVar10 - fVar41 * fVar10) * 2.0 + fVar52) * fVar58;
            *(float *)(puVar11 + 0x50) =
                 ((fVar38 * fVar48 - fVar40 * fVar9) * 2.0 + fVar44) * fVar53;
            *(float *)(puVar11 + 0x52) =
                 ((fVar40 * fVar49 - fVar36 * fVar48) * 2.0 + fVar45) * fVar56;
            *(float *)(puVar11 + 0x54) =
                 ((fVar36 * fVar9 - fVar38 * fVar49) * 2.0 + fVar46) * fVar57;
            *(float *)(puVar11 + 0x56) =
                 ((fVar42 * fVar10 - fVar42 * fVar10) * 2.0 + fVar47) * fVar58;
            *(float *)(puVar11 + 0xd0) = fVar54;
            *(undefined4 *)(puVar11 + 0xd2) = uVar14;
            *(undefined4 *)(puVar11 + 0xd4) = uVar33;
            *(undefined4 *)(puVar11 + 0xd6) = uVar34;
          }
          *(float *)(puVar11 + 0x58) = fVar54;
          *(undefined4 *)(puVar11 + 0x5a) = uVar14;
          *(undefined4 *)(puVar11 + 0x5c) = uVar33;
          *(undefined4 *)(puVar11 + 0x5e) = uVar34;
          puStack_f8 = (undefined2 *)0x14209f66c;
          cVar12 = FUN_142cc9ff0(lVar15,puVar11 + 0x48);
          goto LAB_14209fbb1;
        }
        if ((int)uVar13 < *(int *)(uVar17 + 0x30) + iVar24 + iVar4) {
          lVar6 = *(longlong *)(uVar17 + 0x18);
          lVar23 = (longlong)(int)((uVar13 - iVar24) - iVar4) * 0x70;
          sVar3 = *(short *)(lVar23 + 0x60 + lVar6);
          uVar18 = (ulonglong)sVar3;
          uStack_98 = *(undefined8 *)(lVar23 + 0x58 + lVar6);
          uVar29 = (ulonglong)*(ushort *)(lVar23 + 0x62 + lVar6);
          uVar30 = *(undefined2 *)(lVar23 + 100 + lVar6);
          if (sVar3 == -1) {
            fVar55 = *(float *)(puVar11 + 0x28);
            uVar14 = *(undefined4 *)(puVar11 + 0x2a);
            uVar33 = *(undefined4 *)(puVar11 + 0x2c);
            uVar34 = *(undefined4 *)(puVar11 + 0x2e);
            fVar51 = unaff_XMM14_Da;
            fVar48 = unaff_XMM14_Db;
            fVar49 = unaff_XMM14_Dc;
            fVar54 = unaff_XMM14_Dd;
            fVar35 = unaff_XMM12_Da;
            fVar36 = unaff_XMM12_Db;
            fVar37 = unaff_XMM12_Dc;
            fVar38 = unaff_XMM12_Dd;
          }
          else {
            *(undefined4 *)(puVar11 + 0x5a) = 0xffffffff;
            lVar7 = *(longlong *)(lStack_90 + 0x20);
            auVar2 = *(undefined1 (*) [16])(lVar7 + uVar18 * 0x30);
            fVar49 = auVar2._0_4_;
            fVar9 = auVar2._4_4_;
            fVar48 = auVar2._8_4_;
            fVar10 = auVar2._12_4_;
            auVar43 = rcpps(in_XMM2,*(undefined1 (*) [16])(lVar7 + 0x10 + uVar18 * 0x30));
            pfVar1 = (float *)(lVar7 + 0x20 + uVar18 * 0x30);
            fVar35 = unaff_XMM12_Da - *pfVar1;
            fVar51 = fVar51 - pfVar1[1];
            fVar55 = fVar55 - pfVar1[2];
            fVar52 = fStack_80 - pfVar1[3];
            pfVar1 = (float *)(lVar7 + 0x10 + uVar18 * 0x30);
            fVar53 = (2.0 - auVar43._0_4_ * *pfVar1) * auVar43._0_4_;
            fVar56 = (2.0 - auVar43._4_4_ * pfVar1[1]) * auVar43._4_4_;
            fVar57 = (2.0 - auVar43._8_4_ * pfVar1[2]) * auVar43._8_4_;
            fVar54 = (2.0 - auVar43._12_4_ * pfVar1[3]) * auVar43._12_4_;
            fVar37 = (fVar51 * fVar48 - fVar55 * fVar9) + fVar35 * fVar10;
            fVar38 = (fVar55 * fVar49 - fVar35 * fVar48) + fVar51 * fVar10;
            fVar36 = (fVar35 * fVar9 - fVar51 * fVar49) + fVar55 * fVar10;
            fVar42 = (fVar52 * fVar10 - fVar52 * fVar10) + fVar52 * fVar10;
            pfVar1 = (float *)(lVar7 + 0x20 + uVar18 * 0x30);
            fVar45 = unaff_XMM14_Da - *pfVar1;
            fVar46 = unaff_XMM14_Db - pfVar1[1];
            fVar47 = unaff_XMM14_Dc - pfVar1[2];
            fVar50 = unaff_XMM14_Dd - pfVar1[3];
            in_XMM2._0_8_ = auVar2._4_8_;
            in_XMM2._8_4_ = fVar49;
            in_XMM2._12_4_ = fVar10;
            fVar39 = (fVar46 * fVar48 - fVar47 * fVar9) + fVar45 * fVar10;
            fVar40 = (fVar47 * fVar49 - fVar45 * fVar48) + fVar46 * fVar10;
            fVar41 = (fVar45 * fVar9 - fVar46 * fVar49) + fVar47 * fVar10;
            fVar44 = (fVar50 * fVar10 - fVar50 * fVar10) + fVar50 * fVar10;
            fVar35 = ((fVar38 * fVar48 - fVar36 * fVar9) * 2.0 + fVar35) * fVar53;
            fVar36 = ((fVar36 * fVar49 - fVar37 * fVar48) * 2.0 + fVar51) * fVar56;
            fVar37 = ((fVar37 * fVar9 - fVar38 * fVar49) * 2.0 + fVar55) * fVar57;
            fVar38 = ((fVar42 * fVar10 - fVar42 * fVar10) * 2.0 + fVar52) * fVar54;
            fVar51 = ((fVar40 * fVar48 - fVar41 * fVar9) * 2.0 + fVar45) * fVar53;
            fVar48 = ((fVar41 * fVar49 - fVar39 * fVar48) * 2.0 + fVar46) * fVar56;
            fVar49 = ((fVar39 * fVar9 - fVar40 * fVar49) * 2.0 + fVar47) * fVar57;
            fVar54 = ((fVar44 * fVar10 - fVar44 * fVar10) * 2.0 + fVar50) * fVar54;
            fVar55 = fVar53;
            if ((fVar57 < fVar53 || fVar56 < fVar53) &&
               (fVar55 = fVar56, fVar57 < fVar56 || fVar53 < fVar56)) {
              fVar55 = fVar57;
            }
            uVar14 = *(undefined4 *)(puVar11 + 0x5a);
            uVar33 = *(undefined4 *)(puVar11 + 0x5c);
            uVar34 = *(undefined4 *)(puVar11 + 0x5e);
            fVar55 = fVar55 * unaff_XMM15_Da;
            *(float *)(puVar11 + 0x58) = fVar55;
            *(undefined4 *)(puVar11 + 0x5a) = uVar14;
            *(undefined4 *)(puVar11 + 0x5c) = uVar33;
            *(undefined4 *)(puVar11 + 0x5e) = uVar34;
          }
          uVar8 = *(undefined8 *)(lVar23 + 0x10 + lVar6);
          uVar5 = *(undefined4 *)(lVar23 + 0x30 + lVar6);
          *(float *)(puVar11 + 0x40) = fVar55;
          *(undefined4 *)(puVar11 + 0x42) = uVar14;
          *(undefined4 *)(puVar11 + 0x44) = uVar33;
          *(undefined4 *)(puVar11 + 0x46) = uVar34;
          *(undefined8 *)(puVar11 + 0x80) = 0;
          *(undefined8 *)(puVar11 + 0x84) = 0;
          *(undefined8 *)(puVar11 + 0x90) = 0;
          *(undefined8 *)(puVar11 + 0x94) = 0;
          *(undefined8 *)(puVar11 + 0x78) = uVar8;
          *(undefined4 *)(puVar11 + 0x7c) = uVar5;
          *(undefined4 *)(puVar11 + 0xa0) = 0;
          *(undefined4 *)(puVar11 + 0xa2) = 0;
          *(undefined4 *)(puVar11 + 0xa4) = 0;
          *(undefined4 *)(puVar11 + 0xa6) = 0x3f800000;
          *(undefined4 *)(puVar11 + 0xb0) = 0;
          *(undefined4 *)(puVar11 + 0xb2) = 0;
          *(undefined4 *)(puVar11 + 0xb4) = 0;
          *(undefined4 *)(puVar11 + 0xb6) = 0x3f800000;
          *(float *)(puVar11 + 0xc0) = fVar35;
          *(float *)(puVar11 + 0xc2) = fVar36;
          *(float *)(puVar11 + 0xc4) = fVar37;
          *(float *)(puVar11 + 0xc6) = fVar38;
          *(float *)(puVar11 + 200) = fVar51;
          *(float *)(puVar11 + 0xca) = fVar48;
          *(float *)(puVar11 + 0xcc) = fVar49;
          *(float *)(puVar11 + 0xce) = fVar54;
          *(undefined4 *)(puVar11 + 0xba) = 0xffffffff;
          *(undefined2 **)(puVar11 + 0x88) = puVar11 + 0xc0;
          *(undefined4 *)(puVar11 + 0x8c) = 2;
          *(undefined1 *)(puVar11 + 0xbe) = 0;
          *(undefined4 *)(puVar11 + 0x98) = 0;
          *(undefined4 *)(puVar11 + 0x9a) = 0;
          *(undefined4 *)(puVar11 + 0x9c) = 0;
          *(undefined4 *)(puVar11 + 0x9e) = 0;
          *(undefined4 *)(puVar11 + 0xa8) = 0;
          *(undefined4 *)(puVar11 + 0xaa) = 0;
          *(undefined4 *)(puVar11 + 0xac) = 0;
          *(undefined4 *)(puVar11 + 0xae) = 0;
          puStack_f8 = (undefined2 *)0x14209f93b;
          uVar14 = FUN_142cc6740(puVar11 + 0x48,puVar11 + 0x78);
          fVar55 = *(float *)(puVar11 + 0x40);
          auVar2._4_4_ = -(uint)(*(float *)(puVar11 + 0x6a) < fVar55);
          auVar2._0_4_ = -(uint)(*(float *)(puVar11 + 0x68) < fVar55);
          auVar2._8_4_ = -(uint)(*(float *)(puVar11 + 0x6c) < fVar55);
          auVar2._12_4_ = -(uint)(*(float *)(puVar11 + 0x6e) < fVar55);
          iVar24 = movmskps(uVar14,auVar2);
          cVar12 = iVar24 == 0xf;
          goto LAB_14209fbb1;
        }
        in_R10 = (longlong)(int)(((uVar13 - *(int *)(uVar17 + 0x30)) - iVar24) - iVar4) * 0x60 +
                 *(longlong *)(uVar17 + 0x20);
        uVar18 = (ulonglong)*(short *)(in_R10 + 0x58);
        param_3 = lVar15;
        if (*(short *)(in_R10 + 0x58) != -1) goto LAB_14209f991;
        fVar55 = *(float *)(puVar11 + 0x28);
        uVar14 = *(undefined4 *)(puVar11 + 0x2a);
        uVar33 = *(undefined4 *)(puVar11 + 0x2c);
        uVar34 = *(undefined4 *)(puVar11 + 0x2e);
        in_XMM4_Da = unaff_XMM14_Da;
        in_XMM4_Db = unaff_XMM14_Db;
        in_XMM4_Dc = unaff_XMM14_Dc;
        in_XMM4_Dd = unaff_XMM14_Dd;
        unaff_XMM13_Da = unaff_XMM12_Da;
        unaff_XMM13_Db = unaff_XMM12_Db;
        unaff_XMM13_Dc = unaff_XMM12_Dc;
        unaff_XMM13_Dd = unaff_XMM12_Dd;
      } while( true );
    }
  }
  else {
    ppuVar27 = &puStack_f8;
    if (!bVar32) goto LAB_14209dddb;
    *pcVar16 = *pcVar16 + (char)pcVar16;
  }
  iVar24 = (int)CONCAT71((int7)(uVar25 >> 8),(char)uVar25 + -0x70) + -0x77890e5;
  ppuVar27 = ppuVar26;
LAB_14209dddb:
  uVar18 = (*(ulonglong *)((longlong)puVar28 + -0x59) << 0x2b |
           *(ulonglong *)((longlong)puVar28 + -0x59) >> 0x15) & (longlong)-iVar24;
  if (uVar18 != 0) {
    iVar24 = param_1[0x15];
    *(undefined8 *)((longlong)puVar28 + -0x31) = 0;
    *(undefined8 *)((longlong)puVar28 + -0x19) = 0;
    *(undefined8 *)((longlong)puVar28 + -0x11) = 0;
    *(undefined2 *)((longlong)puVar28 + -7) = 0;
    lVar15 = *(longlong *)(uVar18 + 0x20);
    *(short *)((longlong)puVar28 + -9) = (short)iVar24;
    lVar31 = *(longlong *)(param_1 + 2);
    *(ulonglong *)((longlong)puVar28 + -0x21) = uVar17;
    *(undefined4 *)((longlong)puVar28 + -0x29) = 5;
    if (lVar31 != 0) {
      lVar15 = lVar31;
    }
    iVar24 = param_1[1];
    *(longlong *)((longlong)puVar28 + -0x39) = lVar15;
    *(int *)((longlong)ppuVar27 + 0x20) = iVar24;
    *(undefined8 *)((longlong)ppuVar27 + -8) = 0x14209de4b;
    iVar24 = FUN_142071c10(param_3,(longlong)puVar28 + -0x39,param_1,0);
    param_1[1] = iVar24;
    if (*param_1 != -1) {
                    // WARNING: Subroutine does not return
      *(undefined8 *)((longlong)ppuVar27 + -8) = 0x14209de5e;
      FUN_141c524c0();
    }
  }
  return;
LAB_14209f991:
  *(undefined4 *)(puVar11 + 0x42) = 0xffffffff;
  lVar31 = *(longlong *)(lStack_90 + 0x20);
  auVar2 = *(undefined1 (*) [16])(lVar31 + uVar18 * 0x30);
  fVar49 = auVar2._0_4_;
  fVar9 = auVar2._4_4_;
  fVar48 = auVar2._8_4_;
  fVar10 = auVar2._12_4_;
  auVar43 = rcpps(in_XMM2,*(undefined1 (*) [16])(lVar31 + 0x10 + uVar18 * 0x30));
  pfVar1 = (float *)(lVar31 + 0x20 + uVar18 * 0x30);
  fVar47 = unaff_XMM12_Da - *pfVar1;
  fVar51 = fVar51 - pfVar1[1];
  fVar55 = fVar55 - pfVar1[2];
  fVar50 = fStack_80 - pfVar1[3];
  pfVar1 = (float *)(lVar31 + 0x10 + uVar18 * 0x30);
  fVar52 = (2.0 - auVar43._0_4_ * *pfVar1) * auVar43._0_4_;
  fVar53 = (2.0 - auVar43._4_4_ * pfVar1[1]) * auVar43._4_4_;
  fVar56 = (2.0 - auVar43._8_4_ * pfVar1[2]) * auVar43._8_4_;
  in_XMM4_Dd = (2.0 - auVar43._12_4_ * pfVar1[3]) * auVar43._12_4_;
  fVar54 = (fVar51 * fVar48 - fVar55 * fVar9) + fVar47 * fVar10;
  fVar36 = (fVar55 * fVar49 - fVar47 * fVar48) + fVar51 * fVar10;
  fVar38 = (fVar47 * fVar9 - fVar51 * fVar49) + fVar55 * fVar10;
  fVar40 = (fVar50 * fVar10 - fVar50 * fVar10) + fVar50 * fVar10;
  pfVar1 = (float *)(lVar31 + 0x20 + uVar18 * 0x30);
  fVar42 = unaff_XMM14_Da - *pfVar1;
  fVar44 = unaff_XMM14_Db - pfVar1[1];
  fVar45 = unaff_XMM14_Dc - pfVar1[2];
  fVar46 = unaff_XMM14_Dd - pfVar1[3];
  in_XMM2._0_8_ = auVar2._4_8_;
  in_XMM2._8_4_ = fVar49;
  in_XMM2._12_4_ = fVar10;
  fVar35 = (fVar44 * fVar48 - fVar45 * fVar9) + fVar42 * fVar10;
  fVar37 = (fVar45 * fVar49 - fVar42 * fVar48) + fVar44 * fVar10;
  fVar39 = (fVar42 * fVar9 - fVar44 * fVar49) + fVar45 * fVar10;
  fVar41 = (fVar46 * fVar10 - fVar46 * fVar10) + fVar46 * fVar10;
  unaff_XMM13_Da = ((fVar36 * fVar48 - fVar38 * fVar9) * 2.0 + fVar47) * fVar52;
  unaff_XMM13_Db = ((fVar38 * fVar49 - fVar54 * fVar48) * 2.0 + fVar51) * fVar53;
  unaff_XMM13_Dc = ((fVar54 * fVar9 - fVar36 * fVar49) * 2.0 + fVar55) * fVar56;
  unaff_XMM13_Dd = ((fVar40 * fVar10 - fVar40 * fVar10) * 2.0 + fVar50) * in_XMM4_Dd;
  in_XMM4_Da = ((fVar37 * fVar48 - fVar39 * fVar9) * 2.0 + fVar42) * fVar52;
  in_XMM4_Db = ((fVar39 * fVar49 - fVar35 * fVar48) * 2.0 + fVar44) * fVar53;
  in_XMM4_Dc = ((fVar35 * fVar9 - fVar37 * fVar49) * 2.0 + fVar45) * fVar56;
  in_XMM4_Dd = ((fVar41 * fVar10 - fVar41 * fVar10) * 2.0 + fVar46) * in_XMM4_Dd;
  unaff_XMM11_Da = fVar52;
  if ((fVar56 < fVar52 || fVar53 < fVar52) &&
     (unaff_XMM11_Da = fVar53, fVar56 < fVar53 || fVar52 < fVar53)) {
    unaff_XMM11_Da = fVar56;
  }
  goto LAB_14209fb46;
}

