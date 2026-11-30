// ===== sub_1407ffc50 =====

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Calls the advance, stores the new position at +0x1b80 and dispatches contact normals */

void MoverInvoker(MoverBody *mover,float *out_pos,float *wish,float *pos,float scale_a,float scale_b
                 ,void *step_state,void *world)

{
  uint uVar1;
  char cVar2;
  int iVar3;
  uint uVar4;
  longlong lVar5;
  longlong *plVar6;
  undefined8 uVar7;
  longlong lVar8;
  uint uVar9;
  ulonglong uVar10;
  uint uVar11;
  ulonglong uVar12;
  longlong lVar13;
  float *pfVar14;
  ulonglong uVar15;
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  float fVar21;
  ulonglong uStackX_8;
  undefined1 auStack_128 [16];
  undefined8 uStack_118;
  undefined8 uStack_110;
  undefined4 uStack_108;
  ulonglong uStack_100;
  undefined8 uStack_f8;
  undefined8 uStack_f0;
  undefined4 uStack_e8;
  
  fVar18 = mover->committed_transform[0];
  fVar19 = mover->committed_transform[1];
  fVar20 = mover->committed_transform[2];
  MoverAdvance(mover,out_pos,wish,pos,scale_a,scale_b,step_state,world);
  iVar3 = (**(code **)(*(longlong *)mover->_pad0000 + 0xa8))(mover);
  if (iVar3 != 0) {
    return;
  }
  fVar21 = out_pos[1];
  fVar17 = out_pos[2];
  fVar16 = out_pos[3];
  mover->committed_transform[0] = *out_pos;
  mover->committed_transform[1] = fVar21;
  mover->committed_transform[2] = fVar17;
  mover->committed_transform[3] = fVar16;
  iVar3 = *(int *)((longlong)world + 0x20c);
  lVar5 = (longlong)iVar3;
  fVar18 = *out_pos - fVar18;
  fVar19 = out_pos[1] - fVar19;
  fVar20 = out_pos[2] - fVar20;
  if (iVar3 < 1) {
    return;
  }
  fVar21 = 0.0;
  uVar10 = 0;
  uVar4 = 0;
  uVar12 = uVar10;
  if (lVar5 < 4) {
    if (iVar3 < 1) goto LAB_1407ffe88;
    lVar8 = *(longlong *)((longlong)world + 0x200);
    uVar15 = uVar10;
  }
  else {
    lVar8 = *(longlong *)((longlong)world + 0x200);
    lVar13 = (lVar5 - 4U >> 2) + 1;
    pfVar14 = (float *)(lVar8 + 0x40);
    uVar15 = lVar13 * 4;
    do {
      uVar11 = (uint)uVar12;
      fVar16 = fVar19 * pfVar14[-0xf] + fVar18 * pfVar14[-0x10] + fVar20 * pfVar14[-0xe];
      fVar17 = fVar21;
      if (fVar21 < fVar16) {
        fVar17 = fVar16;
      }
      uVar4 = uVar11;
      if (fVar16 <= fVar21) {
        uVar4 = (uint)uVar10;
      }
      fVar16 = fVar19 * pfVar14[-7] + fVar18 * pfVar14[-8] + fVar20 * pfVar14[-6];
      fVar21 = fVar17;
      if (fVar17 < fVar16) {
        fVar21 = fVar16;
      }
      uVar9 = uVar11 + 1;
      if (fVar16 <= fVar17) {
        uVar9 = uVar4;
      }
      fVar16 = fVar19 * pfVar14[1] + fVar18 * *pfVar14 + fVar20 * pfVar14[2];
      fVar17 = fVar21;
      if (fVar21 < fVar16) {
        fVar17 = fVar16;
      }
      uVar1 = uVar11 + 2;
      if (fVar16 <= fVar21) {
        uVar1 = uVar9;
      }
      fVar21 = fVar19 * pfVar14[9] + fVar18 * pfVar14[8] + fVar20 * pfVar14[10];
      uVar4 = uVar11 + 3;
      if (fVar21 <= fVar17) {
        uVar4 = uVar1;
        fVar21 = fVar17;
      }
      uVar10 = (ulonglong)uVar4;
      uVar12 = (ulonglong)(uVar11 + 4);
      pfVar14 = pfVar14 + 0x20;
      lVar13 = lVar13 + -1;
    } while (lVar13 != 0);
    if (lVar5 <= (longlong)uVar15) goto LAB_1407ffe88;
  }
  pfVar14 = (float *)(uVar15 * 0x20 + lVar8);
  lVar5 = lVar5 - uVar15;
  do {
    fVar17 = fVar19 * pfVar14[1] + fVar18 * *pfVar14 + fVar20 * pfVar14[2];
    uVar4 = (uint)uVar12;
    if (fVar17 <= fVar21) {
      uVar4 = (uint)uVar10;
      fVar17 = fVar21;
    }
    fVar21 = fVar17;
    uVar12 = (ulonglong)((uint)uVar12 + 1);
    pfVar14 = pfVar14 + 8;
    uVar10 = (ulonglong)uVar4;
    lVar5 = lVar5 + -1;
  } while (lVar5 != 0);
LAB_1407ffe88:
  if (_DAT_14385d2f0 < fVar21) {
    uVar7 = *(undefined8 *)
             (*(longlong *)((longlong)world + 0x200) + 0x14 + (longlong)(int)uVar4 * 0x20);
    cVar2 = func_0x000142cba420(uVar7);
    if (cVar2 == '\x01') {
      plVar6 = (longlong *)FUN_1420c2330(auStack_128,uVar7);
      lVar5 = *plVar6;
      if (lVar5 != 0) {
        uVar12 = *(longlong *)(lVar5 + 8) + 0x1e2421a4798a328;
        uVar12 = (uVar12 >> 0x22 | uVar12 * 0x40000000) ^ 0xe1379e3cb308170d;
        uVar12 = uVar12 >> 0x2b | uVar12 << 0x15;
        uVar7 = func_0x000141c5d760(uVar12);
        plVar6 = (longlong *)FUN_141fd3a90(uVar7);
        if ((plVar6 != (longlong *)0x0) &&
           (cVar2 = (**(code **)(*plVar6 + 0x10))(plVar6,&DAT_143e46030), cVar2 != '\0')) {
          uStackX_8 = (ulonglong)_DAT_143e48228;
          lVar8 = FUN_140599970(plVar6 + 7,&uStackX_8);
          if (lVar8 != 0) {
            uVar7 = func_0x00014202f710(*(undefined8 *)(lVar5 + 0x250));
            uStack_118 = *(undefined8 *)(lVar8 + 0x10);
            uStack_110 = 0;
            uStack_f8 = 0;
            uStack_f0 = 0;
            uStack_e8 = 1;
            uStack_108 = 7;
            uStack_100 = uVar12;
            FUN_142071790(uVar7,&uStack_118,&uStackX_8,0,0);
            if ((int)uStackX_8 != -1) {
                    /* WARNING: Subroutine does not return */
              FUN_141c524c0();
            }
          }
        }
      }
    }
  }
  return;
}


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
  float extraout_XMM0_Da_00;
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
    fVar55 = (float)SetCharacterControllerVelocity(mover->world_handle,&fStack_d8);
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
  fVar55 = (float)uVar45;
  *(undefined8 *)out_pos = uVar45;
  out_pos[2] = extraout_XMM0_Dc;
  out_pos[3] = extraout_XMM0_Dd;
  uVar2 = *(uint *)((longlong)world + 0x20c);
  lVar15 = (longlong)(int)uVar2;
  if ((int)uVar2 < 1) {
LAB_140ca8807:
    pcVar3 = *(code **)(*(longlong *)mover->_pad0000 + 0x98);
    *(undefined8 *)(puVar32 + -8) = 0x140ca8813;
    (*pcVar3)(fVar55);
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
    fVar53 = auVar48._0_4_;
    fVar56 = auVar48._4_4_;
    fVar49 = auVar48._8_4_;
    auVar47._0_4_ = fVar53 * _DAT_14310fe80;
    auVar47._4_4_ = fVar56 * _UNK_14310fe84;
    auVar47._8_4_ = fVar49 * _UNK_14310fe88;
    auVar47._12_4_ = auVar48._12_4_ * _UNK_14310fe8c;
    fVar52 = (_DAT_14310fe60 - fVar53 * fVar53 * fVar51) * auVar47._0_4_;
    fVar53 = (_UNK_14310fe64 - fVar56 * fVar56 * fVar51) * auVar47._4_4_;
    fVar56 = fVar54 * fVar53;
    fVar54 = fVar53 * fVar51;
    fVar53 = fVar55 * fVar52;
    fVar57 = fVar57 * (_UNK_14310fe68 - fVar49 * fVar49 * fVar51) * auVar47._8_4_;
    if (0.0 <= fVar52 * fVar51) goto LAB_140ca8426;
  }
  fVar53 = _DAT_14328cdd0;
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
        fVar53 = *(float *)(uVar27 + 0x1a94);
        fVar56 = *(float *)(uVar27 + 0x1a98);
        fVar49 = *(float *)(uVar27 + 0x1a9c);
        fVar52 = *(float *)(uVar27 + 0x1ab4);
        fVar8 = *(float *)(uVar27 + 0x1ab8);
        fVar9 = *(float *)(uVar27 + 0x1abc);
        fVar10 = *(float *)(uVar27 + 0x1ac4);
        fVar11 = *(float *)(uVar27 + 0x1ac8);
        fVar12 = *(float *)(uVar27 + 0x1acc);
        *(float *)(puVar32 + 0x20) =
             fVar54 * *(float *)(uVar27 + 0x1aa0) + fVar46 * *(float *)(uVar27 + 0x1a90) +
             fVar50 * *(float *)(uVar27 + 0x1ab0) + *(float *)(uVar27 + 0x1ac0);
        *(float *)(puVar32 + 0x24) = fVar54 * fVar55 + fVar46 * fVar53 + fVar50 * fVar52 + fVar10;
        *(float *)(puVar32 + 0x28) =
             auVar47._4_4_ * fVar57 + fVar46 * fVar56 + fVar50 * fVar8 + fVar11;
        *(float *)(puVar32 + 0x2c) =
             auVar47._4_4_ * fVar51 + fVar46 * fVar49 + fVar50 * fVar9 + fVar12;
        *(undefined8 *)(puVar32 + -8) = 0x140cbae0f;
        func_0x000140c9a620();
        *(undefined8 *)(puVar32 + -8) = 0x140cbae1c;
        FUN_140ca2520(mover,puVar32 + 0x20);
        *(undefined8 *)(puVar32 + -8) = 0x140cbae24;
        ApplyStateModifiers(uVar27);
        *(undefined8 *)(puVar32 + -8) = 0x140cbae2c;
        SubmitMoverPhysicsCommand(uVar27);
        if (((int)world != 0) || ((char)uVar2 != '\0')) {
          *(undefined8 *)(puVar32 + -8) = 0x140cbae42;
          FUN_140cb6a20(uVar27,uVar2 & 0xff);
        }
        uVar44 = *(undefined4 *)(uVar36 + 8);
        *(undefined8 *)(puVar32 + -8) = 0x140cbae4d;
        FUN_140cc05d0(uVar27,uVar44);
        if (DAT_1439b0998 != '\0') {
          uVar44 = *(undefined4 *)(uVar36 + 8);
          uVar38 = *(longlong *)(uVar27 + 8) + 0x1e2421a4798a328;
          uVar38 = (uVar38 >> 0x22 | uVar38 * 0x40000000) ^ 0xe1379e3cb308170d;
          uVar38 = uVar38 >> 0x2b | uVar38 << 0x15;
          lVar15 = *(longlong *)(uVar38 + 0x28);
          *(undefined8 *)(puVar32 + -8) = 0x140cbaeb3;
          FUN_140c9a640(mover,uVar38,
                        (lVar15 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) + 0xb9e8ebfc25914309,
                        uVar44);
        }
        return;
      }
    }
    else {
      if (!bVar39) goto code_r0x000140ca858b;
      bVar43 = SCARRY4(*piVar17,(int)piVar17);
      *piVar17 = *piVar17 + (int)piVar17;
      bVar41 = *piVar17 < 0;
      bVar39 = *piVar17 == 0;
    }
    uVar45 = rdtsc();
    pcVar5 = (char *)CONCAT44((int)((ulonglong)piVar17 >> 0x20),(int)uVar45);
    if (!bVar39 && (bool)bVar43 == bVar41) goto code_r0x000140ca856e;
    *pcVar5 = *pcVar5 + (char)uVar45;
  } while( true );
