
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cb2220(longlong *param_1)

{
  uint *puVar1;
  uint uVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  char cVar9;
  int iVar10;
  int iVar11;
  float *pfVar12;
  longlong lVar13;
  float fVar14;
  float fVar19;
  float fVar20;
  undefined1 auVar15 [16];
  undefined1 auVar16 [16];
  undefined1 auVar17 [16];
  float fVar21;
  undefined1 auVar18 [16];
  float fVar22;
  float fVar23;
  float fVar24;
  undefined1 auVar25 [16];
  undefined1 auVar26 [16];
  undefined1 auVar27 [16];
  float fVar28;
  undefined1 auVar29 [16];
  float fVar30;
  float fVar31;
  float fVar32;
  float fVar33;
  float fVar34;
  float fVar35;
  float afStackX_8 [2];
  float fStack_c8;
  float fStack_c4;
  float fStack_c0;
  float fStack_bc;
  float fStack_b8;
  float fStack_b4;
  float fStack_b0;
  float fStack_ac;
  float fStack_a8;
  float fStack_a4;
  float fStack_a0;
  float fStack_9c;
  
  lVar13 = param_1[0x10f];
  iVar11 = (int)param_1[0x12d];
  if (((int)lVar13 == 0) && (iVar11 == 0)) {
    return;
  }
  puVar1 = (uint *)(param_1 + 0x21a);
  fVar33 = *(float *)(param_1 + 0x22a);
  fVar34 = *(float *)((longlong)param_1 + 0x1154);
  fVar23 = *(float *)(param_1 + 0x22b);
  fVar24 = *(float *)((longlong)param_1 + 0x115c);
  pfVar12 = (float *)FUN_140c9f300(puVar1,&fStack_a8);
  fVar3 = *(float *)(param_1 + 0x18);
  fVar4 = *(float *)((longlong)param_1 + 0xc4);
  fVar5 = *(float *)(param_1 + 0x19);
  fVar6 = *pfVar12;
  fVar7 = pfVar12[1];
  fVar8 = pfVar12[2];
  fStack_b8 = fVar33;
  fStack_b4 = fVar34;
  fStack_b0 = fVar23;
  fStack_ac = fVar24;
  if (0 < (int)lVar13) {
    fVar30 = (float)DAT_1431107e0;
    fVar22 = fVar34 * fVar34 + fVar33 * fVar33 + fVar23 * fVar23;
    if (1.17549435e-36 < fVar22) {
      auVar29 = rsqrtss(ZEXT416((uint)fVar22),ZEXT416((uint)fVar22));
      fVar31 = auVar29._0_4_;
      fVar22 = fVar22 * (fVar30 - fVar22 * fVar31 * fVar31) * fVar31 * 0.5;
      if (1.1920929e-05 < fVar22) {
        afStackX_8[0] = fVar22;
        FUN_140cb3990(param_1,afStackX_8,0x22);
        fVar22 = afStackX_8[0] / fVar22;
        fStack_b8 = fVar33 * fVar22;
        fStack_b4 = fVar34 * fVar22;
        fStack_b0 = fVar23 * fVar22;
        fStack_ac = fVar24 * fVar22;
      }
    }
    fVar34 = fStack_b0;
    fVar33 = fStack_b8;
    fStack_a4 = 0.0;
    fVar23 = fStack_b8 * fStack_b8 + 0.0 + fStack_b0 * fStack_b0;
    fStack_a8 = fStack_b8;
    fStack_a0 = fStack_b0;
    fStack_9c = fStack_ac;
    if (1.17549435e-36 < fVar23) {
      auVar29 = rsqrtss(ZEXT416((uint)fVar23),ZEXT416((uint)fVar23));
      fVar24 = auVar29._0_4_;
      fVar23 = fVar23 * (fVar30 - fVar23 * fVar24 * fVar24) * fVar24 * 0.5;
      if (1.1920929e-05 < fVar23) {
        afStackX_8[0] = fVar23;
        FUN_140cb3990(param_1,afStackX_8,0x23);
        fStack_b8 = fVar33 * (afStackX_8[0] / fVar23);
        fStack_b0 = fVar34 * (afStackX_8[0] / fVar23);
      }
    }
    FUN_140cb3990(param_1,&fStack_b4,0x24);
    fVar33 = *(float *)((longlong)param_1 + 0x60c);
    if (1.1920929e-05 < fVar33) {
      fStack_a0 = fStack_b0;
      fStack_a4 = fStack_b4 / fVar33;
      fStack_a8 = fStack_b8;
      fStack_9c = fStack_ac;
      cVar9 = FUN_140cb3990(param_1,&fStack_a4,0x25);
      if (cVar9 != '\0') {
        fStack_b4 = fStack_a4 * fVar33;
        fStack_b8 = fStack_a8;
        fStack_b0 = fStack_a0;
        fStack_ac = fStack_9c;
      }
    }
  }
  *(float *)(param_1 + 0x22a) = fStack_b8;
  *(float *)((longlong)param_1 + 0x1154) = fStack_b4;
  *(float *)(param_1 + 0x22b) = fStack_b0;
  *(float *)((longlong)param_1 + 0x115c) = fStack_ac;
  if ((iVar11 < 1) || (iVar10 = (**(code **)(*param_1 + 0xa8))(param_1), iVar10 == 2)) {
LAB_140cb2591:
    FUN_140c9f300(puVar1,&fStack_c8);
    fVar33 = fStack_c8;
    fVar34 = fStack_c4;
    fVar23 = fStack_c0;
    if (iVar11 < 1) goto LAB_140cb2612;
  }
  else {
    FUN_140c9f300(puVar1,&fStack_a8);
    uVar2 = *puVar1;
    fVar33 = fStack_a8;
    fVar34 = fStack_a4;
    fVar23 = fStack_a0;
    fVar24 = fStack_9c;
    if ((uVar2 & 0x1000000) == 0) {
      pfVar12 = (float *)FUN_140c9f110(puVar1,&fStack_b8);
      fStack_a8 = fStack_a8 - *pfVar12;
      fStack_a4 = fStack_a4 - pfVar12[1];
      fStack_a0 = fStack_a0 - pfVar12[2];
      fStack_9c = fStack_9c - pfVar12[3];
      fVar33 = *pfVar12;
      fVar34 = pfVar12[1];
      fVar23 = pfVar12[2];
      fVar24 = pfVar12[3];
    }
    cVar9 = FUN_140cb3b10(param_1,&fStack_a8,1);
    if (cVar9 == '\0') goto LAB_140cb2591;
    if ((uVar2 & 0x1000000) == 0) {
      fStack_a8 = fStack_a8 + fVar33;
      fStack_a4 = fStack_a4 + fVar34;
      fStack_a0 = fStack_a0 + fVar23;
      fStack_9c = fStack_9c + fVar24;
    }
    FUN_140ca2740(puVar1,&fStack_a8);
    FUN_140c9f300(puVar1,&fStack_c8);
  }
  iVar11 = (**(code **)(*param_1 + 0xa8))(param_1);
  fVar33 = fStack_c8;
  fVar34 = fStack_c4;
  fVar23 = fStack_c0;
  if (iVar11 != 2) {
    cVar9 = FUN_140cb3b10(param_1,&fStack_c8,0);
    if (cVar9 != '\0') {
      FUN_140ca2740(puVar1,&fStack_c8);
    }
    iVar11 = 0;
    uVar2 = *(uint *)((longlong)param_1 + 0xe4);
    fVar33 = fStack_c8;
    fVar34 = fStack_c4;
    fVar23 = fStack_c0;
    if (0 < (int)param_1[0x12d]) {
      do {
        lVar13 = (longlong)iVar11 * 0x40 + param_1[300];
        if ((*(uint *)(lVar13 + 0x1c) <= uVar2) && (uVar2 < *(uint *)(lVar13 + 0x20))) {
          fVar24 = fStack_bc;
          if (lVar13 != 0) goto LAB_140cb26d0;
          break;
        }
        iVar11 = iVar11 + 1;
      } while (iVar11 < (int)param_1[0x12d]);
    }
  }
LAB_140cb2612:
  if (0.004 < (*(float *)((longlong)param_1 + 0xc4) * fVar34 + *(float *)(param_1 + 0x18) * fVar33 +
              *(float *)(param_1 + 0x19) * fVar23) - (fVar4 * fVar7 + fVar3 * fVar6 + fVar5 * fVar8)
     ) {
    func_0x000140ca9120(param_1);
  }
                    // WARNING: Read-only address (ram,0x0001431107e0) is written
  return;
LAB_140cb26d0:
  fVar30 = 0.0;
  fVar31 = 0.0;
  fVar22 = 0.0;
  fVar32 = 0.0;
  fStack_b8 = 0.0;
  fStack_b4 = 0.0;
  fStack_b0 = 0.0;
  fStack_ac = 0.0;
  if (*(int *)(lVar13 + 0x28) == 3) {
    iVar10 = *(int *)(lVar13 + 0x2c);
    if (iVar10 == 0) {
      fVar30 = *(float *)(lVar13 + 0x30);
      fStack_b4 = *(float *)(lVar13 + 0x34);
      fVar22 = *(float *)(lVar13 + 0x38);
      fStack_ac = *(float *)(lVar13 + 0x3c);
    }
    else if (iVar10 == 1) {
      fVar30 = *(float *)(lVar13 + 0x30) * 0.0;
      fStack_b4 = *(float *)(lVar13 + 0x34) * 0.0;
      fVar22 = *(float *)(lVar13 + 0x38) * 0.0;
      fStack_ac = *(float *)(lVar13 + 0x3c) * 0.0;
    }
    else if (iVar10 == 2) {
      fVar30 = *(float *)(lVar13 + 0x30);
      fStack_b4 = *(float *)(lVar13 + 0x34);
      fVar22 = *(float *)(lVar13 + 0x38);
      fStack_ac = *(float *)(lVar13 + 0x3c);
    }
    else if (iVar10 == 3) {
      fVar31 = *(float *)(lVar13 + 0x30);
      fVar32 = *(float *)(lVar13 + 0x34);
      fVar35 = *(float *)(lVar13 + 0x38);
      if (fVar32 * fVar32 + fVar31 * fVar31 + fVar35 * fVar35 < 0.0) {
        fVar30 = fVar31;
        fVar22 = fVar35;
        fStack_b4 = fVar32;
        fStack_ac = *(float *)(lVar13 + 0x3c);
      }
    }
    else if (iVar10 == 4) {
      fVar31 = *(float *)(lVar13 + 0x30);
      fVar32 = *(float *)(lVar13 + 0x34);
      fVar35 = *(float *)(lVar13 + 0x38);
      if (0.0 < fVar32 * fVar32 + fVar31 * fVar31 + fVar35 * fVar35) {
        fVar30 = fVar31;
        fVar22 = fVar35;
        fStack_b4 = fVar32;
        fStack_ac = *(float *)(lVar13 + 0x3c);
      }
    }
    auVar15._4_4_ = fVar22;
    auVar15._0_4_ = fVar22;
    auVar15._8_4_ = fVar22;
    auVar15._12_4_ = fVar22;
    auVar16._4_12_ = auVar15._4_12_;
    fStack_a4 = 0.0;
    auVar16._0_4_ = fVar22 * fVar22 + fVar30 * fVar30;
    if (1.17549435e-36 <= auVar16._0_4_) {
      auVar25._4_4_ = auVar16._0_4_;
      auVar25._0_4_ = auVar16._0_4_;
      auVar25._8_4_ = auVar16._0_4_;
      auVar25._12_4_ = auVar16._0_4_;
      auVar29 = rsqrtps(auVar16,auVar25);
      fVar31 = auVar29._0_4_;
      fVar32 = auVar29._4_4_;
      fVar14 = auVar29._8_4_;
      fVar28 = auVar29._12_4_;
      auVar17._0_4_ = fVar31 * 0.5;
      auVar17._4_4_ = fVar32 * 0.5;
      auVar17._8_4_ = fVar14 * 0.5;
      auVar17._12_4_ = fVar28 * 0.5;
      fVar35 = (3.0 - fVar31 * fVar31 * auVar16._0_4_) * auVar17._0_4_;
      fVar30 = fVar30 * fVar35;
      fStack_a4 = (3.0 - fVar32 * fVar32 * auVar16._0_4_) * auVar17._4_4_ * 0.0;
      fVar22 = fVar22 * (3.0 - fVar14 * fVar14 * auVar16._0_4_) * auVar17._8_4_;
      fVar32 = fStack_ac * (3.0 - fVar28 * fVar28 * auVar16._0_4_) * auVar17._12_4_;
      fVar35 = fVar35 * auVar16._0_4_;
    }
    else {
      fVar35 = -1.0;
      auVar17 = auVar16;
      fVar32 = fStack_ac;
    }
    fVar31 = fStack_a4;
    fVar14 = fStack_b4 * fStack_b4;
    fStack_b8 = 0.0;
    fStack_b0 = 0.0;
    fStack_a8 = fVar30;
    fStack_a0 = fVar22;
    fStack_9c = fVar32;
    if (1.17549435e-36 <= fVar14) {
      auVar26._4_4_ = fVar14;
      auVar26._0_4_ = fVar14;
      auVar26._8_4_ = fVar14;
      auVar26._12_4_ = fVar14;
      auVar29 = rsqrtps(auVar17,auVar26);
      fVar28 = auVar29._0_4_;
      fVar19 = auVar29._4_4_;
      fVar20 = auVar29._8_4_;
      fVar21 = auVar29._12_4_;
      fStack_b8 = (3.0 - fVar28 * fVar28 * fVar14) * fVar28 * 0.5;
      fVar28 = fStack_b8 * fVar14;
      fStack_b8 = fStack_b8 * 0.0;
      fStack_b4 = (3.0 - fVar19 * fVar19 * fVar14) * fVar19 * 0.5 * fStack_b4;
      fStack_b0 = (3.0 - fVar20 * fVar20 * fVar14) * fVar20 * 0.5 * 0.0;
      fStack_ac = (3.0 - fVar21 * fVar21 * fVar14) * fVar21 * 0.5 * fStack_ac;
      if ((0.0 < fVar28) &&
         (fVar28 = fVar28 - (fVar34 * fStack_b4 + fVar33 * fStack_b8 + fVar23 * fStack_b0),
         0.0 < fVar28)) {
        fStack_c8 = fVar33 + fVar28 * fStack_b8;
        fStack_c4 = fVar34 + fVar28 * fStack_b4;
        fStack_c0 = fVar23 + fVar28 * fStack_b0;
        fStack_bc = fVar24 + fVar28 * fStack_ac;
        FUN_140ca2740(puVar1,&fStack_c8);
        fVar33 = fStack_c8;
        fVar34 = fStack_c4;
        fVar23 = fStack_c0;
        fVar24 = fStack_bc;
      }
    }
    if ((0.0 < fVar35) &&
       (fVar35 = fVar35 - (fVar33 * fVar30 + fVar34 * fVar31 + fVar23 * fVar22), 0.0 < fVar35)) {
      fVar30 = fVar35 * fVar30;
      fVar31 = fVar35 * fVar31;
      fVar22 = fVar35 * fVar22;
      fVar35 = fVar35 * fVar32;
LAB_140cb2a84:
      fStack_c8 = fVar33 + fVar30;
      fStack_c4 = fVar34 + fVar31;
      fStack_c0 = fVar23 + fVar22;
      fStack_bc = fVar24 + fVar35;
      FUN_140ca2740(puVar1,&fStack_c8);
      fVar33 = fStack_c8;
      fVar34 = fStack_c4;
      fVar23 = fStack_c0;
      fVar24 = fStack_bc;
    }
  }
  else if (*(int *)(lVar13 + 0x28) == 4) {
    iVar10 = *(int *)(lVar13 + 0x2c);
    if (iVar10 == 0) {
      fVar30 = *(float *)(lVar13 + 0x30);
      fVar31 = *(float *)(lVar13 + 0x34);
      fVar22 = *(float *)(lVar13 + 0x38);
      fVar32 = *(float *)(lVar13 + 0x3c);
    }
    else if (iVar10 == 1) {
      fVar30 = *(float *)(lVar13 + 0x30) * 0.0;
      fVar31 = *(float *)(lVar13 + 0x34) * 0.0;
      fVar22 = *(float *)(lVar13 + 0x38) * 0.0;
      fVar32 = *(float *)(lVar13 + 0x3c) * 0.0;
    }
    else if (iVar10 == 2) {
      fVar30 = *(float *)(lVar13 + 0x30);
      fVar31 = *(float *)(lVar13 + 0x34);
      fVar22 = *(float *)(lVar13 + 0x38);
      fVar32 = *(float *)(lVar13 + 0x3c);
    }
    else if (iVar10 == 3) {
      fVar35 = *(float *)(lVar13 + 0x30);
      fVar14 = *(float *)(lVar13 + 0x34);
      fVar28 = *(float *)(lVar13 + 0x38);
      if (fVar14 * fVar14 + fVar35 * fVar35 + fVar28 * fVar28 < 0.0) {
        fVar30 = fVar35;
        fVar31 = fVar14;
        fVar22 = fVar28;
        fVar32 = *(float *)(lVar13 + 0x3c);
      }
    }
    else if (iVar10 == 4) {
      fVar35 = *(float *)(lVar13 + 0x30);
      fVar14 = *(float *)(lVar13 + 0x34);
      fVar28 = *(float *)(lVar13 + 0x38);
      if (0.0 < fVar14 * fVar14 + fVar35 * fVar35 + fVar28 * fVar28) {
        fVar30 = fVar35;
        fVar31 = fVar14;
        fVar22 = fVar28;
        fVar32 = *(float *)(lVar13 + 0x3c);
      }
    }
    auVar29._4_4_ = fVar22;
    auVar29._0_4_ = fVar22;
    auVar29._8_4_ = fVar22;
    auVar29._12_4_ = fVar22;
    auVar18._4_12_ = auVar29._4_12_;
    auVar18._0_4_ = fVar22 * fVar22;
    auVar27._0_4_ = fVar30 * fVar30 + fVar31 * fVar31 + auVar18._0_4_;
    if (1.17549435e-36 <= auVar27._0_4_) {
      auVar27._4_4_ = auVar27._0_4_;
      auVar27._8_4_ = auVar27._0_4_;
      auVar27._12_4_ = auVar27._0_4_;
      auVar29 = rsqrtps(auVar18,auVar27);
      fVar35 = auVar29._0_4_;
      fVar14 = auVar29._4_4_;
      fVar28 = auVar29._8_4_;
      fVar19 = auVar29._12_4_;
      fVar35 = (3.0 - fVar35 * fVar35 * auVar27._0_4_) * fVar35 * 0.5;
      fStack_b8 = fVar30 * fVar35;
      fStack_b4 = fVar31 * (3.0 - fVar14 * fVar14 * auVar27._0_4_) * fVar14 * 0.5;
      fStack_b0 = fVar22 * (3.0 - fVar28 * fVar28 * auVar27._0_4_) * fVar28 * 0.5;
      fStack_ac = fVar32 * (3.0 - fVar19 * fVar19 * auVar27._0_4_) * fVar19 * 0.5;
      fVar35 = fVar35 * auVar27._0_4_;
      if ((0.0 < fVar35) &&
         (fVar35 = fVar35 - (fVar34 * fStack_b4 + fVar33 * fStack_b8 + fVar23 * fStack_b0),
         0.0 < fVar35)) {
        fVar30 = fVar35 * fStack_b8;
        fVar31 = fVar35 * fStack_b4;
        fVar22 = fVar35 * fStack_b0;
        fVar35 = fVar35 * fStack_ac;
        goto LAB_140cb2a84;
      }
    }
  }
  iVar11 = iVar11 + 1;
  if ((int)param_1[0x12d] <= iVar11) goto LAB_140cb2612;
  while ((lVar13 = (longlong)iVar11 * 0x40 + param_1[300], uVar2 < *(uint *)(lVar13 + 0x1c) ||
         (*(uint *)(lVar13 + 0x20) <= uVar2))) {
    iVar11 = iVar11 + 1;
    if ((int)param_1[0x12d] <= iVar11) goto LAB_140cb2612;
  }
  if (lVar13 == 0) goto LAB_140cb2612;
  goto LAB_140cb26d0;
}

