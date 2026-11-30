
// WARNING: Instruction at (ram,0x000140cba3a0) overlaps instruction at (ram,0x000140cba39e)
// 
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cba030(ulonglong param_1,undefined8 *param_2,undefined8 *param_3,float param_4)

{
  undefined1 (*pauVar1) [16];
  uint *puVar2;
  bool bVar3;
  bool bVar4;
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  undefined8 uVar7;
  undefined8 uVar8;
  char cVar9;
  undefined2 uVar10;
  undefined8 *puVar11;
  longlong lVar12;
  char *pcVar13;
  float *pfVar14;
  ulonglong uVar15;
  uint *puVar16;
  ulonglong *puVar17;
  ulonglong uVar18;
  ulonglong uVar19;
  undefined1 **ppuVar20;
  undefined1 **ppuVar21;
  undefined1 **ppuVar22;
  undefined1 **ppuVar23;
  undefined1 **ppuVar24;
  undefined1 *puVar25;
  float *in_R9;
  byte bVar26;
  bool bVar27;
  byte bVar28;
  byte bVar29;
  float fVar30;
  float fVar31;
  undefined4 uVar32;
  undefined8 uVar33;
  float extraout_XMM0_Dc;
  undefined1 auVar34 [16];
  float fVar35;
  float fVar37;
  float fVar38;
  undefined1 auVar36 [16];
  float fVar39;
  float fVar40;
  undefined1 auVar41 [16];
  float in_XMM5_Da;
  undefined4 unaff_XMM6_Da;
  undefined4 unaff_XMM6_Db;
  undefined4 unaff_XMM6_Dc;
  undefined4 unaff_XMM6_Dd;
  float unaff_XMM7_Da;
  float unaff_XMM7_Db;
  float fVar42;
  float fVar43;
  float unaff_XMM7_Dc;
  float fVar44;
  float fVar45;
  float unaff_XMM7_Dd;
  undefined4 unaff_XMM8_Da;
  undefined4 unaff_XMM8_Db;
  undefined4 unaff_XMM8_Dc;
  undefined4 unaff_XMM8_Dd;
  float unaff_XMM9_Da;
  undefined4 unaff_XMM9_Db;
  undefined4 unaff_XMM9_Dc;
  undefined4 unaff_XMM9_Dd;
  float unaff_XMM10_Da;
  undefined4 unaff_XMM10_Db;
  undefined4 unaff_XMM10_Dc;
  undefined4 unaff_XMM10_Dd;
  float unaff_XMM11_Da;
  undefined4 unaff_XMM11_Db;
  undefined4 unaff_XMM11_Dc;
  undefined4 unaff_XMM11_Dd;
  undefined4 unaff_XMM12_Da;
  undefined4 unaff_XMM12_Db;
  undefined4 unaff_XMM12_Dc;
  undefined4 unaff_XMM12_Dd;
  float unaff_XMM13_Da;
  float unaff_XMM13_Db;
  float unaff_XMM13_Dc;
  undefined4 unaff_XMM13_Dd;
  float unaff_XMM14_Da;
  float unaff_XMM14_Db;
  float unaff_XMM14_Dc;
  float unaff_XMM14_Dd;
  uint auStackX_8 [2];
  byte abStackX_10 [8];
  ulonglong uStackX_18;
  ulonglong uStackX_20;
  undefined1 *puStack_128;
  undefined1 auStack_120 [40];
  ulonglong auStack_f8 [2];
  undefined1 auStack_e8 [16];
  float fStack_d8;
  float fStack_d4;
  float fStack_d0;
  float fStack_cc;
  undefined8 uStack_c8;
  undefined8 uStack_c0;
  undefined8 uStack_b8;
  undefined8 uStack_b0;
  float fStack_a8;
  float fStack_a4;
  undefined8 uStack_a0;
  char cStack_98;
  undefined1 uStack_97;
  undefined1 uStack_96;
  undefined1 uStack_95;
  undefined1 local_5f [31];
  
  puVar25 = local_5f;
  ppuVar20 = &puStack_128;
  ppuVar21 = &puStack_128;
  ppuVar22 = &puStack_128;
  ppuVar23 = &puStack_128;
  ppuVar24 = &puStack_128;
  uVar33 = *(undefined8 *)(in_R9 + 2);
  puVar2 = (uint *)(param_1 + 0x10d0);
  param_2[0xc] = *(undefined8 *)in_R9;
  param_2[0xd] = uVar33;
  puVar11 = (undefined8 *)FUN_140c9f300(puVar2);
  uVar33 = puVar11[1];
  *param_2 = *puVar11;
  param_2[1] = uVar33;
  fVar30 = *(float *)(param_1 + 0xc0);
  fVar42 = *(float *)(param_1 + 0xc4);
  fVar44 = *(float *)(param_1 + 200);
  fVar31 = *(float *)(param_1 + 0xcc);
  if ((*puVar2 >> 0x17 & 1) == 0) {
    param_4 = fVar30;
    fVar43 = fVar42;
    fVar45 = fVar44;
    fVar40 = fVar31;
    if (((*puVar2 & 0x80000c) == 0) && (*(char *)(in_R9 + 0x10) != '\0')) {
      param_4 = in_R9[4];
      fVar43 = in_R9[5];
      fVar45 = in_R9[6];
      fVar40 = in_R9[7];
    }
    *(float *)(param_2 + 2) = param_4;
    *(float *)((longlong)param_2 + 0x14) = fVar43;
    *(float *)(param_2 + 3) = fVar45;
    *(float *)((longlong)param_2 + 0x1c) = fVar40;
    lVar12 = param_1 + 0x11f0;
    if ((*puVar2 & 0x80) == 0) {
      lVar12 = 0;
    }
    if (lVar12 != 0) {
      pcVar13 = (char *)(param_1 + 0x1210);
      if ((*puVar2 & 0x80) == 0) {
        pcVar13 = &DAT_00000020;
      }
      cVar9 = *pcVar13;
      if ((cVar9 == '\x04') || (((cVar9 - 2U & 0xfc) == 0 && (cVar9 != '\x04')))) {
        fVar35 = *(float *)(param_1 + 0x1154) * fVar43 + *(float *)(param_1 + 0x1150) * param_4 +
                 *(float *)(param_1 + 0x1158) * fVar45;
        fVar30 = fVar35 * param_4;
        fVar43 = fVar35 * fVar43;
        fVar45 = fVar35 * fVar45;
        fVar40 = fVar35 * fVar40;
        goto LAB_140cba151;
      }
    }
    fVar35 = *(float *)(param_1 + 0x1154) * fVar42 + *(float *)(param_1 + 0x1150) * fVar30 +
             *(float *)(param_1 + 0x1158) * fVar44;
    fVar30 = fVar35 * fVar30;
    fVar43 = fVar35 * fVar42;
    fVar45 = fVar35 * fVar44;
    fVar40 = fVar35 * fVar31;
  }
  else {
    *(float *)(param_2 + 2) = fVar30;
    *(float *)((longlong)param_2 + 0x14) = fVar42;
    *(float *)(param_2 + 3) = fVar44;
    *(float *)((longlong)param_2 + 0x1c) = fVar31;
    fVar30 = 0.0;
    fVar43 = 0.0;
    fVar45 = 0.0;
    fVar40 = 0.0;
    fVar35 = 0.0;
  }
LAB_140cba151:
  *(float *)(param_2 + 0x11) = fVar35;
  *(float *)(param_2 + 4) = fVar30;
  *(float *)((longlong)param_2 + 0x24) = fVar43;
  *(float *)(param_2 + 5) = fVar45;
  *(float *)((longlong)param_2 + 0x2c) = fVar40;
  pfVar14 = (float *)FUN_140c9f300(puVar2,auStack_e8);
  pauVar1 = (undefined1 (*) [16])(param_2 + 0xe);
  fVar30 = pfVar14[1];
  fVar42 = pfVar14[2];
  fVar44 = pfVar14[3];
  *(float *)(param_2 + 6) = *pfVar14 - *(float *)(param_2 + 4);
  *(float *)((longlong)param_2 + 0x34) = fVar30 - *(float *)((longlong)param_2 + 0x24);
  *(float *)(param_2 + 7) = fVar42 - *(float *)(param_2 + 5);
  *(float *)((longlong)param_2 + 0x3c) = fVar44 - *(float *)((longlong)param_2 + 0x2c);
  *(undefined1 *)(param_2 + 0x13) = *(undefined1 *)(in_R9 + 0x10);
  uVar33 = *(undefined8 *)(in_R9 + 10);
  *(undefined8 *)*pauVar1 = *(undefined8 *)(in_R9 + 8);
  param_2[0xf] = uVar33;
  fVar30 = (float)func_0x000140ca72b0(param_1);
  if (1.1920929e-07 < fVar30) {
    auVar34._4_4_ = fVar30;
    auVar34._0_4_ = fVar30;
    auVar34._8_4_ = fVar30;
    auVar34._12_4_ = fVar30;
    auVar34 = divps(*pauVar1,auVar34);
    *pauVar1 = auVar34;
    cVar9 = FUN_140cb3b10(param_1,pauVar1,5);
    fVar42 = *(float *)((longlong)param_2 + 0x74);
    fVar44 = *(float *)(param_2 + 0xf);
    fVar31 = *(float *)((longlong)param_2 + 0x7c);
    *(float *)*pauVar1 = *(float *)*pauVar1 * fVar30;
    *(float *)((longlong)param_2 + 0x74) = fVar42 * fVar30;
    *(float *)(param_2 + 0xf) = fVar44 * fVar30;
    *(float *)((longlong)param_2 + 0x7c) = fVar31 * fVar30;
    ppuVar24 = &puStack_128;
    if (cVar9 != '\0') {
      uStack_a0 = *(undefined8 *)(in_R9 + 0xe);
      cStack_98 = *(char *)(in_R9 + 0x10);
      uStack_c8 = *(undefined8 *)(in_R9 + 4);
      uStack_c0 = *(undefined8 *)(in_R9 + 6);
      uStack_b8 = *(undefined8 *)(in_R9 + 8);
      uStack_b0 = *(undefined8 *)(in_R9 + 10);
      fVar42 = in_R9[0xc];
      fVar44 = in_R9[0xd];
      uStack_97 = *(undefined1 *)((longlong)in_R9 + 0x41);
      uStack_96 = *(undefined1 *)((longlong)in_R9 + 0x42);
      uStack_95 = *(undefined1 *)((longlong)in_R9 + 0x43);
      fVar31 = *in_R9;
      fVar43 = in_R9[1];
      fVar45 = in_R9[2];
      fStack_cc = in_R9[3];
      fStack_d8 = fVar31;
      fStack_d4 = fVar43;
      fStack_d0 = fVar45;
      fStack_a8 = fVar42;
      fStack_a4 = fVar44;
      if (cStack_98 == '\0') {
        uVar18 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
        uVar18 = (uVar18 >> 0x22 | uVar18 * 0x40000000) ^ 0xe1379e3cb308170d;
        uVar19 = uVar18 >> 0x2b | uVar18 << 0x15;
        func_0x000142018990(&uStackX_20,auStack_f8,abStackX_10,auStackX_8);
        uVar18 = *(ulonglong *)(uVar19 + 0x110 + (ulonglong)auStackX_8[0] * 8);
        auStack_f8[0] = uVar18 & auStack_f8[0];
        auStack_f8[0] = auStack_f8[0] - (auStack_f8[0] >> 1 & 0x5555555555555555);
        uVar15 = (auStack_f8[0] >> 2 & 0x3333333333333333) + (auStack_f8[0] & 0x3333333333333333);
        uVar15 = *(ulonglong *)
                  (*(longlong *)(uVar19 + 0x80) +
                  ((((uVar15 >> 4) + uVar15 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
                  (ulonglong)*(byte *)((ulonglong)auStackX_8[0] + 0x130 + uVar19)) * 8);
        puVar17 = &uStackX_18;
        bVar26 = 0;
        bVar29 = 0;
        uVar15 = ((uVar15 >> 0x38 | uVar15 << 8) + 0x4d79452d486f9431 ^
                  *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91
                 ^ (ulonglong)DAT_1438480f3;
        bVar28 = (longlong)uVar15 < 0;
        bVar27 = uVar15 == 0;
        uStackX_18 = uVar15;
        puVar16 = (uint *)func_0x000140543440();
        if (bVar27 || bVar29 != bVar28) {
          ppuVar23 = &puStack_128;
          if (!bVar27 && bVar29 == bVar28) goto code_r0x000140cba39e;
        }
        else {
          bVar4 = (char)uVar15 < '\0';
          bVar3 = (bool)(bVar28 & 1);
          bVar27 = (bool)(bVar27 & 1);
          if (bVar27 || bVar4 != bVar3) {
            ppuVar20 = (undefined1 **)auStack_120;
            puVar16 = (uint *)0x0;
            puVar25 = puStack_128;
code_r0x000140cba385:
            uVar19 = rdtsc();
            uVar15 = uVar19 >> 0x20;
            puVar16 = (uint *)CONCAT44((int)((ulonglong)puVar16 >> 0x20),(int)uVar19);
            bVar28 = -(char)((ulonglong)puVar17 >> 8);
            param_1 = (ulonglong)((int)param_1 - 0x15);
            bVar26 = 0x6a < bVar28;
            cVar9 = bVar28 + 0x95;
            puVar17 = (ulonglong *)
                      CONCAT62((int6)((ulonglong)puVar17 >> 0x10),CONCAT11(cVar9,(char)puVar17));
            bVar28 = cVar9 < '\0';
            ppuVar21 = ppuVar20;
code_r0x000140cba39e:
            ppuVar22 = ppuVar21;
            if ((bool)bVar28) {
              fVar45 = unaff_XMM9_Da * param_4 + *(float *)((uVar15 - 8) + (longlong)puVar16 * 4);
              fVar40 = unaff_XMM10_Da * param_4 + *(float *)((uVar15 - 4) + (longlong)puVar16 * 4);
              *(float *)((longlong)ppuVar21 + 0x30) = fVar30;
              *(float *)((longlong)ppuVar21 + 0x3c) = fVar30;
              *(float *)((longlong)ppuVar21 + 0x38) = fVar30;
              *(undefined4 *)((longlong)ppuVar21 + 0x34) = 0;
              fVar42 = *(float *)((longlong)ppuVar21 + 0x30);
              fVar44 = *(float *)((longlong)ppuVar21 + 0x34);
              fVar31 = *(float *)((longlong)ppuVar21 + 0x38);
              fVar43 = *(float *)((longlong)ppuVar21 + 0x3c);
              if (in_XMM5_Da <= fVar30 * fVar30 + fVar30 * fVar30) {
                fVar35 = fVar42 * fVar42;
                fVar37 = fVar44 * fVar44;
                auVar36._8_4_ = fVar31 * fVar31;
                auVar36._4_4_ = auVar36._8_4_;
                auVar36._0_4_ = auVar36._8_4_;
                auVar36._12_4_ = auVar36._8_4_;
                auVar41._0_4_ = fVar37 + fVar35 + auVar36._8_4_;
                auVar41._4_4_ = fVar37 + fVar35 + auVar36._8_4_;
                auVar41._8_4_ = fVar37 + fVar35 + auVar36._8_4_;
                auVar41._12_4_ = fVar37 + fVar35 + auVar36._8_4_;
                auVar34 = rsqrtps(auVar36,auVar41);
                fVar35 = auVar34._0_4_;
                fVar37 = auVar34._4_4_;
                fVar38 = auVar34._8_4_;
                fVar39 = auVar34._12_4_;
                fVar42 = fVar42 * (unaff_XMM14_Da - fVar35 * fVar35 * auVar41._0_4_) *
                                  fVar35 * unaff_XMM7_Da;
                fVar44 = fVar44 * (unaff_XMM14_Db - fVar37 * fVar37 * auVar41._4_4_) *
                                  fVar37 * unaff_XMM7_Db;
                fVar31 = fVar31 * (unaff_XMM14_Dc - fVar38 * fVar38 * auVar41._8_4_) *
                                  fVar38 * unaff_XMM7_Dc;
                fVar43 = fVar43 * (unaff_XMM14_Dd - fVar39 * fVar39 * auVar41._12_4_) *
                                  fVar39 * unaff_XMM7_Dd;
              }
              fVar35 = *(float *)((longlong)param_2 + 0xbc);
              fVar37 = *(float *)(param_2 + 0x18);
              *(float *)((longlong)ppuVar21 + 0x30) = fVar45 * fVar42 * fVar35;
              *(float *)((longlong)ppuVar21 + 0x34) = fVar45 * fVar44 * fVar35;
              *(float *)((longlong)ppuVar21 + 0x38) = fVar45 * fVar31 * fVar35;
              *(float *)((longlong)ppuVar21 + 0x3c) = fVar45 * fVar43 * fVar35;
              *(float *)((longlong)ppuVar21 + 0x34) = fVar30 * fVar40 * fVar37;
              if (*(char *)(param_2 + 0x17) != '\0') {
                *(undefined4 *)((longlong)ppuVar21 + 0x3c) = unaff_XMM13_Dd;
                *(float *)((longlong)ppuVar21 + 0x38) = unaff_XMM13_Dc * fVar45;
                *(float *)((longlong)ppuVar21 + 0x34) = unaff_XMM13_Db * fVar40;
                *(float *)((longlong)ppuVar21 + 0x30) = unaff_XMM13_Da * fVar45;
              }
              fVar30 = *(float *)((longlong)param_2 + 0xcc);
              *(float *)((longlong)ppuVar21 + 0x30) = *(float *)((longlong)ppuVar21 + 0x30) * fVar30
              ;
              *(float *)((longlong)ppuVar21 + 0x34) = *(float *)((longlong)ppuVar21 + 0x34) * fVar30
              ;
              *(float *)((longlong)ppuVar21 + 0x38) = *(float *)((longlong)ppuVar21 + 0x38) * fVar30
              ;
              *(float *)((longlong)ppuVar21 + 0x3c) = *(float *)((longlong)ppuVar21 + 0x3c) * fVar30
              ;
              if (unaff_XMM11_Da < fVar40) {
                fVar42 = *(float *)((longlong)param_2 + 0xc4) - *(float *)((longlong)param_2 + 0xa4)
                ;
                fVar30 = *(float *)((longlong)ppuVar21 + 0x34);
                if (*(float *)((longlong)ppuVar21 + 0x34) <= fVar42) {
                  fVar30 = fVar42;
                }
                *(float *)((longlong)ppuVar21 + 0x34) = fVar30;
              }
              uVar33 = *param_2;
              *(undefined8 *)((longlong)ppuVar21 + -8) = 0x140ccadf4;
              FUN_140cd6e00((undefined1 *)((longlong)ppuVar21 + 0x30),uVar33);
              uVar33 = *(undefined8 *)((longlong)ppuVar21 + 0x38);
              *param_3 = *(undefined8 *)((longlong)ppuVar21 + 0x30);
              param_3[1] = uVar33;
              uVar18 = *(ulonglong *)(puVar25 + 0x10);
                    // WARNING: Subroutine does not return
              *(undefined8 *)((longlong)ppuVar21 + -8) = 0x140ccae16;
              FUN_1426c3d40(uVar18 ^ (ulonglong)ppuVar21);
            }
          }
          else {
            if (!bVar27 && bVar4 == bVar3) {
              ppuVar23 = &puStack_128;
              if ((bVar27 || bVar4 != bVar3) || (ppuVar23 = &puStack_128, !bVar27 && bVar4 == bVar3)
                 ) goto code_r0x000140cba3ab;
              goto code_r0x000140cba385;
            }
            bVar26 = CARRY4(*puVar16,(uint)puVar16);
            *puVar16 = *puVar16 + (uint)puVar16;
          }
          *(int *)((longlong)puVar17 + 0x7f1436a5) =
               *(int *)((longlong)puVar17 + 0x7f1436a5) + -0x29 + (uint)bVar26;
          ppuVar23 = ppuVar22;
        }
code_r0x000140cba3ab:
        uVar18 = (*(ulonglong *)(puVar25 + 0x77) << 0x2b | *(ulonglong *)(puVar25 + 0x77) >> 0x15) &
                 (longlong)-(int)((uVar18 & uStackX_20) >> (abStackX_10[0] & 0x3f));
        if (uVar18 == 0) {
          uVar10 = 1;
        }
        else {
          uVar10 = *(undefined2 *)(uVar18 + 0xbc);
        }
        *(undefined2 *)(puVar25 + 0x67) = uVar10;
        *(undefined1 *)((longlong)ppuVar23 + 0x20) = 1;
        *(undefined8 *)((longlong)ppuVar23 + -8) = 0x140cba3ff;
        FUN_140cb86c0(param_1,puVar25 + -0x79,puVar25 + 0x67,0x41200000);
        fVar44 = *(float *)(puVar25 + -0x45);
        fVar42 = *(float *)(puVar25 + -0x49);
        fVar31 = *(float *)(puVar25 + -0x79);
        fVar43 = *(float *)(puVar25 + -0x75);
        fVar45 = *(float *)(puVar25 + -0x71);
        if (puVar25[-0x39] != '\0') goto LAB_140cba41b;
      }
      else {
LAB_140cba41b:
        *(float *)((longlong)ppuVar23 + 0xc0) = unaff_XMM7_Da;
        *(float *)((longlong)ppuVar23 + 0xc4) = unaff_XMM7_Db;
        *(float *)((longlong)ppuVar23 + 200) = unaff_XMM7_Dc;
        *(float *)((longlong)ppuVar23 + 0xcc) = unaff_XMM7_Dd;
        *(float *)((longlong)ppuVar23 + 0xa0) = unaff_XMM9_Da;
        *(undefined4 *)((longlong)ppuVar23 + 0xa4) = unaff_XMM9_Db;
        *(undefined4 *)((longlong)ppuVar23 + 0xa8) = unaff_XMM9_Dc;
        *(undefined4 *)((longlong)ppuVar23 + 0xac) = unaff_XMM9_Dd;
        if ((fVar42 == *(float *)(param_1 + 0x78)) && (fVar44 == *(float *)(param_1 + 0x7c))) {
          uVar33 = *(undefined8 *)(param_1 + 200);
          uVar7 = *(undefined8 *)(param_1 + 0x90);
          uVar8 = *(undefined8 *)(param_1 + 0x98);
          fVar30 = *(float *)(param_1 + 0x80);
          fVar42 = *(float *)(param_1 + 0x84);
          fVar44 = *(float *)(param_1 + 0x88);
          *(undefined8 *)((longlong)ppuVar23 + 0x40) = *(undefined8 *)(param_1 + 0xc0);
          *(undefined8 *)((longlong)ppuVar23 + 0x48) = uVar33;
          *(undefined8 *)((longlong)ppuVar23 + 0x30) = uVar7;
          *(undefined8 *)((longlong)ppuVar23 + 0x38) = uVar8;
          *(undefined8 *)((longlong)ppuVar23 + -8) = 0x140cba463;
          FUN_140ca5d00(param_1,(undefined1 *)((longlong)ppuVar23 + 0x40));
          *(undefined8 *)((longlong)ppuVar23 + -8) = 0x140cba470;
          FUN_140ca5d00(param_1,(undefined1 *)((longlong)ppuVar23 + 0x30));
          fVar30 = ((*(float *)((longlong)ppuVar23 + 0x30) + fVar30) - fVar31) *
                   *(float *)((longlong)ppuVar23 + 0x40);
          fVar42 = ((*(float *)((longlong)ppuVar23 + 0x34) + fVar42) - fVar43) *
                   *(float *)((longlong)ppuVar23 + 0x44);
          fVar44 = ((*(float *)((longlong)ppuVar23 + 0x38) + fVar44) - fVar45) *
                   *(float *)((longlong)ppuVar23 + 0x48);
        }
        else {
          *(undefined8 *)((longlong)ppuVar23 + -8) = 0x140cba494;
          FUN_140ca7700(param_1,(undefined1 *)((longlong)ppuVar23 + 0x40),puVar25 + -0x79);
          uVar33 = *(undefined8 *)(param_1 + 0x1ad8);
          *(undefined8 *)((longlong)ppuVar23 + -8) = 0x140cba4a0;
          uVar33 = func_0x000142cbcec0(uVar33);
          fVar30 = ((float)uVar33 - *(float *)((longlong)ppuVar23 + 0x40)) *
                   *(float *)(param_1 + 0xc0);
          fVar42 = ((float)((ulonglong)uVar33 >> 0x20) - *(float *)((longlong)ppuVar23 + 0x44)) *
                   *(float *)(param_1 + 0xc4);
          fVar44 = (extraout_XMM0_Dc - *(float *)((longlong)ppuVar23 + 0x48)) *
                   *(float *)(param_1 + 200);
        }
        *(undefined8 *)((longlong)ppuVar23 + -8) = 0x140cba4cd;
        fVar31 = (float)func_0x000140ca75f0(param_1);
        fVar43 = *(float *)(param_1 + 0xc0);
        fVar45 = *(float *)(param_1 + 0xc4);
        fVar40 = *(float *)(param_1 + 200);
        fVar35 = *(float *)(param_1 + 0xcc);
        unaff_XMM9_Da = *(float *)((longlong)ppuVar23 + 0xa0);
        unaff_XMM9_Db = *(undefined4 *)((longlong)ppuVar23 + 0xa4);
        unaff_XMM9_Dc = *(undefined4 *)((longlong)ppuVar23 + 0xa8);
        unaff_XMM9_Dd = *(undefined4 *)((longlong)ppuVar23 + 0xac);
        fVar31 = fVar31 - (fVar30 + fVar42 + fVar44);
        unaff_XMM7_Da = *(float *)((longlong)ppuVar23 + 0xc0);
        unaff_XMM7_Db = *(float *)((longlong)ppuVar23 + 0xc4);
        unaff_XMM7_Dc = *(float *)((longlong)ppuVar23 + 200);
        unaff_XMM7_Dd = *(float *)((longlong)ppuVar23 + 0xcc);
        fVar42 = *(float *)((longlong)param_2 + 0x74) * fVar45 + *(float *)(param_2 + 0xe) * fVar43
                 + *(float *)(param_2 + 0xf) * fVar40;
        fVar30 = in_R9[9] * fVar45 + in_R9[8] * fVar43 + in_R9[10] * fVar40;
        if (fVar30 <= fVar31) {
          fVar31 = fVar30;
        }
        fVar30 = fVar42;
        if (fVar42 <= fVar31) {
          fVar30 = fVar31;
        }
        fVar30 = fVar30 - fVar42;
        *(float *)(param_2 + 0xe) = fVar30 * fVar43 + *(float *)(param_2 + 0xe);
        *(float *)((longlong)param_2 + 0x74) =
             fVar30 * fVar45 + *(float *)((longlong)param_2 + 0x74);
        *(float *)(param_2 + 0xf) = fVar30 * fVar40 + *(float *)(param_2 + 0xf);
        *(float *)((longlong)param_2 + 0x7c) =
             fVar30 * fVar35 + *(float *)((longlong)param_2 + 0x7c);
      }
      unaff_XMM8_Da = *(undefined4 *)((longlong)ppuVar23 + 0xb0);
      unaff_XMM8_Db = *(undefined4 *)((longlong)ppuVar23 + 0xb4);
      unaff_XMM8_Dc = *(undefined4 *)((longlong)ppuVar23 + 0xb8);
      unaff_XMM8_Dd = *(undefined4 *)((longlong)ppuVar23 + 0xbc);
      ppuVar24 = ppuVar23;
    }
    unaff_XMM6_Da = *(undefined4 *)((longlong)ppuVar24 + 0xd0);
    unaff_XMM6_Db = *(undefined4 *)((longlong)ppuVar24 + 0xd4);
    unaff_XMM6_Dc = *(undefined4 *)((longlong)ppuVar24 + 0xd8);
    unaff_XMM6_Dd = *(undefined4 *)((longlong)ppuVar24 + 0xdc);
  }
  if (*(char *)((longlong)param_2 + 0x9b) != '\0') {
    *(undefined8 *)((longlong)ppuVar24 + -8) = 0x140cba593;
    uVar32 = FUN_140c9e430(puVar2);
    *(undefined4 *)((longlong)param_2 + 0x8c) = uVar32;
                    // WARNING: Subroutine does not return
    *(undefined8 *)((longlong)ppuVar24 + -8) = 0x140cba5a8;
    FUN_140c9e260(puVar2,(undefined1 *)((longlong)ppuVar24 + 0x40));
  }
  *(undefined4 *)(param_2 + 0x10) = *(undefined4 *)param_3;
  *(undefined4 *)((longlong)param_2 + 0x84) = *(undefined4 *)((longlong)param_3 + 4);
  *(undefined8 *)((longlong)ppuVar24 + 0x148) = *(undefined8 *)((longlong)ppuVar24 + 0x118);
  *(undefined8 *)((longlong)ppuVar24 + 0x120) = *(undefined8 *)((longlong)ppuVar24 + 0x108);
  fVar30 = *(float *)((longlong)param_2 + 0x84);
  *(undefined4 *)((longlong)ppuVar24 + 0x110) = unaff_XMM6_Da;
  *(undefined4 *)((longlong)ppuVar24 + 0x114) = unaff_XMM6_Db;
  *(undefined4 *)((longlong)ppuVar24 + 0x118) = unaff_XMM6_Dc;
  *(undefined4 *)((longlong)ppuVar24 + 0x11c) = unaff_XMM6_Dd;
  fVar42 = 0.0;
  if (0.0 <= fVar30) {
    fVar42 = fVar30;
  }
  *(float *)((longlong)ppuVar24 + 0x100) = unaff_XMM7_Da;
  *(float *)((longlong)ppuVar24 + 0x104) = unaff_XMM7_Db;
  *(float *)((longlong)ppuVar24 + 0x108) = unaff_XMM7_Dc;
  *(float *)((longlong)ppuVar24 + 0x10c) = unaff_XMM7_Dd;
  fVar44 = 0.0;
  if (fVar30 <= 0.0) {
    fVar44 = fVar30;
  }
  fVar31 = 0.0;
  *(float *)((longlong)ppuVar24 + 0x138) = fVar42;
  *(uint *)((longlong)ppuVar24 + 0x130) = *(uint *)(param_2 + 0x10) & 0x7fffffff;
  *(float *)((longlong)ppuVar24 + 0x140) = -fVar44;
  *(undefined8 *)((longlong)ppuVar24 + 0x78) = 0x140cb464e;
  FUN_140cb3990(param_1,(undefined1 *)((longlong)ppuVar24 + 0x138),0x11);
  *(undefined8 *)((longlong)ppuVar24 + 0x78) = 0x140cb4664;
  FUN_140cb3990(param_1,(undefined1 *)((longlong)ppuVar24 + 0x140),0x12);
  *(undefined8 *)((longlong)ppuVar24 + 0x78) = 0x140cb467a;
  FUN_140cb3990(param_1,(undefined1 *)((longlong)ppuVar24 + 0x130),0x13);
  fVar30 = *(float *)((longlong)ppuVar24 + 0x130);
  if ((0.0 <= fVar30) && (*(float *)(param_2 + 0x10) <= 0.0 && *(float *)(param_2 + 0x10) != 0.0)) {
    fVar30 = -fVar30;
  }
  if (1.0 <= fVar30) {
    fVar30 = 1.0;
  }
  fVar42 = *(float *)((longlong)ppuVar24 + 0x138) - *(float *)((longlong)ppuVar24 + 0x140);
  if (fVar30 <= -1.0) {
    fVar30 = -1.0;
  }
  *(float *)(param_2 + 0x10) = fVar30;
  if (1.0 <= fVar42) {
    fVar42 = 1.0;
  }
  if (fVar42 <= -1.0) {
    fVar42 = -1.0;
  }
  *(float *)((longlong)param_2 + 0x84) = fVar42;
  if (*(int *)(param_1 + 0x968) < 1) {
    return;
  }
  uVar33 = param_2[9];
  *(undefined8 *)((longlong)ppuVar24 + 0xa0) = param_2[8];
  *(undefined8 *)((longlong)ppuVar24 + 0xa8) = uVar33;
  *(undefined4 *)((longlong)ppuVar24 + 0xf0) = unaff_XMM8_Da;
  *(undefined4 *)((longlong)ppuVar24 + 0xf4) = unaff_XMM8_Db;
  *(undefined4 *)((longlong)ppuVar24 + 0xf8) = unaff_XMM8_Dc;
  *(undefined4 *)((longlong)ppuVar24 + 0xfc) = unaff_XMM8_Dd;
  *(undefined4 *)((longlong)ppuVar24 + 0xa4) = 0;
  *(float *)((longlong)ppuVar24 + 0xd0) = unaff_XMM10_Da;
  *(undefined4 *)((longlong)ppuVar24 + 0xd4) = unaff_XMM10_Db;
  *(undefined4 *)((longlong)ppuVar24 + 0xd8) = unaff_XMM10_Dc;
  *(undefined4 *)((longlong)ppuVar24 + 0xdc) = unaff_XMM10_Dd;
  fVar30 = *(float *)((longlong)ppuVar24 + 0xa8) * *(float *)((longlong)ppuVar24 + 0xa8) +
           *(float *)((longlong)ppuVar24 + 0xa0) * *(float *)((longlong)ppuVar24 + 0xa0);
  if (fVar30 < 1.17549435e-36) {
LAB_140cb4770:
    fVar42 = 0.0;
    fVar44 = 0.0;
    fVar43 = 1.0;
    fVar45 = 0.0;
  }
  else {
    auVar5._4_4_ = fVar30;
    auVar5._0_4_ = fVar30;
    auVar5._8_4_ = fVar30;
    auVar5._12_4_ = fVar30;
    auVar34 = rsqrtps(ZEXT416((uint)fVar30),auVar5);
    fVar42 = auVar34._0_4_;
    fVar44 = auVar34._4_4_;
    fVar43 = auVar34._8_4_;
    fVar45 = auVar34._12_4_;
    fVar40 = (3.0 - fVar42 * fVar42 * fVar30) * fVar42 * 0.5;
    fVar42 = *(float *)((longlong)ppuVar24 + 0xa0) * fVar40;
    fVar44 = *(float *)((longlong)ppuVar24 + 0xa4) * (3.0 - fVar44 * fVar44 * fVar30) * fVar44 * 0.5
    ;
    fVar43 = *(float *)((longlong)ppuVar24 + 0xa8) * (3.0 - fVar43 * fVar43 * fVar30) * fVar43 * 0.5
    ;
    fVar45 = *(float *)((longlong)ppuVar24 + 0xac) * (3.0 - fVar45 * fVar45 * fVar30) * fVar45 * 0.5
    ;
    if (fVar40 * fVar30 < 0.0) goto LAB_140cb4770;
  }
  *(float *)((longlong)ppuVar24 + 0xa0) = fVar42;
  *(float *)((longlong)ppuVar24 + 0xa4) = fVar44;
  *(float *)((longlong)ppuVar24 + 0xa8) = fVar43;
  *(float *)((longlong)ppuVar24 + 0xac) = fVar45;
  *(undefined8 *)((longlong)ppuVar24 + 0x78) = 0x140cb4790;
  cVar9 = FUN_140cb3b10(param_1,(undefined1 *)((longlong)ppuVar24 + 0xa0),2);
  if (cVar9 == '\0') {
    return;
  }
  fVar30 = *(float *)((longlong)ppuVar24 + 0xa0);
  fVar45 = *(float *)((longlong)ppuVar24 + 0xa8);
  *(float *)((longlong)ppuVar24 + 0xe0) = unaff_XMM9_Da;
  *(undefined4 *)((longlong)ppuVar24 + 0xe4) = unaff_XMM9_Db;
  *(undefined4 *)((longlong)ppuVar24 + 0xe8) = unaff_XMM9_Dc;
  *(undefined4 *)((longlong)ppuVar24 + 0xec) = unaff_XMM9_Dd;
  if (((fVar42 == fVar30) && (fVar44 == *(float *)((longlong)ppuVar24 + 0xa4))) &&
     (fVar43 == fVar45)) {
    return;
  }
  *(undefined4 *)((longlong)ppuVar24 + 0xa4) = 0;
  *(float *)((longlong)ppuVar24 + 0xc0) = unaff_XMM11_Da;
  *(undefined4 *)((longlong)ppuVar24 + 0xc4) = unaff_XMM11_Db;
  *(undefined4 *)((longlong)ppuVar24 + 200) = unaff_XMM11_Dc;
  *(undefined4 *)((longlong)ppuVar24 + 0xcc) = unaff_XMM11_Dd;
  *(undefined4 *)((longlong)ppuVar24 + 0xb0) = unaff_XMM12_Da;
  *(undefined4 *)((longlong)ppuVar24 + 0xb4) = unaff_XMM12_Db;
  *(undefined4 *)((longlong)ppuVar24 + 0xb8) = unaff_XMM12_Dc;
  *(undefined4 *)((longlong)ppuVar24 + 0xbc) = unaff_XMM12_Dd;
  fVar30 = fVar45 * fVar45 + fVar30 * fVar30;
  if (1.17549435e-36 <= fVar30) {
    auVar6._4_4_ = fVar30;
    auVar6._0_4_ = fVar30;
    auVar6._8_4_ = fVar30;
    auVar6._12_4_ = fVar30;
    auVar34 = rsqrtps(ZEXT416((uint)fVar30),auVar6);
    fVar44 = auVar34._0_4_;
    fVar45 = auVar34._4_4_;
    fVar40 = auVar34._8_4_;
    fVar35 = auVar34._12_4_;
    fVar44 = (3.0 - fVar44 * fVar44 * fVar30) * fVar44 * 0.5;
    *(float *)((longlong)ppuVar24 + 0xa0) = *(float *)((longlong)ppuVar24 + 0xa0) * fVar44;
    *(float *)((longlong)ppuVar24 + 0xa4) =
         *(float *)((longlong)ppuVar24 + 0xa4) * (3.0 - fVar45 * fVar45 * fVar30) * fVar45 * 0.5;
    *(float *)((longlong)ppuVar24 + 0xa8) =
         *(float *)((longlong)ppuVar24 + 0xa8) * (3.0 - fVar40 * fVar40 * fVar30) * fVar40 * 0.5;
    *(float *)((longlong)ppuVar24 + 0xac) =
         *(float *)((longlong)ppuVar24 + 0xac) * (3.0 - fVar35 * fVar35 * fVar30) * fVar35 * 0.5;
    if (0.0 <= fVar44 * fVar30) {
      fVar30 = *(float *)((longlong)ppuVar24 + 0xa8);
      fVar44 = *(float *)((longlong)ppuVar24 + 0xa0);
      goto LAB_140cb4851;
    }
  }
  fVar44 = 0.0;
  fVar30 = 1.0;
LAB_140cb4851:
  fVar45 = *(float *)(param_2 + 0x10);
  fVar40 = *(float *)((longlong)param_2 + 0x84);
  fVar35 = fVar40 * fVar40 + fVar45 * fVar45;
  if (1.17549435e-36 < fVar35) {
    auVar34 = rsqrtss(ZEXT416((uint)fVar35),ZEXT416((uint)fVar35));
    fVar37 = auVar34._0_4_;
    fVar35 = fVar35 * (3.0 - fVar35 * fVar37 * fVar37) * fVar37 * 0.5;
  }
  else {
    fVar35 = 0.0;
  }
  if ((fVar45 == 0.0) && (fVar40 == 0.0)) {
    fVar45 = 0.0;
  }
  else {
    *(undefined8 *)((longlong)ppuVar24 + 0x78) = 0x140cb48ce;
    fVar45 = (float)FUN_1426ce1e4();
  }
  if ((fVar42 == 0.0) && (fVar43 == 0.0)) {
    fVar42 = 0.0;
  }
  else {
    *(undefined8 *)((longlong)ppuVar24 + 0x78) = 0x140cb48ee;
    fVar42 = (float)FUN_1426ce1e4();
  }
  if ((fVar44 != 0.0) || (fVar30 != 0.0)) {
    *(undefined8 *)((longlong)ppuVar24 + 0x78) = 0x140cb490a;
    fVar31 = (float)FUN_1426ce1e4();
  }
  *(undefined8 *)((longlong)ppuVar24 + 0x78) = 0x140cb4923;
  uVar33 = func_0x0001426c40f0(fVar45 - (fVar31 - fVar42));
  *(float *)(param_2 + 0x10) = (float)uVar33 * fVar35;
  *(float *)((longlong)param_2 + 0x84) = (float)((ulonglong)uVar33 >> 0x20) * fVar35;
  return;
}