LAB_140ca8010:
  auStack_168[3] = 0x140ca801a;
  bVar42 = (**(code **)(**(longlong **)(lVar15 + 0x28) + 0x78))();
  uVar24 = (int)uVar19 + 1;
  bVar40 = bVar40 & bVar42;
  if (*(int *)(mover->_pad067c + 0x1c) <= (int)uVar24) goto LAB_140ca8076;
  while( true ) {
    uVar19 = (ulonglong)uVar24;
    lVar15 = (longlong)(int)uVar24 * 0x30 + *(longlong *)(mover->_pad067c + 0x14);
    if ((*(uint *)(lVar15 + 0x1c) <= uVar2) && (uVar2 < *(uint *)(lVar15 + 0x20))) break;
    uVar24 = uVar24 + 1;
    if (*(int *)(mover->_pad067c + 0x1c) <= (int)uVar24) goto LAB_140ca8076;
  }
  if (lVar15 == 0) goto LAB_140ca8076;
  goto LAB_140ca8010;
code_r0x000140ca856e:
  puVar30 = puVar32 + -8;
  *(undefined8 *)(puVar32 + -8) = 0x1a;
  puVar31 = puVar32 + -0x10;
  puVar32 = puVar32 + -0x10;
  *(undefined1 **)puVar31 = puVar30;
  rdtsc();
  uVar19 = (ulonglong)(uint)(iRam0000000020e663c0 * 0x448b48f3) & 0xffffffffffffff50;
