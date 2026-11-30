
// WARNING: Removing unreachable block (ram,0x000142cf1cae)
// WARNING: Removing unreachable block (ram,0x000142cf1eb8)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cf1160(longlong *param_1,longlong *param_2,int param_3,float param_4)

{
  undefined4 *puVar1;
  longlong lVar2;
  longlong *plVar3;
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined4 uVar10;
  undefined4 uVar11;
  undefined4 uVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  undefined8 uVar17;
  undefined8 uVar18;
  undefined8 uVar19;
  char cVar20;
  int iVar21;
  longlong lVar22;
  ulonglong uVar23;
  undefined8 *puVar24;
  undefined8 uVar25;
  longlong lVar26;
  longlong lVar27;
  int iVar28;
  longlong *plVar29;
  ulonglong uVar30;
  undefined4 *puVar31;
  ulonglong uVar32;
  float *pfVar33;
  float *pfVar34;
  int iVar35;
  ulonglong uVar36;
  ulonglong uVar37;
  uint uVar38;
  float fVar39;
  float fVar40;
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
  float fVar53;
  float fVar54;
  float fVar55;
  float fVar56;
  undefined1 auStack_7b8 [32];
  undefined *local_798;
  uint uStack_788;
  float *pfStack_780;
  undefined4 *puStack_778;
  ulonglong uStack_770;
  longlong lStack_768;
  longlong local_760;
  longlong *local_758;
  float *pfStack_750;
  undefined8 uStack_748;
  longlong lStack_740;
  undefined8 uStack_738;
  undefined8 *puStack_548;
  undefined8 uStack_540;
  undefined1 auStack_538 [512];
  undefined1 *puStack_338;
  undefined8 uStack_330;
  float afStack_328 [7];
  float fStack_30c;
  float fStack_308;
  float fStack_304;
  float fStack_300;
  float fStack_2fc;
  float afStack_228 [7];
  float fStack_20c;
  float fStack_208;
  float fStack_204;
  float fStack_200;
  float fStack_1fc;
  int iStack_128;
  undefined8 uStack_118;
  float fStack_110;
  float afStack_108 [16];
  ulonglong local_c8;
  
  local_c8 = _DAT_143ac5f40 ^ (ulonglong)auStack_7b8;
  iVar35 = (int)param_2[3];
  puVar31 = (undefined4 *)(longlong)iVar35;
  local_798 = &DAT_142f7aa00;
  if (0x10 < param_3) {
    param_3 = 0x10;
  }
  local_760 = CONCAT44(local_760._4_4_,param_3);
  local_758 = param_1;
  if (3 < param_3) {
    lStack_768 = *param_2;
    uStack_118 = func_0x000142cadee0(iVar35 * 0x78,0x10,&DAT_142f7aa00,0);
    local_798 = &DAT_142f7aa00;
    pfStack_750 = (float *)func_0x000142cadee0(iVar35 << 4,0x10,&DAT_142f7aa00,0);
    uVar30 = 0;
    if (0 < iVar35) {
      plVar29 = (longlong *)(uStack_118 + 0x38);
      uVar32 = uVar30;
      pfVar34 = pfStack_750;
      uVar36 = uVar30;
      uVar37 = uVar30;
      pfStack_780 = (float *)puVar31;
      do {
        uVar25 = *(undefined8 *)(uVar32 + param_2[2]);
        iVar35 = (int)((ulonglong)uVar25 >> 0x20);
        uVar23 = uVar30;
        if (iVar35 != -1) {
          uVar23 = uStack_118 + (longlong)iVar35 * 0x28;
        }
        plVar29[-7] = uVar23;
        iVar35 = (int)uVar36;
        lVar22 = uStack_118 + (longlong)(iVar35 + 2) * 0x28;
        plVar29[-6] = lVar22;
        uStack_770 = uStack_118 + (longlong)(iVar35 + 1) * 0x28;
        plVar29[-5] = uStack_770;
        pfVar33 = pfStack_750 + (longlong)(int)uVar37 * 4;
        plVar29[-4] = (longlong)pfVar33;
        plVar29[-3] = (longlong)(int)uVar25 * 0x10 + lStack_768;
        uVar25 = *(undefined8 *)(param_2[2] + 8 + uVar32);
        iVar28 = (int)((ulonglong)uVar25 >> 0x20);
        uVar36 = uVar30;
        if (iVar28 != -1) {
          uVar36 = uStack_118 + (longlong)iVar28 * 0x28;
        }
        plVar29[-2] = uVar36;
        lVar27 = uStack_118 + (longlong)iVar35 * 0x28;
        plVar29[-1] = lVar27;
        *plVar29 = lVar22;
        plVar29[1] = (longlong)pfVar33;
        plVar29[2] = (longlong)(int)uVar25 * 0x10 + lStack_768;
        uVar25 = *(undefined8 *)(param_2[2] + 0x10 + uVar32);
        iVar28 = (int)((ulonglong)uVar25 >> 0x20);
        uVar36 = uVar30;
        if (iVar28 != -1) {
          uVar36 = uStack_118 + (longlong)iVar28 * 0x28;
        }
        plVar29[3] = uVar36;
        uVar37 = (ulonglong)((int)uVar37 + 1);
        uVar36 = (ulonglong)(iVar35 + 3);
        plVar29[4] = uStack_770;
        uVar32 = uVar32 + 0x18;
        plVar29[5] = lVar27;
        plVar29[6] = (longlong)pfVar33;
        plVar29[7] = (longlong)(int)uVar25 * 0x10 + lStack_768;
        plVar29 = plVar29 + 0xf;
        *(longlong *)pfVar34 = lVar27;
        pfVar34[2] = -NAN;
        pfVar34 = pfVar34 + 4;
        pfStack_780 = (float *)((longlong)pfStack_780 + -1);
      } while (pfStack_780 != (float *)0x0);
      pfStack_780 = (float *)0x0;
      param_1 = local_758;
      lStack_768 = lVar22;
    }
    puStack_338 = auStack_538;
    uStack_330 = 0x40;
    iVar35 = 0;
    uStack_788 = 0;
    pfVar34 = pfStack_750;
    puStack_778 = puVar31;
    if (0 < (longlong)puVar31) {
      do {
        pfStack_780 = pfVar34;
        uVar38 = uStack_788;
        if (pfStack_780[2] == -NAN) {
          lStack_740 = *(longlong *)pfStack_780;
          puVar24 = &uStack_748;
          iVar28 = (int)local_760;
          pfStack_780[2] = (float)uVar30;
          puStack_548 = puVar24;
          iVar35 = 3;
          uStack_748 = *(undefined8 *)(lStack_740 + 8);
          uStack_738 = *(undefined8 *)(lStack_740 + 0x10);
          uStack_540 = 0x300000040;
          uStack_770 = CONCAT44(uStack_770._4_4_,3);
          lVar22 = lStack_740;
          do {
            iVar35 = iVar35 + -1;
            plVar29 = (longlong *)puVar24[iVar35];
            uStack_540 = CONCAT44(iVar35,(int)uStack_540);
            if ((int)uStack_540 < iVar35) {
              uStack_540 = CONCAT44(iVar35,iVar35);
              if (puVar24 != &uStack_748) {
                func_0x000142cadf00(puVar24);
                iVar35 = (int)uStack_540;
              }
              local_798 = &DAT_142f7aa00;
              puVar24 = (undefined8 *)func_0x000142cadee0(iVar35 * 8,0x10,&DAT_142f7aa00,0);
              puStack_548 = puVar24;
              iVar35 = uStack_540._4_4_;
            }
            lVar27 = *plVar29;
            if ((lVar27 != 0) && (*(int *)(*(longlong *)(lVar27 + 0x18) + 8) == -1)) {
              lVar26 = plVar29[2];
              lVar2 = plVar29[1];
              pfVar34 = *(float **)(*(longlong *)(lVar27 + 8) + 0x20);
              fVar44 = *pfVar34;
              fVar45 = pfVar34[1];
              fVar42 = **(float **)(lVar2 + 0x20);
              fVar43 = (*(float **)(lVar2 + 0x20))[1];
              fVar40 = fVar44 - fVar42;
              fVar41 = fVar45 - fVar43;
              fVar47 = **(float **)(lVar26 + 0x20);
              fVar49 = (*(float **)(lVar26 + 0x20))[1];
              fVar44 = fVar44 - fVar47;
              fVar45 = fVar45 - fVar49;
              fVar42 = *(float *)plVar29[4] - fVar42;
              fVar43 = ((float *)plVar29[4])[1] - fVar43;
              pfVar34 = *(float **)(*(longlong *)(lVar26 + 0x10) + 0x20);
              fVar47 = *pfVar34 - fVar47;
              fVar49 = pfVar34[1] - fVar49;
              auVar4._4_4_ = -(uint)(0.0 < fVar40 * fVar43 - fVar41 * fVar42);
              auVar4._0_4_ = -(uint)(0.0 < fVar40 * fVar43 - fVar41 * fVar42);
              auVar4._8_4_ = -(uint)(0.0 < fVar40 * fVar43 - fVar41 * fVar42);
              auVar4._12_4_ = -(uint)(0.0 < fVar40 * fVar43 - fVar41 * fVar42);
              iVar21 = movmskps((int)*(longlong *)(lVar26 + 0x10),auVar4);
              if ((iVar21 != 0xf) &&
                 (auVar5._4_4_ = -(uint)(0.0 < fVar49 * fVar44 - fVar45 * fVar47),
                 auVar5._0_4_ = -(uint)(0.0 < fVar49 * fVar44 - fVar45 * fVar47),
                 auVar5._8_4_ = -(uint)(0.0 < fVar49 * fVar44 - fVar45 * fVar47),
                 auVar5._12_4_ = -(uint)(0.0 < fVar49 * fVar44 - fVar45 * fVar47),
                 iVar21 = movmskps(iVar21,auVar5), iVar21 != 0xf)) {
                *(uint *)(*(longlong *)(lVar27 + 0x18) + 8) = uVar38;
                lVar22 = *(longlong *)(lVar27 + 8);
                lVar27 = *(longlong *)(lVar27 + 0x10);
                *(longlong *)(lVar22 + 0x10) = lVar26;
                *(longlong *)(lVar2 + 0x10) = lVar27;
                *(longlong *)(lVar26 + 8) = lVar22;
                *(longlong *)(lVar27 + 8) = lVar2;
                if (uStack_540._4_4_ == (int)uStack_540) {
                  local_798 = &DAT_142f7aa00;
                  iVar35 = (int)uStack_540 << 4;
                  uStack_540._0_4_ = (int)uStack_540 * 2;
                  uVar25 = func_0x000142cadee0(iVar35,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
                  FUN_142efe2b0(uVar25,puStack_548,(longlong)uStack_540._4_4_ << 3);
                }
                puStack_548[uStack_540._4_4_] = lVar22;
                iVar35 = uStack_540._4_4_ + 1;
                if (iVar35 == (int)uStack_540) {
                  local_798 = &DAT_142f7aa00;
                  iVar28 = (int)uStack_540 << 4;
                  uStack_540._0_4_ = (int)uStack_540 * 2;
                  uStack_540._4_4_ = iVar35;
                  uVar25 = func_0x000142cadee0(iVar28,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
                  FUN_142efe2b0(uVar25,puStack_548,(longlong)uStack_540._4_4_ << 3);
                }
                iVar21 = (int)uStack_770 + 1;
                uStack_770 = CONCAT44(uStack_770._4_4_,iVar21);
                puStack_548[iVar35] = lVar27;
                iVar35 = uStack_540._4_4_ + 2;
                uStack_540 = CONCAT44(iVar35,(int)uStack_540);
                puVar24 = puStack_548;
                lVar22 = lVar26;
                if (iVar21 == iVar28) break;
              }
            }
            lVar26 = lVar22;
            lVar22 = lVar26;
          } while (0 < iVar35);
          if (uStack_330._4_4_ == (int)uStack_330) {
            local_798 = &DAT_142f7aa00;
            iVar35 = (int)uStack_330 << 4;
            uStack_330._0_4_ = (int)uStack_330 * 2;
            uVar25 = func_0x000142cadee0(iVar35,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
            FUN_142efe2b0(uVar25,puStack_338,(longlong)uStack_330._4_4_ << 3);
          }
          uStack_788 = uVar38 + 1;
          *(longlong *)(puStack_338 + (longlong)uStack_330._4_4_ * 8) = lVar26;
          uStack_330 = CONCAT44(uStack_330._4_4_ + 1,(int)uStack_330);
          if (puStack_548 != &uStack_748) {
            func_0x000142cadf00();
          }
          uVar30 = (ulonglong)uStack_788;
        }
        iVar35 = (int)uVar30;
        pfStack_780 = pfStack_780 + 4;
        puStack_778 = (undefined4 *)((longlong)puStack_778 + -1);
        pfVar34 = pfStack_780;
      } while (puStack_778 != (undefined4 *)0x0);
      puStack_778 = (undefined4 *)0x0;
      param_1 = local_758;
    }
    uVar32 = 0;
    local_798 = &DAT_142f7aa00;
    lVar22 = func_0x000142cadee0(iVar35 * 4 + 4,0x10,&DAT_142f7aa00,0);
    param_1[1] = lVar22;
    func_0x000142cadf00(0);
    local_798 = &DAT_142f7aa00;
    lVar22 = func_0x000142cadee0(0x400,0x10,&DAT_142f7aa00,0);
    *(undefined4 *)param_1[1] = 0;
    lStack_768 = (longlong)iVar35;
    uVar30 = uVar32;
    if (param_4 == 0.0) {
      if (0 < iVar35) {
        do {
          pfStack_780 = *(float **)(puStack_338 + uVar32 * 8);
          do {
            puStack_778 = *(undefined4 **)(pfStack_780 + 8);
            iVar35 = (int)uVar30;
            if (iVar35 == 0x40) {
              local_798 = &DAT_142f7aa00;
              uVar25 = func_0x000142cadee0(0x600,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
              FUN_142efe2b0(uVar25,lVar22,0x400);
            }
            uVar10 = puStack_778[1];
            uVar11 = puStack_778[2];
            uVar12 = puStack_778[3];
            uVar30 = (ulonglong)(iVar35 + 1U);
            puVar31 = (undefined4 *)(lVar22 + (longlong)iVar35 * 0x10);
            *puVar31 = *puStack_778;
            puVar31[1] = uVar10;
            puVar31[2] = uVar11;
            puVar31[3] = uVar12;
            pfStack_780 = *(float **)(pfStack_780 + 4);
          } while (pfStack_780 != *(float **)(puStack_338 + uVar32 * 8));
          *(uint *)(local_758[1] + 4 + uVar32 * 4) = iVar35 + 1U;
          uVar32 = uVar32 + 1;
          param_1 = local_758;
        } while ((longlong)uVar32 < lStack_768);
      }
    }
    else {
      uStack_788 = 0;
      if (0 < iVar35) {
        local_760 = 0;
        puStack_778 = (undefined4 *)0x0;
        do {
          lVar27 = local_760;
          iVar28 = 0;
          iStack_128 = 0;
          plVar29 = *(longlong **)(puStack_338 + local_760 * 8);
          iVar35 = iVar28;
          do {
            pfVar34 = (float *)plVar29[4];
            plVar3 = (longlong *)plVar29[2];
            fVar44 = pfVar34[1];
            fVar45 = pfVar34[2];
            fVar42 = pfVar34[3];
            pfVar33 = (float *)plVar3[4];
            fVar43 = *pfVar33 - *pfVar34;
            fVar49 = pfVar33[1] - fVar44;
            fVar40 = pfVar33[2] - fVar45;
            fVar41 = pfVar33[3] - fVar42;
            fVar47 = fVar43 * 0.0 - fVar49 * 0.0;
            fVar49 = fVar49 * 1.0 - fVar40 * 0.0;
            fVar43 = fVar40 * 0.0 - fVar43 * 1.0;
            fVar40 = fVar49 * fVar49 + fVar43 * fVar43 + fVar47 * fVar47;
            auVar6._4_4_ = -(uint)(1.4210855e-14 < fVar40);
            auVar6._0_4_ = -(uint)(1.4210855e-14 < fVar40);
            auVar6._8_4_ = -(uint)(1.4210855e-14 < fVar40);
            auVar6._12_4_ = -(uint)(1.4210855e-14 < fVar40);
            iVar21 = movmskps((int)pfVar33,auVar6);
            if (iVar21 == 0xf) {
              lVar26 = (longlong)iVar35;
              afStack_328[lVar26 * 4] = *pfVar34;
              afStack_328[lVar26 * 4 + 1] = fVar44;
              afStack_328[lVar26 * 4 + 2] = fVar45;
              afStack_328[lVar26 * 4 + 3] = fVar42;
              lVar26 = (longlong)iStack_128;
              fVar44 = 1.0 / SQRT(fVar40);
              afStack_228[lVar26 * 4] = fVar44 * fVar49;
              afStack_228[lVar26 * 4 + 1] = fVar44 * fVar43;
              afStack_228[lVar26 * 4 + 2] = fVar44 * fVar47;
              afStack_228[lVar26 * 4 + 3] = fVar44 * (fVar41 * 0.0 - fVar41 * 0.0);
              fVar44 = param_4;
              if (*plVar29 != 0) {
                fVar44 = 0.0;
              }
              afStack_108[iStack_128] = fVar44;
              iVar35 = iStack_128 + 1;
              iStack_128 = iVar35;
            }
            plVar29 = plVar3;
          } while (plVar3 != *(longlong **)(puStack_338 + local_760 * 8));
          cVar20 = FUN_142d01cb0(afStack_328,afStack_108);
          if (cVar20 != '\0') {
            uStack_770 = uStack_770 & 0xffffffff00000000;
            if (0 < iStack_128) {
              pfStack_780 = afStack_328;
              do {
                iVar35 = (int)uVar32;
                if (iVar35 == 0x40) {
                  local_798 = &DAT_142f7aa00;
                  uVar25 = func_0x000142cadee0(0x600,0x10,&DAT_142f7aa00,0);
                    // WARNING: Subroutine does not return
                  FUN_142efe2b0(uVar25,lVar22,0x400);
                }
                fVar44 = *pfStack_780;
                fVar45 = pfStack_780[1];
                fVar42 = pfStack_780[2];
                fVar43 = pfStack_780[3];
                iVar28 = iVar28 + 1;
                pfStack_780 = pfStack_780 + 4;
                uVar32 = (ulonglong)(iVar35 + 1);
                uStack_770 = CONCAT44(uStack_770._4_4_,iVar28);
                pfVar34 = (float *)(lVar22 + (longlong)iVar35 * 0x10);
                *pfVar34 = fVar44;
                pfVar34[1] = fVar45;
                pfVar34[2] = fVar42;
                pfVar34[3] = fVar43;
                lVar27 = local_760;
                param_1 = local_758;
              } while (iVar28 < iStack_128);
            }
            uStack_788 = uStack_788 + 1;
            puStack_778 = puStack_778 + 1;
            *(int *)((longlong)puStack_778 + param_1[1]) = (int)uVar32;
          }
          local_760 = lVar27 + 1;
          uVar30 = uVar32;
        } while (local_760 < lStack_768);
      }
    }
    *(uint *)(param_1 + 2) = uStack_788;
    local_798 = &DAT_142f7aa00;
    lVar27 = func_0x000142cadee0((int)uVar30 << 4,0x10,&DAT_142f7aa00,0);
    *param_1 = lVar27;
                    // WARNING: Subroutine does not return
    FUN_142efe2b0(lVar27,lVar22,(longlong)(int)uVar30 << 4);
  }
  lVar22 = func_0x000142cadee0(iVar35 * 0x30,0x10,&DAT_142f7aa00,0);
  *param_1 = lVar22;
  local_798 = &DAT_142f7aa00;
  puVar31 = (undefined4 *)func_0x000142cadee0((int)param_2[3] * 4 + 4,0x10,&DAT_142f7aa00,0);
  uVar30 = 0;
  param_1[1] = (longlong)puVar31;
  iVar28 = 0;
  *puVar31 = 0;
  iVar35 = (int)param_2[3];
  if (param_4 == 0.0) {
    iVar28 = iVar35;
    if (0 < iVar35) {
      iVar35 = 3;
      uVar32 = uVar30;
      uVar36 = uVar30;
      uVar37 = uVar30;
      do {
        lVar22 = param_2[2];
        uVar30 = uVar30 + 0x18;
        lVar27 = *param_2;
        uVar23 = uVar32 + 0x30;
        uVar38 = (int)uVar37 + 1;
        uVar37 = (ulonglong)uVar38;
        puVar24 = (undefined8 *)(lVar27 + (longlong)*(int *)(lVar22 + -0x10 + uVar30) * 0x10);
        uVar25 = *puVar24;
        uVar17 = puVar24[1];
        puVar24 = (undefined8 *)(lVar27 + (longlong)*(int *)(lVar22 + -8 + uVar30) * 0x10);
        uVar18 = *puVar24;
        uVar19 = puVar24[1];
        puVar31 = (undefined4 *)(lVar27 + (longlong)*(int *)(lVar22 + -0x18 + uVar30) * 0x10);
        uVar10 = puVar31[1];
        uVar11 = puVar31[2];
        uVar12 = puVar31[3];
        puVar1 = (undefined4 *)(uVar32 + *param_1);
        *puVar1 = *puVar31;
        puVar1[1] = uVar10;
        puVar1[2] = uVar11;
        puVar1[3] = uVar12;
        puVar24 = (undefined8 *)(*param_1 + -0x20 + uVar23);
        *puVar24 = uVar25;
        puVar24[1] = uVar17;
        puVar24 = (undefined8 *)(*param_1 + -0x10 + uVar23);
        *puVar24 = uVar18;
        puVar24[1] = uVar19;
        *(int *)(uVar36 + param_1[1]) = iVar35;
        iVar35 = iVar35 + 3;
        uVar32 = uVar23;
        uVar36 = uVar36 + 4;
      } while ((int)uVar38 < (int)param_2[3]);
      *(int *)(param_1 + 2) = (int)param_2[3];
      goto LAB_142cf1fc6;
    }
  }
  else if (0 < iVar35) {
    uStack_788 = 3;
    uVar32 = uVar30;
    uVar36 = uVar30;
    uVar37 = uVar30;
    uVar23 = uVar30;
    do {
      lVar22 = param_2[2];
      lVar27 = *param_2;
      pfVar34 = (float *)(lVar27 + (longlong)*(int *)(lVar22 + uVar32) * 0x10);
      fVar44 = *pfVar34;
      fVar45 = pfVar34[1];
      fVar42 = pfVar34[2];
      fVar43 = pfVar34[3];
      pfVar34 = (float *)(lVar27 + (longlong)*(int *)(lVar22 + 8 + uVar32) * 0x10);
      fVar47 = *pfVar34;
      fVar49 = pfVar34[1];
      fVar40 = pfVar34[2];
      fVar41 = pfVar34[3];
      iVar35 = *(int *)(lVar22 + 0x10 + uVar32);
      fVar46 = fVar47 - fVar44;
      fVar48 = fVar49 - fVar45;
      fVar50 = fVar40 - fVar42;
      pfVar34 = (float *)(lVar27 + (longlong)iVar35 * 0x10);
      fVar13 = *pfVar34;
      fVar14 = pfVar34[1];
      fVar15 = pfVar34[2];
      fVar16 = pfVar34[3];
      fVar54 = fVar44 - fVar13;
      fVar55 = fVar45 - fVar14;
      fVar56 = fVar42 - fVar15;
      fVar51 = fVar13 - fVar47;
      fVar52 = fVar14 - fVar49;
      fVar53 = fVar15 - fVar40;
      fVar39 = fVar46 * fVar46 + fVar48 * fVar48 + fVar50 * fVar50;
      auVar7._4_4_ = -(uint)(fVar39 < 2.5e-05);
      auVar7._0_4_ = -(uint)(fVar39 < 2.5e-05);
      auVar7._8_4_ = -(uint)(fVar39 < 2.5e-05);
      auVar7._12_4_ = -(uint)(fVar39 < 2.5e-05);
      iVar35 = movmskps(iVar35 * 2,auVar7);
      if (iVar35 != 0xf) {
        fVar39 = fVar51 * fVar51 + fVar52 * fVar52 + fVar53 * fVar53;
        auVar8._4_4_ = -(uint)(fVar39 < 2.5e-05);
        auVar8._0_4_ = -(uint)(fVar39 < 2.5e-05);
        auVar8._8_4_ = -(uint)(fVar39 < 2.5e-05);
        auVar8._12_4_ = -(uint)(fVar39 < 2.5e-05);
        iVar35 = movmskps(iVar35,auVar8);
        if (iVar35 != 0xf) {
          fVar39 = fVar54 * fVar54 + fVar55 * fVar55 + fVar56 * fVar56;
          auVar9._4_4_ = -(uint)(fVar39 < 2.5e-05);
          auVar9._0_4_ = -(uint)(fVar39 < 2.5e-05);
          auVar9._8_4_ = -(uint)(fVar39 < 2.5e-05);
          auVar9._12_4_ = -(uint)(fVar39 < 2.5e-05);
          iVar35 = movmskps(iVar35,auVar9);
          if (iVar35 != 0xf) {
            iStack_128 = 3;
            afStack_228[2] = fVar46 * 0.0 - fVar48 * 0.0;
            afStack_228[0] = fVar48 * 1.0 - fVar50 * 0.0;
            afStack_228[1] = fVar50 * 0.0 - fVar46 * 1.0;
            afStack_228[3] =
                 1.0 / SQRT(afStack_228[0] * afStack_228[0] + afStack_228[1] * afStack_228[1] +
                            afStack_228[2] * afStack_228[2]);
            afStack_228[0] = afStack_228[3] * afStack_228[0];
            afStack_228[1] = afStack_228[3] * afStack_228[1];
            afStack_228[2] = afStack_228[3] * afStack_228[2];
            afStack_228[3] = afStack_228[3] * ((fVar41 - fVar43) * 0.0 - (fVar41 - fVar43) * 0.0);
            afStack_228[6] = fVar51 * 0.0 - fVar52 * 0.0;
            afStack_228[4] = fVar52 * 1.0 - fVar53 * 0.0;
            afStack_228[5] = fVar53 * 0.0 - fVar51 * 1.0;
            fStack_200 = fVar54 * 0.0 - fVar55 * 0.0;
            fStack_208 = fVar55 * 1.0 - fVar56 * 0.0;
            fStack_204 = fVar56 * 0.0 - fVar54 * 1.0;
            fStack_20c = 1.0 / SQRT(afStack_228[4] * afStack_228[4] +
                                    afStack_228[5] * afStack_228[5] +
                                    afStack_228[6] * afStack_228[6]);
            afStack_228[4] = fStack_20c * afStack_228[4];
            afStack_228[5] = fStack_20c * afStack_228[5];
            afStack_228[6] = fStack_20c * afStack_228[6];
            fStack_20c = fStack_20c * ((fVar16 - fVar41) * 0.0 - (fVar16 - fVar41) * 0.0);
            fStack_1fc = 1.0 / SQRT(fStack_208 * fStack_208 + fStack_204 * fStack_204 +
                                    fStack_200 * fStack_200);
            fStack_208 = fStack_1fc * fStack_208;
            fStack_204 = fStack_1fc * fStack_204;
            fStack_200 = fStack_1fc * fStack_200;
            fStack_1fc = fStack_1fc * ((fVar43 - fVar16) * 0.0 - (fVar43 - fVar16) * 0.0);
            fVar39 = param_4;
            if (*(int *)(lVar22 + 4 + uVar32) != -1) {
              fVar39 = 0.0;
            }
            fVar46 = param_4;
            if (*(int *)(lVar22 + 0xc + uVar32) != -1) {
              fVar46 = 0.0;
            }
            uStack_118 = CONCAT44(fVar46,fVar39);
            fStack_110 = param_4;
            if (*(int *)(lVar22 + 0x14 + uVar32) != -1) {
              fStack_110 = 0.0;
            }
            afStack_328[0] = fVar44;
            afStack_328[1] = fVar45;
            afStack_328[2] = fVar42;
            afStack_328[3] = fVar43;
            afStack_328[4] = fVar47;
            afStack_328[5] = fVar49;
            afStack_328[6] = fVar40;
            fStack_30c = fVar41;
            fStack_308 = fVar13;
            fStack_304 = fVar14;
            fStack_300 = fVar15;
            fStack_2fc = fVar16;
            cVar20 = FUN_142d01cb0(afStack_328,&uStack_118);
            if (cVar20 != '\0') {
              lVar22 = *param_1;
              uVar37 = (ulonglong)((int)uVar37 + 1);
              *(undefined8 *)(uVar30 + lVar22) = CONCAT44(afStack_328[1],afStack_328[0]);
              ((undefined8 *)(uVar30 + lVar22))[1] = CONCAT44(afStack_328[3],afStack_328[2]);
              puVar24 = (undefined8 *)(*param_1 + 0x10 + uVar30);
              *puVar24 = CONCAT44(afStack_328[5],afStack_328[4]);
              puVar24[1] = CONCAT44(fStack_30c,afStack_328[6]);
              pfVar34 = (float *)(*param_1 + 0x20 + uVar30);
              *pfVar34 = fStack_308;
              pfVar34[1] = fStack_304;
              pfVar34[2] = fStack_300;
              pfVar34[3] = fStack_2fc;
              uVar30 = uVar30 + 0x30;
              *(uint *)(uVar36 + param_1[1]) = uStack_788;
              uStack_788 = uStack_788 + 3;
              uVar36 = uVar36 + 4;
            }
          }
        }
      }
      iVar28 = (int)uVar37;
      uVar38 = (int)uVar23 + 1;
      uVar23 = (ulonglong)uVar38;
      uVar32 = uVar32 + 0x18;
    } while ((int)uVar38 < (int)param_2[3]);
  }
  *(int *)(param_1 + 2) = iVar28;
LAB_142cf1fc6:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_c8 ^ (ulonglong)auStack_7b8);
}

