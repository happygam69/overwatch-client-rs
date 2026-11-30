// CollisionQueryDriver undefined CollisionQueryDriver(void)
// size 877
// callers: []
// callees: [{"name": "CollisionSweepBounds", "address": "142cd5540"}, {"name": "CollisionWorklistPush", "address": "140d24b60"}, {"name": "FUN_1426c3d40", "address": "1426c3d40"}, {"name": "ShapeNarrowphase", "address": "142cc1610"}]


// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// Sweeps the local support points against one island's shape list in four passes

void CollisionQueryDriver(longlong param_1,undefined8 param_2,undefined8 *param_3,byte param_4)

{
  float *pfVar1;
  longlong lVar2;
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  undefined8 uVar6;
  undefined8 uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  undefined1 auVar12 [16];
  undefined1 auVar13 [16];
  uint uVar14;
  int iVar15;
  longlong lVar16;
  int *piVar17;
  longlong lVar18;
  float fVar19;
  float fVar20;
  undefined4 uVar21;
  float fVar22;
  float fVar23;
  undefined4 uVar24;
  float fVar25;
  float fVar26;
  undefined4 uVar27;
  float fVar28;
  float fVar29;
  undefined4 uVar30;
  undefined8 uVar31;
  undefined8 uVar34;
  undefined1 auVar32 [16];
  undefined1 auVar33 [16];
  float fVar35;
  undefined4 uVar36;
  float fVar37;
  undefined4 uVar38;
  float fVar39;
  undefined4 uVar40;
  float fVar41;
  undefined4 uVar42;
  float fVar43;
  undefined4 uVar44;
  float fVar45;
  undefined4 uVar46;
  float fVar47;
  undefined4 uVar48;
  float fVar49;
  undefined4 uVar50;
  undefined4 uVar51;
  undefined4 uVar52;
  undefined4 uVar53;
  undefined4 uVar54;
  undefined1 auVar55 [16];
  undefined1 auVar56 [16];
  undefined1 auVar57 [16];
  float fVar58;
  float fVar59;
  float fVar60;
  float fVar61;
  undefined1 auStack_618 [32];
  float local_5f8;
  float fStack_5f4;
  float fStack_5f0;
  float fStack_5ec;
  undefined8 local_5e8;
  undefined8 uStack_5e0;
  float local_5d8;
  float fStack_5d4;
  float fStack_5d0;
  float fStack_5cc;
  undefined1 local_5c8 [16];
  undefined8 local_5b8;
  undefined8 uStack_5b0;
  undefined4 local_5a8;
  undefined4 uStack_5a4;
  undefined4 uStack_5a0;
  undefined4 uStack_59c;
  undefined4 local_598;
  undefined4 uStack_594;
  undefined4 uStack_590;
  undefined4 uStack_58c;
  undefined4 local_588;
  undefined4 uStack_584;
  undefined4 uStack_580;
  undefined4 uStack_57c;
  undefined8 local_578;
  undefined8 uStack_570;
  undefined8 local_568;
  undefined8 uStack_560;
  undefined1 local_558 [8];
  float fStack_550;
  float fStack_54c;
  undefined8 local_548;
  undefined8 uStack_540;
  undefined8 local_538;
  undefined8 uStack_530;
  undefined4 local_528;
  undefined4 uStack_524;
  undefined4 uStack_520;
  undefined4 uStack_51c;
  undefined4 local_518;
  undefined4 uStack_514;
  undefined4 uStack_510;
  undefined4 uStack_50c;
  undefined4 local_508;
  undefined4 uStack_504;
  undefined4 uStack_500;
  undefined4 uStack_4fc;
  int *local_4f8;
  int local_4f0 [256];
  int local_f0;
  undefined4 local_ec;
  ulonglong local_e8;
  
  local_e8 = _DAT_143ac5f40 ^ (ulonglong)auStack_618;
  auVar55 = *(undefined1 (*) [16])(param_3 + 4);
  uVar30 = auVar55._12_4_;
  piVar17 = (int *)(param_1 + 0x44);
  uVar31 = param_3[8];
  uVar34 = param_3[9];
  uVar21 = auVar55._0_4_;
  uVar24 = auVar55._4_4_;
  uVar27 = auVar55._8_4_;
  uVar36 = *(undefined4 *)(param_3 + 10);
  uVar38 = *(undefined4 *)((longlong)param_3 + 0x54);
  uVar40 = *(undefined4 *)(param_3 + 0xb);
  uVar42 = *(undefined4 *)((longlong)param_3 + 0x5c);
  uVar44 = *(undefined4 *)(param_3 + 0xc);
  uVar46 = *(undefined4 *)((longlong)param_3 + 100);
  uVar48 = *(undefined4 *)(param_3 + 0xd);
  uVar50 = *(undefined4 *)((longlong)param_3 + 0x6c);
  uVar51 = *(undefined4 *)(param_3 + 0xe);
  uVar52 = *(undefined4 *)((longlong)param_3 + 0x74);
  uVar53 = *(undefined4 *)(param_3 + 0xf);
  uVar54 = *(undefined4 *)((longlong)param_3 + 0x7c);
  lVar18 = 4;
  uVar6 = *param_3;
  uVar7 = param_3[1];
  uVar8 = param_3[2];
  uVar9 = param_3[3];
  uVar10 = param_3[6];
  uVar11 = param_3[7];
  local_5b8 = uVar31;
  uStack_5b0 = uVar34;
  local_5a8 = uVar36;
  uStack_5a4 = uVar38;
  uStack_5a0 = uVar40;
  uStack_59c = uVar42;
  local_598 = uVar44;
  uStack_594 = uVar46;
  uStack_590 = uVar48;
  uStack_58c = uVar50;
  local_588 = uVar51;
  uStack_584 = uVar52;
  uStack_580 = uVar53;
  uStack_57c = uVar54;
  do {
    if ((param_4 & 1) != 0) {
      local_558._4_4_ = uVar24;
      local_558._0_4_ = uVar21;
      fStack_550 = (float)uVar27;
      fStack_54c = (float)uVar30;
      local_5f8 = (float)uVar6;
      fStack_5f4 = (float)((ulonglong)uVar6 >> 0x20);
      fStack_5f0 = (float)uVar7;
      fStack_5ec = (float)((ulonglong)uVar7 >> 0x20);
      local_5e8 = uVar8;
      uStack_5e0 = uVar9;
      local_578 = uVar6;
      uStack_570 = uVar7;
      local_568 = uVar8;
      uStack_560 = uVar9;
      local_548 = uVar10;
      uStack_540 = uVar11;
      local_538 = uVar31;
      uStack_530 = uVar34;
      local_528 = uVar36;
      uStack_524 = uVar38;
      uStack_520 = uVar40;
      uStack_51c = uVar42;
      local_518 = uVar44;
      uStack_514 = uVar46;
      uStack_510 = uVar48;
      uStack_50c = uVar50;
      local_508 = uVar51;
      uStack_504 = uVar52;
      uStack_500 = uVar53;
      uStack_4fc = uVar54;
      CollisionSweepBounds(&local_578,&local_5d8,&local_5f8,&local_5e8);
      auVar12._4_4_ = fStack_5f4;
      auVar12._0_4_ = local_5f8;
      auVar12._8_4_ = fStack_5f0;
      auVar12._12_4_ = fStack_5ec;
      fVar58 = (float)local_5e8 - local_5f8;
      fVar59 = local_5e8._4_4_ - fStack_5f4;
      fVar60 = (float)uStack_5e0 - fStack_5f0;
      fVar61 = uStack_5e0._4_4_ - fStack_5ec;
      fVar19 = (float)local_558._0_4_ * fVar58 + local_5f8;
      fVar22 = (float)local_558._4_4_ * fVar59 + fStack_5f4;
      fVar25 = fStack_550 * fVar60 + fStack_5f0;
      fVar28 = fStack_54c * fVar61 + fStack_5ec;
      auVar56._4_4_ = fVar22;
      auVar56._0_4_ = fVar19;
      auVar56._8_4_ = fVar25;
      auVar56._12_4_ = fVar28;
      auVar56 = minps(auVar12,auVar56);
      auVar57._4_4_ = fVar22;
      auVar57._0_4_ = fVar19;
      auVar57._8_4_ = fVar25;
      auVar57._12_4_ = fVar28;
      auVar57 = maxps(auVar12,auVar57);
      if (*piVar17 != -1) {
        local_4f8 = local_4f0;
        local_f0 = 1;
        local_ec = 0x100;
        fVar19 = local_5f8;
        fVar22 = fStack_5f4;
        fVar25 = fStack_5f0;
        fVar28 = fStack_5ec;
        local_4f0[0] = *piVar17;
        do {
          local_f0 = local_f0 + -1;
          lVar2 = *(longlong *)(piVar17 + -5);
          lVar16 = (longlong)local_4f8[local_f0] * 0x40;
          pfVar1 = (float *)(lVar16 + 0x10 + lVar2);
          fVar43 = *pfVar1 + local_5d8;
          fVar45 = pfVar1[1] + fStack_5d4;
          fVar47 = pfVar1[2] + fStack_5d0;
          fVar49 = pfVar1[3] + fStack_5cc;
          pfVar1 = (float *)(lVar16 + lVar2);
          fVar35 = *pfVar1 - local_5d8;
          fVar37 = pfVar1[1] - fStack_5d4;
          fVar39 = pfVar1[2] - fStack_5d0;
          fVar41 = pfVar1[3] - fStack_5cc;
          auVar32._0_4_ = fVar43 - auVar56._0_4_;
          auVar32._4_4_ = fVar45 - auVar56._4_4_;
          auVar32._8_4_ = fVar47 - auVar56._8_4_;
          auVar32._12_4_ = fVar49 - auVar56._12_4_;
          auVar3._4_4_ = auVar57._4_4_ - fVar37;
          auVar3._0_4_ = auVar57._0_4_ - fVar35;
          auVar3._8_4_ = auVar57._8_4_ - fVar39;
          auVar3._12_4_ = auVar57._12_4_ - fVar41;
          uVar14 = movmskps((int)local_4f8,auVar32 | auVar3);
          if (((uVar14 & 7) == 0) &&
             (fVar20 = (fVar43 - fVar35) * 0.5, fVar23 = (fVar45 - fVar37) * 0.5,
             fVar26 = (fVar47 - fVar39) * 0.5, fVar29 = (fVar49 - fVar41) * 0.5,
             fVar35 = fVar19 - (fVar43 + fVar35) * 0.5, fVar37 = fVar22 - (fVar45 + fVar37) * 0.5,
             fVar39 = fVar25 - (fVar47 + fVar39) * 0.5, fVar41 = fVar28 - (fVar49 + fVar41) * 0.5,
             auVar4._4_4_ = -(uint)(0.005 < ABS(fVar58 * fVar39 - fVar35 * fVar60) -
                                            ((ABS(fVar58) + 1.1920929e-07) * fVar26 +
                                            fVar20 * (ABS(fVar60) + 1.1920929e-07))),
             auVar4._0_4_ = -(uint)(0.005 < ABS(fVar60 * fVar37 - fVar39 * fVar59) -
                                            ((ABS(fVar60) + 1.1920929e-07) * fVar23 +
                                            fVar26 * (ABS(fVar59) + 1.1920929e-07))),
             auVar4._8_4_ = -(uint)(0.005 < ABS(fVar59 * fVar35 - fVar37 * fVar58) -
                                            ((ABS(fVar59) + 1.1920929e-07) * fVar20 +
                                            fVar23 * (ABS(fVar58) + 1.1920929e-07))),
             auVar4._12_4_ =
                  -(uint)(0.005 < ABS(fVar61 * fVar41 - fVar41 * fVar61) -
                                  ((ABS(fVar61) + 1.1920929e-07) * fVar29 +
                                  fVar29 * (ABS(fVar61) + 1.1920929e-07))),
             uVar14 = movmskps(uVar14,auVar4), (uVar14 & 7) == 0)) {
            if (*(int *)(lVar2 + 0x2c + lVar16) == -1) {
              iVar15 = ShapeNarrowphase(param_2,local_5c8,&local_578,
                                        *(undefined4 *)(lVar16 + 0x20 + lVar2));
              fVar19 = local_5f8;
              fVar22 = fStack_5f4;
              fVar25 = fStack_5f0;
              fVar28 = fStack_5ec;
              if (iVar15 == 2) {
                auVar5._4_4_ = -(uint)(local_5c8._4_4_ < (float)local_558._4_4_);
                auVar5._0_4_ = -(uint)(local_5c8._0_4_ < (float)local_558._0_4_);
                auVar5._8_4_ = -(uint)(local_5c8._8_4_ < fStack_550);
                auVar5._12_4_ = -(uint)(local_5c8._12_4_ < fStack_54c);
                iVar15 = movmskps(2,auVar5);
                auVar55 = minps(auVar55,local_5c8);
                if (iVar15 == 0xf) {
                  auVar13._4_4_ = fStack_5f4;
                  auVar13._0_4_ = local_5f8;
                  auVar13._8_4_ = fStack_5f0;
                  auVar13._12_4_ = fStack_5ec;
                  _local_558 = local_5c8;
                  auVar33._0_4_ = local_5c8._0_4_ * fVar58 + local_5f8;
                  auVar33._4_4_ = local_5c8._4_4_ * fVar59 + fStack_5f4;
                  auVar33._8_4_ = local_5c8._8_4_ * fVar60 + fStack_5f0;
                  auVar33._12_4_ = local_5c8._12_4_ * fVar61 + fStack_5ec;
                  auVar56 = minps(auVar13,auVar33);
                  auVar57 = maxps(auVar13,auVar33);
                }
              }
              else if (iVar15 == 1) break;
            }
            else {
              CollisionWorklistPush(&local_4f8);
              CollisionWorklistPush(&local_4f8,lVar2 + 0x30 + lVar16);
              fVar19 = local_5f8;
              fVar22 = fStack_5f4;
              fVar25 = fStack_5f0;
              fVar28 = fStack_5ec;
            }
          }
        } while (0 < local_f0);
        if (local_4f8 != local_4f0) {
          func_0x000142cadf00();
        }
      }
      uVar21 = auVar55._0_4_;
      uVar24 = auVar55._4_4_;
      uVar27 = auVar55._8_4_;
      uVar30 = auVar55._12_4_;
      uVar36 = local_5a8;
      uVar38 = uStack_5a4;
      uVar40 = uStack_5a0;
      uVar42 = uStack_59c;
      uVar44 = local_598;
      uVar46 = uStack_594;
      uVar48 = uStack_590;
      uVar50 = uStack_58c;
      uVar51 = local_588;
      uVar52 = uStack_584;
      uVar53 = uStack_580;
      uVar54 = uStack_57c;
      uVar31 = local_5b8;
      uVar34 = uStack_5b0;
    }
    param_4 = param_4 >> 1;
    piVar17 = piVar17 + 10;
    lVar18 = lVar18 + -1;
    if (lVar18 == 0) {
                    // WARNING: Subroutine does not return
      FUN_1426c3d40(local_e8 ^ (ulonglong)auStack_618);
    }
  } while( true );
}

