
void FUN_140cb4150(longlong param_1,longlong param_2,float *param_3)

{
  uint *puVar1;
  char cVar2;
  uint uVar3;
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  longlong lVar6;
  float *pfVar7;
  float fVar8;
  float fVar11;
  float fVar12;
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  undefined1 auVar20 [16];
  float fVar21;
  float fVar22;
  float fVar23;
  float fVar24;
  float fVar25;
  float fVar26;
  float fVar27;
  float fVar28;
  float fVar29;
  float local_res8 [2];
  float local_b8;
  float fStack_b4;
  float fStack_b0;
  float fStack_ac;
  float local_a8;
  float fStack_a4;
  float fStack_a0;
  float fStack_9c;
  float local_98;
  float fStack_94;
  float fStack_90;
  float fStack_8c;
  
  FUN_140cb51b0(param_1,param_2,&local_98,local_res8);
  fVar8 = (float)func_0x000140ca72b0(param_1);
  fVar21 = *(float *)(param_1 + 0x5e8);
  puVar1 = (uint *)(param_1 + 0x10d0);
  uVar3 = *puVar1;
  if ((uVar3 & 0x80000c) != 0) {
    if ((uVar3 >> 0x11 & 1) == 0) {
      fVar21 = *(float *)(param_1 + 0x5ec);
    }
    else {
      fVar21 = *(float *)(param_1 + 0x5f0);
    }
  }
  fVar21 = fVar21 * *(float *)(param_1 + 0x5d0);
  lVar6 = param_1 + 0x11f0;
  if ((uVar3 & 0x80) == 0) {
    lVar6 = 0;
  }
  if ((lVar6 == 0) ||
     ((cVar2 = *(char *)(lVar6 + 0x20), cVar2 != '\x04' &&
      (((cVar2 - 2U & 0xfc) != 0 || (cVar2 == '\x04')))))) {
    FUN_140c9f300(puVar1,&local_a8);
    fVar22 = *(float *)(param_1 + 0xc0) * local_a8 + *(float *)(param_1 + 0xc4) * fStack_a4 +
             *(float *)(param_1 + 200) * fStack_a0;
    local_a8 = local_a8 - fVar22 * *(float *)(param_1 + 0xc0);
    fStack_a4 = fStack_a4 - fVar22 * *(float *)(param_1 + 0xc4);
    fStack_a0 = fStack_a0 - fVar22 * *(float *)(param_1 + 200);
    fStack_9c = fStack_9c - fVar22 * *(float *)(param_1 + 0xcc);
    auVar20._4_4_ = fStack_a0;
    auVar20._0_4_ = fStack_a0;
    auVar20._8_4_ = fStack_a0;
    auVar20._12_4_ = fStack_a0;
    auVar9._4_12_ = auVar20._4_12_;
    auVar9._0_4_ = fStack_a0 * fStack_a0;
    fVar22 = fStack_a4 * fStack_a4 + local_a8 * local_a8 + auVar9._0_4_;
    if (1.17549435e-36 <= fVar22) {
      auVar5._4_4_ = fVar22;
      auVar5._0_4_ = fVar22;
      auVar5._8_4_ = fVar22;
      auVar5._12_4_ = fVar22;
      auVar20 = rsqrtps(auVar9,auVar5);
      fVar23 = auVar20._0_4_;
      fVar24 = auVar20._4_4_;
      fVar25 = auVar20._8_4_;
      fVar26 = auVar20._12_4_;
      fVar14 = (3.0 - fVar23 * fVar23 * fVar22) * fVar23 * 0.5;
      fVar23 = local_a8 * fVar14;
      fVar24 = fStack_a4 * (3.0 - fVar24 * fVar24 * fVar22) * fVar24 * 0.5;
      fVar25 = fStack_a0 * (3.0 - fVar25 * fVar25 * fVar22) * fVar25 * 0.5;
      fVar26 = fStack_9c * (3.0 - fVar26 * fVar26 * fVar22) * fVar26 * 0.5;
      fVar22 = fVar22 * fVar14;
    }
    else {
      fVar22 = -1.0;
      fVar23 = local_a8;
      fVar24 = fStack_a4;
      fVar25 = fStack_a0;
      fVar26 = fStack_9c;
    }
    fVar14 = local_res8[0];
    if ((0.0 < local_res8[0]) && (fVar14 = fVar22, fVar22 <= local_res8[0])) {
      fVar14 = local_res8[0];
    }
    fVar23 = fVar22 * fVar23;
    fVar24 = fVar22 * fVar24;
    fVar25 = fVar22 * fVar25;
    fVar26 = fVar22 * fVar26;
    fVar27 = fVar14 * local_98 - fVar23;
    fVar28 = fVar14 * fStack_94 - fVar24;
    fVar29 = fVar14 * fStack_90 - fVar25;
    fVar15 = fVar28 * fVar28 + fVar27 * fVar27 + fVar29 * fVar29;
    if (1.17549435e-36 < fVar15) {
      auVar20 = rsqrtss(ZEXT416((uint)fVar15),ZEXT416((uint)fVar15));
      fVar11 = auVar20._0_4_;
      fVar15 = fVar15 * (3.0 - fVar15 * fVar11 * fVar11) * fVar11 * 0.5;
      if ((0.0 < fVar15) && (0.0 < fVar14)) {
        fVar21 = fVar21 * fVar8;
        fVar15 = fVar21 / fVar15;
        if (1.0 <= fVar15) {
          fVar15 = 1.0;
        }
        if (fVar15 <= 0.0) {
          fVar15 = 0.0;
        }
        fVar8 = fVar15 * fVar27 + fVar23;
        fVar27 = fVar15 * fVar28 + fVar24;
        fVar28 = fVar15 * fVar29 + fVar25;
        fVar15 = fVar15 * (fVar14 * fStack_8c - fVar26) + fVar26;
        if ((1.1920929e-07 < fVar22) &&
           (0.0 < fStack_94 * fVar24 + local_98 * fVar23 + fStack_90 * fVar25)) {
          fVar29 = fVar8 * fVar8;
          fVar11 = fVar27 * fVar27;
          auVar10._8_4_ = fVar28 * fVar28;
          auVar10._4_4_ = auVar10._8_4_;
          auVar10._0_4_ = auVar10._8_4_;
          auVar10._12_4_ = auVar10._8_4_;
          fVar16 = fVar11 + fVar29 + auVar10._8_4_;
          fVar17 = fVar11 + fVar29 + auVar10._8_4_;
          fVar18 = fVar11 + fVar29 + auVar10._8_4_;
          fVar19 = fVar11 + fVar29 + auVar10._8_4_;
          auVar4._4_4_ = fVar17;
          auVar4._0_4_ = fVar16;
          auVar4._8_4_ = fVar18;
          auVar4._12_4_ = fVar19;
          auVar20 = rsqrtps(auVar10,auVar4);
          fVar29 = auVar20._0_4_;
          fVar11 = auVar20._4_4_;
          fVar12 = auVar20._8_4_;
          fVar13 = auVar20._12_4_;
          if (fVar14 - fVar22 <= fVar21) {
            fVar21 = fVar14 - fVar22;
          }
          fVar21 = fVar21 + fVar22;
          fVar8 = fVar8 * (3.0 - fVar29 * fVar29 * fVar16) * fVar29 * 0.5 * fVar21;
          fVar27 = fVar27 * (3.0 - fVar11 * fVar11 * fVar17) * fVar11 * 0.5 * fVar21;
          fVar28 = fVar28 * (3.0 - fVar12 * fVar12 * fVar18) * fVar12 * 0.5 * fVar21;
          fVar15 = fVar15 * (3.0 - fVar13 * fVar13 * fVar19) * fVar13 * 0.5 * fVar21;
        }
        fVar21 = fVar8 - fVar23;
        FUN_140c9f300(puVar1,&local_b8);
        fVar22 = (fVar8 - fVar23) * *param_3;
        fVar8 = (fVar28 - fVar25) * param_3[2];
        local_b8 = local_b8 + fVar22;
        fStack_b4 = fStack_b4 + (fVar27 - fVar24) * param_3[1];
        fStack_b0 = fStack_b0 + fVar8;
        fStack_ac = fStack_ac + (fVar15 - fVar26);
        FUN_140ca2740(puVar1,&local_b8,fVar22,fVar8,fVar21);
      }
    }
  }
  else {
    pfVar7 = (float *)FUN_140c9f300(puVar1,&local_a8);
    local_res8[0] =
         local_res8[0] -
         ((pfVar7[1] - *(float *)(param_2 + 0x24)) * fStack_94 +
          (*pfVar7 - *(float *)(param_2 + 0x20)) * local_98 +
         (pfVar7[2] - *(float *)(param_2 + 0x28)) * fStack_90);
    fVar22 = 0.0;
    if ((0.0 < local_res8[0]) && (fVar22 = fVar21 * fVar8, local_res8[0] <= fVar22)) {
      fVar22 = local_res8[0];
    }
    fVar21 = fVar22 * local_98;
    FUN_140c9f300(puVar1,&local_b8);
    fVar23 = fVar22 * local_98 * *param_3;
    fVar8 = fVar22 * fStack_90 * param_3[2];
    local_b8 = local_b8 + fVar23;
    fStack_b4 = fStack_b4 + fVar22 * fStack_94 * param_3[1];
    fStack_b0 = fStack_b0 + fVar8;
    fStack_ac = fStack_ac + fVar22 * fStack_8c;
    FUN_140ca2740(puVar1,&local_b8,fVar23,fVar8,fVar21);
  }
  return;
}