code_r0x000140ca8590:
  plVar28 = (longlong *)((uVar19 << 0x2b | uVar19 >> 0x15) & (longlong)-(int)uVar36);
  if (plVar28 == (longlong *)0x0) {
    uVar19 = uVar38;
    fVar55 = extraout_XMM0_Da_00;
    if (3 < lVar15) {
      fVar54 = *(float *)(mover->_pad1528 + 0x490);
      lVar21 = (lVar15 - 4U >> 2) + 1;
      uVar19 = lVar21 * 4;
      do {
        pfVar16 = (float *)(uVar38 + *(longlong *)((longlong)world + 0x200));
        fVar55 = pfVar16[1] * fVar56 + *pfVar16 * fVar53 + pfVar16[2] * fVar57;
        if (fVar54 <= fVar55) {
          fVar55 = fVar54;
        }
        *(float *)(mover->_pad1528 + 0x490) = fVar55;
        pfVar16 = (float *)(uVar38 + 0x20 + *(longlong *)((longlong)world + 0x200));
        fVar54 = pfVar16[1] * fVar56 + *pfVar16 * fVar53 + pfVar16[2] * fVar57;
        if (fVar55 <= fVar54) {
          fVar54 = fVar55;
        }
        *(float *)(mover->_pad1528 + 0x490) = fVar54;
        pfVar16 = (float *)(uVar38 + 0x40 + *(longlong *)((longlong)world + 0x200));
        fVar55 = pfVar16[1] * fVar56 + *pfVar16 * fVar53 + pfVar16[2] * fVar57;
        if (fVar54 <= fVar55) {
          fVar55 = fVar54;
        }
        *(float *)(mover->_pad1528 + 0x490) = fVar55;
        pfVar16 = (float *)(uVar38 + 0x60 + *(longlong *)((longlong)world + 0x200));
        uVar38 = uVar38 + 0x80;
        fVar54 = pfVar16[1] * fVar56 + *pfVar16 * fVar53 + pfVar16[2] * fVar57;
        if (fVar55 <= fVar54) {
          fVar54 = fVar55;
        }
        *(float *)(mover->_pad1528 + 0x490) = fVar54;
        lVar21 = lVar21 + -1;
      } while (lVar21 != 0);
    }
    if ((longlong)uVar19 < lVar15) {
      lVar21 = uVar19 << 5;
      lVar15 = lVar15 - uVar19;
      fVar54 = *(float *)(mover->_pad1528 + 0x490);
      do {
        fVar55 = fVar54;
        pfVar16 = (float *)(lVar21 + *(longlong *)((longlong)world + 0x200));
        lVar21 = lVar21 + 0x20;
        fVar54 = pfVar16[1] * fVar56 + *pfVar16 * fVar53 + pfVar16[2] * fVar57;
        if (fVar55 <= fVar54) {
          fVar54 = fVar55;
        }
        *(float *)(mover->_pad1528 + 0x490) = fVar54;
        lVar15 = lVar15 + -1;
      } while (lVar15 != 0);
    }
  }
  else {
    uVar19 = (ulonglong)uVar2;
    do {
      pfVar16 = (float *)(uVar38 + *(longlong *)((longlong)world + 0x200));
      fVar55 = *pfVar16 * fVar53 + pfVar16[1] * fVar56 + pfVar16[2] * fVar57;
      uVar45 = *(undefined8 *)(puVar33 + -0x78);
      *(undefined8 *)(puVar32 + 0x50) = *(undefined8 *)(puVar33 + -0x80);
      *(undefined8 *)(puVar32 + 0x58) = uVar45;
      if (*(float *)(mover->_pad1528 + 0x490) <= fVar55) {
        fVar55 = *(float *)(mover->_pad1528 + 0x490);
      }
      *(float *)(mover->_pad1528 + 0x490) = fVar55;
      uVar45 = *(undefined8 *)(out_pos + 2);
      lVar15 = *(longlong *)((longlong)world + 0x200);
      lVar21 = *plVar28;
      *(undefined8 *)(puVar32 + 0x70) = *(undefined8 *)out_pos;
      *(undefined8 *)(puVar32 + 0x78) = uVar45;
      *(undefined4 *)(puVar32 + 0x20) = *(undefined4 *)(mover->param_block + 0x7c);
      pcVar3 = *(code **)(lVar21 + 0x40);
      *(undefined8 *)(puVar32 + -8) = 0x140ca8630;
      fVar55 = (float)(*pcVar3)(plVar28,lVar15 + 0x14 + uVar38,puVar32 + 0x50,puVar32 + 0x70);
      uVar38 = uVar38 + 0x20;
      uVar19 = uVar19 - 1;
    } while (uVar19 != 0);
  }
  goto LAB_140ca8807;
}


// ===== sub_140654730 =====

/* WARNING: Instruction at (ram,0x000140654c17) overlaps instruction at (ram,0x000140654c15)
    */
