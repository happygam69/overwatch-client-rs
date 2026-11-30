
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cc6740(float *param_1,longlong *param_2)

{
  byte *pbVar1;
  float *pfVar2;
  byte bVar3;
  uint uVar4;
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  float fVar7;
  undefined4 uVar8;
  int iVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  int iVar13;
  undefined8 *puVar14;
  ulonglong uVar15;
  float *pfVar16;
  float *pfVar17;
  int iVar18;
  uint uVar19;
  ulonglong uVar20;
  longlong lVar21;
  undefined8 *puVar22;
  uint *puVar23;
  longlong lVar24;
  byte *pbVar25;
  longlong lVar26;
  undefined8 uVar27;
  undefined8 uVar35;
  undefined1 auVar28 [16];
  undefined1 auVar29 [16];
  undefined1 auVar30 [16];
  float fVar36;
  undefined1 auVar31 [16];
  undefined1 auVar32 [16];
  undefined1 auVar33 [16];
  undefined1 auVar34 [16];
  float fVar37;
  float fVar38;
  float fVar39;
  float fVar41;
  undefined8 uVar40;
  float fVar42;
  float fVar43;
  undefined8 uVar44;
  float fVar45;
  float fVar46;
  float fVar47;
  float fVar48;
  float fVar49;
  float fVar50;
  float fVar51;
  float fVar52;
  float fVar53;
  float fVar54;
  float fVar55;
  float fVar56;
  float fVar57;
  float fVar58;
  float fVar59;
  float fVar60;
  float fVar61;
  float fVar62;
  float fVar63;
  float fVar64;
  float fVar65;
  float fVar66;
  float fVar67;
  float fVar68;
  undefined1 auStack_be8 [32];
  float local_bc8;
  float fStack_bc4;
  float fStack_bc0;
  float fStack_bbc;
  undefined8 local_bb8;
  undefined8 uStack_bb0;
  undefined8 local_ba8;
  undefined8 uStack_ba0;
  undefined8 local_b98 [42];
  float local_a48 [4];
  undefined8 local_a38;
  undefined8 uStack_a30;
  undefined8 local_a28;
  undefined8 uStack_a20;
  undefined8 local_a18;
  undefined8 uStack_a10;
  undefined8 local_a08;
  undefined8 uStack_a00;
  float local_9f8;
  float fStack_9f4;
  float fStack_9f0;
  float fStack_9ec;
  float local_9e8;
  float fStack_9e4;
  float fStack_9e0;
  float fStack_9dc;
  float local_9d8;
  float fStack_9d4;
  float fStack_9d0;
  float fStack_9cc;
  undefined8 local_9c8;
  undefined8 uStack_9c0;
  undefined8 local_9b8;
  undefined8 uStack_9b0;
  float local_9a8;
  float fStack_9a4;
  float fStack_9a0;
  float local_998;
  float fStack_994;
  float fStack_990;
  float fStack_98c;
  float local_988;
  float fStack_984;
  float fStack_980;
  float fStack_97c;
  float local_978;
  float fStack_974;
  float fStack_970;
  float fStack_96c;
  float local_958;
  float fStack_954;
  float fStack_950;
  float local_948;
  float fStack_944;
  float fStack_940;
  float fStack_93c;
  float local_938;
  float fStack_934;
  float fStack_930;
  float fStack_92c;
  float local_928;
  float fStack_924;
  float fStack_920;
  float fStack_91c;
  uint local_908;
  uint auStack_8f8 [4];
  uint auStack_8e8 [4];
  float local_8d8 [256];
  float local_4d8 [256];
  ulonglong local_d8;
  
  local_d8 = _DAT_143ac5f40 ^ (ulonglong)auStack_be8;
  fVar57 = *(float *)(param_2 + 10);
  fVar42 = *(float *)((longlong)param_2 + 0x54);
  fVar43 = *(float *)(param_2 + 0xb);
  fVar47 = *(float *)((longlong)param_2 + 0x5c);
  local_ba8 = param_2[2];
  uStack_ba0 = param_2[3];
  fVar48 = fVar42 + fVar42;
  fVar51 = fVar43 + fVar43;
  lVar24 = *param_2;
  pfVar16 = (float *)param_2[4];
  iVar13 = (int)param_2[5];
  fVar63 = *(float *)(param_2 + 8);
  fVar53 = *(float *)((longlong)param_2 + 0x44);
  fVar54 = *(float *)(param_2 + 9);
  fVar45 = *(float *)((longlong)param_2 + 0x4c);
  fVar37 = fVar57 * (fVar57 + fVar57);
  local_bb8 = param_2[6];
  uStack_bb0 = param_2[7];
  fVar55 = fVar47 * (fVar57 + fVar57);
  fVar50 = *(float *)(param_2 + 0xe);
  fVar61 = *(float *)((longlong)param_2 + 0x74);
  fVar46 = *(float *)(param_2 + 0xf);
  fVar36 = *(float *)((longlong)param_2 + 0x7c);
  fVar49 = fVar61 + fVar61;
  fVar52 = fVar46 + fVar46;
  fVar38 = fVar50 * (fVar50 + fVar50);
  fVar62 = (1.0 - fVar61 * fVar49) - fVar46 * fVar52;
  fVar64 = (1.0 - fVar38) - fVar46 * fVar52;
  fVar65 = (1.0 - fVar38) - fVar61 * fVar49;
  fVar56 = fVar36 * (fVar50 + fVar50);
  fVar58 = fVar36 * fVar49 + fVar50 * fVar52;
  fVar59 = fVar36 * fVar52 + fVar50 * fVar49;
  fVar60 = fVar56 + fVar61 * fVar52;
  fVar39 = fVar50 * fVar52 - fVar36 * fVar49;
  fVar41 = fVar50 * fVar49 - fVar36 * fVar52;
  fVar56 = fVar61 * fVar52 - fVar56;
  uVar4 = *(uint *)(param_2 + 1);
  fVar50 = *(float *)(param_2 + 0xc);
  fVar61 = *(float *)((longlong)param_2 + 100);
  fVar46 = *(float *)(param_2 + 0xd);
  fVar36 = *(float *)((longlong)param_2 + 0x6c);
  fVar38 = *pfVar16;
  fVar49 = pfVar16[1];
  fVar52 = pfVar16[2];
  fVar66 = fVar38 * fVar62 + fVar50 + fVar49 * fVar41 + fVar52 * fVar58;
  fVar67 = fVar38 * fVar59 + fVar61 + fVar49 * fVar64 + fVar52 * fVar56;
  fVar68 = fVar38 * fVar39 + fVar46 + fVar49 * fVar60 + fVar52 * fVar65;
  fVar38 = fVar38 * 0.0 + fVar36 + fVar49 * 0.0 + fVar52 * 0.0;
  if (0 < (int)uVar4) {
    pfVar17 = local_4d8;
    uVar20 = (ulonglong)uVar4;
    do {
      pfVar2 = (float *)((lVar24 - (longlong)local_4d8) + (longlong)pfVar17);
      fVar49 = *pfVar2;
      fVar52 = pfVar2[1];
      fVar7 = pfVar2[2];
      *pfVar17 = (fVar49 * ((1.0 - fVar42 * fVar48) - fVar43 * fVar51) + fVar63 +
                  fVar52 * (fVar57 * fVar48 - fVar47 * fVar51) +
                 fVar7 * (fVar47 * fVar48 + fVar57 * fVar51)) - fVar66;
      pfVar17[1] = (fVar49 * (fVar47 * fVar51 + fVar57 * fVar48) + fVar53 +
                    fVar52 * ((1.0 - fVar37) - fVar43 * fVar51) + fVar7 * (fVar42 * fVar51 - fVar55)
                   ) - fVar67;
      pfVar17[2] = (fVar49 * (fVar57 * fVar51 - fVar47 * fVar48) + fVar54 +
                    fVar52 * (fVar55 + fVar42 * fVar51) + fVar7 * ((1.0 - fVar37) - fVar42 * fVar48)
                   ) - fVar68;
      pfVar17[3] = (fVar49 * 0.0 + fVar45 + fVar52 * 0.0 + fVar7 * 0.0) - fVar38;
      pfVar17 = pfVar17 + 4;
      uVar20 = uVar20 - 1;
    } while (uVar20 != 0);
  }
  fVar57 = 0.0;
  local_8d8[0] = 0.0;
  local_8d8[1] = 0.0;
  local_8d8[2] = 0.0;
  local_8d8[3] = 0.0;
  if (1 < iVar13) {
    pfVar17 = local_8d8;
    uVar20 = (ulonglong)(iVar13 - 1);
    do {
      pfVar17 = pfVar17 + 4;
      pfVar2 = (float *)((longlong)pfVar16 + (0x10 - (longlong)(local_8d8 + 4)) + (longlong)pfVar17)
      ;
      fVar42 = *pfVar2;
      fVar43 = pfVar2[1];
      fVar47 = pfVar2[2];
      *pfVar17 = (fVar42 * fVar62 + fVar50 + fVar43 * fVar41 + fVar47 * fVar58) - fVar66;
      pfVar17[1] = (fVar42 * fVar59 + fVar61 + fVar43 * fVar64 + fVar47 * fVar56) - fVar67;
      pfVar17[2] = (fVar42 * fVar39 + fVar46 + fVar43 * fVar60 + fVar47 * fVar65) - fVar68;
      pfVar17[3] = (fVar42 * 0.0 + fVar36 + fVar43 * 0.0 + fVar47 * 0.0) - fVar38;
      uVar20 = uVar20 - 1;
    } while (uVar20 != 0);
  }
  lVar24 = 2;
  if (*(char *)((longlong)param_2 + 0x84) == -1) {
    local_908 = 0;
  }
  else {
    if (*(char *)((longlong)param_2 + 0x85) == -1) {
      local_908 = 1;
    }
    else if (*(char *)((longlong)param_2 + 0x86) == -1) {
      local_908 = 2;
    }
    else {
      local_908 = 3;
      if (*(char *)((longlong)param_2 + 0x87) != -1) {
        local_908 = 4;
      }
    }
    iVar9 = 0;
    puVar23 = (uint *)((longlong)&local_a08 + 4);
    pbVar25 = (byte *)(param_2 + 0x11);
    do {
      bVar3 = *pbVar25;
      iVar9 = iVar9 + 1;
      pbVar1 = pbVar25 + -4;
      uVar20 = (ulonglong)*pbVar1;
      pbVar25 = pbVar25 + 1;
      puVar23[-1] = (uint)*pbVar1;
      *puVar23 = (uint)bVar3;
      fVar42 = local_4d8[uVar20 * 4];
      fVar43 = local_4d8[uVar20 * 4 + 1];
      fVar47 = local_4d8[uVar20 * 4 + 2];
      fVar63 = local_4d8[uVar20 * 4 + 3];
      uVar20 = (ulonglong)(uint)bVar3;
      puVar23[-0xd] = (uint)fVar42;
      puVar23[-0xc] = (uint)fVar43;
      puVar23[-0xb] = (uint)fVar47;
      puVar23[-10] = (uint)fVar63;
      fVar53 = local_8d8[uVar20 * 4];
      fVar54 = local_8d8[uVar20 * 4 + 1];
      fVar45 = local_8d8[uVar20 * 4 + 2];
      fVar50 = local_8d8[uVar20 * 4 + 3];
      puVar23[-9] = (uint)fVar53;
      puVar23[-8] = (uint)fVar54;
      puVar23[-7] = (uint)fVar45;
      puVar23[-6] = (uint)fVar50;
      puVar23[-0x11] = (uint)(fVar53 - fVar42);
      puVar23[-0x10] = (uint)(fVar54 - fVar43);
      puVar23[-0xf] = (uint)(fVar45 - fVar47);
      puVar23[-0xe] = (uint)(fVar50 - fVar63);
      puVar23 = puVar23 + 0x14;
    } while (iVar9 < (int)local_908);
  }
  fVar63 = fStack_9ec;
  fVar47 = fStack_9f0;
  fVar43 = fStack_9f4;
  fVar42 = local_9f8;
  if ((int)local_908 < 2) {
LAB_142cc6bb0:
    if (local_908 != 0) goto LAB_142cc6be9;
  }
  else {
    if (local_908 == 2) {
      fVar53 = local_9f8 - local_a48[0];
      fVar54 = fStack_9f4 - local_a48[1];
      fVar57 = fStack_9f0 - local_a48[2];
LAB_142cc6b6d:
      fVar53 = fVar53 * fVar53;
      fVar54 = fVar54 * fVar54;
      fVar57 = fVar57 * fVar57;
LAB_142cc6b70:
      fVar57 = fVar53 + fVar54 + fVar57;
    }
    else {
      if (local_908 == 3) {
        fVar57 = (fStack_9f4 - local_a48[1]) * (local_9a8 - local_a48[0]) -
                 (fStack_9a4 - local_a48[1]) * (local_9f8 - local_a48[0]);
        fVar53 = (fStack_9f0 - local_a48[2]) * (fStack_9a4 - local_a48[1]) -
                 (fStack_9a0 - local_a48[2]) * (fStack_9f4 - local_a48[1]);
        fVar54 = (local_9f8 - local_a48[0]) * (fStack_9a0 - local_a48[2]) -
                 (local_9a8 - local_a48[0]) * (fStack_9f0 - local_a48[2]);
        goto LAB_142cc6b6d;
      }
      if (local_908 == 4) {
        fVar53 = ((fStack_9f0 - local_a48[2]) * (fStack_9a4 - local_a48[1]) -
                 (fStack_9a0 - local_a48[2]) * (fStack_9f4 - local_a48[1])) *
                 (local_958 - local_a48[0]);
        fVar54 = ((local_9f8 - local_a48[0]) * (fStack_9a0 - local_a48[2]) -
                 (local_9a8 - local_a48[0]) * (fStack_9f0 - local_a48[2])) *
                 (fStack_954 - local_a48[1]);
        fVar57 = ((fStack_9f4 - local_a48[1]) * (local_9a8 - local_a48[0]) -
                 (fStack_9a4 - local_a48[1]) * (local_9f8 - local_a48[0])) *
                 (fStack_950 - local_a48[2]);
        goto LAB_142cc6b70;
      }
    }
    if (((*(float *)(param_2 + 0x10) * 0.25 <= fVar57) &&
        (fVar57 <= *(float *)(param_2 + 0x10) * 4.0)) && (1.1920929e-07 <= fVar57))
    goto LAB_142cc6bb0;
  }
  local_a08 = 0;
  local_a38 = CONCAT44(local_4d8[1],local_4d8[0]);
  uStack_a30 = CONCAT44(local_4d8[3],local_4d8[2]);
  local_a28 = 0;
  uStack_a20 = 0;
  local_908 = 1;
  local_a48[0] = 0.0 - local_4d8[0];
  local_a48[1] = 0.0 - local_4d8[1];
  local_a48[2] = 0.0 - local_4d8[2];
  local_a48[3] = 0.0 - local_4d8[3];
LAB_142cc6be9:
  uVar19 = local_908;
  fVar45 = local_a48[3];
  fVar54 = local_a48[2];
  fVar53 = local_a48[1];
  fVar57 = local_a48[0];
  param_1[0x15] = 0.0;
  param_1[8] = 0.0;
  param_1[9] = 0.0;
  param_1[10] = 0.0;
  param_1[0xb] = 0.0;
  lVar26 = 2;
  puVar14 = local_b98;
  pfVar16 = local_a48;
  do {
    pfVar17 = pfVar16;
    puVar22 = puVar14;
    puVar14 = puVar22 + 0x10;
    uVar27 = *(undefined8 *)(pfVar17 + 2);
    uVar40 = *(undefined8 *)(pfVar17 + 4);
    uVar44 = *(undefined8 *)(pfVar17 + 6);
    *puVar22 = *(undefined8 *)pfVar17;
    puVar22[1] = uVar27;
    uVar27 = *(undefined8 *)(pfVar17 + 8);
    uVar35 = *(undefined8 *)(pfVar17 + 10);
    puVar22[2] = uVar40;
    puVar22[3] = uVar44;
    uVar40 = *(undefined8 *)(pfVar17 + 0xc);
    uVar44 = *(undefined8 *)(pfVar17 + 0xe);
    puVar22[4] = uVar27;
    puVar22[5] = uVar35;
    uVar27 = *(undefined8 *)(pfVar17 + 0x10);
    uVar35 = *(undefined8 *)(pfVar17 + 0x12);
    puVar22[6] = uVar40;
    puVar22[7] = uVar44;
    uVar40 = *(undefined8 *)(pfVar17 + 0x14);
    uVar44 = *(undefined8 *)(pfVar17 + 0x16);
    puVar22[8] = uVar27;
    puVar22[9] = uVar35;
    uVar27 = *(undefined8 *)(pfVar17 + 0x18);
    uVar35 = *(undefined8 *)(pfVar17 + 0x1a);
    puVar22[10] = uVar40;
    puVar22[0xb] = uVar44;
    uVar40 = *(undefined8 *)(pfVar17 + 0x1c);
    uVar44 = *(undefined8 *)(pfVar17 + 0x1e);
    puVar22[0xc] = uVar27;
    puVar22[0xd] = uVar35;
    puVar22[0xe] = uVar40;
    puVar22[0xf] = uVar44;
    lVar26 = lVar26 + -1;
    pfVar16 = pfVar17 + 0x20;
  } while (lVar26 != 0);
  uVar27 = *(undefined8 *)(pfVar17 + 0x22);
  fVar52 = 0.0;
  uVar40 = *(undefined8 *)(pfVar17 + 0x24);
  uVar44 = *(undefined8 *)(pfVar17 + 0x26);
  *puVar14 = *(undefined8 *)(pfVar17 + 0x20);
  puVar22[0x11] = uVar27;
  uVar27 = *(undefined8 *)(pfVar17 + 0x28);
  uVar35 = *(undefined8 *)(pfVar17 + 0x2a);
  puVar22[0x12] = uVar40;
  puVar22[0x13] = uVar44;
  uVar40 = *(undefined8 *)(pfVar17 + 0x2c);
  uVar44 = *(undefined8 *)(pfVar17 + 0x2e);
  puVar22[0x14] = uVar27;
  puVar22[0x15] = uVar35;
  uVar27 = *(undefined8 *)(pfVar17 + 0x30);
  uVar35 = *(undefined8 *)(pfVar17 + 0x32);
  fVar50 = local_bc8;
  fVar61 = fStack_bc4;
  fVar46 = fStack_bc0;
  fVar36 = fStack_bbc;
  fVar49 = 3.4028235e+38;
  do {
    puVar14[6] = uVar40;
    puVar14[7] = uVar44;
    puVar14[8] = uVar27;
    puVar14[9] = uVar35;
    if (0 < (int)uVar19) {
      uVar20 = (ulonglong)uVar19;
      puVar23 = (uint *)((longlong)&local_a08 + 4);
      lVar26 = 0;
      do {
        *(uint *)((longlong)auStack_8f8 + lVar26) = puVar23[-1];
        puVar14 = (undefined8 *)(ulonglong)*puVar23;
        *(uint *)((longlong)auStack_8e8 + lVar26) = *puVar23;
        uVar20 = uVar20 - 1;
        puVar23 = puVar23 + 0x14;
        lVar26 = lVar26 + 4;
      } while (uVar20 != 0);
    }
    uVar8 = SUB84(puVar14,0);
    uVar11 = uVar19;
    if (uVar19 != 1) {
      if (uVar19 == 2) {
        fVar48 = fVar42 - fVar57;
        fVar51 = fVar43 - fVar53;
        fVar55 = fVar47 - fVar54;
        fVar58 = fVar63 - fVar45;
        fVar37 = fVar57 * fVar48 + fVar53 * fVar51 + fVar54 * fVar55;
        fVar39 = -fVar37;
        fVar41 = -fVar37;
        fVar56 = -fVar37;
        fVar37 = -fVar37;
        auVar30._4_4_ = -(uint)(fVar41 <= 0.0);
        auVar30._0_4_ = -(uint)(fVar39 <= 0.0);
        auVar30._8_4_ = -(uint)(fVar56 <= 0.0);
        auVar30._12_4_ = -(uint)(fVar37 <= 0.0);
        iVar9 = movmskps(uVar8,auVar30);
        if (iVar9 == 0xf) {
          local_a18 = 0x3f8000003f800000;
          uStack_a10 = 0x3f8000003f800000;
          local_908 = 1;
          local_bc8 = -fVar57;
          fStack_bc4 = -fVar53;
          fStack_bc0 = -fVar54;
          fStack_bbc = -fVar45;
          uVar8 = 1;
          fVar50 = local_bc8;
          fVar61 = fStack_bc4;
          fVar46 = fStack_bc0;
          fVar36 = fStack_bbc;
          uVar11 = 1;
        }
        else {
          fVar59 = fVar48 * fVar42 + fVar51 * fVar43 + fVar55 * fVar47;
          auVar28._4_4_ = -(uint)(fVar59 <= 0.0);
          auVar28._0_4_ = -(uint)(fVar59 <= 0.0);
          auVar28._8_4_ = -(uint)(fVar59 <= 0.0);
          auVar28._12_4_ = -(uint)(fVar59 <= 0.0);
          iVar9 = movmskps(iVar9,auVar28);
          if (iVar9 == 0xf) {
            local_a38 = CONCAT44(fStack_9e4,local_9e8);
            uStack_a30 = CONCAT44(fStack_9dc,fStack_9e0);
            local_a28 = CONCAT44(fStack_9d4,local_9d8);
            uStack_a20 = CONCAT44(fStack_9cc,fStack_9d0);
            local_bc8 = -fVar42;
            fStack_bc4 = -fVar43;
            fStack_bc0 = -fVar47;
            fStack_bbc = -fVar63;
            uVar8 = 1;
            local_a08 = local_9b8;
            uStack_a00 = uStack_9b0;
            local_9c8 = 0x3f8000003f800000;
            uStack_9c0 = 0x3f8000003f800000;
            local_908 = 1;
            local_a48[0] = fVar42;
            local_a48[1] = fVar43;
            local_a48[2] = fVar47;
            local_a48[3] = fVar63;
            local_a18 = 0x3f8000003f800000;
            uStack_a10 = 0x3f8000003f800000;
            fVar50 = local_bc8;
            fVar61 = fStack_bc4;
            fVar46 = fStack_bc0;
            fVar36 = fStack_bbc;
            fVar57 = fVar42;
            fVar53 = fVar43;
            fVar54 = fVar47;
            uVar11 = 1;
          }
          else {
            fVar60 = fVar59 + fVar39;
            fVar62 = fVar59 + fVar41;
            fVar64 = fVar59 + fVar56;
            fVar65 = fVar59 + fVar37;
            auVar29._4_4_ = -(uint)(fVar62 <= 0.0);
            auVar29._0_4_ = -(uint)(fVar60 <= 0.0);
            auVar29._8_4_ = -(uint)(fVar64 <= 0.0);
            auVar29._12_4_ = -(uint)(fVar65 <= 0.0);
            iVar9 = movmskps(iVar9,auVar29);
            if (iVar9 == 0xf) {
              uVar8 = 0;
            }
            else {
              local_908 = 2;
              auVar5._4_4_ = fVar62;
              auVar5._0_4_ = fVar60;
              auVar5._8_4_ = fVar64;
              auVar5._12_4_ = fVar65;
              auVar30 = divps(_DAT_142fa62f0,auVar5);
              uVar8 = (undefined4)CONCAT71((uint7)(uint3)((uint)iVar9 >> 8),1);
              fVar50 = (float)(auVar30._0_4_ & -(uint)(1.17549435e-35 < ABS(fVar60)));
              fVar61 = (float)(auVar30._4_4_ & -(uint)(1.17549435e-35 < ABS(fVar62)));
              fVar46 = (float)(auVar30._8_4_ & -(uint)(1.17549435e-35 < ABS(fVar64)));
              fVar36 = (float)(auVar30._12_4_ & -(uint)(1.17549435e-35 < ABS(fVar65)));
              local_a18 = CONCAT44(fVar59 * fVar61,fVar59 * fVar50);
              uStack_a10 = CONCAT44(fVar59 * fVar36,fVar59 * fVar46);
              local_9c8 = CONCAT44(fVar41 * fVar61,fVar39 * fVar50);
              uStack_9c0 = CONCAT44(fVar37 * fVar36,fVar56 * fVar46);
              fVar50 = (fVar42 + fVar57) * fVar51 - (fVar43 + fVar53) * fVar48;
              fVar61 = (fVar43 + fVar53) * fVar55 - (fVar47 + fVar54) * fVar51;
              fVar46 = (fVar47 + fVar54) * fVar48 - (fVar42 + fVar57) * fVar55;
              fVar63 = (fVar63 + fVar45) * fVar58 - (fVar63 + fVar45) * fVar58;
              fStack_bc0 = fVar61 * fVar51 - fVar46 * fVar48;
              local_bc8 = fVar46 * fVar55 - fVar50 * fVar51;
              fStack_bc4 = fVar50 * fVar48 - fVar61 * fVar55;
              fStack_bbc = fVar63 * fVar58 - fVar63 * fVar58;
              fVar50 = local_bc8;
              fVar61 = fStack_bc4;
              fVar46 = fStack_bc0;
              fVar36 = fStack_bbc;
              uVar11 = 2;
            }
          }
        }
      }
      else if (uVar19 == 3) {
        uVar8 = FUN_142cc8d80(&local_bc8,local_a48);
        fVar50 = local_bc8;
        fVar61 = fStack_bc4;
        fVar46 = fStack_bc0;
        fVar36 = fStack_bbc;
        fVar57 = local_a48[0];
        fVar53 = local_a48[1];
        fVar54 = local_a48[2];
        uVar11 = local_908;
        fVar42 = local_9f8;
        fVar43 = fStack_9f4;
        fVar47 = fStack_9f0;
      }
      else {
        if (uVar19 != 4) {
          fVar50 = 0.0;
          fVar61 = 0.0;
          fVar46 = 0.0;
          fVar36 = 0.0;
          local_bc8 = 0.0;
          fStack_bc4 = 0.0;
          fStack_bc0 = 0.0;
          fStack_bbc = 0.0;
          goto LAB_142cc6f9b;
        }
        uVar8 = FUN_142cc7740(&local_bc8,local_a48);
        fVar50 = local_bc8;
        fVar61 = fStack_bc4;
        fVar46 = fStack_bc0;
        fVar36 = fStack_bbc;
        fVar57 = local_a48[0];
        fVar53 = local_a48[1];
        fVar54 = local_a48[2];
        uVar11 = local_908;
        fVar42 = local_9f8;
        fVar43 = fStack_9f4;
        fVar47 = fStack_9f0;
      }
      if ((char)uVar8 != '\0') goto LAB_142cc6f9b;
      param_1[0x15] = 8.40779e-45;
      pfVar16 = local_a48;
      puVar14 = local_b98;
      do {
        pfVar17 = pfVar16 + 0x20;
        uVar27 = puVar14[1];
        uVar40 = puVar14[2];
        uVar44 = puVar14[3];
        puVar22 = puVar14 + 0x10;
        *(undefined8 *)pfVar16 = *puVar14;
        *(undefined8 *)(pfVar16 + 2) = uVar27;
        uVar27 = puVar14[4];
        uVar35 = puVar14[5];
        *(undefined8 *)(pfVar16 + 4) = uVar40;
        *(undefined8 *)(pfVar16 + 6) = uVar44;
        uVar40 = puVar14[6];
        uVar44 = puVar14[7];
        *(undefined8 *)(pfVar16 + 8) = uVar27;
        *(undefined8 *)(pfVar16 + 10) = uVar35;
        uVar27 = puVar14[8];
        uVar35 = puVar14[9];
        *(undefined8 *)(pfVar16 + 0xc) = uVar40;
        *(undefined8 *)(pfVar16 + 0xe) = uVar44;
        uVar40 = puVar14[10];
        uVar44 = puVar14[0xb];
        *(undefined8 *)(pfVar16 + 0x10) = uVar27;
        *(undefined8 *)(pfVar16 + 0x12) = uVar35;
        uVar27 = puVar14[0xc];
        uVar35 = puVar14[0xd];
        *(undefined8 *)(pfVar16 + 0x14) = uVar40;
        *(undefined8 *)(pfVar16 + 0x16) = uVar44;
        uVar40 = puVar14[0xe];
        uVar44 = puVar14[0xf];
        *(undefined8 *)(pfVar16 + 0x18) = uVar27;
        *(undefined8 *)(pfVar16 + 0x1a) = uVar35;
        *(undefined8 *)(pfVar16 + 0x1c) = uVar40;
        *(undefined8 *)(pfVar16 + 0x1e) = uVar44;
        lVar24 = lVar24 + -1;
        pfVar16 = pfVar17;
        puVar14 = puVar22;
      } while (lVar24 != 0);
LAB_142cc7353:
      uVar27 = puVar22[1];
      uVar40 = puVar22[2];
      uVar44 = puVar22[3];
      *(undefined8 *)pfVar17 = *puVar22;
      *(undefined8 *)(pfVar17 + 2) = uVar27;
      uVar27 = puVar22[4];
      uVar35 = puVar22[5];
      *(undefined8 *)(pfVar17 + 4) = uVar40;
      *(undefined8 *)(pfVar17 + 6) = uVar44;
      uVar40 = puVar22[6];
      uVar44 = puVar22[7];
      *(undefined8 *)(pfVar17 + 8) = uVar27;
      *(undefined8 *)(pfVar17 + 10) = uVar35;
      uVar27 = puVar22[8];
      uVar35 = puVar22[9];
      *(undefined8 *)(pfVar17 + 0xc) = uVar40;
      *(undefined8 *)(pfVar17 + 0xe) = uVar44;
      *(undefined8 *)(pfVar17 + 0x10) = uVar27;
      *(undefined8 *)(pfVar17 + 0x12) = uVar35;
      goto LAB_142cc7379;
    }
    fVar50 = -fVar57;
    fVar61 = -fVar53;
    fVar46 = -fVar54;
    fVar36 = -fVar45;
    local_bc8 = fVar50;
    fStack_bc4 = fVar61;
    fStack_bc0 = fVar46;
    fStack_bbc = fVar36;
LAB_142cc6f9b:
    fVar63 = fVar57;
    fVar45 = fVar53;
    fVar37 = fVar54;
    if (uVar11 != 1) {
      if (uVar11 == 2) {
        fVar63 = (float)local_9c8 * fVar42 + (float)local_a18 * fVar57;
        fVar45 = local_9c8._4_4_ * fVar43 + local_a18._4_4_ * fVar53;
        fVar37 = (float)uStack_9c0 * fVar47 + (float)uStack_a10 * fVar54;
      }
      else if (uVar11 == 3) {
        fVar63 = (float)local_9c8 * fVar42 + (float)local_a18 * fVar57 + local_978 * local_9a8;
        fVar45 = local_9c8._4_4_ * fVar43 + local_a18._4_4_ * fVar53 + fStack_974 * fStack_9a4;
        fVar37 = (float)uStack_9c0 * fVar47 + (float)uStack_a10 * fVar54 + fStack_970 * fStack_9a0;
      }
      else {
        fVar63 = 0.0;
        fVar45 = 0.0;
        fVar37 = 0.0;
        if (uVar11 == 4) {
          fVar63 = (float)local_9c8 * fVar42 + (float)local_a18 * fVar57 + local_978 * local_9a8 +
                   local_928 * local_958;
          fVar45 = local_9c8._4_4_ * fVar43 + local_a18._4_4_ * fVar53 + fStack_974 * fStack_9a4 +
                   fStack_924 * fStack_954;
          fVar37 = (float)uStack_9c0 * fVar47 + (float)uStack_a10 * fVar54 + fStack_970 * fStack_9a0
                   + fStack_920 * fStack_950;
        }
      }
    }
    fVar37 = fVar63 * fVar63 + fVar45 * fVar45 + fVar37 * fVar37;
    auVar6._4_4_ = -(uint)(fVar49 <= fVar37);
    auVar6._0_4_ = -(uint)(fVar49 <= fVar37);
    auVar6._8_4_ = -(uint)(fVar49 <= fVar37);
    auVar6._12_4_ = -(uint)(fVar49 <= fVar37);
    uVar10 = movmskps(uVar8,auVar6);
    if (uVar10 == 0xf) {
      param_1[0x15] = 7.00649e-45;
      pfVar16 = local_a48;
      puVar14 = local_b98;
      do {
        pfVar17 = pfVar16 + 0x20;
        uVar27 = puVar14[1];
        uVar40 = puVar14[2];
        uVar44 = puVar14[3];
        puVar22 = puVar14 + 0x10;
        *(undefined8 *)pfVar16 = *puVar14;
        *(undefined8 *)(pfVar16 + 2) = uVar27;
        uVar27 = puVar14[4];
        uVar35 = puVar14[5];
        *(undefined8 *)(pfVar16 + 4) = uVar40;
        *(undefined8 *)(pfVar16 + 6) = uVar44;
        uVar40 = puVar14[6];
        uVar44 = puVar14[7];
        *(undefined8 *)(pfVar16 + 8) = uVar27;
        *(undefined8 *)(pfVar16 + 10) = uVar35;
        uVar27 = puVar14[8];
        uVar35 = puVar14[9];
        *(undefined8 *)(pfVar16 + 0xc) = uVar40;
        *(undefined8 *)(pfVar16 + 0xe) = uVar44;
        uVar40 = puVar14[10];
        uVar44 = puVar14[0xb];
        *(undefined8 *)(pfVar16 + 0x10) = uVar27;
        *(undefined8 *)(pfVar16 + 0x12) = uVar35;
        uVar27 = puVar14[0xc];
        uVar35 = puVar14[0xd];
        *(undefined8 *)(pfVar16 + 0x14) = uVar40;
        *(undefined8 *)(pfVar16 + 0x16) = uVar44;
        uVar40 = puVar14[0xe];
        uVar44 = puVar14[0xf];
        *(undefined8 *)(pfVar16 + 0x18) = uVar27;
        *(undefined8 *)(pfVar16 + 0x1a) = uVar35;
        *(undefined8 *)(pfVar16 + 0x1c) = uVar40;
        *(undefined8 *)(pfVar16 + 0x1e) = uVar44;
        lVar24 = lVar24 + -1;
        pfVar16 = pfVar17;
        puVar14 = puVar22;
      } while (lVar24 != 0);
      goto LAB_142cc7353;
    }
    if (uVar11 == 4) {
      param_1[8] = 0.0;
      param_1[9] = 0.0;
      param_1[10] = 0.0;
      param_1[0xb] = 0.0;
      param_1[0x15] = 5.60519e-45;
      goto LAB_142cc7395;
    }
    if (fVar50 * fVar50 + fVar61 * fVar61 + fVar46 * fVar46 <= 1.17549435e-35) {
      param_1[8] = 0.0;
      param_1[9] = 0.0;
      param_1[10] = 0.0;
      param_1[0xb] = 0.0;
      param_1[0x15] = 4.2039e-45;
      goto LAB_142cc7395;
    }
    uVar15 = (ulonglong)(int)uVar11;
    fVar63 = -fVar50;
    fVar53 = -fVar61;
    fVar54 = -fVar46;
    iVar9 = 0;
    iVar18 = 1;
    param_1[8] = fVar63;
    param_1[9] = fVar53;
    param_1[10] = fVar54;
    param_1[0xb] = -fVar36;
    fVar57 = 0.0;
    fVar42 = 0.0;
    fVar43 = 0.0;
    fVar47 = 0.0;
    uVar20 = uVar15;
    if (1 < (int)uVar4) {
      pfVar16 = local_4d8;
      do {
        pfVar16 = pfVar16 + 4;
        fVar45 = (*pfVar16 - local_4d8[0]) * fVar63 + (pfVar16[1] - local_4d8[1]) * fVar53 +
                 (pfVar16[2] - local_4d8[2]) * fVar54;
        auVar31._4_4_ = -(uint)(fVar42 < fVar45);
        auVar31._0_4_ = -(uint)(fVar57 < fVar45);
        auVar31._8_4_ = -(uint)(fVar43 < fVar45);
        auVar31._12_4_ = -(uint)(fVar47 < fVar45);
        uVar11 = movmskps((int)uVar20,auVar31);
        uVar20 = (ulonglong)uVar11;
        if (uVar11 == 0xf) {
          fVar57 = fVar45;
          fVar42 = fVar45;
          fVar43 = fVar45;
          fVar47 = fVar45;
          iVar9 = iVar18;
        }
        iVar18 = iVar18 + 1;
      } while (iVar18 < (int)uVar4);
    }
    *(int *)(&local_a08 + uVar15 * 10) = iVar9;
    uVar10 = 1;
    fVar57 = 0.0;
    fVar42 = 0.0;
    fVar43 = 0.0;
    fVar47 = 0.0;
    uVar11 = 0;
    if (1 < iVar13) {
      pfVar16 = local_8d8;
      do {
        pfVar16 = pfVar16 + 4;
        fVar45 = (*pfVar16 - 0.0) * fVar50 + (pfVar16[1] - 0.0) * fVar61 +
                 (pfVar16[2] - 0.0) * fVar46;
        auVar32._4_4_ = -(uint)(fVar42 < fVar45);
        auVar32._0_4_ = -(uint)(fVar57 < fVar45);
        auVar32._8_4_ = -(uint)(fVar43 < fVar45);
        auVar32._12_4_ = -(uint)(fVar47 < fVar45);
        uVar12 = movmskps((int)uVar20,auVar32);
        uVar20 = (ulonglong)uVar12;
        if (uVar12 == 0xf) {
          fVar57 = fVar45;
          fVar42 = fVar45;
          fVar43 = fVar45;
          fVar47 = fVar45;
          uVar11 = uVar10;
        }
        uVar10 = uVar10 + 1;
      } while ((int)uVar10 < iVar13);
    }
    uVar10 = *(uint *)(&local_a08 + uVar15 * 10);
    lVar26 = (longlong)(int)uVar10;
    fVar52 = (float)((int)fVar52 + 1);
    *(uint *)((longlong)&local_a08 + uVar15 * 0x50 + 4) = uVar11;
    lVar21 = 0;
    fVar57 = local_4d8[lVar26 * 4];
    fVar42 = local_4d8[lVar26 * 4 + 1];
    fVar43 = local_4d8[lVar26 * 4 + 2];
    fVar47 = local_4d8[lVar26 * 4 + 3];
    lVar26 = (longlong)(int)uVar11;
    pfVar17 = (float *)(lVar26 * 2);
    *(float *)(&local_a38 + uVar15 * 10) = fVar57;
    *(float *)((longlong)&local_a38 + uVar15 * 0x50 + 4) = fVar42;
    *(float *)(&uStack_a30 + uVar15 * 10) = fVar43;
    *(float *)((longlong)&uStack_a30 + uVar15 * 0x50 + 4) = fVar47;
    fVar45 = local_8d8[lVar26 * 4];
    fVar49 = local_8d8[lVar26 * 4 + 1];
    fVar39 = local_8d8[lVar26 * 4 + 2];
    fVar41 = local_8d8[lVar26 * 4 + 3];
    *(float *)(&local_a28 + uVar15 * 10) = fVar45;
    *(float *)((longlong)&local_a28 + uVar15 * 0x50 + 4) = fVar49;
    *(float *)(&uStack_a20 + uVar15 * 10) = fVar39;
    *(float *)((longlong)&uStack_a20 + uVar15 * 0x50 + 4) = fVar41;
    local_a48[uVar15 * 0x14] = fVar45 - fVar57;
    local_a48[uVar15 * 0x14 + 1] = fVar49 - fVar42;
    local_a48[uVar15 * 0x14 + 2] = fVar39 - fVar43;
    local_a48[uVar15 * 0x14 + 3] = fVar41 - fVar47;
    if (0 < (int)uVar19) {
      do {
        if ((uVar10 == auStack_8f8[lVar21]) && (uVar11 == auStack_8e8[lVar21])) {
          param_1[0x15] = 2.8026e-45;
          goto LAB_142cc7379;
        }
        lVar21 = lVar21 + 1;
      } while (lVar21 < (int)uVar19);
    }
    if (fVar52 == 2.8026e-44) break;
    lVar26 = 2;
    puVar14 = local_b98;
    pfVar16 = local_a48;
    do {
      pfVar17 = pfVar16;
      puVar22 = puVar14;
      puVar14 = puVar22 + 0x10;
      uVar27 = *(undefined8 *)(pfVar17 + 2);
      uVar40 = *(undefined8 *)(pfVar17 + 4);
      uVar44 = *(undefined8 *)(pfVar17 + 6);
      *puVar22 = *(undefined8 *)pfVar17;
      puVar22[1] = uVar27;
      uVar27 = *(undefined8 *)(pfVar17 + 8);
      uVar35 = *(undefined8 *)(pfVar17 + 10);
      puVar22[2] = uVar40;
      puVar22[3] = uVar44;
      uVar40 = *(undefined8 *)(pfVar17 + 0xc);
      uVar44 = *(undefined8 *)(pfVar17 + 0xe);
      puVar22[4] = uVar27;
      puVar22[5] = uVar35;
      uVar27 = *(undefined8 *)(pfVar17 + 0x10);
      uVar35 = *(undefined8 *)(pfVar17 + 0x12);
      puVar22[6] = uVar40;
      puVar22[7] = uVar44;
      uVar40 = *(undefined8 *)(pfVar17 + 0x14);
      uVar44 = *(undefined8 *)(pfVar17 + 0x16);
      puVar22[8] = uVar27;
      puVar22[9] = uVar35;
      uVar27 = *(undefined8 *)(pfVar17 + 0x18);
      uVar35 = *(undefined8 *)(pfVar17 + 0x1a);
      puVar22[10] = uVar40;
      puVar22[0xb] = uVar44;
      uVar40 = *(undefined8 *)(pfVar17 + 0x1c);
      uVar44 = *(undefined8 *)(pfVar17 + 0x1e);
      puVar22[0xc] = uVar27;
      puVar22[0xd] = uVar35;
      puVar22[0xe] = uVar40;
      puVar22[0xf] = uVar44;
      fVar63 = fStack_9ec;
      fVar47 = fStack_9f0;
      fVar43 = fStack_9f4;
      fVar42 = local_9f8;
      fVar45 = local_a48[3];
      fVar54 = local_a48[2];
      fVar53 = local_a48[1];
      fVar57 = local_a48[0];
      lVar26 = lVar26 + -1;
      pfVar16 = pfVar17 + 0x20;
    } while (lVar26 != 0);
    uVar27 = *(undefined8 *)(pfVar17 + 0x22);
    uVar40 = *(undefined8 *)(pfVar17 + 0x24);
    uVar44 = *(undefined8 *)(pfVar17 + 0x26);
    *puVar14 = *(undefined8 *)(pfVar17 + 0x20);
    puVar22[0x11] = uVar27;
    uVar27 = *(undefined8 *)(pfVar17 + 0x28);
    uVar35 = *(undefined8 *)(pfVar17 + 0x2a);
    puVar22[0x12] = uVar40;
    puVar22[0x13] = uVar44;
    uVar40 = *(undefined8 *)(pfVar17 + 0x2c);
    uVar44 = *(undefined8 *)(pfVar17 + 0x2e);
    puVar22[0x14] = uVar27;
    puVar22[0x15] = uVar35;
    uVar27 = *(undefined8 *)(pfVar17 + 0x30);
    uVar35 = *(undefined8 *)(pfVar17 + 0x32);
    uVar19 = local_908 + 1;
    local_908 = uVar19;
    fVar49 = fVar37;
  } while( true );
  param_1[0x15] = 0.0;
  param_1[8] = fVar63;
  param_1[9] = fVar53;
  param_1[10] = fVar54;
  param_1[0xb] = -fVar36;
LAB_142cc7379:
  uVar10 = (uint)pfVar17;
  fVar57 = local_a48[0];
  fVar53 = local_a48[1];
  fVar54 = local_a48[2];
  uVar11 = local_908;
  fVar42 = local_9f8;
  fVar43 = fStack_9f4;
  fVar47 = fStack_9f0;
LAB_142cc7395:
  fVar63 = (float)local_a28;
  fVar45 = local_a28._4_4_;
  fVar50 = (float)uStack_a20;
  fVar61 = uStack_a20._4_4_;
  if (uVar11 != 1) {
    if (uVar11 == 2) {
      local_a38._0_4_ = local_9e8 * (float)local_9c8 + (float)local_a18 * (float)local_a38;
      local_a38._4_4_ = fStack_9e4 * local_9c8._4_4_ + local_a18._4_4_ * local_a38._4_4_;
      uStack_a30._0_4_ = fStack_9e0 * (float)uStack_9c0 + (float)uStack_a10 * (float)uStack_a30;
      uStack_a30._4_4_ = fStack_9dc * uStack_9c0._4_4_ + uStack_a10._4_4_ * uStack_a30._4_4_;
      fVar63 = local_9d8 * (float)local_9c8 + (float)local_a18 * (float)local_a28;
      fVar45 = fStack_9d4 * local_9c8._4_4_ + local_a18._4_4_ * local_a28._4_4_;
      fVar50 = fStack_9d0 * (float)uStack_9c0 + (float)uStack_a10 * (float)uStack_a20;
      fVar61 = fStack_9cc * uStack_9c0._4_4_ + uStack_a10._4_4_ * uStack_a20._4_4_;
    }
    else if (uVar11 == 3) {
      fVar63 = local_9d8 * (float)local_9c8 + (float)local_a18 * (float)local_a28 +
               local_988 * local_978;
      fVar45 = fStack_9d4 * local_9c8._4_4_ + local_a18._4_4_ * local_a28._4_4_ +
               fStack_984 * fStack_974;
      fVar50 = fStack_9d0 * (float)uStack_9c0 + (float)uStack_a10 * (float)uStack_a20 +
               fStack_980 * fStack_970;
      fVar61 = fStack_9cc * uStack_9c0._4_4_ + uStack_a10._4_4_ * uStack_a20._4_4_ +
               fStack_97c * fStack_96c;
      local_a38._0_4_ =
           local_9e8 * (float)local_9c8 + (float)local_a18 * (float)local_a38 +
           local_998 * local_978;
      local_a38._4_4_ =
           fStack_9e4 * local_9c8._4_4_ + local_a18._4_4_ * local_a38._4_4_ +
           fStack_994 * fStack_974;
      uStack_a30._0_4_ =
           fStack_9e0 * (float)uStack_9c0 + (float)uStack_a10 * (float)uStack_a30 +
           fStack_990 * fStack_970;
      uStack_a30._4_4_ =
           fStack_9dc * uStack_9c0._4_4_ + uStack_a10._4_4_ * uStack_a30._4_4_ +
           fStack_98c * fStack_96c;
    }
    else if (uVar11 == 4) {
      local_a38._0_4_ =
           local_9e8 * (float)local_9c8 + (float)local_a18 * (float)local_a38 +
           local_998 * local_978 + local_948 * local_928;
      local_a38._4_4_ =
           fStack_9e4 * local_9c8._4_4_ + local_a18._4_4_ * local_a38._4_4_ +
           fStack_994 * fStack_974 + fStack_944 * fStack_924;
      uStack_a30._0_4_ =
           fStack_9e0 * (float)uStack_9c0 + (float)uStack_a10 * (float)uStack_a30 +
           fStack_990 * fStack_970 + fStack_940 * fStack_920;
      uStack_a30._4_4_ =
           fStack_9dc * uStack_9c0._4_4_ + uStack_a10._4_4_ * uStack_a30._4_4_ +
           fStack_98c * fStack_96c + fStack_93c * fStack_91c;
      fVar63 = local_9d8 * (float)local_9c8 + (float)local_a18 * (float)local_a28 +
               local_988 * local_978 + local_938 * local_928;
      fVar45 = fStack_9d4 * local_9c8._4_4_ + local_a18._4_4_ * local_a28._4_4_ +
               fStack_984 * fStack_974 + fStack_934 * fStack_924;
      fVar50 = fStack_9d0 * (float)uStack_9c0 + (float)uStack_a10 * (float)uStack_a20 +
               fStack_980 * fStack_970 + fStack_930 * fStack_920;
      fVar61 = fStack_9cc * uStack_9c0._4_4_ + uStack_a10._4_4_ * uStack_a20._4_4_ +
               fStack_97c * fStack_96c + fStack_92c * fStack_91c;
    }
    else {
      local_a38._0_4_ = 0.0;
      local_a38._4_4_ = 0.0;
      uStack_a30._0_4_ = 0.0;
      uStack_a30._4_4_ = 0.0;
      fVar63 = (float)local_a38;
      fVar45 = local_a38._4_4_;
      fVar50 = (float)uStack_a30;
      fVar61 = uStack_a30._4_4_;
    }
  }
  fVar46 = SQRT((fVar63 - (float)local_a38) * (fVar63 - (float)local_a38) +
                (fVar45 - local_a38._4_4_) * (fVar45 - local_a38._4_4_) +
                (fVar50 - (float)uStack_a30) * (fVar50 - (float)uStack_a30));
  param_1[0x10] = fVar46;
  param_1[0x11] = fVar46;
  param_1[0x12] = fVar46;
  param_1[0x13] = fVar46;
  *param_1 = (float)local_a38 + fVar66;
  param_1[1] = local_a38._4_4_ + fVar67;
  param_1[2] = (float)uStack_a30 + fVar68;
  param_1[3] = uStack_a30._4_4_ + fVar38;
  param_1[4] = fVar63 + fVar66;
  param_1[5] = fVar45 + fVar67;
  param_1[6] = fVar50 + fVar68;
  param_1[7] = fVar61 + fVar38;
  param_1[0x14] = fVar52;
  param_1[0xd] = -NAN;
  if (0 < (int)uVar11) {
    uVar20 = (ulonglong)uVar11;
    pfVar16 = param_1 + 0xe;
    pbVar25 = (byte *)((longlong)&local_a08 + 4);
    do {
      *(byte *)(pfVar16 + -1) = pbVar25[-4];
      uVar10 = (uint)*pbVar25;
      *(byte *)pfVar16 = *pbVar25;
      uVar20 = uVar20 - 1;
      pfVar16 = (float *)((longlong)pfVar16 + 1);
      pbVar25 = pbVar25 + 0x50;
    } while (uVar20 != 0);
  }
  fVar63 = 0.0;
  if (uVar11 == 2) {
    fVar45 = fVar42 - fVar57;
    fVar50 = fVar43 - fVar53;
    fVar63 = fVar47 - fVar54;
LAB_142cc75df:
    fVar45 = fVar45 * fVar45;
    fVar50 = fVar50 * fVar50;
    fVar63 = fVar63 * fVar63;
  }
  else {
    if (uVar11 == 3) {
      fVar63 = (fVar43 - fVar53) * (local_9a8 - fVar57) - (fStack_9a4 - fVar53) * (fVar42 - fVar57);
      fVar45 = (fVar47 - fVar54) * (fStack_9a4 - fVar53) - (fStack_9a0 - fVar54) * (fVar43 - fVar53)
      ;
      fVar50 = (fVar42 - fVar57) * (fStack_9a0 - fVar54) - (local_9a8 - fVar57) * (fVar47 - fVar54);
      goto LAB_142cc75df;
    }
    if (uVar11 != 4) goto LAB_142cc75fc;
    fVar45 = ((fVar47 - fVar54) * (fStack_9a4 - fVar53) - (fStack_9a0 - fVar54) * (fVar43 - fVar53))
             * (local_958 - fVar57);
    fVar50 = ((fVar42 - fVar57) * (fStack_9a0 - fVar54) - (local_9a8 - fVar57) * (fVar47 - fVar54))
             * (fStack_954 - fVar53);
    fVar63 = ((fVar43 - fVar53) * (local_9a8 - fVar57) - (fStack_9a4 - fVar53) * (fVar42 - fVar57))
             * (fStack_950 - fVar54);
  }
  fVar63 = fVar45 + fVar50 + fVar63;
LAB_142cc75fc:
  fVar57 = param_1[8];
  fVar42 = param_1[9];
  fVar43 = param_1[10];
  param_1[0xc] = fVar63;
  fVar47 = fVar57 * fVar57 + fVar42 * fVar42 + fVar43 * fVar43;
  if (fVar47 <= 1.17549435e-35) {
    param_1[8] = 0.0;
    param_1[9] = 0.0;
    param_1[10] = 0.0;
    param_1[0xb] = 0.0;
    fVar57 = 0.0;
    fVar42 = 0.0;
    fVar43 = 0.0;
    fVar47 = 0.0;
  }
  else {
    fVar47 = 1.0 / SQRT(fVar47);
    fVar57 = fVar47 * fVar57;
    fVar42 = fVar47 * fVar42;
    fVar43 = fVar47 * fVar43;
    fVar47 = fVar47 * param_1[0xb];
    param_1[8] = fVar57;
    param_1[9] = fVar42;
    param_1[10] = fVar43;
    param_1[0xb] = fVar47;
  }
  if (*(char *)((longlong)param_2 + 0x8c) != '\0') {
    fVar63 = param_1[0x10];
    fVar53 = param_1[0x11];
    fVar54 = param_1[0x12];
    fVar45 = param_1[0x13];
    auVar33._4_4_ = -(uint)(local_bb8._4_4_ + local_ba8._4_4_ < fVar53);
    auVar33._0_4_ = -(uint)((float)local_bb8 + (float)local_ba8 < fVar63);
    auVar33._8_4_ = -(uint)((float)uStack_bb0 + (float)uStack_ba0 < fVar54);
    auVar33._12_4_ = -(uint)(uStack_bb0._4_4_ + uStack_ba0._4_4_ < fVar45);
    iVar13 = movmskps(uVar10,auVar33);
    if ((iVar13 == 0xf) &&
       (auVar34._4_4_ = -(uint)(1.1920929e-07 < fVar53),
       auVar34._0_4_ = -(uint)(1.1920929e-07 < fVar63),
       auVar34._8_4_ = -(uint)(1.1920929e-07 < fVar54),
       auVar34._12_4_ = -(uint)(1.1920929e-07 < fVar45), iVar13 = movmskps(0xf,auVar34),
       iVar13 == 0xf)) {
      param_1[0x10] = fVar63 - ((float)local_bb8 + (float)local_ba8);
      param_1[0x11] = fVar53 - (local_bb8._4_4_ + local_ba8._4_4_);
      param_1[0x12] = fVar54 - ((float)uStack_bb0 + (float)uStack_ba0);
      param_1[0x13] = fVar45 - (uStack_bb0._4_4_ + uStack_ba0._4_4_);
      *param_1 = (float)local_ba8 * fVar57 + *param_1;
      param_1[1] = local_ba8._4_4_ * fVar42 + param_1[1];
      param_1[2] = (float)uStack_ba0 * fVar43 + param_1[2];
      param_1[3] = uStack_ba0._4_4_ * fVar47 + param_1[3];
      param_1[4] = param_1[4] - (float)local_bb8 * fVar57;
      param_1[5] = param_1[5] - local_bb8._4_4_ * fVar42;
      param_1[6] = param_1[6] - (float)uStack_bb0 * fVar43;
      param_1[7] = param_1[7] - uStack_bb0._4_4_ * fVar47;
    }
    else {
      *(undefined8 *)param_1 = *(undefined8 *)(param_1 + 4);
      *(undefined8 *)(param_1 + 2) = *(undefined8 *)(param_1 + 6);
      param_1[0x10] = 0.0;
      param_1[0x11] = 0.0;
      param_1[0x12] = 0.0;
      param_1[0x13] = 0.0;
    }
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_d8 ^ (ulonglong)auStack_be8);
}

