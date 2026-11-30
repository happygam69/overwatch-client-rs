
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cbd880(longlong param_1,longlong *param_2,undefined8 *param_3,byte param_4)

{
  float *pfVar1;
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  undefined8 uVar13;
  undefined1 auVar14 [16];
  char cVar15;
  uint uVar16;
  int *piVar17;
  longlong lVar18;
  longlong lVar19;
  longlong lVar20;
  int *piVar21;
  float fVar22;
  float fVar23;
  float fVar24;
  float fVar25;
  float fVar26;
  float fVar27;
  float fVar28;
  float fVar29;
  undefined8 uVar30;
  undefined8 uVar32;
  undefined1 auVar31 [16];
  float fVar33;
  undefined4 uVar34;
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
  undefined4 uVar49;
  undefined4 uVar50;
  undefined4 uVar51;
  undefined4 uVar52;
  undefined1 auVar53 [16];
  undefined1 auVar54 [16];
  float fVar55;
  float fVar56;
  float fVar57;
  float fVar58;
  undefined1 auStack_688 [32];
  undefined8 *local_668;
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
  undefined4 local_5c8;
  undefined4 uStack_5c4;
  undefined4 uStack_5c0;
  undefined4 uStack_5bc;
  undefined4 local_5b8;
  undefined4 local_5b4;
  undefined2 local_5b0;
  undefined8 local_5ac;
  undefined8 local_598;
  undefined8 uStack_590;
  undefined8 local_588;
  undefined8 uStack_580;
  float local_578;
  float fStack_574;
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
  
  local_e8 = _DAT_143ac5f40 ^ (ulonglong)auStack_688;
  fVar4 = *(float *)(param_3 + 4);
  fVar5 = *(float *)((longlong)param_3 + 0x24);
  fVar6 = *(float *)(param_3 + 5);
  fVar7 = *(float *)((longlong)param_3 + 0x2c);
  piVar21 = (int *)(param_1 + 0x44);
  uVar30 = param_3[8];
  uVar32 = param_3[9];
  uVar34 = *(undefined4 *)(param_3 + 10);
  uVar36 = *(undefined4 *)((longlong)param_3 + 0x54);
  uVar38 = *(undefined4 *)(param_3 + 0xb);
  uVar40 = *(undefined4 *)((longlong)param_3 + 0x5c);
  uVar42 = *(undefined4 *)(param_3 + 0xc);
  uVar44 = *(undefined4 *)((longlong)param_3 + 100);
  uVar46 = *(undefined4 *)(param_3 + 0xd);
  uVar48 = *(undefined4 *)((longlong)param_3 + 0x6c);
  uVar49 = *(undefined4 *)(param_3 + 0xe);
  uVar50 = *(undefined4 *)((longlong)param_3 + 0x74);
  uVar51 = *(undefined4 *)(param_3 + 0xf);
  uVar52 = *(undefined4 *)((longlong)param_3 + 0x7c);
  lVar20 = 4;
  uVar8 = *param_3;
  uVar9 = param_3[1];
  uVar10 = param_3[2];
  uVar11 = param_3[3];
  uVar12 = param_3[6];
  uVar13 = param_3[7];
  local_628 = uVar30;
  uStack_620 = uVar32;
  local_618 = uVar34;
  uStack_614 = uVar36;
  uStack_610 = uVar38;
  uStack_60c = uVar40;
  local_608 = uVar42;
  uStack_604 = uVar44;
  uStack_600 = uVar46;
  uStack_5fc = uVar48;
  local_5f8 = uVar49;
  uStack_5f4 = uVar50;
  uStack_5f0 = uVar51;
  uStack_5ec = uVar52;
  do {
    if ((param_4 & 1) != 0) {
      local_658 = (float)uVar8;
      fStack_654 = (float)((ulonglong)uVar8 >> 0x20);
      fStack_650 = (float)uVar9;
      fStack_64c = (float)((ulonglong)uVar9 >> 0x20);
      local_648 = uVar10;
      uStack_640 = uVar11;
      local_598 = uVar8;
      uStack_590 = uVar9;
      local_588 = uVar10;
      uStack_580 = uVar11;
      local_578 = fVar4;
      fStack_574 = fVar5;
      fStack_570 = fVar6;
      fStack_56c = fVar7;
      local_568 = uVar12;
      uStack_560 = uVar13;
      local_558 = uVar30;
      uStack_550 = uVar32;
      local_548 = uVar34;
      uStack_544 = uVar36;
      uStack_540 = uVar38;
      uStack_53c = uVar40;
      local_538 = uVar42;
      uStack_534 = uVar44;
      uStack_530 = uVar46;
      uStack_52c = uVar48;
      local_528 = uVar49;
      uStack_524 = uVar50;
      uStack_520 = uVar51;
      uStack_51c = uVar52;
      FUN_142cd5540(&local_598,&local_638,&local_658,&local_648);
      auVar14._4_4_ = fStack_654;
      auVar14._0_4_ = local_658;
      auVar14._8_4_ = fStack_650;
      auVar14._12_4_ = fStack_64c;
      fVar55 = (float)local_648 - local_658;
      fVar56 = local_648._4_4_ - fStack_654;
      fVar57 = (float)uStack_640 - fStack_650;
      fVar58 = uStack_640._4_4_ - fStack_64c;
      fVar22 = local_578 * fVar55 + local_658;
      fVar24 = fStack_574 * fVar56 + fStack_654;
      fVar26 = fStack_570 * fVar57 + fStack_650;
      fVar28 = fStack_56c * fVar58 + fStack_64c;
      auVar53._4_4_ = fVar24;
      auVar53._0_4_ = fVar22;
      auVar53._8_4_ = fVar26;
      auVar53._12_4_ = fVar28;
      auVar53 = minps(auVar14,auVar53);
      auVar54._4_4_ = fVar24;
      auVar54._0_4_ = fVar22;
      auVar54._8_4_ = fVar26;
      auVar54._12_4_ = fVar28;
      auVar54 = maxps(auVar14,auVar54);
      uVar34 = local_618;
      uVar36 = uStack_614;
      uVar38 = uStack_610;
      uVar40 = uStack_60c;
      uVar42 = local_608;
      uVar44 = uStack_604;
      uVar46 = uStack_600;
      uVar48 = uStack_5fc;
      uVar49 = local_5f8;
      uVar50 = uStack_5f4;
      uVar51 = uStack_5f0;
      uVar52 = uStack_5ec;
      uVar30 = local_628;
      uVar32 = uStack_620;
      if (*piVar21 != -1) {
        piVar17 = local_4f0;
        local_f0 = 1;
        local_ec = 0x100;
        local_4f0[0] = *piVar21;
        fVar22 = local_658;
        fVar24 = fStack_654;
        fVar26 = fStack_650;
        fVar28 = fStack_64c;
        local_4f8 = piVar17;
        do {
          lVar19 = *(longlong *)(piVar21 + -5);
          local_f0 = local_f0 + -1;
          lVar18 = (longlong)piVar17[local_f0] * 0x40;
          pfVar1 = (float *)(lVar18 + 0x10 + lVar19);
          fVar41 = *pfVar1 + local_638;
          fVar43 = pfVar1[1] + fStack_634;
          fVar45 = pfVar1[2] + fStack_630;
          fVar47 = pfVar1[3] + fStack_62c;
          pfVar1 = (float *)(lVar18 + lVar19);
          fVar33 = *pfVar1 - local_638;
          fVar35 = pfVar1[1] - fStack_634;
          fVar37 = pfVar1[2] - fStack_630;
          fVar39 = pfVar1[3] - fStack_62c;
          auVar31._0_4_ = fVar41 - auVar53._0_4_;
          auVar31._4_4_ = fVar43 - auVar53._4_4_;
          auVar31._8_4_ = fVar45 - auVar53._8_4_;
          auVar31._12_4_ = fVar47 - auVar53._12_4_;
          auVar2._4_4_ = auVar54._4_4_ - fVar35;
          auVar2._0_4_ = auVar54._0_4_ - fVar33;
          auVar2._8_4_ = auVar54._8_4_ - fVar37;
          auVar2._12_4_ = auVar54._12_4_ - fVar39;
          uVar16 = movmskps(local_f0,auVar31 | auVar2);
          if (((uVar16 & 7) == 0) &&
             (fVar23 = (fVar41 - fVar33) * 0.5, fVar25 = (fVar43 - fVar35) * 0.5,
             fVar27 = (fVar45 - fVar37) * 0.5, fVar29 = (fVar47 - fVar39) * 0.5,
             fVar33 = fVar22 - (fVar41 + fVar33) * 0.5, fVar35 = fVar24 - (fVar43 + fVar35) * 0.5,
             fVar37 = fVar26 - (fVar45 + fVar37) * 0.5, fVar39 = fVar28 - (fVar47 + fVar39) * 0.5,
             auVar3._4_4_ = -(uint)(0.005 < ABS(fVar55 * fVar37 - fVar33 * fVar57) -
                                            ((ABS(fVar55) + 1.1920929e-07) * fVar27 +
                                            fVar23 * (ABS(fVar57) + 1.1920929e-07))),
             auVar3._0_4_ = -(uint)(0.005 < ABS(fVar57 * fVar35 - fVar37 * fVar56) -
                                            ((ABS(fVar57) + 1.1920929e-07) * fVar25 +
                                            fVar27 * (ABS(fVar56) + 1.1920929e-07))),
             auVar3._8_4_ = -(uint)(0.005 < ABS(fVar56 * fVar33 - fVar35 * fVar55) -
                                            ((ABS(fVar56) + 1.1920929e-07) * fVar23 +
                                            fVar25 * (ABS(fVar55) + 1.1920929e-07))),
             auVar3._12_4_ =
                  -(uint)(0.005 < ABS(fVar58 * fVar39 - fVar39 * fVar58) -
                                  ((ABS(fVar58) + 1.1920929e-07) * fVar29 +
                                  fVar29 * (ABS(fVar58) + 1.1920929e-07))),
             uVar16 = movmskps(uVar16,auVar3), (uVar16 & 7) == 0)) {
            if (*(int *)(lVar19 + 0x2c + lVar18) == -1) {
              lVar19 = (longlong)*(int *)(lVar18 + 0x20 + lVar19) * 0xc0 +
                       *(longlong *)(*param_2 + 0x2b8);
              cVar15 = func_0x000142cbb350(param_2 + 1,lVar19 + 0x98);
              piVar17 = local_4f8;
              fVar22 = local_658;
              fVar24 = fStack_654;
              fVar26 = fStack_650;
              fVar28 = fStack_64c;
              if (cVar15 != '\0') {
                local_5e8 = 0;
                uStack_5e4 = 0;
                uStack_5e0 = 0;
                uStack_5dc = 0;
                local_5d8 = 0;
                uStack_5d4 = 0;
                uStack_5d0 = 0;
                uStack_5cc = 0;
                local_5c8 = 0;
                uStack_5c4 = 0;
                uStack_5c0 = 0;
                uStack_5bc = 0;
                local_5b8 = 0xffffffff;
                local_5b0 = 0xffff;
                local_5b4 = 0;
                local_5ac = 0;
                FUN_142cb8b80(lVar19,local_518,*param_2);
                local_668 = &local_598;
                cVar15 = func_0x000142cb8d60(lVar19,*param_2,local_518,&local_5e8);
                piVar17 = local_4f8;
                fVar22 = local_658;
                fVar24 = fStack_654;
                fVar26 = fStack_650;
                fVar28 = fStack_64c;
                if (cVar15 != '\0') {
                  *(undefined1 *)(param_2 + 2) = 1;
                  uVar34 = local_618;
                  uVar36 = uStack_614;
                  uVar38 = uStack_610;
                  uVar40 = uStack_60c;
                  uVar42 = local_608;
                  uVar44 = uStack_604;
                  uVar46 = uStack_600;
                  uVar48 = uStack_5fc;
                  uVar49 = local_5f8;
                  uVar50 = uStack_5f4;
                  uVar51 = uStack_5f0;
                  uVar52 = uStack_5ec;
                  uVar30 = local_628;
                  uVar32 = uStack_620;
                  if (local_4f8 != local_4f0) goto LAB_142cbdbaf;
                  goto LAB_142cbdbca;
                }
              }
            }
            else {
              FUN_140d24b60(&local_4f8);
              FUN_140d24b60(&local_4f8,lVar19 + 0x30 + lVar18);
              piVar17 = local_4f8;
              fVar22 = local_658;
              fVar24 = fStack_654;
              fVar26 = fStack_650;
              fVar28 = fStack_64c;
            }
          }
        } while (0 < local_f0);
        uVar34 = local_618;
        uVar36 = uStack_614;
        uVar38 = uStack_610;
        uVar40 = uStack_60c;
        uVar42 = local_608;
        uVar44 = uStack_604;
        uVar46 = uStack_600;
        uVar48 = uStack_5fc;
        uVar49 = local_5f8;
        uVar50 = uStack_5f4;
        uVar51 = uStack_5f0;
        uVar52 = uStack_5ec;
        uVar30 = local_628;
        uVar32 = uStack_620;
        if (piVar17 != local_4f0) {
LAB_142cbdbaf:
          func_0x000142cadf00(piVar17);
          uVar34 = local_618;
          uVar36 = uStack_614;
          uVar38 = uStack_610;
          uVar40 = uStack_60c;
          uVar42 = local_608;
          uVar44 = uStack_604;
          uVar46 = uStack_600;
          uVar48 = uStack_5fc;
          uVar49 = local_5f8;
          uVar50 = uStack_5f4;
          uVar51 = uStack_5f0;
          uVar52 = uStack_5ec;
          uVar30 = local_628;
          uVar32 = uStack_620;
        }
      }
    }
LAB_142cbdbca:
    param_4 = param_4 >> 1;
    piVar21 = piVar21 + 10;
    lVar20 = lVar20 + -1;
    if (lVar20 == 0) {
                    // WARNING: Subroutine does not return
      FUN_1426c3d40(local_e8 ^ (ulonglong)auStack_688);
    }
  } while( true );
}