/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Removing unreachable block (ram,0xc0839286) */
/* WARNING: Removing unreachable block (ram,0x0001406548e6) */
/* WARNING: Removing unreachable block (ram,0x00014065664a) */
/* WARNING: Removing unreachable block (ram,0x000140654833) */
/* WARNING: Removing unreachable block (ram,0x000140674807) */
/* WARNING: Removing unreachable block (ram,0x000140654839) */
/* WARNING: Removing unreachable block (ram,0x000140654842) */
/* WARNING: Removing unreachable block (ram,0x000140673fbe) */
/* WARNING: Removing unreachable block (ram,0x000140673fc9) */
/* WARNING: Removing unreachable block (ram,0x000140674004) */
/* WARNING: Removing unreachable block (ram,0x000140673fd2) */
/* WARNING: Removing unreachable block (ram,0x000140673fda) */
/* WARNING: Removing unreachable block (ram,0x000140673ffe) */
/* WARNING: Removing unreachable block (ram,0x000140674011) */
/* WARNING: Removing unreachable block (ram,0x00014067401b) */
/* WARNING: Removing unreachable block (ram,0x00014067401f) */
/* WARNING: Removing unreachable block (ram,0x00014067402e) */
/* WARNING: Removing unreachable block (ram,0x000140674024) */
/* WARNING: Removing unreachable block (ram,0x000140674036) */
/* WARNING: Removing unreachable block (ram,0x000140674045) */
/* WARNING: Removing unreachable block (ram,0x000140674072) */
/* WARNING: Removing unreachable block (ram,0x000140674080) */
/* WARNING: Removing unreachable block (ram,0x000140674090) */
/* WARNING: Removing unreachable block (ram,0x0001406740ba) */
/* WARNING: Removing unreachable block (ram,0x0001406740c5) */
/* WARNING: Removing unreachable block (ram,0x000140674290) */
/* WARNING: Removing unreachable block (ram,0x0001406740df) */
/* WARNING: Removing unreachable block (ram,0x0001406740ec) */
/* WARNING: Removing unreachable block (ram,0x0001406740f6) */
/* WARNING: Removing unreachable block (ram,0x000140674106) */
/* WARNING: Removing unreachable block (ram,0x00014067413e) */
/* WARNING: Removing unreachable block (ram,0x00014067410f) */
/* WARNING: Removing unreachable block (ram,0x000140674114) */
/* WARNING: Removing unreachable block (ram,0x000140674138) */
/* WARNING: Removing unreachable block (ram,0x00014067414b) */
/* WARNING: Removing unreachable block (ram,0x000140674155) */
/* WARNING: Removing unreachable block (ram,0x000140674159) */
/* WARNING: Removing unreachable block (ram,0x000140674168) */
/* WARNING: Removing unreachable block (ram,0x00014067415e) */
/* WARNING: Removing unreachable block (ram,0x000140674170) */
/* WARNING: Removing unreachable block (ram,0x00014067417f) */
/* WARNING: Removing unreachable block (ram,0x00014067418a) */
/* WARNING: Removing unreachable block (ram,0x00014067420e) */
/* WARNING: Removing unreachable block (ram,0x00014067421b) */
/* WARNING: Removing unreachable block (ram,0x00014067421e) */
/* WARNING: Removing unreachable block (ram,0x00014067418f) */
/* WARNING: Removing unreachable block (ram,0x0001406741b4) */
/* WARNING: Removing unreachable block (ram,0x0001406741be) */
/* WARNING: Removing unreachable block (ram,0x0001406741d6) */
/* WARNING: Removing unreachable block (ram,0x000140674228) */
/* WARNING: Removing unreachable block (ram,0x0001406741df) */
/* WARNING: Removing unreachable block (ram,0x0001406741e4) */
/* WARNING: Removing unreachable block (ram,0x000140674208) */
/* WARNING: Removing unreachable block (ram,0x000140674235) */
/* WARNING: Removing unreachable block (ram,0x00014067423f) */
/* WARNING: Removing unreachable block (ram,0x000140674243) */
/* WARNING: Removing unreachable block (ram,0x000140674252) */
/* WARNING: Removing unreachable block (ram,0x000140674248) */
/* WARNING: Removing unreachable block (ram,0x00014067425a) */
/* WARNING: Removing unreachable block (ram,0x000140674269) */
/* WARNING: Removing unreachable block (ram,0x00014067427a) */
/* WARNING: Removing unreachable block (ram,0x000140674282) */
/* WARNING: Removing unreachable block (ram,0x000140674285) */
/* WARNING: Removing unreachable block (ram,0x00014067428a) */
/* WARNING: Removing unreachable block (ram,0x0001406742ae) */
/* WARNING: Removing unreachable block (ram,0x0001406742c2) */
/* WARNING: Removing unreachable block (ram,0x0001406742fa) */
/* WARNING: Removing unreachable block (ram,0x0001406742cb) */
/* WARNING: Removing unreachable block (ram,0x0001406742d0) */
/* WARNING: Removing unreachable block (ram,0x0001406742f4) */
/* WARNING: Removing unreachable block (ram,0x000140674307) */
/* WARNING: Removing unreachable block (ram,0x000140674311) */
/* WARNING: Removing unreachable block (ram,0x000140674315) */
/* WARNING: Removing unreachable block (ram,0x000140674324) */
/* WARNING: Removing unreachable block (ram,0x00014067431a) */
/* WARNING: Removing unreachable block (ram,0x00014067432c) */
/* WARNING: Removing unreachable block (ram,0x00014067433b) */
/* WARNING: Removing unreachable block (ram,0x000140674375) */
/* WARNING: Removing unreachable block (ram,0x000140674383) */
/* WARNING: Removing unreachable block (ram,0x000140674390) */
/* WARNING: Removing unreachable block (ram,0x0001406743ba) */
/* WARNING: Removing unreachable block (ram,0x0001406743c5) */
/* WARNING: Removing unreachable block (ram,0x000140674590) */
/* WARNING: Removing unreachable block (ram,0x0001406743df) */
/* WARNING: Removing unreachable block (ram,0x0001406743ec) */
/* WARNING: Removing unreachable block (ram,0x0001406743f6) */
/* WARNING: Removing unreachable block (ram,0x000140674406) */
/* WARNING: Removing unreachable block (ram,0x00014067443e) */
/* WARNING: Removing unreachable block (ram,0x00014067440f) */
/* WARNING: Removing unreachable block (ram,0x000140674414) */
/* WARNING: Removing unreachable block (ram,0x000140674438) */
/* WARNING: Removing unreachable block (ram,0x00014067444b) */
/* WARNING: Removing unreachable block (ram,0x000140674455) */
/* WARNING: Removing unreachable block (ram,0x000140674459) */
/* WARNING: Removing unreachable block (ram,0x000140674468) */
/* WARNING: Removing unreachable block (ram,0x00014067445e) */
/* WARNING: Removing unreachable block (ram,0x000140674470) */
/* WARNING: Removing unreachable block (ram,0x00014067447f) */
/* WARNING: Removing unreachable block (ram,0x00014067448a) */
/* WARNING: Removing unreachable block (ram,0x00014067450e) */
/* WARNING: Removing unreachable block (ram,0x00014067451b) */
/* WARNING: Removing unreachable block (ram,0x00014067451e) */
/* WARNING: Removing unreachable block (ram,0x00014067448f) */
/* WARNING: Removing unreachable block (ram,0x0001406744b4) */
/* WARNING: Removing unreachable block (ram,0x0001406744be) */
/* WARNING: Removing unreachable block (ram,0x0001406744d6) */
/* WARNING: Removing unreachable block (ram,0x000140674528) */
/* WARNING: Removing unreachable block (ram,0x0001406744df) */
/* WARNING: Removing unreachable block (ram,0x0001406744e4) */
/* WARNING: Removing unreachable block (ram,0x000140674508) */
/* WARNING: Removing unreachable block (ram,0x000140674535) */
/* WARNING: Removing unreachable block (ram,0x00014067453f) */
/* WARNING: Removing unreachable block (ram,0x000140674543) */
/* WARNING: Removing unreachable block (ram,0x000140674552) */
/* WARNING: Removing unreachable block (ram,0x000140674548) */
/* WARNING: Removing unreachable block (ram,0x00014067455a) */
/* WARNING: Removing unreachable block (ram,0x00014067457a) */
/* WARNING: Removing unreachable block (ram,0x000140674582) */
/* WARNING: Removing unreachable block (ram,0x000140674585) */
/* WARNING: Removing unreachable block (ram,0x00014067458a) */
/* WARNING: Removing unreachable block (ram,0x000140654850) */
/* WARNING: Removing unreachable block (ram,0x000140654849) */
/* WARNING: Removing unreachable block (ram,0x00014065484b) */
/* WARNING: Removing unreachable block (ram,0x000140654852) */
/* WARNING: Removing unreachable block (ram,0x000140666fe6) */
/* WARNING: Removing unreachable block (ram,0x000140654864) */
/* WARNING: Removing unreachable block (ram,0x000140654866) */
/* WARNING: Removing unreachable block (ram,0x0001406548a4) */
/* WARNING: Removing unreachable block (ram,0x0001406564c5) */
/* WARNING: Removing unreachable block (ram,0x000140656538) */
/* WARNING: Removing unreachable block (ram,0x0001406564dc) */
/* WARNING: Removing unreachable block (ram,0x0001406564ea) */
/* WARNING: Removing unreachable block (ram,0x00014065651b) */
/* WARNING: Removing unreachable block (ram,0x000140656526) */
/* WARNING: Removing unreachable block (ram,0x000140656547) */
/* WARNING: Removing unreachable block (ram,0x00014065665e) */
/* WARNING: Removing unreachable block (ram,0x000140656680) */
/* WARNING: Removing unreachable block (ram,0x000140656698) */
/* WARNING: Removing unreachable block (ram,0x0001406566a7) */
/* WARNING: Removing unreachable block (ram,0x0001406566c5) */
/* WARNING: Removing unreachable block (ram,0x0001406566d1) */
/* WARNING: Removing unreachable block (ram,0x000140656719) */
/* WARNING: Removing unreachable block (ram,0x000140656722) */
/* WARNING: Removing unreachable block (ram,0x00014065672e) */
/* WARNING: Removing unreachable block (ram,0x000140674564) */
/* WARNING: Removing unreachable block (ram,0x000140674569) */
/* WARNING: Removing unreachable block (ram,0x0001406745ae) */
/* WARNING: Removing unreachable block (ram,0x0001406745c2) */
/* WARNING: Removing unreachable block (ram,0x0001406745fa) */
/* WARNING: Removing unreachable block (ram,0x0001406745cb) */
/* WARNING: Removing unreachable block (ram,0x0001406745d0) */
/* WARNING: Removing unreachable block (ram,0x0001406745f4) */
/* WARNING: Removing unreachable block (ram,0x000140674607) */
/* WARNING: Removing unreachable block (ram,0x000140674611) */
/* WARNING: Removing unreachable block (ram,0x000140674615) */
/* WARNING: Removing unreachable block (ram,0x000140674624) */
/* WARNING: Removing unreachable block (ram,0x00014067461a) */
/* WARNING: Removing unreachable block (ram,0x00014067462c) */
/* WARNING: Removing unreachable block (ram,0x00014067463b) */
/* WARNING: Removing unreachable block (ram,0x00014067466d) */
/* WARNING: Removing unreachable block (ram,0x00014067467b) */
/* WARNING: Removing unreachable block (ram,0x000140674682) */
/* WARNING: Removing unreachable block (ram,0x0001406746ac) */
/* WARNING: Removing unreachable block (ram,0x0001406746b3) */
/* WARNING: Removing unreachable block (ram,0x0001406747a5) */
/* WARNING: Removing unreachable block (ram,0x0001406746cd) */
/* WARNING: Removing unreachable block (ram,0x0001406746da) */
/* WARNING: Removing unreachable block (ram,0x000140674788) */
/* WARNING: Removing unreachable block (ram,0x000140674796) */
/* WARNING: Removing unreachable block (ram,0x00014067479a) */
/* WARNING: Removing unreachable block (ram,0x0001406746e4) */
/* WARNING: Removing unreachable block (ram,0x0001406746f8) */
/* WARNING: Removing unreachable block (ram,0x000140674730) */
/* WARNING: Removing unreachable block (ram,0x000140674701) */
/* WARNING: Removing unreachable block (ram,0x000140674706) */
/* WARNING: Removing unreachable block (ram,0x00014067472a) */
/* WARNING: Removing unreachable block (ram,0x00014067473d) */
/* WARNING: Removing unreachable block (ram,0x000140674747) */
/* WARNING: Removing unreachable block (ram,0x00014067474b) */
/* WARNING: Removing unreachable block (ram,0x00014067475a) */
/* WARNING: Removing unreachable block (ram,0x000140674750) */
/* WARNING: Removing unreachable block (ram,0x000140674762) */
/* WARNING: Removing unreachable block (ram,0x000140674771) */
/* WARNING: Removing unreachable block (ram,0x00014067477c) */
/* WARNING: Removing unreachable block (ram,0x0001406747b0) */
/* WARNING: Removing unreachable block (ram,0x0001406747ec) */
/* WARNING: Removing unreachable block (ram,0x0001406747fa) */
/* WARNING: Removing unreachable block (ram,0x000140674801) */
/* WARNING: Removing unreachable block (ram,0x00014067480f) */
/* WARNING: Removing unreachable block (ram,0x00014067482b) */
/* WARNING: Removing unreachable block (ram,0x000140674832) */
/* WARNING: Removing unreachable block (ram,0x000140674882) */
/* WARNING: Removing unreachable block (ram,0x00014067484d) */
/* WARNING: Removing unreachable block (ram,0x000140674856) */
/* WARNING: Removing unreachable block (ram,0x000140674861) */
/* WARNING: Removing unreachable block (ram,0x00014067486e) */
/* WARNING: Removing unreachable block (ram,0x000140674873) */
/* WARNING: Removing unreachable block (ram,0x000140674877) */
/* WARNING: Removing unreachable block (ram,0x00014067487c) */
/* WARNING: Removing unreachable block (ram,0x000140674887) */
/* WARNING: Removing unreachable block (ram,0x0001406748b5) */
/* WARNING: Removing unreachable block (ram,0x0001406748c3) */
/* WARNING: Removing unreachable block (ram,0x0001406748d0) */
/* WARNING: Removing unreachable block (ram,0x0001406748fa) */
/* WARNING: Removing unreachable block (ram,0x000140674901) */
/* WARNING: Removing unreachable block (ram,0x0001406749a6) */
/* WARNING: Removing unreachable block (ram,0x000140674925) */
/* WARNING: Removing unreachable block (ram,0x00014067492e) */
/* WARNING: Removing unreachable block (ram,0x000140674937) */
/* WARNING: Removing unreachable block (ram,0x00014067493e) */
/* WARNING: Removing unreachable block (ram,0x00014067497b) */
/* WARNING: Removing unreachable block (ram,0x000140674986) */
/* WARNING: Removing unreachable block (ram,0x00014067498a) */
/* WARNING: Removing unreachable block (ram,0x000140674944) */
/* WARNING: Removing unreachable block (ram,0x000140674965) */
/* WARNING: Removing unreachable block (ram,0x00014067496e) */
/* WARNING: Removing unreachable block (ram,0x000140674991) */
/* WARNING: Removing unreachable block (ram,0x000140674993) */
/* WARNING: Removing unreachable block (ram,0x000140674997) */
/* WARNING: Removing unreachable block (ram,0x0001406749a0) */
/* WARNING: Removing unreachable block (ram,0x0001406749c4) */
/* WARNING: Removing unreachable block (ram,0x0001406749e2) */
/* WARNING: Removing unreachable block (ram,0x0001406749ef) */
/* WARNING: Removing unreachable block (ram,0x000140674a1c) */
/* WARNING: Removing unreachable block (ram,0x000140674a2a) */
/* WARNING: Removing unreachable block (ram,0x000140674a31) */
/* WARNING: Removing unreachable block (ram,0x000140674a5b) */
/* WARNING: Removing unreachable block (ram,0x000140674a62) */
/* WARNING: Removing unreachable block (ram,0x000140674aab) */
/* WARNING: Removing unreachable block (ram,0x000140674ab9) */
/* WARNING: Removing unreachable block (ram,0x000140674ac0) */
/* WARNING: Removing unreachable block (ram,0x000140674aea) */
/* WARNING: Removing unreachable block (ram,0x000140674af1) */
/* WARNING: Removing unreachable block (ram,0x000140674b44) */
/* WARNING: Removing unreachable block (ram,0x000140674b51) */
/* WARNING: Removing unreachable block (ram,0x000140674b91) */
/* WARNING: Removing unreachable block (ram,0x000140674ba3) */
/* WARNING: Removing unreachable block (ram,0x000140674bd1) */
/* WARNING: Removing unreachable block (ram,0x000140674d13) */
/* WARNING: Removing unreachable block (ram,0x000140674be1) */
/* WARNING: Removing unreachable block (ram,0x000140674c08) */
/* WARNING: Removing unreachable block (ram,0x000140674c14) */
/* WARNING: Removing unreachable block (ram,0x000140674c20) */
/* WARNING: Removing unreachable block (ram,0x000140674c48) */
/* WARNING: Removing unreachable block (ram,0x000140674c4f) */
/* WARNING: Removing unreachable block (ram,0x000140674c73) */
/* WARNING: Removing unreachable block (ram,0x000140674c76) */
/* WARNING: Removing unreachable block (ram,0x000140674c98) */
/* WARNING: Removing unreachable block (ram,0x0001406548e1) */
/* WARNING: Removing unreachable block (ram,0x0001406548dc) */
/* WARNING: Removing unreachable block (ram,0x0001406548d3) */
/* WARNING: Removing unreachable block (ram,0x00014065514f) */
/* WARNING: Removing unreachable block (ram,0x0001406548de) */
/* WARNING: Removing unreachable block (ram,0x00014065493b) */
/* WARNING: Removing unreachable block (ram,0x000140654917) */
/* WARNING: Removing unreachable block (ram,0x000140654928) */
/* WARNING: Removing unreachable block (ram,0x000140654919) */
/* WARNING: Removing unreachable block (ram,0x000140654bc5) */
/* WARNING: Removing unreachable block (ram,0x000140654bcc) */
/* WARNING: Removing unreachable block (ram,0x000140654bec) */
/* WARNING: Removing unreachable block (ram,0x00014065fdbf) */
/* WARNING: Removing unreachable block (ram,0x00014065fde0) */
/* WARNING: Removing unreachable block (ram,0x00014065fdc8) */
/* WARNING: Removing unreachable block (ram,0x00014065fddb) */
/* WARNING: Removing unreachable block (ram,0x00014065fdd5) */
/* WARNING: Removing unreachable block (ram,0x00014065fddf) */
/* WARNING: Removing unreachable block (ram,0x000140654bf2) */
/* WARNING: Removing unreachable block (ram,0x000140654c04) */
/* WARNING: Removing unreachable block (ram,0x00014066a9f4) */
/* WARNING: Removing unreachable block (ram,0x00014066a9fa) */
/* WARNING: Removing unreachable block (ram,0x00014066aa03) */
/* WARNING: Removing unreachable block (ram,0x00014066aa1e) */
/* WARNING: Removing unreachable block (ram,0x00014066aa23) */
/* WARNING: Removing unreachable block (ram,0x00014066aa65) */
/* WARNING: Removing unreachable block (ram,0x00014066aa7b) */
/* WARNING: Removing unreachable block (ram,0x00014066aaa1) */
/* WARNING: Removing unreachable block (ram,0x00014066aaa6) */
/* WARNING: Removing unreachable block (ram,0x00014066ab11) */
/* WARNING: Removing unreachable block (ram,0x000140654b48) */
/* WARNING: Removing unreachable block (ram,0x000140654b58) */
/* WARNING: Removing unreachable block (ram,0x000140654b61) */
/* WARNING: Removing unreachable block (ram,0x0001406548bf) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */
/* Writes the 0x14-byte actor command record at +0x1210 and pushes the 0x1c-byte usercmd ring entry
    */

