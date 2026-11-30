
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Re-initialises the broadphase (world+0x1b0)

void DmBroadphaseReinit(longlong param_1,longlong *param_2,undefined8 *param_3,byte param_4)

{
  float *pfVar1;
  ushort uVar2;
  undefined8 *puVar3;
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  undefined8 uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  undefined1 auVar13 [16];
  undefined1 auVar14 [16];
  undefined1 auVar15 [16];
  char cVar16;
  uint uVar17;
  int iVar18;
  longlong lVar19;
  longlong lVar20;
  int *piVar21;
  float fVar22;
  undefined4 uVar23;
  float fVar24;
  undefined4 uVar25;
  float fVar26;
  undefined4 uVar27;
  float fVar28;
  undefined4 uVar29;
  float fVar30;
  undefined8 uVar31;
  float fVar35;
  undefined8 uVar36;
  undefined1 auVar32 [16];
  float fVar34;
  float fVar37;
  undefined1 auVar33 [16];
  float fVar38;
  undefined4 uVar39;
  float fVar40;
  undefined4 uVar41;
  float fVar42;
  undefined4 uVar43;
  float fVar44;
  undefined4 uVar45;
  float fVar46;
  undefined4 uVar47;
  float fVar48;
  undefined4 uVar49;
  float fVar50;
  undefined4 uVar51;
  float fVar52;
  undefined4 uVar53;
  undefined4 uVar54;
  undefined4 uVar55;
  undefined4 uVar56;
  undefined4 uVar57;
  undefined1 auVar58 [16];
  undefined1 auVar59 [16];
  undefined1 auVar60 [16];
  float fVar61;
  float fVar62;
  float fVar63;
  float fVar64;
  undefined1 auStack_698 [32];
  undefined8 *local_678;
  longlong local_668;
  float local_658;
  float fStack_654;
  float fStack_650;
  float fStack_64c;
  undefined8 local_648;
  undefined8 uStack_640;
  float local_638;
  float fStack_634;
  float fStack_630;
  float fStack_62c;
  undefined8 local_628;
  undefined8 uStack_620;
  undefined4 local_618;
  undefined4 uStack_614;
  undefined4 uStack_610;
  undefined4 uStack_60c;
  undefined4 local_608;
  undefined4 uStack_604;
  undefined4 uStack_600;
  undefined4 uStack_5fc;
  undefined4 local_5f8;
  undefined4 uStack_5f4;
  undefined4 uStack_5f0;
  undefined4 uStack_5ec;
  undefined4 local_5e8;
  undefined4 uStack_5e4;
  undefined4 uStack_5e0;
  undefined4 uStack_5dc;
  undefined4 local_5d8;
  undefined4 uStack_5d4;
  undefined4 uStack_5d0;
  undefined4 uStack_5cc;
  float local_5c8;
  float fStack_5c4;
  float fStack_5c0;
  float fStack_5bc;
  undefined4 local_5b8;
  undefined4 local_5b4;
  undefined2 local_5b0;
  undefined8 local_5ac;
  undefined8 local_598;
  undefined8 uStack_590;
  undefined8 local_588;
  undefined8 uStack_580;
  undefined1 local_578 [8];
  float fStack_570;
  float fStack_56c;
  undefined8 local_568;
  undefined8 uStack_560;
  undefined8 local_558;
  undefined8 uStack_550;
  undefined4 local_548;
  undefined4 uStack_544;
  undefined4 uStack_540;
  undefined4 uStack_53c;
  undefined4 local_538;
  undefined4 uStack_534;
  undefined4 uStack_530;
  undefined4 uStack_52c;
  undefined4 local_528;
  undefined4 uStack_524;
  undefined4 uStack_520;
  undefined4 uStack_51c;
  undefined1 local_518 [32];
  int *local_4f8;
  int local_4f0 [256];
  int local_f0;
  undefined4 local_ec;
  ulonglong local_e8;
  
  local_e8 = _DAT_143ac5f40 ^ (ulonglong)auStack_698;
  auVar58 = *(undefined1 (*) [16])(param_3 + 4);
  uVar29 = auVar58._12_4_;
  piVar21 = (int *)(param_1 + 0x44);
  uVar31 = param_3[8];
  uVar36 = param_3[9];
  uVar39 = *(undefined4 *)(param_3 + 10);
  uVar41 = *(undefined4 *)((longlong)param_3 + 0x54);
  uVar43 = *(undefined4 *)(param_3 + 0xb);
  uVar45 = *(undefined4 *)((longlong)param_3 + 0x5c);
  uVar23 = auVar58._0_4_;
  uVar25 = auVar58._4_4_;
  uVar27 = auVar58._8_4_;
  uVar47 = *(undefined4 *)(param_3 + 0xc);
  uVar49 = *(undefined4 *)((longlong)param_3 + 100);
  uVar51 = *(undefined4 *)(param_3 + 0xd);
  uVar53 = *(undefined4 *)((longlong)param_3 + 0x6c);
  uVar54 = *(undefined4 *)(param_3 + 0xe);
  uVar55 = *(undefined4 *)((longlong)param_3 + 0x74);
  uVar56 = *(undefined4 *)(param_3 + 0xf);
  uVar57 = *(undefined4 *)((longlong)param_3 + 0x7c);
  uVar7 = *param_3;
  uVar8 = param_3[1];
  uVar9 = param_3[2];
  uVar10 = param_3[3];
  uVar11 = param_3[6];
  uVar12 = param_3[7];
  local_668 = 4;
  local_628 = uVar31;
  uStack_620 = uVar36;
  local_618 = uVar39;
  uStack_614 = uVar41;
  uStack_610 = uVar43;
  uStack_60c = uVar45;
  local_608 = uVar47;
  uStack_604 = uVar49;
  uStack_600 = uVar51;
  uStack_5fc = uVar53;
  local_5f8 = uVar54;
  uStack_5f4 = uVar55;
  uStack_5f0 = uVar56;
  uStack_5ec = uVar57;
  do {
    lVar20 = local_668;
    if ((param_4 & 1) != 0) {
      local_578._4_4_ = uVar25;
      local_578._0_4_ = uVar23;
      fStack_570 = (float)uVar27;
      fStack_56c = (float)uVar29;
      local_658 = (float)uVar7;
      fStack_654 = (float)((ulonglong)uVar7 >> 0x20);
      fStack_650 = (float)uVar8;
      fStack_64c = (float)((ulonglong)uVar8 >> 0x20);
      local_648 = uVar9;
      uStack_640 = uVar10;
      local_598 = uVar7;
      uStack_590 = uVar8;
      local_588 = uVar9;
      uStack_580 = uVar10;
      local_568 = uVar11;
      uStack_560 = uVar12;
      local_558 = uVar31;
      uStack_550 = uVar36;
      local_548 = uVar39;
      uStack_544 = uVar41;
      uStack_540 = uVar43;
      uStack_53c = uVar45;
      local_538 = uVar47;
      uStack_534 = uVar49;
      uStack_530 = uVar51;
      uStack_52c = uVar53;
      local_528 = uVar54;
      uStack_524 = uVar55;
      uStack_520 = uVar56;
      uStack_51c = uVar57;
      FUN_142cd5540(&local_598,&local_638,&local_658,&local_648);
      auVar13._4_4_ = fStack_654;
      auVar13._0_4_ = local_658;
      auVar13._8_4_ = fStack_650;
      auVar13._12_4_ = fStack_64c;
      fVar61 = (float)local_648 - local_658;
      fVar62 = local_648._4_4_ - fStack_654;
      fVar63 = (float)uStack_640 - fStack_650;
      fVar64 = uStack_640._4_4_ - fStack_64c;
      fVar22 = (float)local_578._0_4_ * fVar61 + local_658;
      fVar24 = (float)local_578._4_4_ * fVar62 + fStack_654;
      fVar26 = fStack_570 * fVar63 + fStack_650;
      fVar28 = fStack_56c * fVar64 + fStack_64c;
      auVar59._4_4_ = fVar24;
      auVar59._0_4_ = fVar22;
      auVar59._8_4_ = fVar26;
      auVar59._12_4_ = fVar28;
      auVar59 = minps(auVar13,auVar59);
      auVar60._4_4_ = fVar24;
      auVar60._0_4_ = fVar22;
      auVar60._8_4_ = fVar26;
      auVar60._12_4_ = fVar28;
      auVar60 = maxps(auVar13,auVar60);
      if (*piVar21 != -1) {
        local_4f8 = local_4f0;
        local_f0 = 1;
        local_ec = 0x100;
        fVar22 = local_658;
        fVar24 = fStack_654;
        fVar26 = fStack_650;
        fVar28 = fStack_64c;
        local_4f0[0] = *piVar21;
        do {
          local_f0 = local_f0 + -1;
          lVar20 = *(longlong *)(piVar21 + -5);
          lVar19 = (longlong)local_4f8[local_f0] * 0x40;
          pfVar1 = (float *)(lVar19 + 0x10 + lVar20);
          fVar46 = *pfVar1 + local_638;
          fVar48 = pfVar1[1] + fStack_634;
          fVar50 = pfVar1[2] + fStack_630;
          fVar52 = pfVar1[3] + fStack_62c;
          pfVar1 = (float *)(lVar19 + lVar20);
          fVar38 = *pfVar1 - local_638;
          fVar40 = pfVar1[1] - fStack_634;
          fVar42 = pfVar1[2] - fStack_630;
          fVar44 = pfVar1[3] - fStack_62c;
          auVar32._0_4_ = auVar60._0_4_ - fVar38;
          auVar32._4_4_ = auVar60._4_4_ - fVar40;
          auVar32._8_4_ = auVar60._8_4_ - fVar42;
          auVar32._12_4_ = auVar60._12_4_ - fVar44;
          auVar4._4_4_ = fVar48 - auVar59._4_4_;
          auVar4._0_4_ = fVar46 - auVar59._0_4_;
          auVar4._8_4_ = fVar50 - auVar59._8_4_;
          auVar4._12_4_ = fVar52 - auVar59._12_4_;
          uVar17 = movmskps((int)local_4f8,auVar32 | auVar4);
          if (((uVar17 & 7) == 0) &&
             (fVar30 = (fVar46 - fVar38) * 0.5, fVar34 = (fVar48 - fVar40) * 0.5,
             fVar35 = (fVar50 - fVar42) * 0.5, fVar37 = (fVar52 - fVar44) * 0.5,
             fVar38 = fVar22 - (fVar46 + fVar38) * 0.5, fVar40 = fVar24 - (fVar48 + fVar40) * 0.5,
             fVar42 = fVar26 - (fVar50 + fVar42) * 0.5, fVar44 = fVar28 - (fVar52 + fVar44) * 0.5,
             auVar5._4_4_ = -(uint)(0.005 < ABS(fVar61 * fVar42 - fVar38 * fVar63) -
                                            (fVar30 * (ABS(fVar63) + 1.1920929e-07) +
                                            (ABS(fVar61) + 1.1920929e-07) * fVar35)),
             auVar5._0_4_ = -(uint)(0.005 < ABS(fVar63 * fVar40 - fVar42 * fVar62) -
                                            (fVar35 * (ABS(fVar62) + 1.1920929e-07) +
                                            (ABS(fVar63) + 1.1920929e-07) * fVar34)),
             auVar5._8_4_ = -(uint)(0.005 < ABS(fVar62 * fVar38 - fVar40 * fVar61) -
                                            (fVar34 * (ABS(fVar61) + 1.1920929e-07) +
                                            (ABS(fVar62) + 1.1920929e-07) * fVar30)),
             auVar5._12_4_ =
                  -(uint)(0.005 < ABS(fVar64 * fVar44 - fVar44 * fVar64) -
                                  (fVar37 * (ABS(fVar64) + 1.1920929e-07) +
                                  (ABS(fVar64) + 1.1920929e-07) * fVar37)),
             uVar17 = movmskps(uVar17,auVar5), (uVar17 & 7) == 0)) {
            if (*(int *)(lVar20 + 0x2c + lVar19) == -1) {
              lVar20 = (longlong)*(int *)(lVar19 + 0x20 + lVar20) * 0xc0 +
                       *(longlong *)(*param_2 + 0x2b8);
              cVar16 = func_0x000142cbb350(param_2 + 1,lVar20 + 0x98);
              fVar22 = local_658;
              fVar24 = fStack_654;
              fVar26 = fStack_650;
              fVar28 = fStack_64c;
              if (cVar16 != '\0') {
                local_5e8 = 0;
                uStack_5e4 = 0;
                uStack_5e0 = 0;
                uStack_5dc = 0;
                local_5d8 = 0;
                uStack_5d4 = 0;
                uStack_5d0 = 0;
                uStack_5cc = 0;
                local_5c8 = 0.0;
                fStack_5c4 = 0.0;
                fStack_5c0 = 0.0;
                fStack_5bc = 0.0;
                local_5b8 = 0xffffffff;
                local_5b4 = 0;
                local_5b0 = 0xffff;
                local_5ac = 0;
                FUN_142cb8b80(lVar20,local_518,*param_2);
                local_678 = &local_598;
                cVar16 = func_0x000142cb8d60(lVar20,*param_2,local_518,&local_5e8);
                fVar22 = local_658;
                fVar24 = fStack_654;
                fVar26 = fStack_650;
                fVar28 = fStack_64c;
                if (cVar16 != '\0') {
                  *(undefined1 *)(param_2 + 3) = 1;
                  *(float *)(param_2[2] + 0x20) = local_5c8;
                  *(undefined4 *)(param_2[2] + 0x24) = local_5b8;
                  lVar19 = param_2[2];
                  *(ulonglong *)(lVar19 + 0x10) = CONCAT44(uStack_5d4,local_5d8);
                  *(ulonglong *)(lVar19 + 0x18) = CONCAT44(uStack_5cc,uStack_5d0);
                  puVar3 = (undefined8 *)param_2[2];
                  *puVar3 = CONCAT44(uStack_5e4,local_5e8);
                  puVar3[1] = CONCAT44(uStack_5dc,uStack_5e0);
                  *(undefined2 *)(param_2[2] + 0x36) = *(undefined2 *)(*param_2 + 0x194);
                  *(undefined4 *)(param_2[2] + 0x30) = *(undefined4 *)(lVar20 + 0xa0);
                  *(undefined2 *)(param_2[2] + 0x34) = *(undefined2 *)(lVar20 + 0xa8);
                  *(undefined2 *)(param_2[2] + 0x2c) = *(undefined2 *)(lVar20 + 0xae);
                  if ((*(char *)(lVar20 + 0x20) == '\x03') || (*(char *)(lVar20 + 0x20) == '\x04'))
                  {
                    *(undefined2 *)(param_2[2] + 0x28) = (undefined2)local_5b4;
                    uVar2 = local_5b4._2_2_;
                  }
                  else {
                    *(undefined2 *)(param_2[2] + 0x28) = *(undefined2 *)(lVar20 + 0xaa);
                    uVar2 = *(ushort *)(lVar20 + 0xac);
                  }
                  *(ushort *)(param_2[2] + 0x2a) = uVar2;
                  auVar15._4_4_ = fStack_5c4;
                  auVar15._0_4_ = local_5c8;
                  auVar15._8_4_ = fStack_5c0;
                  auVar15._12_4_ = fStack_5bc;
                  auVar6._4_4_ = -(uint)(fStack_5c4 < (float)local_578._4_4_);
                  auVar6._0_4_ = -(uint)(local_5c8 < (float)local_578._0_4_);
                  auVar6._8_4_ = -(uint)(fStack_5c0 < fStack_570);
                  auVar6._12_4_ = -(uint)(fStack_5bc < fStack_56c);
                  iVar18 = movmskps((uint)uVar2,auVar6);
                  auVar58 = minps(auVar58,auVar15);
                  if (iVar18 == 0xf) {
                    auVar14._4_4_ = fStack_654;
                    auVar14._0_4_ = local_658;
                    auVar14._8_4_ = fStack_650;
                    auVar14._12_4_ = fStack_64c;
                    auVar33._0_4_ = local_5c8 * fVar61 + local_658;
                    auVar33._4_4_ = fStack_5c4 * fVar62 + fStack_654;
                    auVar33._8_4_ = fStack_5c0 * fVar63 + fStack_650;
                    auVar33._12_4_ = fStack_5bc * fVar64 + fStack_64c;
                    auVar59 = minps(auVar14,auVar33);
                    auVar60 = maxps(auVar14,auVar33);
                    _local_578 = auVar15;
                  }
                }
              }
            }
            else {
              FUN_140d24b60(&local_4f8);
              FUN_140d24b60(&local_4f8,lVar20 + 0x30 + lVar19);
              fVar22 = local_658;
              fVar24 = fStack_654;
              fVar26 = fStack_650;
              fVar28 = fStack_64c;
            }
          }
          lVar20 = local_668;
        } while (0 < local_f0);
        if (local_4f8 != local_4f0) {
          func_0x000142cadf00();
        }
      }
      uVar23 = auVar58._0_4_;
      uVar25 = auVar58._4_4_;
      uVar27 = auVar58._8_4_;
      uVar29 = auVar58._12_4_;
      uVar39 = local_618;
      uVar41 = uStack_614;
      uVar43 = uStack_610;
      uVar45 = uStack_60c;
      uVar47 = local_608;
      uVar49 = uStack_604;
      uVar51 = uStack_600;
      uVar53 = uStack_5fc;
      uVar54 = local_5f8;
      uVar55 = uStack_5f4;
      uVar56 = uStack_5f0;
      uVar57 = uStack_5ec;
      uVar31 = local_628;
      uVar36 = uStack_620;
    }
    param_4 = param_4 >> 1;
    piVar21 = piVar21 + 10;
    local_668 = lVar20 + -1;
  } while (local_668 != 0);
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_e8 ^ (ulonglong)auStack_698);
}

