
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cd0ae0(int *param_1,float *param_2,float *param_3,float *param_4)

{
  float *pfVar1;
  float *pfVar2;
  char cVar3;
  uint uVar4;
  int iVar5;
  undefined1 (*pauVar6) [16];
  int iVar7;
  int iVar8;
  int iVar9;
  longlong lVar10;
  ulonglong uVar11;
  int iVar12;
  longlong lVar13;
  int iVar14;
  int iVar15;
  int iVar16;
  int iVar17;
  float fVar18;
  ulonglong uVar19;
  longlong lVar20;
  float fVar24;
  float fVar25;
  undefined1 auVar21 [16];
  undefined1 auVar22 [16];
  undefined1 auVar23 [16];
  float fVar26;
  float fVar40;
  float fVar41;
  float fVar42;
  undefined1 auVar27 [16];
  undefined1 auVar28 [16];
  undefined1 auVar29 [16];
  undefined1 auVar30 [16];
  undefined1 auVar32 [16];
  undefined1 auVar33 [16];
  undefined1 auVar34 [16];
  undefined1 auVar35 [16];
  undefined1 auVar37 [16];
  undefined1 auVar38 [16];
  undefined1 auVar39 [16];
  float fVar43;
  float fVar51;
  float fVar52;
  float fVar53;
  undefined1 auVar44 [16];
  undefined1 auVar45 [16];
  undefined1 auVar46 [16];
  undefined1 auVar47 [16];
  undefined1 auVar49 [16];
  undefined1 auVar50 [16];
  undefined1 auVar54 [16];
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
  undefined1 auVar67 [16];
  float fVar68;
  undefined1 auVar69 [16];
  undefined1 auVar70 [16];
  float fVar71;
  float fVar72;
  float fVar73;
  float fVar74;
  undefined1 auStack_6b8 [32];
  undefined8 local_698;
  int local_690;
  undefined1 local_688;
  int local_684;
  float local_680;
  float local_67c;
  int local_678;
  int local_674;
  int local_670;
  int local_66c;
  int local_668;
  int local_664;
  int local_660;
  undefined1 local_658 [8];
  float fStack_650;
  float fStack_64c;
  float local_648;
  float fStack_644;
  float fStack_640;
  float fStack_63c;
  float *local_638;
  float local_628;
  float fStack_624;
  float fStack_620;
  float fStack_61c;
  float local_618;
  float fStack_614;
  float fStack_610;
  float fStack_60c;
  float local_608;
  float fStack_604;
  float fStack_600;
  float fStack_5fc;
  float local_5f8;
  undefined4 local_5f4;
  undefined2 local_5f0;
  undefined8 local_5ec;
  undefined1 local_5d8 [16];
  undefined1 local_5c8 [16];
  float local_5b8;
  float fStack_5b4;
  float fStack_5b0;
  float fStack_5ac;
  float local_5a8;
  float fStack_5a4;
  float fStack_5a0;
  float fStack_59c;
  float local_598;
  float fStack_594;
  float fStack_590;
  float fStack_58c;
  float local_588;
  float fStack_584;
  float fStack_580;
  float fStack_57c;
  float local_578;
  float fStack_574;
  float fStack_570;
  float fStack_56c;
  undefined8 local_568;
  undefined8 uStack_560;
  undefined1 (*local_558) [16];
  float local_550;
  undefined8 local_548;
  undefined8 uStack_540;
  float local_538;
  float fStack_534;
  float fStack_530;
  float fStack_52c;
  undefined1 local_528 [16];
  undefined2 local_518;
  undefined1 local_516;
  undefined1 local_508 [1024];
  undefined1 (*local_108) [16];
  undefined8 local_100;
  ulonglong local_f8;
  undefined1 auVar31 [16];
  undefined1 auVar36 [16];
  undefined1 auVar48 [16];
  
  local_f8 = _DAT_143ac5f40 ^ (ulonglong)auStack_6b8;
  fVar55 = param_4[4];
  fVar56 = param_4[5];
  fVar57 = param_4[6];
  fVar63 = param_4[7];
  fVar71 = *param_3 - *param_4;
  fVar72 = param_3[1] - param_4[1];
  fVar73 = param_3[2] - param_4[2];
  fVar74 = param_3[3] - param_4[3];
  fVar43 = param_3[4] - *param_4;
  fVar51 = param_3[5] - param_4[1];
  fVar52 = param_3[6] - param_4[2];
  fVar53 = param_3[7] - param_4[3];
  fVar18 = param_3[0x14];
  auVar39._0_4_ = param_3[0x15];
  fVar24 = param_3[0x16];
  fVar25 = param_3[0x17];
  fVar26 = (fVar57 * fVar72 - fVar56 * fVar73) + fVar63 * fVar71;
  fVar40 = (fVar55 * fVar73 - fVar57 * fVar71) + fVar63 * fVar72;
  fVar41 = (fVar56 * fVar71 - fVar55 * fVar72) + fVar63 * fVar73;
  fVar42 = (fVar63 * fVar74 - fVar63 * fVar74) + fVar63 * fVar74;
  fVar64 = fVar56 * fVar26 - fVar40 * fVar55;
  fVar40 = fVar57 * fVar40 - fVar41 * fVar56;
  fVar26 = fVar55 * fVar41 - fVar26 * fVar57;
  fVar41 = fVar63 * fVar42 - fVar42 * fVar63;
  fVar65 = fVar40 + fVar40 + fVar71;
  auVar33._0_4_ = fVar26 + fVar26 + fVar72;
  fVar64 = fVar64 + fVar64 + fVar73;
  fVar66 = fVar41 + fVar41 + fVar74;
  fVar26 = (fVar51 * fVar57 - fVar52 * fVar56) + fVar43 * fVar63;
  fVar40 = (fVar52 * fVar55 - fVar43 * fVar57) + fVar51 * fVar63;
  fVar41 = (fVar43 * fVar56 - fVar51 * fVar55) + fVar52 * fVar63;
  fVar42 = (fVar53 * fVar63 - fVar53 * fVar63) + fVar53 * fVar63;
  fVar68 = fVar56 * fVar26 - fVar40 * fVar55;
  fVar40 = fVar57 * fVar40 - fVar41 * fVar56;
  fVar26 = fVar55 * fVar41 - fVar26 * fVar57;
  fVar41 = fVar63 * fVar42 - fVar42 * fVar63;
  auVar21._4_4_ = -(uint)(0.0 < auVar39._0_4_);
  auVar21._0_4_ = -(uint)(0.0 < fVar18);
  auVar21._8_4_ = -(uint)(0.0 < fVar24);
  auVar21._12_4_ = -(uint)(0.0 < fVar25);
  uVar4 = movmskps((int)local_f8,auVar21);
  pauVar6 = (undefined1 (*) [16])(ulonglong)uVar4;
  fVar43 = fVar40 + fVar40 + fVar43;
  fVar51 = fVar26 + fVar26 + fVar51;
  fVar52 = fVar68 + fVar68 + fVar52;
  fVar53 = fVar41 + fVar41 + fVar53;
  local_598 = fVar18;
  fStack_594 = auVar39._0_4_;
  fStack_590 = fVar24;
  fStack_58c = fVar25;
  if (uVar4 == 0xf) {
    local_598 = fVar18 + 0.02;
    fStack_594 = auVar39._0_4_ + 0.02;
    fStack_590 = fVar24 + 0.02;
    fStack_58c = fVar25 + 0.02;
  }
  fVar26 = param_3[0xe];
  lVar20 = (longlong)(int)fVar26;
  local_108 = (undefined1 (*) [16])local_508;
  uVar19 = 0;
  local_100 = 0x40;
  fVar40 = fVar65;
  fVar41 = auVar33._0_4_;
  fVar42 = fVar64;
  fVar68 = fVar66;
  local_638 = param_4;
  if (0 < (int)fVar26) {
    fVar40 = param_3[0x10];
    fVar41 = param_3[0x11];
    fVar42 = param_3[0x12];
    fVar68 = param_3[0x13];
    fVar55 = -fVar55;
    fVar56 = -fVar56;
    fVar57 = -fVar57;
    fVar58 = fVar63 * fVar40 + fVar68 * fVar55 + -fVar57 * fVar41 + fVar56 * fVar42;
    fVar59 = fVar57 * fVar40 + fVar68 * fVar56 + fVar63 * fVar41 + -fVar55 * fVar42;
    fVar60 = -fVar56 * fVar40 + fVar68 * fVar57 + fVar55 * fVar41 + fVar63 * fVar42;
    fVar61 = -fVar55 * fVar40 + fVar68 * fVar63 + -fVar56 * fVar41 + -fVar57 * fVar42;
    auVar32._0_4_ = fVar59 + fVar59;
    auVar49._0_4_ = fVar60 + fVar60;
    fVar40 = fVar63 * fVar71 + (fVar56 * fVar73 - fVar57 * fVar72);
    fVar41 = fVar63 * fVar72 + (fVar57 * fVar71 - fVar55 * fVar73);
    fVar42 = fVar63 * fVar73 + (fVar55 * fVar72 - fVar56 * fVar71);
    fVar68 = fVar63 * fVar74 + (fVar63 * fVar74 - fVar63 * fVar74);
    fVar62 = fVar41 * fVar55 - fVar56 * fVar40;
    fVar56 = fVar42 * fVar56 - fVar57 * fVar41;
    fVar57 = fVar40 * fVar57 - fVar55 * fVar42;
    fVar63 = fVar68 * fVar63 - fVar63 * fVar68;
    fVar55 = (fVar58 + fVar58) * fVar58;
    fVar71 = fVar56 + fVar56 + fVar71;
    fVar72 = fVar57 + fVar57 + fVar72;
    fVar73 = fVar62 + fVar62 + fVar73;
    fVar74 = fVar63 + fVar63 + fVar74;
    fVar63 = (1.0 - auVar32._0_4_ * fVar59) - auVar49._0_4_ * fVar60;
    fVar40 = (1.0 - fVar55) - auVar49._0_4_ * fVar60;
    fVar41 = (1.0 - fVar55) - auVar32._0_4_ * fVar59;
    fVar57 = (fVar58 + fVar58) * fVar61;
    fVar42 = auVar32._0_4_ * fVar61 + auVar49._0_4_ * fVar58;
    fVar68 = auVar49._0_4_ * fVar61 + auVar32._0_4_ * fVar58;
    fVar60 = fVar57 + auVar49._0_4_ * fVar59;
    fVar55 = auVar49._0_4_ * fVar58 - auVar32._0_4_ * fVar61;
    fVar56 = auVar32._0_4_ * fVar58 - auVar49._0_4_ * fVar61;
    fVar57 = auVar49._0_4_ * fVar59 - fVar57;
    local_100 = CONCAT44(fVar26,0x40);
    lVar13 = 0x10;
    if (0x40 < (int)fVar26) {
      local_100 = CONCAT44(fVar26,fVar26);
      local_698 = &DAT_142f7aa00;
      pauVar6 = (undefined1 (*) [16])func_0x000142cadee0((int)fVar26 << 4,0x10,&DAT_142f7aa00,0);
      local_108 = pauVar6;
    }
    pfVar2 = *(float **)(param_3 + 0xc);
    auVar32._0_4_ = *pfVar2;
    auVar49._0_4_ = pfVar2[1];
    fVar58 = pfVar2[2];
    auVar67._0_8_ =
         CONCAT44(auVar32._0_4_ * fVar68 + fVar72 + auVar49._0_4_ * fVar40 + fVar58 * fVar57,
                  auVar32._0_4_ * fVar63 + fVar71 + auVar49._0_4_ * fVar56 + fVar58 * fVar42);
    auVar67._8_4_ = auVar32._0_4_ * fVar55 + fVar73 + auVar49._0_4_ * fVar60 + fVar58 * fVar41;
    auVar67._12_4_ = auVar32._0_4_ * 0.0 + fVar74 + auVar49._0_4_ * 0.0 + fVar58 * 0.0;
    *local_108 = auVar67;
    auVar54._8_4_ = auVar67._8_4_;
    auVar54._0_8_ = auVar67._0_8_;
    auVar54._12_4_ = auVar67._12_4_;
    if (1 < lVar20) {
      lVar10 = lVar20 + -1;
      do {
        pfVar2 = (float *)(lVar13 + *(longlong *)(param_3 + 0xc));
        auVar32._0_4_ = *pfVar2;
        auVar49._0_4_ = pfVar2[1];
        fVar58 = pfVar2[2];
        auVar44._0_4_ = auVar32._0_4_ * fVar63 + fVar71 + auVar49._0_4_ * fVar56 + fVar58 * fVar42;
        auVar44._4_4_ = auVar32._0_4_ * fVar68 + fVar72 + auVar49._0_4_ * fVar40 + fVar58 * fVar57;
        auVar44._8_4_ = auVar32._0_4_ * fVar55 + fVar73 + auVar49._0_4_ * fVar60 + fVar58 * fVar41;
        auVar44._12_4_ = auVar32._0_4_ * 0.0 + fVar74 + auVar49._0_4_ * 0.0 + fVar58 * 0.0;
        *(undefined1 (*) [16])(*local_108 + lVar13) = auVar44;
        lVar13 = lVar13 + 0x10;
        auVar54 = minps(auVar54,auVar44);
        auVar67 = maxps(auVar67,auVar44);
        lVar10 = lVar10 + -1;
        pauVar6 = local_108;
      } while (lVar10 != 0);
    }
    fVar40 = (auVar67._0_4_ + auVar54._0_4_) * 0.5;
    fVar41 = (auVar67._4_4_ + auVar54._4_4_) * 0.5;
    fVar42 = (auVar67._8_4_ + auVar54._8_4_) * 0.5;
    fVar68 = (auVar67._12_4_ + auVar54._12_4_) * 0.5;
    fVar43 = fVar43 + (fVar40 - fVar65);
    fVar51 = fVar51 + (fVar41 - auVar33._0_4_);
    fVar52 = fVar52 + (fVar42 - fVar64);
    fVar53 = fVar53 + (fVar68 - fVar66);
    uVar11 = uVar19;
    if (0 < (int)fVar26) {
      do {
        pfVar2 = (float *)(*local_108 + uVar11);
        fVar55 = pfVar2[1];
        fVar56 = pfVar2[2];
        fVar57 = pfVar2[3];
        pfVar1 = (float *)(*local_108 + uVar11);
        *pfVar1 = *pfVar2 - fVar40;
        pfVar1[1] = fVar55 - fVar41;
        pfVar1[2] = fVar56 - fVar42;
        pfVar1[3] = fVar57 - fVar68;
        lVar20 = lVar20 + -1;
        pauVar6 = local_108;
        uVar11 = uVar11 + 0x10;
      } while (lVar20 != 0);
    }
    uVar4 = (uint)pauVar6;
    local_598 = (auVar67._0_4_ - auVar54._0_4_) * 0.5 + fVar18 + 0.02;
    fStack_594 = (auVar67._4_4_ - auVar54._4_4_) * 0.5 + auVar39._0_4_ + 0.02;
    fStack_590 = (auVar67._8_4_ - auVar54._8_4_) * 0.5 + fVar24 + 0.02;
    fStack_58c = (auVar67._12_4_ - auVar54._12_4_) * 0.5 + fVar25 + 0.02;
  }
  fVar55 = param_3[8];
  fVar56 = param_3[9];
  fVar57 = param_3[10];
  fVar63 = param_3[0xb];
  fVar71 = fVar43 - fVar40;
  fVar72 = fVar51 - fVar41;
  fVar73 = fVar52 - fVar42;
  fVar74 = fVar53 - fVar68;
  auVar27._4_4_ = fVar41;
  auVar27._0_4_ = fVar40;
  auVar27._8_4_ = fVar42;
  auVar27._12_4_ = fVar68;
  local_5a8 = ABS(fVar71);
  fStack_5a4 = ABS(fVar72);
  fStack_5a0 = ABS(fVar73);
  fStack_59c = ABS(fVar74);
  auVar22._4_4_ = fVar41;
  auVar22._0_4_ = fVar40;
  auVar22._8_4_ = fVar42;
  auVar22._12_4_ = fVar68;
  auVar69._4_4_ = fVar41;
  auVar69._0_4_ = fVar41;
  auVar69._8_4_ = fVar41;
  auVar69._12_4_ = fVar41;
  auVar45._0_4_ = fVar55 * fVar71 + fVar40;
  auVar45._4_4_ = fVar56 * fVar72 + fVar41;
  auVar45._8_4_ = fVar57 * fVar73 + fVar42;
  auVar45._12_4_ = fVar63 * fVar74 + fVar68;
  local_5d8 = minps(auVar22,auVar45);
  local_5c8 = maxps(auVar27,auVar45);
  if (fVar43 - fVar40 < 0.0) {
    local_680 = fVar40 - local_598;
    local_67c = fVar43 - local_598;
    fVar64 = local_598 * -2.0;
  }
  else {
    local_680 = fVar40 + local_598;
    local_67c = local_598 + fVar43;
    fVar64 = local_598 + local_598;
  }
  auVar70._4_12_ = auVar69._4_12_;
  if (fVar51 - fVar41 < 0.0) {
    auVar70._0_4_ = fVar41 - fStack_594;
    local_648 = fVar51 - fStack_594;
    fVar65 = fStack_594 * -2.0;
    _local_658 = auVar70;
    fStack_644 = fVar51;
    fStack_640 = fVar51;
    fStack_63c = fVar51;
  }
  else {
    local_648 = fStack_594 + fVar51;
    fVar65 = fStack_594 + fStack_594;
    auVar70._4_4_ = fStack_594;
    auVar70._0_4_ = fStack_594 + fVar41;
    auVar70._8_4_ = fStack_594;
    auVar70._12_4_ = fStack_594;
    local_658._4_4_ = fStack_594;
    local_658._0_4_ = fStack_594 + fVar41;
    fStack_650 = fStack_594;
    fStack_64c = fStack_594;
  }
  auVar33._0_4_ = (float)param_1[2];
  auVar28._4_4_ = fVar41;
  auVar28._0_4_ = local_680;
  auVar28._8_4_ = fVar42;
  auVar28._12_4_ = fVar68;
  fVar66 = 1.0 / auVar33._0_4_;
  auVar29._4_12_ = auVar28._4_12_;
  auVar29._0_4_ = local_680 * fVar66;
  iVar7 = (int)auVar29._0_4_;
  if ((iVar7 != -0x80000000) && ((float)iVar7 != auVar29._0_4_)) {
    auVar31._0_8_ = auVar29._0_8_;
    auVar31._8_4_ = fVar41;
    auVar31._12_4_ = fVar41;
    auVar30._8_8_ = auVar31._8_8_;
    auVar30._4_4_ = auVar29._0_4_;
    auVar30._0_4_ = auVar29._0_4_;
    uVar4 = movmskps(uVar4,auVar30);
    uVar4 = uVar4 & 1;
    auVar29 = ZEXT416((uint)(float)(int)(iVar7 - uVar4));
  }
  auVar46._4_12_ = auVar70._4_12_;
  auVar46._0_4_ = auVar70._0_4_ * fVar66;
  local_668 = (int)auVar29._0_4_;
  iVar7 = (int)auVar46._0_4_;
  if ((iVar7 != -0x80000000) && ((float)iVar7 != auVar46._0_4_)) {
    auVar48._0_8_ = auVar46._0_8_;
    auVar48._8_4_ = auVar70._4_4_;
    auVar48._12_4_ = auVar70._4_4_;
    auVar47._8_8_ = auVar48._8_8_;
    auVar47._4_4_ = auVar46._0_4_;
    auVar47._0_4_ = auVar46._0_4_;
    uVar4 = movmskps(uVar4,auVar47);
    uVar4 = uVar4 & 1;
    auVar46 = ZEXT416((uint)(float)(int)(iVar7 - uVar4));
  }
  auVar32._0_4_ = local_67c * fVar66;
  local_66c = (int)auVar46._0_4_;
  iVar7 = (int)auVar32._0_4_;
  if ((iVar7 != -0x80000000) && ((float)iVar7 != auVar32._0_4_)) {
    auVar32._4_4_ = auVar32._0_4_;
    auVar32._8_8_ = 0;
    uVar4 = movmskps(uVar4,auVar32);
    uVar4 = uVar4 & 1;
    auVar32._0_4_ = (float)(int)(iVar7 - uVar4);
  }
  auVar49._0_4_ = local_648 * fVar66;
  iVar7 = (int)auVar32._0_4_;
  iVar8 = (int)auVar49._0_4_;
  if ((iVar8 != -0x80000000) && ((float)iVar8 != auVar49._0_4_)) {
    auVar49._4_4_ = auVar49._0_4_;
    auVar49._8_8_ = 0;
    uVar4 = movmskps(uVar4,auVar49);
    auVar49._0_4_ = (float)(int)(iVar8 - (uVar4 & 1));
  }
  auVar32._0_4_ = 3.4028235e+38;
  local_670 = 1;
  iVar8 = (int)auVar49._0_4_;
  if (local_668 < iVar7) {
    local_674 = 1;
    fVar58 = 1.0 / ABS(local_67c - local_680);
    auVar49._0_4_ = auVar33._0_4_ * fVar58;
    fVar58 = ((float)(local_668 + 1) * auVar33._0_4_ - local_680) * fVar58;
  }
  else if (iVar7 < local_668) {
    local_674 = -1;
    fVar58 = 1.0 / ABS(local_67c - local_680);
    auVar49._0_4_ = auVar33._0_4_ * fVar58;
    fVar58 = (local_680 - (float)local_668 * auVar33._0_4_) * fVar58;
  }
  else {
    local_674 = 0;
    fVar58 = 3.4028235e+38;
    auVar49._0_4_ = 0.0;
  }
  local_648 = local_648 - (float)local_658._0_4_;
  if (local_66c < iVar8) {
    fVar59 = auVar33._0_4_ * (1.0 / ABS(local_648));
    auVar32._0_4_ =
         ((float)(local_66c + 1) * auVar33._0_4_ - (float)local_658._0_4_) * (1.0 / ABS(local_648));
  }
  else if (iVar8 < local_66c) {
    local_670 = -1;
    fVar59 = auVar33._0_4_ * (1.0 / ABS(local_648));
    auVar32._0_4_ =
         ((float)local_658._0_4_ - (float)local_66c * auVar33._0_4_) * (1.0 / ABS(local_648));
  }
  else {
    local_670 = 0;
    fVar59 = 0.0;
  }
  local_548 = 0;
  uStack_540 = 0x3f80000000000000;
  local_518 = 0xffff;
  local_516 = *(undefined1 *)((longlong)param_3 + 0x72);
  uVar4 = 0;
  local_568 = 0x3f8000003f800000;
  uStack_560 = 0x3f8000003f800000;
  local_528 = *(undefined1 (*) [16])(param_3 + 0x18);
  auVar33._0_4_ = (local_680 - fVar64) * fVar66;
  iVar9 = (int)auVar33._0_4_;
  local_688 = 0;
  if ((iVar9 != -0x80000000) && ((float)iVar9 != auVar33._0_4_)) {
    auVar33._4_4_ = auVar33._0_4_;
    auVar33._8_8_ = 0;
    uVar4 = movmskps(0,auVar33);
    uVar4 = uVar4 & 1;
    auVar33._0_4_ = (float)(int)(iVar9 - uVar4);
  }
  iVar9 = (int)auVar33._0_4_;
  auVar34._4_12_ = local_658._4_12_;
  auVar34._0_4_ = ((float)local_658._0_4_ - fVar65) * fVar66;
  iVar15 = (int)auVar34._0_4_;
  if ((iVar15 != -0x80000000) && ((float)iVar15 != auVar34._0_4_)) {
    auVar36._0_8_ = auVar34._0_8_;
    auVar36._8_4_ = local_658._4_4_;
    auVar36._12_4_ = local_658._4_4_;
    auVar35._8_8_ = auVar36._8_8_;
    auVar35._4_4_ = auVar34._0_4_;
    auVar35._0_4_ = auVar34._0_4_;
    uVar4 = movmskps(uVar4,auVar35);
    auVar34 = ZEXT416((uint)(float)(int)(iVar15 - (uVar4 & 1)));
  }
  auVar33._0_4_ = 0.0;
  auVar21 = _local_658;
  local_664 = iVar8;
  local_660 = iVar7;
  local_5b8 = fVar71;
  fStack_5b4 = fVar72;
  fStack_5b0 = fVar73;
  fStack_5ac = fVar74;
  local_588 = fVar40;
  fStack_584 = fVar41;
  fStack_580 = fVar42;
  fStack_57c = fVar68;
  local_578 = fVar43;
  fStack_574 = fVar51;
  fStack_570 = fVar52;
  fStack_56c = fVar53;
  local_558 = local_108;
  local_550 = fVar26;
  local_538 = fVar18;
  fStack_534 = auVar39._0_4_;
  fStack_530 = fVar24;
  fStack_52c = fVar25;
  fVar18 = local_680;
  do {
    iVar16 = (int)auVar34._0_4_;
    iVar15 = local_668;
    iVar12 = local_66c;
LAB_142cd1330:
    do {
      local_684 = iVar9;
      if (iVar9 < iVar15) {
        local_684 = iVar15;
      }
      iVar17 = iVar16;
      iVar5 = iVar12;
      if (iVar16 < iVar12) {
        iVar17 = iVar12;
        iVar5 = iVar16;
      }
      iVar14 = iVar15;
      if (iVar9 < iVar15) {
        iVar14 = iVar9;
      }
      local_678 = iVar5;
      iVar16 = iVar12;
      iVar9 = local_684;
      iVar12 = iVar5;
      if (iVar14 <= local_684) {
        do {
          for (; auVar21 = _local_658, iVar7 = local_660, iVar8 = local_664, local_664 = iVar8,
              local_660 = iVar7, _local_658 = auVar21, iVar12 <= iVar17; iVar12 = iVar12 + 1) {
            if ((((-1 < iVar14) && (iVar14 < *param_1 + -1)) && (-1 < iVar12)) &&
               (iVar12 < param_1[1] + -1)) {
              local_5f8 = -NAN;
              local_5f0 = 0xffff;
              local_568 = CONCAT44(fVar56,fVar55);
              uStack_560 = CONCAT44(fVar63,fVar57);
              local_628 = 0.0;
              fStack_624 = 0.0;
              fStack_620 = 0.0;
              fStack_61c = 0.0;
              local_618 = 0.0;
              fStack_614 = 0.0;
              fStack_610 = 0.0;
              fStack_60c = 0.0;
              auVar33._0_4_ = (float)((int)auVar33._0_4_ + 1);
              local_608 = 0.0;
              fStack_604 = 0.0;
              fStack_600 = 0.0;
              fStack_5fc = 0.0;
              local_5f4 = 0;
              local_5ec = 0;
              uVar11 = (ulonglong)local_698 >> 0x20;
              local_698 = (undefined *)CONCAT44((int)uVar11,iVar14);
              local_690 = iVar12;
              cVar3 = FUN_142cd0540(param_1,&local_628,&local_588,local_5d8);
              if (cVar3 != '\0') {
                fVar18 = (float)((int)uVar19 + local_5ec._4_4_);
                uVar19 = (ulonglong)(uint)fVar18;
                fVar55 = local_638[4];
                fVar56 = local_638[5];
                fVar57 = local_638[6];
                fVar63 = local_638[7];
                local_688 = 1;
                auVar39._0_4_ = fVar63 * local_628 + (fStack_620 * fVar56 - fStack_624 * fVar57);
                fVar24 = fVar63 * fStack_624 + (local_628 * fVar57 - fStack_620 * fVar55);
                fVar25 = fVar63 * fStack_620 + (fStack_624 * fVar55 - local_628 * fVar56);
                fVar26 = fVar63 * fStack_61c + (fStack_61c * fVar63 - fStack_61c * fVar63);
                fVar43 = fVar24 * fVar55 - auVar39._0_4_ * fVar56;
                fVar24 = fVar25 * fVar56 - fVar24 * fVar57;
                auVar39._0_4_ = auVar39._0_4_ * fVar57 - fVar25 * fVar55;
                fVar63 = fVar26 * fVar63 - fVar26 * fVar63;
                fVar55 = local_638[1];
                fVar56 = local_638[2];
                fVar57 = local_638[3];
                *param_2 = fVar24 + fVar24 + local_628 + *local_638;
                param_2[1] = auVar39._0_4_ + auVar39._0_4_ + fStack_624 + fVar55;
                param_2[2] = fVar43 + fVar43 + fStack_620 + fVar56;
                param_2[3] = fVar63 + fVar63 + fStack_61c + fVar57;
                fVar55 = local_638[4];
                fVar56 = local_638[5];
                fVar57 = local_638[6];
                fVar63 = local_638[7];
                param_2[0xc] = local_5f8;
                *(undefined2 *)(param_2 + 0xd) = (undefined2)local_5f4;
                *(undefined2 *)((longlong)param_2 + 0x36) = local_5f4._2_2_;
                *(undefined2 *)(param_2 + 0xe) = 0xffff;
                param_2[0x10] = fVar18;
                param_2[0xf] = auVar33._0_4_;
                param_2[8] = local_608;
                param_2[9] = fStack_604;
                param_2[10] = fStack_600;
                param_2[0xb] = fStack_5fc;
                fVar18 = fVar63 * local_618 + (fStack_610 * fVar56 - fStack_614 * fVar57);
                auVar39._0_4_ = fVar63 * fStack_614 + (local_618 * fVar57 - fStack_610 * fVar55);
                fVar24 = fVar63 * fStack_610 + (fStack_614 * fVar55 - local_618 * fVar56);
                fVar25 = fVar63 * fStack_60c + (fStack_60c * fVar63 - fStack_60c * fVar63);
                fVar26 = auVar39._0_4_ * fVar55 - fVar18 * fVar56;
                fVar56 = fVar24 * fVar56 - auVar39._0_4_ * fVar57;
                fVar55 = fVar18 * fVar57 - fVar24 * fVar55;
                fVar57 = fVar25 * fVar63 - fVar25 * fVar63;
                auVar23._4_4_ = fVar41;
                auVar23._0_4_ = fVar40;
                auVar23._8_4_ = fVar42;
                auVar23._12_4_ = fVar68;
                auVar50._0_4_ = local_608 * fVar71 + fVar40;
                auVar50._4_4_ = fStack_604 * fVar72 + fVar41;
                auVar50._8_4_ = fStack_600 * fVar73 + fVar42;
                auVar50._12_4_ = fStack_5fc * fVar74 + fVar68;
                local_5d8 = minps(auVar23,auVar50);
                param_2[4] = fVar56 + fVar56 + local_618;
                param_2[5] = fVar55 + fVar55 + fStack_614;
                param_2[6] = fVar26 + fVar26 + fStack_610;
                param_2[7] = fVar57 + fVar57 + fStack_60c;
                auVar37._4_4_ = fVar41;
                auVar37._0_4_ = fVar40;
                auVar37._8_4_ = fVar42;
                auVar37._12_4_ = fVar68;
                local_5c8 = maxps(auVar37,auVar50);
                fVar55 = local_608;
                fVar56 = fStack_604;
                fVar57 = fStack_600;
                fVar63 = fStack_5fc;
              }
            }
            iVar9 = local_684;
            iVar5 = local_678;
          }
          iVar14 = iVar14 + 1;
          iVar15 = local_668;
          iVar16 = local_66c;
          fVar18 = local_680;
          iVar12 = iVar5;
        } while (iVar14 <= iVar9);
      }
      if ((fVar55 + 0.01 < fVar58) && (fVar55 + 0.01 < auVar32._0_4_)) {
LAB_142cd165b:
        if (local_108 != (undefined1 (*) [16])local_508) {
          func_0x000142cadf00();
        }
                    // WARNING: Subroutine does not return
        FUN_1426c3d40(local_f8 ^ (ulonglong)auStack_6b8);
      }
      if (auVar32._0_4_ < fVar58) {
        if (iVar16 == iVar8) goto LAB_142cd165b;
        iVar16 = iVar16 + local_670;
        auVar39._0_4_ = (local_67c - fVar18) * auVar32._0_4_;
        auVar32._0_4_ = auVar32._0_4_ + fVar59;
        iVar9 = iVar15;
        local_66c = iVar16;
        iVar12 = iVar16;
        if (fVar64 != 0.0) {
          auVar39._0_4_ = ((auVar39._0_4_ + fVar18) - fVar64) / (float)param_1[2];
          iVar9 = (int)auVar39._0_4_;
          if ((iVar9 != -0x80000000) && ((float)iVar9 != auVar39._0_4_)) {
            auVar39._4_4_ = auVar39._0_4_;
            auVar39._8_8_ = 0;
            uVar4 = movmskps(iVar5,auVar39);
            auVar39._0_4_ = (float)(int)(iVar9 - (uVar4 & 1));
          }
          iVar9 = (int)auVar39._0_4_;
        }
        goto LAB_142cd1330;
      }
      if (iVar15 == iVar7) goto LAB_142cd165b;
      iVar9 = iVar15 + local_674;
      auVar39._0_4_ = local_648 * fVar58;
      fVar58 = fVar58 + auVar49._0_4_;
      local_668 = iVar9;
      iVar15 = iVar9;
      iVar12 = iVar16;
    } while (fVar65 == 0.0);
    auVar38._0_4_ = ((auVar39._0_4_ + auVar21._0_4_) - fVar65) / (float)param_1[2];
    auVar34 = ZEXT416((uint)auVar38._0_4_);
    iVar15 = (int)auVar38._0_4_;
    if ((iVar15 != -0x80000000) && ((float)iVar15 != auVar38._0_4_)) {
      auVar38._4_4_ = auVar38._0_4_;
      auVar38._8_8_ = 0;
      uVar4 = movmskps(iVar5,auVar38);
      auVar34 = ZEXT416((uint)(float)(int)(iVar15 - (uVar4 & 1)));
    }
  } while( true );
}

