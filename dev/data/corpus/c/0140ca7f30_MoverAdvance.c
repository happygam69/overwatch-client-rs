
// WARNING: Instruction at (ram,0x000140ca8518) overlaps instruction at (ram,0x000140ca8513)
// 
// WARNING: Removing unreachable block (ram,0x000140ca858a)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// The per-frame position integrator: integrates the static local offset at +0xc0 with the wish
// vector and transform

void MoverAdvance(MoverBody *mover,float *out_pos,float *wish,float *pos,float scale_a,float scale_b
                 ,void *step_state,void *world)

{
  uint uVar1;
  code *pcVar2;
  undefined1 auVar3 [16];
  char *pcVar4;
  void *pvVar5;
  char cVar6;
  int iVar7;
  longlong lVar8;
  int *piVar9;
  float *pfVar10;
  uchar *puVar11;
  ulonglong uVar12;
  longlong lVar13;
  ulonglong uVar14;
  uint uVar15;
  ulonglong uVar16;
  longlong *plVar17;
  undefined1 **ppuVar18;
  byte bVar19;
  ulonglong uVar20;
  bool bVar21;
  byte bVar22;
  byte bVar23;
  bool bVar24;
  byte bVar25;
  float extraout_XMM0_Da;
  undefined8 uVar26;
  float extraout_XMM0_Dc;
  float extraout_XMM0_Dc_00;
  float extraout_XMM0_Dd;
  float extraout_XMM0_Dd_00;
  float fVar29;
  undefined1 auVar27 [16];
  undefined1 auVar28 [16];
  float fVar30;
  float fVar31;
  float fVar32;
  float fVar33;
  float fVar34;
  float fVar35;
  float fVar36;
  undefined1 *puStack_158;
  undefined8 uStack_150;
  undefined1 auStack_148 [32];
  float fStack_128;
  float fStack_124;
  float local_120;
  float local_11c;
  undefined1 local_118 [4];
  uint local_114 [3];
  float *pfStack_108;
  float *local_f8 [2];
  ulonglong uStack_e8;
  ulonglong local_e0;
  undefined8 uStack_d8;
  undefined8 uStack_d0;
  float local_c8;
  float fStack_c4;
  float fStack_c0;
  float fStack_bc;
  void *local_b8;
  float local_a8;
  float fStack_a4;
  float fStack_a0;
  float fStack_9c;
  undefined8 local_98;
  undefined8 uStack_90;
  float local_88;
  float local_84;
  undefined4 uStack_80;
  int local_7c;
  undefined1 uStack_78;
  ulonglong uStack_68;
  
  ppuVar18 = (undefined1 **)auStack_148;
  uStack_68 = _DAT_143ac5f40 ^ (ulonglong)auStack_148;
  fVar33 = wish[1];
  fVar34 = wish[2];
  fVar36 = wish[3];
  uVar20 = 0;
  *out_pos = *wish;
  out_pos[1] = fVar33;
  out_pos[2] = fVar34;
  out_pos[3] = fVar36;
  mover->flags_word = mover->flags_word & 0xfffdffff;
  local_b8 = step_state;
  pfStack_108 = pos;
  local_f8[0] = wish;
  if ((mover->movement_state_bytes[1] == '\0') || (mover->param_block[0x88] == '\0')) {
    bVar19 = 0;
  }
  else {
    bVar19 = 1;
    uVar1 = *(uint *)(mover->_pad0000 + 0xe4);
    if (0 < *(int *)(mover->_pad067c + 0x1c)) {
      uVar12 = uVar20;
      do {
        lVar8 = (longlong)(int)uVar12 * 0x30 + *(longlong *)(mover->_pad067c + 0x14);
        if ((*(uint *)(lVar8 + 0x1c) <= uVar1) && (uVar1 < *(uint *)(lVar8 + 0x20))) {
          if (lVar8 != 0) goto LAB_140ca8010;
          break;
        }
        uVar15 = (int)uVar12 + 1;
        uVar12 = (ulonglong)uVar15;
      } while ((int)uVar15 < *(int *)(mover->_pad067c + 0x1c));
    }
  }
LAB_140ca8076:
  pvVar5 = local_b8;
  pfVar10 = local_f8[0];
  if (bVar19 == 0) {
    uStack_150 = 0x140ca87e7;
    uVar26 = func_0x000142cbcec0(mover->world_handle);
    local_c8 = scale_b * *pfVar10 + (float)uVar26;
    fStack_c4 = scale_b * pfVar10[1] + (float)((ulonglong)uVar26 >> 0x20);
    fStack_c0 = scale_b * pfVar10[2] + extraout_XMM0_Dc_00;
    fStack_bc = scale_b * pfVar10[3] + extraout_XMM0_Dd_00;
    uStack_d8 = CONCAT44(fStack_c4,local_c8);
    uStack_d0 = CONCAT44(fStack_bc,fStack_c0);
    uStack_150 = 0x140ca8807;
    fVar33 = (float)SetCharacterControllerVelocity(mover->world_handle,&uStack_d8);
    goto LAB_140ca8807;
  }
  uVar12 = *(longlong *)(mover->_pad0000 + 8) + 0x1e2421a4798a328;
  uVar12 = (uVar12 >> 0x22 | uVar12 * 0x40000000) ^ 0xe1379e3cb308170d;
  local_a8 = (scale_a * *(float *)(mover->_pad0000 + 0xc0) + *local_f8[0]) * scale_b + *pfStack_108;
  fStack_a4 = (scale_a * *(float *)(mover->_pad0000 + 0xc4) + local_f8[0][1]) * scale_b +
              pfStack_108[1];
  fStack_a0 = (scale_a * *(float *)(mover->_pad0000 + 200) + local_f8[0][2]) * scale_b +
              pfStack_108[2];
  fStack_9c = (scale_a * *(float *)(mover->_pad0000 + 0xcc) + local_f8[0][3]) * scale_b +
              pfStack_108[3];
  uStack_150 = 0x140ca80d1;
  cVar6 = func_0x000141c5d780(uVar12 >> 0x2b | uVar12 << 0x15,0xe1379e3cb308175d);
  if (cVar6 != '\0') {
                    // WARNING: Subroutine does not return
    uStack_150 = 0x140ca80f4;
    FUN_140c9e670(&mover->flags_word,&uStack_d8);
  }
  local_98 = CONCAT44(fStack_a4,local_a8);
  uStack_90 = CONCAT44(fStack_9c,fStack_a0);
  local_7c = *(int *)((longlong)pvVar5 + 0x94);
  local_88 = scale_b;
  local_84 = _DAT_143872ebc * *(float *)(mover->param_block + 0x58) * scale_b;
  if ((DAT_1439b0ba0 != '\0') && (*(int *)(mover->_pad1a7a + 0xe) < local_7c)) {
    local_7c = *(int *)(mover->_pad1a7a + 0xe);
  }
  uStack_78 = *(undefined1 *)((longlong)pvVar5 + 0x9a);
  uStack_80 = 0x3ba3d70a;
  uStack_150 = 0x140ca8328;
  RunCharacterControllerSweep(mover->world_handle,world,&local_98);
  if (DAT_1439b0ba0 != '\0') {
    iVar7 = local_7c * 100;
    if (500 < iVar7) {
      iVar7 = 500;
    }
    if (iVar7 < *(int *)((longlong)world + 0x640)) {
      iVar7 = *(int *)(mover->_pad1a7a + 0xe) / 2;
      if (iVar7 < _DAT_1439b0bc8) {
        iVar7 = _DAT_1439b0bc8;
      }
    }
    else {
      iVar7 = *(int *)(mover->_pad1a7a + 0xe) * 2;
      if (0x14 < iVar7) {
        iVar7 = 0x14;
      }
    }
    *(int *)(mover->_pad1a7a + 0xe) = iVar7;
  }
  local_c8 = *(float *)((longlong)world + 0x620);
  fStack_c4 = *(float *)((longlong)world + 0x624);
  fStack_c0 = *(float *)((longlong)world + 0x628);
  fStack_bc = *(float *)((longlong)world + 0x62c);
  uStack_d8 = *(undefined8 *)pfVar10;
  uStack_d0 = *(undefined8 *)(pfVar10 + 2);
  uStack_150 = 0x140ca8399;
  uVar26 = FUN_142cbcd10(mover->world_handle,&uStack_d8);
  fVar33 = (float)uVar26;
  *(undefined8 *)out_pos = uVar26;
  out_pos[2] = extraout_XMM0_Dc;
  out_pos[3] = extraout_XMM0_Dd;
  uVar1 = *(uint *)((longlong)world + 0x20c);
  lVar8 = (longlong)(int)uVar1;
  ppuVar18 = (undefined1 **)auStack_148;
  if ((int)uVar1 < 1) goto LAB_140ca8807;
  mover->flags_word = mover->flags_word | 0x20000;
  fVar34 = *(float *)((longlong)pvVar5 + 0x40);
  fVar33 = *(float *)((longlong)pvVar5 + 0x44);
  fVar36 = *(float *)((longlong)pvVar5 + 0x48);
  auVar28._4_4_ = fVar36;
  auVar28._0_4_ = fVar36;
  auVar28._8_4_ = fVar36;
  auVar28._12_4_ = fVar36;
  auVar27._4_12_ = auVar28._4_12_;
  auVar27._0_4_ = fVar36 * fVar36;
  fVar30 = fVar33 * fVar33 + fVar34 * fVar34 + auVar27._0_4_;
  if (1.17549435e-36 <= fVar30) {
    auVar3._4_4_ = fVar30;
    auVar3._0_4_ = fVar30;
    auVar3._8_4_ = fVar30;
    auVar3._12_4_ = fVar30;
    auVar28 = rsqrtps(auVar27,auVar3);
    fVar35 = auVar28._0_4_;
    fVar32 = auVar28._4_4_;
    fVar29 = auVar28._8_4_;
    auVar27._0_4_ = fVar35 * 0.5;
    auVar27._4_4_ = fVar32 * 0.5;
    auVar27._8_4_ = fVar29 * 0.5;
    auVar27._12_4_ = auVar28._12_4_ * 0.5;
    fVar31 = (3.0 - fVar35 * fVar35 * fVar30) * auVar27._0_4_;
    fVar32 = (3.0 - fVar32 * fVar32 * fVar30) * auVar27._4_4_;
    fVar34 = fVar34 * fVar31;
    fVar35 = fVar33 * fVar32;
    fVar36 = fVar36 * (3.0 - fVar29 * fVar29 * fVar30) * auVar27._8_4_;
    fVar33 = fVar32 * fVar30;
    if (fVar31 * fVar30 < 0.0) goto LAB_140ca841f;
  }
  else {
LAB_140ca841f:
    fVar34 = 0.0;
    fVar35 = 1.0;
    fVar36 = 0.0;
  }
  while( true ) {
    uVar12 = *(longlong *)(mover->_pad0000 + 8) + 0x1e2421a4798a328;
    uVar12 = (uVar12 >> 0x22 | uVar12 * 0x40000000) ^ 0xe1379e3cb308170d;
    uVar16 = uVar12 >> 0x2b | uVar12 << 0x15;
    uStack_150 = 0x140ca8465;
    func_0x000140efa640(&local_e0,&uStack_e8,local_118,local_114);
    uVar12 = *(ulonglong *)(uVar16 + 0x110 + (ulonglong)local_114[0] * 8);
    uVar14 = uVar12 & uStack_e8;
    uVar12 = uVar12 & local_e0;
    bVar19 = local_118[0];
    uVar14 = uVar14 - (uVar14 >> 1 & 0x5555555555555555);
    uVar14 = (uVar14 >> 2 & 0x3333333333333333) + (uVar14 & 0x3333333333333333);
    uVar14 = *(ulonglong *)
              (*(longlong *)(uVar16 + 0x80) +
              ((((uVar14 >> 4) + uVar14 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
              (ulonglong)*(byte *)((ulonglong)local_114[0] + 0x130 + uVar16)) * 8);
    bVar21 = false;
    bVar25 = 0;
    local_f8[0] = (float *)(((uVar14 >> 0x38 | uVar14 << 8) + 0x4d79452d486f9431 ^
                             *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) +
                            0xcd85133c0ae6db91 ^ (ulonglong)DAT_1438480f3);
    bVar23 = (longlong)local_f8[0] < 0;
    bVar22 = local_f8[0] == (float *)0x0;
    uStack_150 = 0x140ca8548;
    piVar9 = (int *)func_0x000140543440(local_f8);
    pfVar10 = local_f8[0];
    if (bVar21) {
      bVar24 = (bool)(bVar23 & 1);
      ppuVar18 = (undefined1 **)auStack_148;
      if (bVar21) goto code_r0x000140ca8590;
      bVar21 = false;
      if ((bool)(bVar22 & 1)) {
        fVar34 = auVar27._0_4_;
        fVar36 = auVar27._8_4_;
        fStack_128 = fVar33 * *(float *)(uVar16 + 0x1aa0) + fVar34 * *(float *)(uVar16 + 0x1a90) +
                     fVar36 * *(float *)(uVar16 + 0x1ab0) + *(float *)(uVar16 + 0x1ac0);
        fStack_124 = fVar33 * *(float *)(uVar16 + 0x1aa4) + fVar34 * *(float *)(uVar16 + 0x1a94) +
                     fVar36 * *(float *)(uVar16 + 0x1ab4) + *(float *)(uVar16 + 0x1ac4);
        local_120 = auVar27._4_4_ * *(float *)(uVar16 + 0x1aa8) +
                    fVar34 * *(float *)(uVar16 + 0x1a98) + fVar36 * *(float *)(uVar16 + 0x1ab8) +
                    *(float *)(uVar16 + 0x1ac8);
        local_11c = auVar27._4_4_ * *(float *)(uVar16 + 0x1aac) +
                    fVar34 * *(float *)(uVar16 + 0x1a9c) + fVar36 * *(float *)(uVar16 + 0x1abc) +
                    *(float *)(uVar16 + 0x1acc);
        uStack_150 = 0x140cbae0f;
        func_0x000140c9a620();
        uStack_150 = 0x140cbae1c;
        FUN_140ca2520(mover,&fStack_128);
        uStack_150 = 0x140cbae24;
        ApplyStateModifiers(uVar16);
                    // WARNING: Subroutine does not return
        uStack_150 = 0x140cbae2c;
        SubmitMoverPhysicsCommand(uVar16);
      }
    }
    else {
      ppuVar18 = (undefined1 **)auStack_148;
      if (!bVar21) goto code_r0x000140ca8590;
      bVar25 = SCARRY4(*piVar9,(int)piVar9);
      *piVar9 = *piVar9 + (int)piVar9;
      bVar24 = *piVar9 < 0;
      bVar21 = *piVar9 == 0;
    }
    uVar26 = rdtsc();
    pcVar4 = (char *)CONCAT44((int)((ulonglong)piVar9 >> 0x20),(int)uVar26);
    if (!bVar21 && (bool)bVar25 == bVar24) break;
    *pcVar4 = *pcVar4 + (char)uVar26;
  }
  puStack_158 = (undefined1 *)&uStack_150;
  uStack_150 = 0x1a;
  rdtsc();
  pfVar10 = (float *)((ulonglong)(uint)(iRam0000000020e663c0 * 0x448b48f3) & 0xffffffffffffff50);
  ppuVar18 = &puStack_158;
code_r0x000140ca8590:
  plVar17 = (longlong *)
            (((longlong)pfVar10 << 0x2b | (ulonglong)pfVar10 >> 0x15) &
            (longlong)-(int)(uVar12 >> (bVar19 & 0x3f)));
  if (plVar17 == (longlong *)0x0) {
    uVar12 = uVar20;
    fVar33 = extraout_XMM0_Da;
    if (3 < lVar8) {
      fVar30 = *(float *)(mover->_pad1528 + 0x490);
      lVar13 = (lVar8 - 4U >> 2) + 1;
      uVar12 = lVar13 * 4;
      do {
        pfVar10 = (float *)(uVar20 + *(longlong *)((longlong)world + 0x200));
        fVar33 = pfVar10[1] * fVar35 + *pfVar10 * fVar34 + pfVar10[2] * fVar36;
        if (fVar30 <= fVar33) {
          fVar33 = fVar30;
        }
        *(float *)(mover->_pad1528 + 0x490) = fVar33;
        pfVar10 = (float *)(uVar20 + 0x20 + *(longlong *)((longlong)world + 0x200));
        fVar30 = pfVar10[1] * fVar35 + *pfVar10 * fVar34 + pfVar10[2] * fVar36;
        if (fVar33 <= fVar30) {
          fVar30 = fVar33;
        }
        *(float *)(mover->_pad1528 + 0x490) = fVar30;
        pfVar10 = (float *)(uVar20 + 0x40 + *(longlong *)((longlong)world + 0x200));
        fVar33 = pfVar10[1] * fVar35 + *pfVar10 * fVar34 + pfVar10[2] * fVar36;
        if (fVar30 <= fVar33) {
          fVar33 = fVar30;
        }
        *(float *)(mover->_pad1528 + 0x490) = fVar33;
        pfVar10 = (float *)(uVar20 + 0x60 + *(longlong *)((longlong)world + 0x200));
        uVar20 = uVar20 + 0x80;
        fVar30 = pfVar10[1] * fVar35 + *pfVar10 * fVar34 + pfVar10[2] * fVar36;
        if (fVar33 <= fVar30) {
          fVar30 = fVar33;
        }
        *(float *)(mover->_pad1528 + 0x490) = fVar30;
        lVar13 = lVar13 + -1;
      } while (lVar13 != 0);
    }
    if ((longlong)uVar12 < lVar8) {
      lVar13 = uVar12 << 5;
      lVar8 = lVar8 - uVar12;
      fVar30 = *(float *)(mover->_pad1528 + 0x490);
      do {
        fVar33 = fVar30;
        pfVar10 = (float *)(lVar13 + *(longlong *)((longlong)world + 0x200));
        lVar13 = lVar13 + 0x20;
        fVar30 = pfVar10[1] * fVar35 + *pfVar10 * fVar34 + pfVar10[2] * fVar36;
        if (fVar33 <= fVar30) {
          fVar30 = fVar33;
        }
        *(float *)(mover->_pad1528 + 0x490) = fVar30;
        lVar8 = lVar8 + -1;
      } while (lVar8 != 0);
    }
  }
  else {
    uVar12 = (ulonglong)uVar1;
    do {
      pfVar10 = (float *)(uVar20 + *(longlong *)((longlong)world + 0x200));
      fVar33 = *pfVar10 * fVar34 + pfVar10[1] * fVar35 + pfVar10[2] * fVar36;
      *(ulonglong *)((longlong)ppuVar18 + 0x50) = CONCAT44(fStack_c4,local_c8);
      *(ulonglong *)((longlong)ppuVar18 + 0x58) = CONCAT44(fStack_bc,fStack_c0);
      if (*(float *)(mover->_pad1528 + 0x490) <= fVar33) {
        fVar33 = *(float *)(mover->_pad1528 + 0x490);
      }
      *(float *)(mover->_pad1528 + 0x490) = fVar33;
      uVar26 = *(undefined8 *)(out_pos + 2);
      lVar8 = *(longlong *)((longlong)world + 0x200);
      lVar13 = *plVar17;
      *(undefined8 *)((longlong)ppuVar18 + 0x70) = *(undefined8 *)out_pos;
      *(undefined8 *)((longlong)ppuVar18 + 0x78) = uVar26;
      *(undefined4 *)((longlong)ppuVar18 + 0x20) = *(undefined4 *)(mover->param_block + 0x7c);
      pcVar2 = *(code **)(lVar13 + 0x40);
      *(undefined8 *)((longlong)ppuVar18 + -8) = 0x140ca8630;
      fVar33 = (float)(*pcVar2)(plVar17,lVar8 + 0x14 + uVar20,
                                (undefined1 *)((longlong)ppuVar18 + 0x50),
                                (undefined1 *)((longlong)ppuVar18 + 0x70));
      uVar20 = uVar20 + 0x20;
      uVar12 = uVar12 - 1;
    } while (uVar12 != 0);
  }
LAB_140ca8807:
  pcVar2 = *(code **)(*(longlong *)mover->_pad0000 + 0x98);
  *(undefined8 *)((longlong)ppuVar18 + -8) = 0x140ca8813;
  (*pcVar2)(fVar33);
  puVar11 = mover->_pad035c + 600;
  if ((mover->flags_word & 2) == 0) {
    puVar11 = mover->_pad035c + 0x24c;
  }
  fVar33 = mover->timer;
  if (1.0 <= fVar33) {
    fVar33 = 1.0;
  }
  uVar20 = *(longlong *)(mover->_pad0000 + 8) + 0x1e2421a4798a328;
  uVar20 = (uVar20 >> 0x22 | uVar20 * 0x40000000) ^ 0xe1379e3cb308170d;
  fVar33 = fVar33 * *(float *)puVar11 + *(float *)(mover->_pad10f0 + 0xc);
  local_c8 = local_c8 - fVar33 * *(float *)(mover->_pad0000 + 0xc0);
  fStack_c4 = fStack_c4 - fVar33 * *(float *)(mover->_pad0000 + 0xc4);
  fStack_c0 = fStack_c0 - fVar33 * *(float *)(mover->_pad0000 + 200);
  fStack_bc = fStack_bc - fVar33 * *(float *)(mover->_pad0000 + 0xcc);
  lVar8 = *(longlong *)((uVar20 >> 0x2b | uVar20 << 0x15) + 0x28);
  *(undefined8 *)((longlong)ppuVar18 + -8) = 0x140ca88b9;
  FUN_140c4d5a0((lVar8 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) + 0xb9e8ebfc25914309,&local_c8,
                out_pos);
  *(undefined8 *)((longlong)ppuVar18 + -8) = 0x140ca88c9;
  FUN_140ca2520(&mover->flags_word,&local_c8);
                    // WARNING: Subroutine does not return
  *(undefined8 *)((longlong)ppuVar18 + -8) = 0x140ca88d8;
  FUN_1426c3d40(uStack_68 ^ (ulonglong)ppuVar18);
LAB_140ca8010:
  uStack_150 = 0x140ca801a;
  bVar22 = (**(code **)(**(longlong **)(lVar8 + 0x28) + 0x78))();
  uVar15 = (int)uVar12 + 1;
  bVar19 = bVar19 & bVar22;
  if (*(int *)(mover->_pad067c + 0x1c) <= (int)uVar15) goto LAB_140ca8076;
  while( true ) {
    uVar12 = (ulonglong)uVar15;
    lVar8 = (longlong)(int)uVar15 * 0x30 + *(longlong *)(mover->_pad067c + 0x14);
    if ((*(uint *)(lVar8 + 0x1c) <= uVar1) && (uVar1 < *(uint *)(lVar8 + 0x20))) break;
    uVar15 = uVar15 + 1;
    if (*(int *)(mover->_pad067c + 0x1c) <= (int)uVar15) goto LAB_140ca8076;
  }
  if (lVar8 == 0) goto LAB_140ca8076;
  goto LAB_140ca8010;
}