void FirstPersonCommandUpdate(longlong param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  uint uVar3;
  longlong lVar4;
  char cVar5;
  longlong lVar6;
  uint *puVar7;
  longlong lVar8;
  uint uVar9;
  uint uVar10;
  ulonglong uVar11;
  ulonglong uVar12;
  ulonglong uVar13;
  undefined1 *puVar14;
  undefined8 unaff_RSI;
  uint uVar15;
  int iVar16;
  int iVar17;
  longlong *plVar18;
  longlong *plVar19;
  undefined1 unaff_XMM6 [16];
  char local_res10 [24];
  undefined1 auStack_b8 [32];
  undefined4 local_98;
  undefined1 local_94 [4];
  ulonglong uStack_90;
  longlong *local_88;
  longlong *local_80;
  longlong *local_78;
  longlong *local_70;
  
  puVar14 = auStack_b8;
  FUN_140652b60(&local_78,*(longlong *)(param_1 + 8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481);
  lVar6 = FUN_14054abf0(*(longlong *)(param_1 + 8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481);
  lVar6 = lVar6 + 0x50;
  cVar5 = func_0x000140c717a0(lVar6,local_94,local_res10 + 8);
  iVar16 = 0;
  iVar17 = 0;
  local_res10[0] = cVar5;
  local_98 = 0;
  local_res10[0x10] = '\0';
  local_res10[0x11] = '\0';
  local_res10[0x12] = '\0';
  local_res10[0x13] = '\0';
  local_88 = local_78;
  local_80 = local_70;
  if ((int)local_78[1] == 0) {
    if ((int)local_70[1] == 0) {
      return;
    }
    iVar17 = 1;
    local_res10[0x10] = '\x01';
    local_res10[0x11] = '\0';
    local_res10[0x12] = '\0';
    local_res10[0x13] = '\0';
    uVar12 = *(ulonglong *)*local_70;
    puVar14 = auStack_b8;
  }
  else {
    iVar16 = 1;
    local_98 = 1;
    uVar12 = (*(ulonglong *)*local_78 ^ 0xba397115a070ffa9) + 0x4094aaa9c7911a89;
    uStack_90 = (uVar12 << 0x38 | uVar12 >> 8) + 0x1119a990fa47dd38 ^ (ulonglong)DAT_1438486cb;
    func_0x0001405434b0();
    uVar12 = uStack_90 << 0x21;
    uVar13 = uStack_90 >> 0x1f;
    if ((uint)auStack_b8 < 0xb01) {
      puVar14 = (undefined1 *)(ulonglong)((uint)auStack_b8 + 7);
    }
    *(ulonglong *)(puVar14 + -8) = uVar12;
    cVar5 = puVar14[200];
    uVar12 = (uVar13 | uVar12) ^ *(ulonglong *)(_DAT_143b79598 + 0xac);
  }
  if (uVar12 != 0) {
    *(undefined8 *)(puVar14 + 0x78) = unaff_RSI;
    *(undefined1 (*) [16])(puVar14 + 0x60) = unaff_XMM6;
    plVar18 = local_70;
    plVar19 = local_78;
    while (*(int *)(param_1 + 0x54) != 0) {
      if (cVar5 != '\0') {
        *(undefined8 *)(puVar14 + -8) = 0x14065493f;
        func_0x000140be6250(lVar6);
        uVar15 = *(uint *)(puVar14 + 0x24);
        uVar1 = *(undefined2 *)(uVar12 + 0x1214);
        uVar2 = *(undefined2 *)(uVar12 + 0x1216);
        if (uVar15 <= *(uint *)(puVar14 + 0xd0)) {
          do {
            *(undefined8 *)(puVar14 + -8) = 0x14065496a;
            func_0x000140be59c0(lVar6);
            if (2 < uVar15) {
              uVar9 = *(uint *)(uVar12 + 0x11f0 + (ulonglong)(uVar15 - 1 & 1) * 4);
              uVar10 = (uVar9 ^ *(uint *)(uVar12 + 0x11f0 + (ulonglong)(uVar15 & 1) * 4)) & uVar9;
              if (uVar10 != 0) {
                uVar3 = *(uint *)(uVar12 + 0x121c);
                uVar10 = (uVar3 ^ uVar9) & ~uVar3 & uVar10;
                if (uVar10 != 0) {
                  if (DAT_1439ccaa0 != '\0') {
                    uVar10 = uVar10 & 0xfffffffe;
                  }
                  *(uint *)(uVar12 + 0x121c) = uVar3 | uVar10;
                }
              }
            }
            if (DAT_1439cca78 != '\0') {
              if ((uVar15 != *(uint *)(puVar14 + 0xd0)) && (0 < *(int *)(uVar12 + 0x12b8))) {
                lVar4 = *(longlong *)(uVar12 + 0x12b0);
                puVar7 = (uint *)(lVar4 + 4);
                uVar13 = 0;
                uVar11 = 0;
                do {
                  if (*puVar7 == uVar15) {
                    *(undefined2 *)(uVar12 + 0x1214) = *(undefined2 *)(lVar4 + uVar11 * 8);
                    *(undefined2 *)(uVar12 + 0x1216) = *(undefined2 *)(lVar4 + 2 + uVar11 * 8);
                    goto LAB_140654a26;
                  }
                  uVar9 = (int)uVar13 + 1;
                  uVar13 = (ulonglong)uVar9;
                  uVar11 = uVar11 + 1;
                  puVar7 = puVar7 + 2;
                } while ((int)uVar9 < *(int *)(uVar12 + 0x12b8));
              }
              *(undefined2 *)(uVar12 + 0x1214) = uVar1;
              *(undefined2 *)(uVar12 + 0x1216) = uVar2;
            }
LAB_140654a26:
            *(undefined8 *)(puVar14 + -8) = 0x140654a40;
            func_0x000140c12fb0(uVar12 + 0xe30,uVar12 + 0x1210,uVar15);
            uVar15 = uVar15 + 1;
            *(undefined1 *)(uVar12 + 0x1220) = 0;
          } while (uVar15 <= *(uint *)(puVar14 + 0xd0));
          iVar17 = *(int *)(puVar14 + 0xd8);
          plVar19 = *(longlong **)(puVar14 + 0x30);
        }
        *(undefined4 *)(uVar12 + 0x1216) = 0;
        *(undefined4 *)(uVar12 + 0x121c) = 0;
        *(undefined2 *)(uVar12 + 0x1214) = 0;
        *(undefined2 *)(uVar12 + 0x121a) = 0;
        *(undefined2 *)(uVar12 + 0x1220) = 0x100;
        *(undefined8 *)(puVar14 + -8) = 0x140654a9f;
        func_0x000140c135d0(uVar12 + 0x1210,uVar12 + 0x1224);
        plVar18 = *(longlong **)(puVar14 + 0x38);
        param_1 = *(longlong *)(puVar14 + 0xc0);
        *(undefined1 *)(uVar12 + 0x1220) = 0;
        *(undefined4 *)(uVar12 + 0x12b8) = 0;
        iVar16 = *(int *)(puVar14 + 0x20);
      }
      if (iVar16 == (int)plVar19[1]) {
        if (iVar17 == (int)plVar18[1]) {
          return;
        }
        lVar8 = (longlong)iVar17;
        iVar17 = iVar17 + 1;
        lVar4 = *plVar18;
        *(int *)(puVar14 + 0xd8) = iVar17;
        uVar12 = *(ulonglong *)(lVar4 + lVar8 * 8);
      }
      else {
        lVar8 = (longlong)iVar16;
        iVar16 = iVar16 + 1;
        lVar4 = *plVar19;
        *(int *)(puVar14 + 0x20) = iVar16;
        uVar12 = (*(ulonglong *)(lVar4 + lVar8 * 8) ^ 0xba397115a070ffa9) + 0x4094aaa9c7911a89;
        *(ulonglong *)(puVar14 + 0x28) =
             (uVar12 << 0x38 | uVar12 >> 8) + 0x1119a990fa47dd38 ^ (ulonglong)DAT_1438486cb;
        *(undefined8 *)(puVar14 + -8) = 0x140654bb0;
        func_0x0001405434b0();
        uVar12 = (*(ulonglong *)(puVar14 + 0x28) >> 0x1f | *(ulonglong *)(puVar14 + 0x28) << 0x21) ^
                 *(ulonglong *)(_DAT_143b79598 + 0xac);
      }
                    /* WARNING: Bad instruction - Truncating control flow here */
      if (uVar12 == 0) {
        return;
      }
      cVar5 = puVar14[200];
    }
    *(undefined1 **)(puVar14 + -8) = &LAB_140654c33;
    func_0x000140c13630(uVar12 + 0xe30);
  }
  return;
}


// ===== sub_14068cf10 =====

/* WARNING: Control flow encountered bad instruction data */
/* WARNING: Instruction at (ram,0x00014068d0b2) overlaps instruction at (ram,0x00014068d0b0)
    */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined8 * FUN_14068cf10(longlong param_1,undefined8 *param_2)

{
  code *pcVar1;
  undefined8 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  longlong lVar6;
  ulonglong uVar7;
  char *pcVar8;
  longlong lVar9;
  longlong *plVar10;
  undefined8 *puVar11;
  ulonglong *puVar12;
  ulonglong uVar13;
  int iVar14;
  ulonglong uVar15;
  undefined8 *puVar16;
  undefined8 *puVar17;
  int unaff_ESI;
  longlong in_R10;
  undefined8 unaff_R14;
  bool bVar18;
  char cVar19;
  char cVar20;
  undefined8 uStack_580;
  undefined8 auStack_578 [7];
  ulonglong auStack_540 [2];
  uint uStack_530;
  byte abStack_52c [36];
  ulonglong uStack_508;
  ulonglong uStack_500;
  longlong lStack_4f8;
  undefined4 uStack_4f0;
  undefined4 uStack_4e8;
  undefined4 uStack_4e4;
  undefined4 uStack_4e0;
  undefined4 uStack_4dc;
  undefined4 uStack_4d8;
  undefined1 auStack_4d0 [24];
  undefined1 auStack_4b8 [64];
  undefined1 local_478 [1072];
  ulonglong local_48;
  
  puVar16 = auStack_578;
  puVar11 = auStack_578;
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_578;
  puVar17 = auStack_578;
  if (*(char *)(param_2 + 0x1bc) == '\0') goto LAB_14068d610;
  uStack_580 = 0x14068cf51;
  lVar6 = FUN_1407875e0(param_2);
  if ((lVar6 != 0) && (puVar17 = auStack_578, 0 < *(int *)(lVar6 + 0x30))) goto LAB_14068d610;
  uStack_580 = 0x14068cf70;
  lVar6 = FUN_140786360(param_2);
  puVar17 = auStack_578;
  if (lVar6 == 0) goto LAB_14068d610;
  uStack_580 = 0x14068cfad;
  func_0x000140ca9220(&uStack_508,&uStack_500,abStack_52c,&uStack_530);
  uVar7 = *(ulonglong *)(lVar6 + 0x110 + (ulonglong)uStack_530 * 8);
  uStack_500 = uVar7 & uStack_500;
  uVar15 = (uVar7 & uStack_508) >> (abStack_52c[0] & 0x3f);
  iVar14 = (int)uVar15;
  uStack_500 = uStack_500 - (uStack_500 >> 1 & 0x5555555555555555);
  uVar7 = (uStack_500 >> 2 & 0x3333333333333333) + (uStack_500 & 0x3333333333333333);
  uVar7 = *(ulonglong *)
           (*(longlong *)(lVar6 + 0x80) +
           ((((uVar7 >> 4) + uVar7 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
           (ulonglong)*(byte *)((ulonglong)uStack_530 + 0x130 + lVar6)) * 8);
  puVar12 = auStack_540;
  cVar20 = '\0';
  uVar13 = ((uVar7 >> 0x38 | uVar7 << 8) + 0x4d79452d486f9431 ^
            *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
           (ulonglong)DAT_1438480f3;
  cVar19 = (longlong)uVar13 < 0;
  bVar18 = uVar13 == 0;
  uStack_580 = 0x14068d090;
  auStack_540[0] = uVar13;
  pcVar8 = (char *)DecodeKeyInPlace(puVar12);
  uVar7 = auStack_540[0];
  if (bVar18 || cVar20 != cVar19) {
    if (bVar18 || cVar20 != cVar19) {
      puVar11 = auStack_578;
      if (bVar18 || cVar20 != cVar19) goto code_r0x00014068d0d0;
      *pcVar8 = *pcVar8 + (char)pcVar8;
    }
    else {
      puVar16 = &uStack_580;
      uStack_580 = 0xffffffffdc4c57ef;
      uVar2 = rdtsc();
      uVar13 = CONCAT44((int)(uVar13 >> 0x20),(int)((ulonglong)uVar2 >> 0x20));
      bVar18 = SBORROW4((uint)uVar2,-0x6b239d35);
      if (0x94dc62cb < (uint)uVar2) {
        while (((longlong)local_478 < in_R10 &&
               (lVar9 = in_R10 + -1 >> 1,
               (ulonglong)param_2[0x10] < *(ulonglong *)(lVar9 * 0xb0 + lVar6 + 0x80)))) {
          FUN_142c8e740(in_R10 * 0xb0 + lVar6);
          in_R10 = lVar9;
        }
        puVar11 = (undefined8 *)(in_R10 * 0xb0 + lVar6);
        *puVar11 = *param_2;
        puVar11[1] = param_2[1];
        puVar11[2] = param_2[2];
        puVar11[3] = param_2[3];
        puVar11[4] = param_2[4];
        *param_2 = 0;
        param_2[1] = 0;
        param_2[2] = 0;
        param_2[3] = 0;
        param_2[4] = 0;
        puVar11[5] = param_2[5];
        puVar11[6] = param_2[6];
        *(undefined4 *)(puVar11 + 7) = *(undefined4 *)(param_2 + 7);
        *(undefined4 *)((longlong)puVar11 + 0x3c) = *(undefined4 *)((longlong)param_2 + 0x3c);
        *(undefined1 *)(puVar11 + 8) = *(undefined1 *)(param_2 + 8);
        param_2[5] = 0;
        param_2[6] = 0;
        param_2[7] = 0;
        *(undefined1 *)(param_2 + 8) = 0;
        uVar3 = *(undefined4 *)((longlong)param_2 + 0x4c);
        uVar4 = *(undefined4 *)(param_2 + 10);
        uVar5 = *(undefined4 *)((longlong)param_2 + 0x54);
        *(undefined4 *)(puVar11 + 9) = *(undefined4 *)(param_2 + 9);
        *(undefined4 *)((longlong)puVar11 + 0x4c) = uVar3;
        *(undefined4 *)(puVar11 + 10) = uVar4;
        *(undefined4 *)((longlong)puVar11 + 0x54) = uVar5;
        puVar11[0xb] = param_2[0xb];
        auStack_578[0] = 0x142c8e7da;
        FUN_142c6d270(puVar11 + 0xc,param_2 + 0xc);
        puVar11[0xf] = param_2[0xf];
        puVar11[0x10] = param_2[0x10];
        puVar11[0x11] = param_2[0x11];
        *(undefined4 *)(puVar11 + 0x12) = *(undefined4 *)(param_2 + 0x12);
        *(undefined4 *)((longlong)puVar11 + 0x94) = *(undefined4 *)((longlong)param_2 + 0x94);
        *(undefined4 *)(puVar11 + 0x13) = *(undefined4 *)(param_2 + 0x13);
        *(undefined4 *)((longlong)puVar11 + 0x9c) = *(undefined4 *)((longlong)param_2 + 0x9c);
        *(undefined4 *)(puVar11 + 0x14) = *(undefined4 *)(param_2 + 0x14);
        *(undefined4 *)((longlong)puVar11 + 0xa4) = *(undefined4 *)((longlong)param_2 + 0xa4);
        *(undefined1 *)(puVar11 + 0x15) = *(undefined1 *)(param_2 + 0x15);
        *(undefined1 *)((longlong)puVar11 + 0xa9) = *(undefined1 *)((longlong)param_2 + 0xa9);
        *(undefined1 *)((longlong)puVar11 + 0xaa) = *(undefined1 *)((longlong)param_2 + 0xaa);
        *(undefined1 *)((longlong)puVar11 + 0xab) = *(undefined1 *)((longlong)param_2 + 0xab);
        auStack_578[0] = 0x142c8e882;
        FUN_142c956b0(param_2);
        return puVar11;
      }
      func_0x000140697ed6(-(char)puVar12);
      if (!bVar18) {
                    /* WARNING: Bad instruction - Truncating control flow here */
        halt_baddata();
      }
    }
    iVar14 = (int)CONCAT71((int7)(uVar15 >> 8),(char)uVar15 + 'b');
    cVar20 = SCARRY4(unaff_ESI,-0x18);
    uVar7 = (ulonglong)(unaff_ESI - 0x18U);
    cVar19 = (int)(unaff_ESI - 0x18U) < 0;
    *(undefined8 *)((longlong)puVar16 + -8) = 0x14068d0c1;
    func_0x00014068f667();
    puVar11 = puVar16;
    if (cVar20 != cVar19) {
      *(undefined **)((longlong)puVar16 + -8) = &UNK_14068d0c8;
      uVar7 = func_0x000140696e17();
      *(char *)(uVar13 + 0x448b4895) = *(char *)(uVar13 + 0x448b4895) - (char)uVar7;
      uVar7 = uVar7 & 0xffffffffffffff38;
      goto code_r0x00014068d0d0;
    }
  }
  else {
code_r0x00014068d0d0:
    uVar7 = (uVar7 << 0x2b | uVar7 >> 0x15) & (longlong)-iVar14;
    puVar17 = puVar11;
    if (uVar7 == 0) goto LAB_14068d610;
  }
  *(undefined8 *)((longlong)puVar11 + 0x540) = unaff_R14;
  uVar13 = *(longlong *)(param_1 + 8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481;
  *(undefined8 *)((longlong)puVar11 + -8) = 0x14068d11a;
  lVar9 = FUN_14054abf0(uVar13);
  lVar9 = *(longlong *)(lVar9 + 0x50);
  if ((*(char *)(uVar7 + 0x1bf2) != '\0') || (puVar17 = puVar11, 0 < lVar9)) {
    pcVar1 = *(code **)(*(longlong *)
                         (*(longlong *)(param_1 + 8) + 0x622b95327b2e6d1eU ^ 0xd6c0ac78d0e44481) +
                       0x98);
    *(undefined8 *)((longlong)puVar11 + -8) = 0x14068d157;
    plVar10 = (longlong *)(*pcVar1)();
    pcVar1 = *(code **)(*plVar10 + 0x58);
    *(undefined8 *)((longlong)puVar11 + -8) = 0x14068d164;
    lStack_4f8 = (*pcVar1)(plVar10);
    uStack_4f0 = *(undefined4 *)(lStack_4f8 + 4);
    *(undefined8 *)((longlong)puVar11 + -8) = 0x14068d17d;
    FUN_140c65fc0(lStack_4f8,lVar6 + 0x138);
    *(undefined8 *)((longlong)puVar11 + -8) = 0x14068d189;
    func_0x00014081d7a0(auStack_4d0,uVar13);
    *(undefined4 *)(uVar7 + 0x1b78) = 2;
    *(undefined8 *)((longlong)puVar11 + -8) = 0x14068d19b;
    FUN_140cb4f00(uVar7);
    uStack_4d8 = *(undefined4 *)(param_2 + 0x244);
    uStack_4e8 = *(undefined4 *)(param_2 + 0x242);
    uStack_4e0 = *(undefined4 *)(param_2 + 0x243);
    uStack_4dc = *(undefined4 *)((longlong)param_2 + 0x121c);
    iVar14 = *(int *)((longlong)param_2 + 0xe14);
    uStack_4e4 = *(undefined4 *)(param_2 + 0x245);
    *(undefined1 *)((longlong)puVar11 + 0x20) = 0;
    *(undefined8 *)((longlong)puVar11 + -8) = 0x14068d1eb;
    MoverUpdateFrame(uVar7,&uStack_4e8,iVar14 + 1,_DAT_143871e08);
    *(undefined8 *)((longlong)puVar11 + -8) = 0x14068d1f4;
    FUN_140620d40(auStack_4b8);
    *(undefined8 *)((longlong)puVar11 + -8) = 0x14068d223;
    FUN_140ca03c0(auStack_4b8,uVar7 + 0x1540,uVar7 + 0x10d0,(float)lVar9 / (float)_DAT_143871e08);
                    /* WARNING: Subroutine does not return */
    *(undefined8 *)((longlong)puVar11 + -8) = 0x14068d234;
    FUN_140c9e260(uVar7 + 0x10d0,(undefined1 *)((longlong)puVar11 + 0x60));
  }
LAB_14068d610:
  *(undefined8 *)((longlong)puVar17 + -8) = 0x14068d61f;
  puVar11 = (undefined8 *)FUN_1426c3d40(local_48 ^ (ulonglong)puVar17);
  return puVar11;
}


