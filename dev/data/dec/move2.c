// ===== sub_140ca7f30 =====

/* WARNING: Instruction at (ram,0x000140ca8518) overlaps instruction at (ram,0x000140ca8513)
    */
/* WARNING: Removing unreachable block (ram,0x000140ca858a) */
/* WARNING: Type propagation algorithm not settling */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* The per-frame position integrator: integrates the static local offset at +0xc0 with the wish
   vector and transform */

void MoverAdvance(MoverBody *mover,float *out_pos,float *wish,float *pos,float scale_a,float scale_b
                 ,void *step_state,void *world)

{
  undefined1 uVar1;
  uint uVar2;
  code *pcVar3;
  undefined1 auVar4 [16];
  char *pcVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  undefined8 uVar13;
  char cVar14;
  longlong lVar15;
  float *pfVar16;
  int *piVar17;
  uchar *puVar18;
  ulonglong uVar19;
  undefined8 *puVar20;
  longlong lVar21;
  int iVar22;
  float *pfVar23;
  uint uVar24;
  ulonglong uVar25;
  void *pvVar26;
  ulonglong uVar27;
  longlong *plVar28;
  undefined8 *puVar29;
  undefined1 *puVar30;
  undefined1 *puVar31;
  undefined1 *puVar32;
  undefined1 *puVar33;
  byte *pbVar34;
  byte *pbVar35;
  ulonglong uVar36;
  MoverBody *pMVar37;
  ulonglong uVar38;
  bool bVar39;
  byte bVar40;
  bool bVar41;
  byte bVar42;
  byte bVar43;
  undefined4 extraout_XMM0_Da;
  undefined4 uVar44;
  undefined8 uVar45;
  float extraout_XMM0_Dc;
  float extraout_XMM0_Dc_00;
  float extraout_XMM0_Dd;
  float extraout_XMM0_Dd_00;
  float fVar46;
  float fVar49;
  float fVar50;
  undefined1 auVar47 [16];
  undefined1 auVar48 [16];
  float fVar51;
  float fVar52;
  float fVar53;
  float fVar54;
  float fVar55;
  float fVar56;
  float fVar57;
  undefined8 auStack_168 [4];
  undefined1 auStack_148 [8];
  undefined4 local_140 [10];
  uint local_118;
  byte local_114 [4];
  float *local_110 [5];
  ulonglong auStack_e8 [2];
  float fStack_d8;
  float fStack_d4;
  float fStack_d0;
  float fStack_cc;
  float local_c8;
  float fStack_c4;
  float fStack_c0;
  float fStack_bc;
  void *local_b8;
  float local_a8;
  float fStack_a4;
  float fStack_a0;
  float fStack_9c;
  ulonglong uStack_68;
  undefined1 local_48 [16];
  
  puVar33 = local_48;
  puVar32 = auStack_148;
  uStack_68 = _DAT_143ac5f40 ^ (ulonglong)auStack_148;
  fVar55 = wish[1];
  fVar54 = wish[2];
  fVar57 = wish[3];
  uVar38 = 0;
  *out_pos = *wish;
  out_pos[1] = fVar55;
  out_pos[2] = fVar54;
  out_pos[3] = fVar57;
  mover->flags_word = mover->flags_word & 0xfffdffff;
  local_b8 = step_state;
  local_110[1] = pos;
  local_110[3] = wish;
  if ((mover->movement_state_bytes[1] == '\0') || (mover->param_block[0x88] == '\0')) {
    bVar40 = 0;
  }
  else {
    bVar40 = 1;
    uVar2 = *(uint *)(mover->_pad0000 + 0xe4);
    if (0 < *(int *)(mover->_pad067c + 0x1c)) {
      uVar19 = uVar38;
      do {
        lVar15 = (longlong)(int)uVar19 * 0x30 + *(longlong *)(mover->_pad067c + 0x14);
        if ((*(uint *)(lVar15 + 0x1c) <= uVar2) && (uVar2 < *(uint *)(lVar15 + 0x20))) {
          if (lVar15 != 0) goto LAB_140ca8010;
          break;
        }
        uVar24 = (int)uVar19 + 1;
        uVar19 = (ulonglong)uVar24;
      } while ((int)uVar24 < *(int *)(mover->_pad067c + 0x1c));
    }
  }
LAB_140ca8076:
  pvVar26 = local_b8;
  pfVar16 = local_110[3];
  if (bVar40 == 0) {
    auStack_168[3] = 0x140ca87e7;
    uVar45 = VariantPosition(mover->world_handle);
    fStack_d8 = scale_b * *pfVar16 + (float)uVar45;
    fStack_d4 = scale_b * pfVar16[1] + (float)((ulonglong)uVar45 >> 0x20);
    fStack_d0 = scale_b * pfVar16[2] + extraout_XMM0_Dc_00;
    fStack_cc = scale_b * pfVar16[3] + extraout_XMM0_Dd_00;
    auStack_168[3] = 0x140ca8807;
    local_c8 = fStack_d8;
    fStack_c4 = fStack_d4;
    fStack_c0 = fStack_d0;
    fStack_bc = fStack_cc;
    SetCharacterControllerVelocity(mover->world_handle,&fStack_d8);
    goto LAB_140ca8807;
  }
  uVar19 = *(longlong *)(mover->_pad0000 + 8) + 0x1e2421a4798a328;
  uVar19 = (uVar19 >> 0x22 | uVar19 * 0x40000000) ^ 0xe1379e3cb308170d;
  local_a8 = (scale_a * *(float *)(mover->_pad0000 + 0xc0) + *local_110[3]) * scale_b +
             *local_110[1];
  fStack_a4 = (scale_a * *(float *)(mover->_pad0000 + 0xc4) + local_110[3][1]) * scale_b +
              local_110[1][1];
  fStack_a0 = (scale_a * *(float *)(mover->_pad0000 + 200) + local_110[3][2]) * scale_b +
              local_110[1][2];
  fStack_9c = (scale_a * *(float *)(mover->_pad0000 + 0xcc) + local_110[3][3]) * scale_b +
              local_110[1][3];
  auStack_168[3] = 0x140ca80d1;
  cVar14 = func_0x000141c5d780(uVar19 >> 0x2b | uVar19 << 0x15,0xe1379e3cb308175d);
  puVar32 = auStack_148;
  if (cVar14 != '\0') {
    auStack_168[3] = 0x140ca80f4;
    MoverWishWorldPoint(&mover->flags_word,&fStack_d8);
    uVar19 = *(longlong *)(mover->_pad0000 + 8) + 0x1e2421a4798a328;
    uVar19 = (uVar19 >> 0x22 | uVar19 * 0x40000000) ^ 0xe1379e3cb308170d;
    uVar25 = uVar19 >> 0x2b | uVar19 << 0x15;
    auStack_168[3] = 0x140ca8133;
    func_0x000140d4d010(auStack_e8,auStack_e8 + 1,local_114,&local_118);
    uVar19 = *(ulonglong *)(uVar25 + 0x110 + (ulonglong)local_118 * 8);
    auStack_e8[1] = uVar19 & auStack_e8[1];
    pbVar34 = (byte *)((uVar19 & auStack_e8[0]) >> (local_114[0] & 0x3f));
    auStack_e8[1] = auStack_e8[1] - (auStack_e8[1] >> 1 & 0x5555555555555555);
    uVar19 = (auStack_e8[1] >> 2 & 0x3333333333333333) + (auStack_e8[1] & 0x3333333333333333);
    uVar19 = *(ulonglong *)
              (*(longlong *)(uVar25 + 0x80) +
              ((((uVar19 >> 4) + uVar19 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
              (ulonglong)*(byte *)((ulonglong)local_118 + 0x130 + uVar25)) * 8);
    puVar20 = local_110 + 1;
    bVar42 = 0;
    pfVar23 = (float *)(((uVar19 >> 0x38 | uVar19 << 8) + 0x4d79452d486f9431 ^
                         *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) +
                        0xcd85133c0ae6db91 ^ (ulonglong)DAT_1438480f3);
    bVar40 = (longlong)pfVar23 < 0;
    auStack_168[3] = 0x140ca820c;
    local_110[1] = pfVar23;
    pfVar16 = (float *)DecodeKeyInPlace();
    iVar22 = (int)pfVar23;
    if (bVar42 == bVar40) {
      if (bVar42 != bVar40) {
        *(int *)((longlong)puVar20 + -0x5791e16) = (int)pfVar16;
        pMVar37 = (MoverBody *)(mover->_pad0000 + 1);
        pbVar35 = pbVar34 + 1;
        puVar29 = (undefined8 *)auStack_148;
        uVar44 = extraout_XMM0_Da;
        if (mover->_pad0000[0] < *pbVar34) {
          *(char *)((longlong)puVar20 + -0x42d0723e) =
               *(char *)((longlong)puVar20 + -0x42d0723e) + (char)pfVar16;
          puVar29 = (undefined8 *)auStack_148;
        }
        goto code_r0x000140ca8232;
      }
      if ((bVar42 != bVar40) || (puVar32 = auStack_148, bVar42 == bVar40))
      goto code_r0x000140ca824b;
    }
    else {
      bVar39 = (char)puVar20 < '\0';
      pbVar35 = pbVar34;
      if (bVar39 != (bool)(bVar40 & 1)) {
        if (bVar39 != (bool)(bVar40 & 1)) {
code_r0x000140ca824b:
          pfVar16 = local_110[1];
          puVar32 = auStack_148;
          goto code_r0x000140ca8243;
        }
        pbVar35 = pbVar34 + 1;
        out(*pbVar34,(short)pfVar23);
      }
      auStack_168[3] = 0x6e2b7c82;
      iVar22 = (int)CONCAT62((int6)((ulonglong)pfVar23 >> 0x10),
                             CONCAT11((char)((ulonglong)pfVar23 >> 8) + 'V',(char)pfVar23)) +
               -0x7ad70951;
      uVar44 = func_0x000140cbf8d8(puVar20,iVar22);
      puVar29 = auStack_168 + 3;
      pMVar37 = mover;
code_r0x000140ca8232:
      *(undefined8 *)((longlong)puVar29 + -8) = 0x140ca823d;
      pfVar16 = (float *)func_0x000140cb022b(uVar44,iVar22 + -0x6742d073);
      mover = (MoverBody *)(ulonglong)((int)pMVar37 + 0x87d4123);
      puVar32 = (undefined1 *)puVar29;
      pbVar34 = pbVar35;
    }
code_r0x000140ca8243:
    puVar33 = (undefined1 *)(ulonglong)(uint)(*(int *)(mover[0x29b16]._pad1528 + 0x65) * 0x4024448b)
    ;
    pvVar26 = *(void **)(puVar33 + -0x70);
    uVar1 = *(undefined1 *)((longlong)pvVar26 + 0x98);
    puVar32[0x20] =
         *(int *)((((longlong)pfVar16 << 0x2b | (ulonglong)pfVar16 >> 0x15) &
                  (longlong)-(int)pbVar34) + 0x3858) < 1;
    *(undefined8 *)(puVar32 + -8) = 0x140ca8290;
    FUN_140cb1c40(mover,uVar1,puVar32 + 0x70,puVar33 + -0x60);
    *(undefined4 *)(puVar32 + 0x38) = 0xffff0001;
    *(undefined2 *)(puVar32 + 0x3c) = 0;
    *(undefined8 *)(puVar32 + -8) = 0x140ca82ab;
    BuildMoverPhysicsCommand(mover,puVar32 + 0x38);
    uVar19 = mover->world_handle;
    *(undefined8 *)(puVar32 + -8) = 0x140ca82bc;
    func_0x000142cbd180(uVar19,puVar32 + 0x38);
    pfVar16 = *(float **)(puVar32 + 0x50);
  }
  iVar22 = *(int *)((longlong)pvVar26 + 0x94);
  *(undefined8 *)(puVar33 + -0x50) = *(undefined8 *)(puVar33 + -0x60);
  *(undefined8 *)(puVar33 + -0x48) = *(undefined8 *)(puVar33 + -0x58);
  fVar55 = *(float *)(mover->param_block + 0x58);
  *(float *)(puVar33 + -0x40) = scale_b;
  *(float *)(puVar33 + -0x3c) = _DAT_143872ebc * fVar55 * scale_b;
  if ((DAT_1439b0ba0 != '\0') && (*(int *)(mover->_pad1a7a + 0xe) < iVar22)) {
    iVar22 = *(int *)(mover->_pad1a7a + 0xe);
  }
  uVar19 = mover->world_handle;
  *(int *)(puVar33 + -0x34) = iVar22;
  puVar33[-0x30] = *(undefined1 *)((longlong)pvVar26 + 0x9a);
  *(undefined4 *)(puVar33 + -0x38) = 0x3ba3d70a;
  *(undefined8 *)(puVar32 + -8) = 0x140ca8328;
  RunCharacterControllerSweep(uVar19,world,puVar33 + -0x50);
  if (DAT_1439b0ba0 != '\0') {
    iVar22 = *(int *)(puVar33 + -0x34) * 100;
    if (500 < iVar22) {
      iVar22 = 500;
    }
    if (iVar22 < *(int *)((longlong)world + 0x640)) {
      iVar22 = *(int *)(mover->_pad1a7a + 0xe) / 2;
      if (iVar22 < _DAT_1439b0bc8) {
        iVar22 = _DAT_1439b0bc8;
      }
    }
    else {
      iVar22 = *(int *)(mover->_pad1a7a + 0xe) * 2;
      if (0x14 < iVar22) {
        iVar22 = 0x14;
      }
    }
    *(int *)(mover->_pad1a7a + 0xe) = iVar22;
  }
  uVar44 = *(undefined4 *)((longlong)world + 0x624);
  uVar6 = *(undefined4 *)((longlong)world + 0x628);
  uVar7 = *(undefined4 *)((longlong)world + 0x62c);
  uVar45 = *(undefined8 *)pfVar16;
  uVar13 = *(undefined8 *)(pfVar16 + 2);
  uVar19 = mover->world_handle;
  *(undefined4 *)(puVar33 + -0x80) = *(undefined4 *)((longlong)world + 0x620);
  *(undefined4 *)(puVar33 + -0x7c) = uVar44;
  *(undefined4 *)(puVar33 + -0x78) = uVar6;
  *(undefined4 *)(puVar33 + -0x74) = uVar7;
  *(undefined8 *)(puVar32 + 0x70) = uVar45;
  *(undefined8 *)(puVar32 + 0x78) = uVar13;
  *(undefined8 *)(puVar32 + -8) = 0x140ca8399;
  uVar45 = FUN_142cbcd10(uVar19,puVar32 + 0x70);
  *(undefined8 *)out_pos = uVar45;
  out_pos[2] = extraout_XMM0_Dc;
  out_pos[3] = extraout_XMM0_Dd;
  uVar2 = *(uint *)((longlong)world + 0x20c);
  lVar15 = (longlong)(int)uVar2;
  if ((int)uVar2 < 1) {
LAB_140ca8807:
    pcVar3 = *(code **)(*(longlong *)mover->_pad0000 + 0x98);
    *(undefined8 *)(puVar32 + -8) = 0x140ca8813;
    (*pcVar3)(mover);
    puVar18 = mover->_pad035c + 600;
    if ((mover->flags_word & 2) == 0) {
      puVar18 = mover->_pad035c + 0x24c;
    }
    fVar55 = mover->timer;
    if (_DAT_142f7aae4 <= mover->timer) {
      fVar55 = _DAT_142f7aae4;
    }
    uVar38 = *(longlong *)(mover->_pad0000 + 8) + 0x1e2421a4798a328;
    uVar38 = (uVar38 >> 0x22 | uVar38 * 0x40000000) ^ 0xe1379e3cb308170d;
    fVar51 = fVar55 * *(float *)puVar18 + *(float *)(mover->_pad10f0 + 0xc);
    fVar55 = *(float *)(mover->_pad0000 + 0xc4);
    fVar54 = *(float *)(mover->_pad0000 + 200);
    fVar57 = *(float *)(mover->_pad0000 + 0xcc);
    *(float *)(puVar33 + -0x80) =
         *(float *)(puVar33 + -0x80) - fVar51 * *(float *)(mover->_pad0000 + 0xc0);
    *(float *)(puVar33 + -0x7c) = *(float *)(puVar33 + -0x7c) - fVar51 * fVar55;
    *(float *)(puVar33 + -0x78) = *(float *)(puVar33 + -0x78) - fVar51 * fVar54;
    *(float *)(puVar33 + -0x74) = *(float *)(puVar33 + -0x74) - fVar51 * fVar57;
    lVar15 = *(longlong *)((uVar38 >> 0x2b | uVar38 << 0x15) + 0x28);
    *(undefined8 *)(puVar32 + -8) = 0x140ca88b9;
    FUN_140c4d5a0((lVar15 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) + 0xb9e8ebfc25914309,
                  puVar33 + -0x80,out_pos);
    *(undefined8 *)(puVar32 + -8) = 0x140ca88c9;
    FUN_140ca2520(&mover->flags_word,puVar33 + -0x80);
    uVar38 = *(ulonglong *)(puVar33 + -0x20);
    *(undefined8 *)(puVar32 + -8) = 0x140ca88d8;
    FUN_1426c3d40(uVar38 ^ (ulonglong)puVar32);
    return;
  }
  mover->flags_word = mover->flags_word | 0x20000;
  fVar55 = *(float *)((longlong)pvVar26 + 0x40);
  fVar54 = *(float *)((longlong)pvVar26 + 0x44);
  fVar57 = *(float *)((longlong)pvVar26 + 0x48);
  auVar48._4_4_ = fVar57;
  auVar48._0_4_ = fVar57;
  auVar48._8_4_ = fVar57;
  auVar48._12_4_ = fVar57;
  auVar47._4_12_ = auVar48._4_12_;
  auVar47._0_4_ = fVar57 * fVar57;
  fVar51 = fVar54 * fVar54 + fVar55 * fVar55 + auVar47._0_4_;
  if (_DAT_142f7aad0 <= fVar51) {
    auVar4._4_4_ = fVar51;
    auVar4._0_4_ = fVar51;
    auVar4._8_4_ = fVar51;
    auVar4._12_4_ = fVar51;
    auVar48 = rsqrtps(auVar47,auVar4);
    fVar56 = auVar48._0_4_;
    fVar53 = auVar48._4_4_;
    fVar49 = auVar48._8_4_;
    auVar47._0_4_ = fVar56 * _DAT_14310fe80;
    auVar47._4_4_ = fVar53 * _UNK_14310fe84;
    auVar47._8_4_ = fVar49 * _UNK_14310fe88;
    auVar47._12_4_ = auVar48._12_4_ * _UNK_14310fe8c;
    fVar52 = (_DAT_14310fe60 - fVar56 * fVar56 * fVar51) * auVar47._0_4_;
    fVar53 = (_UNK_14310fe64 - fVar53 * fVar53 * fVar51) * auVar47._4_4_;
    fVar56 = fVar54 * fVar53;
    fVar54 = fVar53 * fVar51;
    fVar55 = fVar55 * fVar52;
    fVar57 = fVar57 * (_UNK_14310fe68 - fVar49 * fVar49 * fVar51) * auVar47._8_4_;
    if (0.0 <= fVar52 * fVar51) goto LAB_140ca8426;
  }
  fVar55 = _DAT_14328cdd0;
  fVar56 = _DAT_14328cdd4;
  fVar57 = _DAT_14328cdd8;
LAB_140ca8426:
  do {
    uVar19 = *(longlong *)(mover->_pad0000 + 8) + 0x1e2421a4798a328;
    uVar19 = (uVar19 >> 0x22 | uVar19 * 0x40000000) ^ 0xe1379e3cb308170d;
    uVar27 = uVar19 >> 0x2b | uVar19 << 0x15;
    *(undefined8 *)(puVar32 + -8) = 0x140ca8465;
    func_0x000140efa640(puVar32 + 0x68,puVar32 + 0x60,puVar32 + 0x30,puVar32 + 0x34);
    uVar19 = *(ulonglong *)(uVar27 + 0x110 + (ulonglong)*(uint *)(puVar32 + 0x34) * 8);
    uVar25 = uVar19 & *(ulonglong *)(puVar32 + 0x60);
    uVar36 = (uVar19 & *(ulonglong *)(puVar32 + 0x68)) >>
             ((byte)*(undefined4 *)(puVar32 + 0x30) & 0x3f);
    uVar25 = uVar25 - (uVar25 >> 1 & 0x5555555555555555);
    uVar19 = (uVar25 >> 2 & 0x3333333333333333) + (uVar25 & 0x3333333333333333);
    uVar19 = *(ulonglong *)
              (*(longlong *)(uVar27 + 0x80) +
              ((((uVar19 >> 4) + uVar19 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
              (ulonglong)*(byte *)((ulonglong)*(uint *)(puVar32 + 0x34) + 0x130 + uVar27)) * 8);
    bVar39 = false;
    bVar43 = 0;
    uVar19 = ((uVar19 >> 0x38 | uVar19 << 8) + 0x4d79452d486f9431 ^
              *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
             (ulonglong)DAT_1438480f3;
    bVar42 = (longlong)uVar19 < 0;
    bVar40 = uVar19 == 0;
    *(ulonglong *)(puVar32 + 0x50) = uVar19;
    *(undefined8 *)(puVar32 + -8) = 0x140ca8548;
    piVar17 = (int *)DecodeKeyInPlace(puVar32 + 0x50);
    if (bVar39) {
      bVar41 = (bool)(bVar42 & 1);
      if (bVar39) {
code_r0x000140ca858b:
        uVar19 = *(ulonglong *)(puVar32 + 0x50);
        goto code_r0x000140ca8590;
      }
      bVar39 = false;
      if ((bool)(bVar40 & 1)) {
        fVar46 = auVar47._0_4_;
        fVar50 = auVar47._8_4_;
        fVar55 = *(float *)(uVar27 + 0x1aa4);
        fVar57 = *(float *)(uVar27 + 0x1aa8);
        fVar51 = *(float *)(uVar27 + 0x1aac);
        fVar56 = *(float *)(uVar27 + 0x1a94);
        fVar53 = *(float *)(uVar27 + 0x1a98);
        fVar49 = *(float *)(uVar27 + 0x1a9c);
        fVar52 = *(float *)(uVar27 + 0x1ab4);
        fVar8 = *(float *)(uVar27 