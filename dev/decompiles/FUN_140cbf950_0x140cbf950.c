
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cbf950(longlong *param_1,undefined1 *param_2,float param_3,char *param_4)

{
  uint *puVar1;
  longlong lVar2;
  longlong *plVar3;
  code *pcVar4;
  undefined1 auVar5 [16];
  undefined4 uVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  bool bVar9;
  char cVar10;
  byte bVar11;
  undefined4 *puVar12;
  undefined1 (*pauVar13) [16];
  float *pfVar14;
  char cVar15;
  longlong *plVar16;
  char *pcVar17;
  longlong *plVar18;
  byte bVar19;
  uint uVar20;
  longlong *plVar21;
  float fVar22;
  float fVar23;
  float fVar25;
  float fVar26;
  undefined1 auVar24 [16];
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
  undefined1 auStack_e68 [32];
  float *pfStack_e48;
  char *pcStack_e40;
  undefined1 *puStack_e38;
  char *pcStack_e30;
  char cStack_e28;
  char acStack_e27 [15];
  undefined1 auStack_e18 [8];
  float fStack_e10;
  float fStack_e0c;
  float fStack_e08;
  float fStack_e04;
  float fStack_e00;
  float fStack_dfc;
  undefined8 uStack_df8;
  float fStack_df0;
  float fStack_dec;
  float fStack_de8;
  float fStack_de4;
  float fStack_de0;
  float fStack_ddc;
  float fStack_dd8;
  float fStack_dd4;
  float fStack_dd0;
  float fStack_dcc;
  float fStack_dc8;
  float fStack_dc4;
  float fStack_dc0;
  float fStack_dbc;
  undefined1 auStack_db8 [16];
  float fStack_da8;
  float fStack_da4;
  float fStack_da0;
  float fStack_d9c;
  undefined1 auStack_d98 [16];
  char acStack_d88 [512];
  char *pcStack_b88;
  undefined8 uStack_b80;
  undefined1 auStack_b78 [1024];
  undefined1 *puStack_778;
  undefined8 uStack_770;
  undefined4 uStack_768;
  undefined4 uStack_764;
  undefined4 uStack_760;
  undefined4 uStack_75c;
  undefined4 uStack_758;
  undefined4 uStack_754;
  undefined4 uStack_750;
  undefined4 uStack_74c;
  undefined8 uStack_748;
  char acStack_738 [512];
  char *pcStack_538;
  undefined8 uStack_530;
  undefined1 auStack_528 [1024];
  undefined1 *puStack_128;
  undefined8 uStack_120;
  undefined4 uStack_118;
  undefined4 uStack_114;
  undefined4 uStack_110;
  undefined4 uStack_10c;
  undefined4 uStack_108;
  undefined4 uStack_104;
  undefined4 uStack_100;
  undefined4 uStack_fc;
  undefined8 uStack_f8;
  ulonglong local_e8;
  
  local_e8 = _DAT_143ac5f40 ^ (ulonglong)auStack_e68;
  puVar1 = (uint *)(param_1 + 0x21a);
  *(undefined4 *)(param_1 + 0x337) = 0x3f800000;
  *puVar1 = *puVar1 | 0x8000000;
  fVar22 = *(float *)(param_2 + 0x84) * 127.0;
  if (127.0 <= fVar22) {
    fVar22 = 127.0;
  }
  if (fVar22 <= -127.0) {
    fVar22 = -127.0;
  }
  cVar10 = (char)(int)fVar22;
  *(char *)((longlong)param_1 + 0x10f1) = cVar10;
  fVar22 = *(float *)(param_2 + 0x80) * 127.0;
  if (127.0 <= fVar22) {
    fVar22 = 127.0;
  }
  if (fVar22 <= -127.0) {
    fVar22 = -127.0;
  }
  cVar15 = (char)(int)fVar22;
  *(char *)(param_1 + 0x21e) = cVar15;
  if ((cVar10 != '\0') || (cVar15 != '\0')) {
    *(undefined4 *)((longlong)param_1 + 0x10f4) = *(undefined4 *)((longlong)param_1 + 0xe4);
    *(char *)((longlong)param_1 + 0x10f2) = cVar15;
    *(char *)((longlong)param_1 + 0x10f3) = cVar10;
  }
  cStack_e28 = '\0';
  acStack_e27[0] = '\0';
  uStack_df8 = param_4;
  MoverWishWorldPoint(puVar1,&fStack_dd8);
  fStack_de8 = fStack_dd8;
  fStack_de4 = fStack_dd4;
  fStack_de0 = fStack_dd0;
  fStack_ddc = fStack_dcc;
  FUN_140c9f300(puVar1,auStack_db8);
  plVar18 = (longlong *)0x0;
  plVar16 = plVar18;
  plVar21 = plVar18;
  if (0 < (int)param_1[0x1f]) {
    do {
      lVar2 = param_1[0x1e];
      pcStack_e30 = acStack_e27;
      puStack_e38 = auStack_db8;
      pcStack_e40 = &cStack_e28;
      plVar3 = *(longlong **)(lVar2 + 0x28 + (longlong)plVar16);
      pfStack_e48 = &fStack_de8;
      cVar10 = (**(code **)(*plVar3 + 0x80))
                         (plVar3,param_1 + 0x1a,*(undefined4 *)(param_2 + 0x90),param_1 + 0x1a);
      if (cVar10 != '\0') {
        cVar10 = (**(code **)(**(longlong **)(lVar2 + 0x28 + (longlong)plVar16) + 8))();
        bVar9 = true;
        goto LAB_140cbfafc;
      }
      uVar20 = (int)plVar21 + 1;
      plVar16 = plVar16 + 6;
      plVar21 = (longlong *)(ulonglong)uVar20;
    } while ((int)uVar20 < (int)param_1[0x1f]);
  }
  cVar10 = '\x01';
  bVar9 = false;
LAB_140cbfafc:
  pcStack_538 = acStack_738;
  puStack_128 = auStack_528;
  uStack_530 = 0x10;
  pcVar17 = acStack_738;
  if (uStack_df8 != (char *)0x0) {
    pcVar17 = uStack_df8;
  }
  uStack_120 = 0x20;
  uStack_118 = 0;
  uStack_114 = 0;
  uStack_110 = 0;
  uStack_10c = 0;
  uStack_108 = 0;
  uStack_104 = 0;
  uStack_100 = 0;
  uStack_fc = 0;
  uStack_f8 = 0;
  uStack_df8 = pcVar17;
  if (bVar9) {
    if (cStack_e28 == '\0') {
      pcStack_e40 = (char *)CONCAT44(pcStack_e40._4_4_,0x3f800000);
      auStack_e18._4_4_ = fStack_de4 - fStack_dd4;
      auStack_e18._0_4_ = fStack_de8 - fStack_dd8;
      fStack_e10 = fStack_de0 - fStack_dd0;
      fStack_e0c = fStack_ddc - fStack_dcc;
      pfStack_e48 = (float *)CONCAT44(pfStack_e48._4_4_,
                                      param_3 * *(float *)((longlong)param_1 + 0x110c));
      puStack_e38 = param_2;
      pcStack_e30 = pcVar17;
      (**(code **)(*param_1 + 0x78))(param_1,&fStack_e08,auStack_e18,&DAT_14328cd40);
    }
    else {
      fVar22 = (float)MoverRampScalar();
      auStack_e18._0_4_ = fStack_de8;
      auStack_e18._4_4_ = fStack_de4;
      fStack_e10 = fStack_de0;
      fStack_e0c = fStack_ddc;
      if (cVar10 != '\0') {
        auStack_e18._0_4_ = fVar22 * *(float *)(param_1 + 0x18) + fStack_de8;
        auStack_e18._4_4_ = fVar22 * *(float *)((longlong)param_1 + 0xc4) + fStack_de4;
        fStack_e10 = fVar22 * *(float *)(param_1 + 0x19) + fStack_de0;
        fStack_e0c = fVar22 * *(float *)((longlong)param_1 + 0xcc) + fStack_ddc;
      }
      SetCharacterControllerVelocity(param_1[0x35b],auStack_e18);
      (**(code **)(*param_1 + 0x98))(param_1);
      puVar12 = (undefined4 *)FUN_140ca7650(param_1,&fStack_e08,&fStack_de8);
      uVar6 = puVar12[1];
      uVar7 = puVar12[2];
      uVar8 = puVar12[3];
      *(undefined4 *)(param_1 + 0x228) = *puVar12;
      *(undefined4 *)((longlong)param_1 + 0x1144) = uVar6;
      *(undefined4 *)(param_1 + 0x229) = uVar7;
      *(undefined4 *)((longlong)param_1 + 0x114c) = uVar8;
    }
    if (acStack_e27[0] != '\0') {
      FUN_140ca2740(puVar1,auStack_db8);
    }
    goto LAB_140cc0112;
  }
  plVar16 = param_1 + 0x23e;
  if ((*puVar1 & 0x80) == 0) {
    plVar16 = plVar18;
  }
  if (plVar16 == (longlong *)0x0) {
LAB_140cbfcaa:
    bVar9 = false;
  }
  else {
    plVar16 = param_1 + 0x242;
    if ((*puVar1 & 0x80) == 0) {
      plVar16 = (longlong *)&DAT_00000020;
    }
    cVar10 = (char)*plVar16;
    if ((cVar10 != '\x04') && (((cVar10 - 2U & 0xfc) != 0 || (cVar10 == '\x04'))))
    goto LAB_140cbfcaa;
    bVar9 = true;
  }
  FUN_140c9f300(puVar1,auStack_e18);
  if (((*puVar1 & 0x80000c) == 0) && (!bVar9)) {
    if (1.17549435e-36 <=
        (float)auStack_e18._4_4_ * (float)auStack_e18._4_4_ +
        (float)auStack_e18._0_4_ * (float)auStack_e18._0_4_ + fStack_e10 * fStack_e10) {
                    // WARNING: Subroutine does not return
      FUN_140c9e260(puVar1,&fStack_dc8);
    }
  }
  pcStack_e40 = (char *)CONCAT44(pcStack_e40._4_4_,param_3 * *(float *)(param_1 + 0xcd));
  pfStack_e48 = (float *)CONCAT44(pfStack_e48._4_4_,*(undefined4 *)((longlong)param_1 + 0x110c));
  puStack_e38 = param_2;
  pcStack_e30 = pcVar17;
  pauVar13 = (undefined1 (*) [16])
             (**(code **)(*param_1 + 0x78))(param_1,auStack_d98,auStack_e18,param_2 + 0x70);
  fVar22 = *(float *)*pauVar13;
  fVar34 = *(float *)(*pauVar13 + 4);
  fVar35 = *(float *)(*pauVar13 + 8);
  _auStack_e18 = *pauVar13;
  if ((((*puVar1 & 0x80000c) == 0) && (!bVar9)) &&
     (1.17549435e-36 <= fVar34 * fVar34 + fVar22 * fVar22 + fVar35 * fVar35)) {
    fVar36 = 0.0;
    fVar28 = fVar34 * fVar34 + fVar22 * fVar22 + fVar35 * fVar35;
    if (1.17549435e-36 < fVar28) {
      auVar33 = rsqrtss(ZEXT416((uint)fVar28),ZEXT416((uint)fVar28));
      fVar36 = auVar33._0_4_;
      fVar36 = fVar28 * (3.0 - fVar28 * fVar36 * fVar36) * fVar36 * 0.5;
    }
    fVar28 = *(float *)(param_1 + 0x18) * fVar22 + *(float *)((longlong)param_1 + 0xc4) * fVar34 +
             *(float *)(param_1 + 0x19) * fVar35;
    fVar22 = fVar22 - fVar28 * *(float *)(param_1 + 0x18);
    fVar34 = fVar34 - fVar28 * *(float *)((longlong)param_1 + 0xc4);
    fVar35 = fVar35 - fVar28 * *(float *)(param_1 + 0x19);
    if (1.17549435e-36 <= fVar34 * fVar34 + fVar22 * fVar22 + fVar35 * fVar35) {
      fVar23 = fVar22 * fVar22;
      fVar25 = fVar34 * fVar34;
      auVar24._8_4_ = fVar35 * fVar35;
      auVar24._4_4_ = auVar24._8_4_;
      auVar24._0_4_ = auVar24._8_4_;
      auVar24._12_4_ = auVar24._8_4_;
      fVar29 = fVar25 + fVar23 + auVar24._8_4_;
      fVar30 = fVar25 + fVar23 + auVar24._8_4_;
      fVar31 = fVar25 + fVar23 + auVar24._8_4_;
      fVar32 = fVar25 + fVar23 + auVar24._8_4_;
      auVar33._4_4_ = fVar30;
      auVar33._0_4_ = fVar29;
      auVar33._8_4_ = fVar31;
      auVar33._12_4_ = fVar32;
      auVar33 = rsqrtps(auVar24,auVar33);
      fVar23 = auVar33._0_4_;
      fVar25 = auVar33._4_4_;
      fVar26 = auVar33._8_4_;
      fVar27 = auVar33._12_4_;
      auStack_e18._4_4_ = (3.0 - fVar25 * fVar25 * fVar30) * fVar25 * 0.5 * fVar34 * fVar36;
      auStack_e18._0_4_ = (3.0 - fVar23 * fVar23 * fVar29) * fVar23 * 0.5 * fVar22 * fVar36;
      fStack_e10 = (3.0 - fVar26 * fVar26 * fVar31) * fVar26 * 0.5 * fVar35 * fVar36;
      fStack_e0c = (3.0 - fVar27 * fVar27 * fVar32) * fVar27 * 0.5 *
                   (*(float *)(*pauVar13 + 0xc) - fVar28 * *(float *)((longlong)param_1 + 0xcc)) *
                   fVar36;
    }
  }
  FUN_140ca2740(puVar1,auStack_e18);
LAB_140cc0112:
  MoverWishWorldPoint(puVar1,&fStack_da8);
  pcVar17 = uStack_df8;
  bVar19 = 0;
  plVar16 = plVar18;
  plVar21 = plVar18;
  if (0 < (int)param_1[0x1f]) {
    do {
      plVar3 = *(longlong **)(param_1[0x1e] + 0x28 + (longlong)plVar16);
      pcVar4 = *(code **)(*plVar3 + 0x88);
      pfStack_e48 = (float *)CONCAT71(pfStack_e48._1_7_,cStack_e28);
      bVar11 = (*pcVar4)(plVar3,pcVar4,&fStack_da8,pcVar17);
      bVar19 = bVar19 | bVar11;
      uVar20 = (int)plVar21 + 1;
      plVar16 = plVar16 + 6;
      plVar21 = (longlong *)(ulonglong)uVar20;
    } while ((int)uVar20 < (int)param_1[0x1f]);
    if (bVar19 != 0) {
      fStack_e08 = *(float *)(param_1 + 0x228);
      fStack_e04 = *(float *)((longlong)param_1 + 0x1144);
      fStack_e00 = *(float *)(param_1 + 0x229);
      fStack_dfc = *(float *)((longlong)param_1 + 0x114c);
      pfVar14 = (float *)FUN_140ca7700(param_1,auStack_d98,&fStack_e08);
      param_3 = param_3 * *(float *)(param_1 + 0xcd);
      fStack_dd8 = *pfVar14;
      fStack_dd4 = pfVar14[1];
      fStack_dd0 = pfVar14[2];
      fStack_dcc = pfVar14[3];
      auStack_e18._0_4_ = fStack_da8 - fStack_dd8;
      auStack_e18._4_4_ = fStack_da4 - fStack_dd4;
      fStack_e10 = fStack_da0 - fStack_dd0;
      fStack_e0c = fStack_d9c - fStack_dcc;
      if (0.0005 < param_3) {
        auVar5._4_4_ = param_3;
        auVar5._0_4_ = param_3;
        auVar5._8_4_ = param_3;
        auVar5._12_4_ = param_3;
        _auStack_e18 = divps(_auStack_e18,auVar5);
      }
      pcStack_b88 = acStack_d88;
      uStack_b80 = 0x10;
      puStack_778 = auStack_b78;
      uStack_770 = 0x20;
      uStack_748 = 0;
      uStack_768 = 0;
      uStack_764 = 0;
      uStack_760 = 0;
      uStack_75c = 0;
      uStack_758 = 0;
      uStack_754 = 0;
      uStack_750 = 0;
      uStack_74c = 0;
      fVar22 = 1.0;
      if (0.0 < param_3) {
        fVar22 = param_3;
      }
      pcStack_e30 = acStack_d88;
      pcStack_e40 = (char *)CONCAT44(pcStack_e40._4_4_,fVar22);
      pfStack_e48 = (float *)((ulonglong)pfStack_e48 & 0xffffffff00000000);
      puStack_e38 = param_2;
      (**(code **)(*param_1 + 0x78))(param_1,&uStack_df8,auStack_e18,&DAT_14328cd40);
      if (0.0005 < param_3) {
        if ((*(uint *)(param_1 + 0x21a) & 0x80000c) == 0) {
          uStack_df8 = (char *)((ulonglong)uStack_df8 & 0xffffffff);
        }
        FUN_140c9f300(param_1 + 0x21a,&fStack_e08);
        fStack_dc8 = (float)uStack_df8 + fStack_e08;
        fStack_dc4 = uStack_df8._4_4_ + fStack_e04;
        fStack_dc0 = fStack_df0 + fStack_e00;
        fStack_dbc = fStack_dec + fStack_dfc;
        FUN_140ca2740(param_1 + 0x21a,&fStack_dc8);
      }
      if (puStack_778 != auStack_b78) {
        FUN_142cadf00();
      }
      if (pcStack_b88 != acStack_d88) {
        FUN_142cadf00();
      }
    }
  }
  plVar16 = plVar18;
  if (0 < (int)param_1[0x1f]) {
    do {
      (**(code **)(**(longlong **)(param_1[0x1e] + 0x28 + (longlong)plVar18) + 0x90))();
      uVar20 = (int)plVar16 + 1;
      plVar18 = plVar18 + 6;
      plVar16 = (longlong *)(ulonglong)uVar20;
    } while ((int)uVar20 < (int)param_1[0x1f]);
  }
  *(undefined1 *)((longlong)param_1 + 0x1a83) = 1;
  if (puStack_128 != auStack_528) {
    FUN_142cadf00();
  }
  if (pcStack_538 != acStack_738) {
    FUN_142cadf00();
  }
  FUN_1426c3d40(local_e8 ^ (ulonglong)auStack_e68);
  return;
}

