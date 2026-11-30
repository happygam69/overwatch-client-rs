
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc0cc0(longlong param_1,longlong param_2)

{
  undefined4 *puVar1;
  char *pcVar2;
  float *pfVar3;
  char cVar4;
  char cVar5;
  uint uVar6;
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  undefined8 uVar14;
  undefined8 uVar15;
  undefined8 uVar16;
  undefined8 uVar17;
  undefined8 uVar18;
  undefined8 uVar19;
  undefined8 uVar20;
  undefined8 uVar21;
  undefined8 uVar22;
  undefined8 uVar23;
  undefined8 uVar24;
  undefined8 uVar25;
  bool bVar26;
  longlong lVar27;
  undefined4 uVar28;
  longlong lVar29;
  longlong lVar30;
  uint uVar31;
  float *pfVar32;
  longlong lVar33;
  int iVar34;
  longlong lVar35;
  undefined8 *puVar36;
  longlong lVar37;
  longlong lVar38;
  int iVar39;
  bool bVar40;
  float fVar41;
  float fVar42;
  float fVar43;
  float fVar44;
  float fVar45;
  float fVar46;
  float fVar47;
  float fVar48;
  float fVar49;
  float fVar50;
  float fVar51;
  float fVar52;
  undefined1 auStack_2d8 [32];
  undefined8 *puStack_2b8;
  undefined8 uStack_2b0;
  longlong local_2a8;
  longlong local_2a0;
  float *pfStack_298;
  longlong local_290;
  longlong local_288;
  longlong lStack_280;
  undefined8 local_278;
  longlong lStack_270;
  undefined8 uStack_268;
  float fStack_260;
  float fStack_25c;
  undefined8 uStack_258;
  undefined8 uStack_250;
  undefined8 uStack_248;
  undefined8 uStack_240;
  undefined8 uStack_238;
  undefined8 uStack_230;
  undefined8 uStack_228;
  undefined8 uStack_220;
  undefined8 uStack_218;
  undefined8 uStack_210;
  undefined8 uStack_208;
  undefined8 uStack_200;
  undefined8 uStack_1f8;
  undefined8 uStack_1f0;
  undefined8 uStack_1e8;
  undefined8 uStack_1e0;
  undefined8 local_1d8;
  undefined8 uStack_1d0;
  undefined4 uStack_1c8;
  undefined4 uStack_1c4;
  undefined4 uStack_1c0;
  undefined4 uStack_1bc;
  undefined8 uStack_1b8;
  undefined8 uStack_1b0;
  float fStack_1a8;
  float fStack_1a4;
  float fStack_1a0;
  float fStack_19c;
  undefined1 auStack_198 [48];
  float fStack_168;
  float fStack_164;
  float fStack_160;
  float fStack_15c;
  int iStack_158;
  int aiStack_148 [32];
  ulonglong local_c8;
  
  local_c8 = _DAT_143ac5f40 ^ (ulonglong)auStack_2d8;
  local_2a0 = (longlong)*(int *)(param_2 + 0x20);
  lVar35 = (longlong)*(int *)(param_2 + 0x24);
  lVar33 = *(longlong *)(param_2 + 0x18);
  lVar38 = *(longlong *)(param_2 + 0x10);
  local_278 = *(undefined8 *)(param_2 + 8);
  local_2a8 = lVar35;
  local_290 = lVar38;
  local_288 = lVar33;
  if (lVar35 <= local_2a0) {
LAB_142cc1372:
                    // WARNING: Subroutine does not return
    FUN_1426c3d40(local_c8 ^ (ulonglong)auStack_2d8);
  }
  pfStack_298 = (float *)(lVar33 + local_2a0 * 4);
LAB_142cc0d90:
  fVar51 = 3.4028235e+38;
  fVar49 = 3.4028235e+38;
  fVar47 = 3.4028235e+38;
  fVar45 = 3.4028235e+38;
  if (*pfStack_298 != 1.0) {
    lStack_270 = *(longlong *)(param_1 + 0x288);
    lStack_280 = (longlong)
                 *(int *)((*(longlong *)(param_1 + 0x180) - lVar33) + (longlong)pfStack_298) * 0x1c0
    ;
    lVar33 = lStack_280 + lStack_270;
    cVar4 = *(char *)(lStack_280 + 0x1b2 + lStack_270);
    if (*(char *)(lStack_280 + 0x19a + lStack_270) != '\f') {
      uStack_258 = *(undefined8 *)(lVar33 + 0x50);
      uStack_250 = *(undefined8 *)(lVar33 + 0x58);
      bVar26 = false;
      iVar39 = 0;
      lVar35 = 0;
      uStack_248 = *(undefined8 *)(lVar33 + 0x60);
      uStack_240 = *(undefined8 *)(lVar33 + 0x68);
      uStack_238 = *(undefined8 *)(lVar33 + 0x70);
      uStack_230 = *(undefined8 *)(lVar33 + 0x78);
      uStack_228 = *(undefined8 *)(lVar33 + 0x80);
      uStack_220 = *(undefined8 *)(lVar33 + 0x88);
      uStack_218 = *(undefined8 *)(lVar33 + 0x90);
      uStack_210 = *(undefined8 *)(lVar33 + 0x98);
      iVar34 = *(int *)(lStack_280 + 0x158 + lStack_270);
      uVar14 = *(undefined8 *)(lVar33 + 0xa0);
      uVar15 = *(undefined8 *)(lVar33 + 0xa8);
      if (iVar34 != -1) {
LAB_142cc0e31:
        uStack_200 = uVar15;
        uStack_208 = uVar14;
        uVar16 = local_278;
        uStack_268 = (longlong)iVar34 * 0xc0;
        uVar6 = *(uint *)(uStack_268 + 0x48 + *(longlong *)(param_1 + 0x2b8));
        lVar38 = local_290;
        lVar33 = lStack_280;
        lVar27 = lStack_270;
        uVar14 = uStack_208;
        uVar15 = uStack_200;
joined_r0x000142cc0e4f:
        do {
          uStack_208._0_4_ = (float)uVar14;
          uStack_208._4_4_ = (float)((ulonglong)uVar14 >> 0x20);
          uStack_200._0_4_ = (float)uVar15;
          uStack_200._4_4_ = (float)((ulonglong)uVar15 >> 0x20);
          local_290 = lVar38;
          lStack_280 = lVar33;
          lStack_270 = lVar27;
          uStack_208 = uVar14;
          uStack_200 = uVar15;
          if ((uVar6 == 0xffffffff) || (0x1f < lVar35)) goto LAB_142cc0fa6;
          uVar31 = uVar6 & 1;
          iVar34 = (int)uVar6 >> 1;
          lVar37 = (longlong)iVar34 * 0x58 + *(longlong *)(param_1 + 0x348);
          uVar6 = *(uint *)((ulonglong)uVar31 * 0xc + 0x1c + lVar37);
          lVar29 = (longlong)*(int *)(lVar37 + (ulonglong)uVar31 * -0xc + 0x20) * 0xc0;
        } while (*(char *)(lVar29 + 0xb0 + *(longlong *)(param_1 + 0x2b8)) != '\x01');
        lVar30 = (longlong)*(int *)(lVar29 + 0x50 + *(longlong *)(param_1 + 0x2b8)) * 0x1c0;
        lVar29 = *(longlong *)(param_1 + 0x288);
        cVar5 = *(char *)(lVar30 + 0x1ac + lVar29);
        if (cVar4 == '\0') {
          bVar40 = cVar5 == '\x02';
LAB_142cc0ef3:
          if (!bVar40) goto joined_r0x000142cc0e4f;
        }
        else {
          if (cVar5 == '\0') goto joined_r0x000142cc0e4f;
          if (cVar5 == '\x01') {
            bVar40 = *(char *)(lVar37 + 0x52) == '\0';
            goto LAB_142cc0ef3;
          }
        }
        puVar36 = (undefined8 *)(lVar30 + 0x50 + lVar29);
        uStack_1f8 = *puVar36;
        uStack_1f0 = puVar36[1];
        aiStack_148[lVar35] = iVar34;
        iVar39 = iVar39 + 1;
        uStack_2b0 = uVar16;
        puVar36 = (undefined8 *)(lVar30 + 0x60 + lVar29);
        uStack_1e8 = *puVar36;
        uStack_1e0 = puVar36[1];
        lVar35 = lVar35 + 1;
        puVar36 = (undefined8 *)(lVar30 + 0x70 + lVar29);
        local_1d8 = *puVar36;
        uStack_1d0 = puVar36[1];
        puVar1 = (undefined4 *)(lVar30 + 0x80 + lVar29);
        uStack_1c8 = *puVar1;
        uStack_1c4 = puVar1[1];
        uStack_1c0 = puVar1[2];
        uStack_1bc = puVar1[3];
        puVar36 = (undefined8 *)(lVar30 + 0x90 + lVar29);
        uStack_1b8 = *puVar36;
        uStack_1b0 = puVar36[1];
        puVar36 = &uStack_258;
        puStack_2b8 = &uStack_1f8;
        if (uVar31 != 0) {
          puVar36 = &uStack_1f8;
          puStack_2b8 = &uStack_258;
        }
        fStack_1a8 = (float)uStack_208;
        fStack_1a4 = uStack_208._4_4_;
        fStack_1a0 = (float)uStack_200;
        fStack_19c = uStack_200._4_4_;
        uVar28 = FUN_142cc5580(lVar37,auStack_198,param_1,puVar36);
        lVar38 = local_290;
        lVar33 = lStack_280;
        lVar27 = lStack_270;
        uVar14 = uStack_208;
        uVar15 = uStack_200;
        if ((iStack_158 != 1) &&
           (auVar7._4_4_ = -(uint)(fStack_164 < fVar47), auVar7._0_4_ = -(uint)(fStack_168 < fVar45)
           , auVar7._8_4_ = -(uint)(fStack_160 < fVar49),
           auVar7._12_4_ = -(uint)(fStack_15c < fVar51), iVar34 = movmskps(uVar28,auVar7),
           iVar34 == 0xf)) {
          bVar26 = true;
          fVar45 = fStack_168;
          fVar47 = fStack_164;
          fVar49 = fStack_160;
          fVar51 = fStack_15c;
        }
        goto joined_r0x000142cc0e4f;
      }
      goto LAB_142cc124c;
    }
    fVar45 = *(float *)(lVar33 + 0x50);
    fVar47 = *(float *)(lVar33 + 0x54);
    fVar49 = *(float *)(lVar33 + 0x58);
    fVar51 = *(float *)(lVar33 + 0x5c);
    goto LAB_142cc1251;
  }
  goto LAB_142cc12dd;
LAB_142cc0fa6:
  iVar34 = *(int *)(uStack_268 + 0x54 + *(longlong *)(param_1 + 0x2b8));
  if (iVar34 == -1) goto code_r0x000142cc0fbb;
  goto LAB_142cc0e31;
code_r0x000142cc0fbb:
  if (bVar26) {
    fVar45 = (1.0 - (float)uStack_208) * fVar45 + (float)uStack_208;
    fVar47 = (1.0 - uStack_208._4_4_) * fVar47 + uStack_208._4_4_;
    fVar49 = (1.0 - (float)uStack_200) * fVar49 + (float)uStack_200;
    fVar51 = (1.0 - uStack_200._4_4_) * fVar51 + uStack_200._4_4_;
    auVar8._4_4_ = -(uint)(0.9999881 < fVar47);
    auVar8._0_4_ = -(uint)(0.9999881 < fVar45);
    auVar8._8_4_ = -(uint)(0.9999881 < fVar49);
    auVar8._12_4_ = -(uint)(0.9999881 < fVar51);
    iVar34 = movmskps(0xffffffff,auVar8);
    if (iVar34 == 0xf) {
      fVar45 = 1.0;
      fVar47 = 1.0;
      fVar49 = 1.0;
      fVar51 = 1.0;
    }
    pfVar32 = (float *)(lVar27 + 0x50 + lVar33);
    *pfStack_298 = fVar45;
    *(undefined1 *)(lVar38 + local_2a0) = 1;
    pcVar2 = (char *)(lVar33 + 0x19a + lVar27);
    *pcVar2 = *pcVar2 + '\x01';
    uVar14 = *(undefined8 *)pfVar32;
    uVar15 = *(undefined8 *)(pfVar32 + 2);
    uVar16 = *(undefined8 *)(pfVar32 + 4);
    uVar17 = *(undefined8 *)(pfVar32 + 6);
    uVar18 = *(undefined8 *)(pfVar32 + 8);
    uVar19 = *(undefined8 *)(pfVar32 + 10);
    uVar20 = *(undefined8 *)(pfVar32 + 0xc);
    uVar21 = *(undefined8 *)(pfVar32 + 0xe);
    uVar22 = *(undefined8 *)(pfVar32 + 0x10);
    uVar23 = *(undefined8 *)(pfVar32 + 0x12);
    uVar24 = *(undefined8 *)(pfVar32 + 0x14);
    uVar25 = *(undefined8 *)(pfVar32 + 0x16);
    if (*(char *)(lVar33 + 0x1ac + lVar27) != '\x02') {
      uStack_268 = CONCAT44(fVar47,fVar45);
      fStack_260 = fVar49;
      fStack_25c = fVar51;
      FUN_142cf6030(pfVar32,&uStack_268);
      pfVar3 = (float *)(lVar33 + 0x90 + lVar27);
      fVar45 = *pfVar3;
      fVar47 = pfVar3[1];
      fVar49 = pfVar3[2];
      fVar51 = pfVar3[3];
      pfVar3 = (float *)(lVar33 + 0x70 + lVar27);
      fVar50 = *pfVar3;
      fVar48 = pfVar3[1];
      fVar52 = pfVar3[2];
      fVar9 = pfVar3[3];
      pfVar3 = (float *)(lVar33 + 0x80 + lVar27);
      fVar10 = *pfVar3;
      fVar11 = pfVar3[1];
      fVar12 = pfVar3[2];
      fVar13 = pfVar3[3];
      *pfVar32 = fVar10;
      pfVar32[1] = fVar11;
      pfVar32[2] = fVar12;
      pfVar32[3] = fVar13;
      pfVar3 = (float *)(lVar33 + 0x60 + lVar27);
      *pfVar3 = fVar45;
      pfVar3[1] = fVar47;
      pfVar3[2] = fVar49;
      pfVar3[3] = fVar51;
      pfVar3 = (float *)(lVar33 + 0x20 + lVar27);
      *pfVar3 = fVar45;
      pfVar3[1] = fVar47;
      pfVar3[2] = fVar49;
      pfVar3[3] = fVar51;
      fVar41 = fVar51 * fVar50 + (fVar52 * fVar47 - fVar49 * fVar48);
      fVar42 = fVar51 * fVar48 + (fVar50 * fVar49 - fVar45 * fVar52);
      fVar43 = fVar51 * fVar52 + (fVar48 * fVar45 - fVar47 * fVar50);
      fVar44 = fVar51 * fVar9 + (fVar9 * fVar51 - fVar51 * fVar9);
      fVar46 = fVar42 * fVar45 - fVar41 * fVar47;
      fVar47 = fVar43 * fVar47 - fVar42 * fVar49;
      fVar45 = fVar41 * fVar49 - fVar43 * fVar45;
      fVar49 = fVar44 * fVar51 - fVar44 * fVar51;
      pfVar3 = (float *)(lVar33 + 0x10 + lVar27);
      *pfVar3 = fVar10 - (fVar47 + fVar47 + fVar50);
      pfVar3[1] = fVar11 - (fVar45 + fVar45 + fVar48);
      pfVar3[2] = fVar12 - (fVar46 + fVar46 + fVar52);
      pfVar3[3] = fVar13 - (fVar49 + fVar49 + fVar9);
    }
    if ((iVar39 == 0x20) && (DAT_1442a0d64 == '\0')) {
      DAT_1442a0d64 = '\x01';
    }
    bVar26 = false;
    lVar38 = 0;
    if (0 < (longlong)iVar39) {
      do {
        lVar33 = (longlong)aiStack_148[lVar38] * 0x58 + *(longlong *)(param_1 + 0x348);
        FUN_142cc56b0(lVar33,param_1,local_278,1);
        if (*(char *)(lVar33 + 0x52) != '\0') {
          bVar26 = true;
        }
        lVar38 = lVar38 + 1;
      } while (lVar38 < iVar39);
      lVar35 = local_2a8;
      lVar33 = local_288;
      lVar38 = local_290;
      if (bVar26) goto LAB_142cc12e2;
      pfVar32 = (float *)(lVar27 + 0x50 + lStack_280);
      lVar33 = lStack_280;
    }
    *(undefined8 *)pfVar32 = uVar14;
    *(undefined8 *)(pfVar32 + 2) = uVar15;
    *(undefined8 *)(pfVar32 + 4) = uVar16;
    *(undefined8 *)(pfVar32 + 6) = uVar17;
    *(undefined8 *)(pfVar32 + 8) = uVar18;
    *(undefined8 *)(pfVar32 + 10) = uVar19;
    *(undefined8 *)(pfVar32 + 0xc) = uVar20;
    *(undefined8 *)(pfVar32 + 0xe) = uVar21;
    *(undefined8 *)(pfVar32 + 0x10) = uVar22;
    *(undefined8 *)(pfVar32 + 0x12) = uVar23;
    *(undefined8 *)(pfVar32 + 0x14) = uVar24;
    *(undefined8 *)(pfVar32 + 0x16) = uVar25;
    pfVar3 = (float *)(lVar33 + 0x60 + lVar27);
    fVar45 = *pfVar3;
    fVar47 = pfVar3[1];
    fVar49 = pfVar3[2];
    fVar51 = pfVar3[3];
    pfVar3 = (float *)(lVar33 + 0x70 + lVar27);
    fVar50 = *pfVar3;
    fVar48 = pfVar3[1];
    fVar52 = pfVar3[2];
    fVar9 = pfVar3[3];
    fVar10 = *pfVar32;
    fVar11 = pfVar32[1];
    fVar12 = pfVar32[2];
    fVar13 = pfVar32[3];
    pfVar32 = (float *)(lVar33 + 0x80 + lVar27);
    *pfVar32 = fVar10;
    pfVar32[1] = fVar11;
    pfVar32[2] = fVar12;
    pfVar32[3] = fVar13;
    pfVar32 = (float *)(lVar33 + 0x90 + lVar27);
    *pfVar32 = fVar45;
    pfVar32[1] = fVar47;
    pfVar32[2] = fVar49;
    pfVar32[3] = fVar51;
    puVar36 = (undefined8 *)(lVar33 + 0xa0 + lVar27);
    *puVar36 = 0x3f8000003f800000;
    puVar36[1] = 0x3f8000003f800000;
    pfVar32 = (float *)(lVar33 + 0x20 + lVar27);
    *pfVar32 = fVar45;
    pfVar32[1] = fVar47;
    pfVar32[2] = fVar49;
    pfVar32[3] = fVar51;
    fVar41 = fVar51 * fVar50 + (fVar52 * fVar47 - fVar49 * fVar48);
    fVar42 = fVar51 * fVar48 + (fVar50 * fVar49 - fVar45 * fVar52);
    fVar43 = fVar51 * fVar52 + (fVar48 * fVar45 - fVar47 * fVar50);
    fVar44 = fVar51 * fVar9 + (fVar9 * fVar51 - fVar51 * fVar9);
    fVar46 = fVar42 * fVar45 - fVar41 * fVar47;
    fVar47 = fVar43 * fVar47 - fVar42 * fVar49;
    fVar45 = fVar41 * fVar49 - fVar43 * fVar45;
    fVar49 = fVar44 * fVar51 - fVar44 * fVar51;
    pfVar32 = (float *)(lVar33 + 0x10 + lVar27);
    *pfVar32 = fVar10 - (fVar47 + fVar47 + fVar50);
    pfVar32[1] = fVar11 - (fVar45 + fVar45 + fVar48);
    pfVar32[2] = fVar12 - (fVar46 + fVar46 + fVar52);
    pfVar32[3] = fVar13 - (fVar49 + fVar49 + fVar9);
    lVar38 = local_290;
  }
  else {
LAB_142cc124c:
    uStack_200 = uVar15;
    uStack_208 = uVar14;
    pfVar32 = (float *)(lStack_280 + 0x50 + lStack_270);
    fVar45 = *pfVar32;
    fVar47 = pfVar32[1];
    fVar49 = pfVar32[2];
    fVar51 = pfVar32[3];
LAB_142cc1251:
    pfVar32 = (float *)(lStack_280 + 0x60 + lStack_270);
    fVar50 = *pfVar32;
    fVar48 = pfVar32[1];
    fVar52 = pfVar32[2];
    fVar9 = pfVar32[3];
    pfVar32 = (float *)(lStack_280 + 0x70 + lStack_270);
    fVar10 = *pfVar32;
    fVar11 = pfVar32[1];
    fVar12 = pfVar32[2];
    fVar13 = pfVar32[3];
    pfVar32 = (float *)(lStack_280 + 0x80 + lStack_270);
    *pfVar32 = fVar45;
    pfVar32[1] = fVar47;
    pfVar32[2] = fVar49;
    pfVar32[3] = fVar51;
    pfVar32 = (float *)(lStack_280 + 0x90 + lStack_270);
    *pfVar32 = fVar50;
    pfVar32[1] = fVar48;
    pfVar32[2] = fVar52;
    pfVar32[3] = fVar9;
    puVar36 = (undefined8 *)(lStack_280 + 0xa0 + lStack_270);
    *puVar36 = 0x3f8000003f800000;
    puVar36[1] = 0x3f8000003f800000;
    pfVar32 = (float *)(lStack_280 + 0x20 + lStack_270);
    *pfVar32 = fVar50;
    pfVar32[1] = fVar48;
    pfVar32[2] = fVar52;
    pfVar32[3] = fVar9;
    fVar41 = fVar9 * fVar10 + (fVar12 * fVar48 - fVar52 * fVar11);
    fVar42 = fVar9 * fVar11 + (fVar10 * fVar52 - fVar50 * fVar12);
    fVar43 = fVar9 * fVar12 + (fVar11 * fVar50 - fVar48 * fVar10);
    fVar44 = fVar9 * fVar13 + (fVar13 * fVar9 - fVar9 * fVar13);
    fVar46 = fVar42 * fVar50 - fVar41 * fVar48;
    fVar48 = fVar43 * fVar48 - fVar42 * fVar52;
    fVar50 = fVar41 * fVar52 - fVar43 * fVar50;
    fVar52 = fVar44 * fVar9 - fVar44 * fVar9;
    pfVar32 = (float *)(lStack_280 + 0x10 + lStack_270);
    *pfVar32 = fVar45 - (fVar48 + fVar48 + fVar10);
    pfVar32[1] = fVar47 - (fVar50 + fVar50 + fVar11);
    pfVar32[2] = fVar49 - (fVar46 + fVar46 + fVar12);
    pfVar32[3] = fVar51 - (fVar52 + fVar52 + fVar13);
  }
  *pfStack_298 = 1.0;
  lVar35 = local_2a8;
  lVar33 = local_288;
LAB_142cc12dd:
  *(undefined1 *)(lVar38 + local_2a0) = 0;
LAB_142cc12e2:
  local_2a0 = local_2a0 + 1;
  pfStack_298 = pfStack_298 + 1;
  if (lVar35 <= local_2a0) goto LAB_142cc1372;
  goto LAB_142cc0d90;
}

