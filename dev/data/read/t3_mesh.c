
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142caed30(float *param_1,float *param_2,float *param_3,float *param_4,code *param_5,
                  undefined8 param_6)

{
  float *pfVar1;
  undefined8 *puVar2;
  undefined4 *puVar3;
  byte bVar4;
  float *pfVar5;
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  undefined1 auVar11 [16];
  char cVar12;
  int iVar13;
  uint uVar14;
  int iVar15;
  ulonglong uVar16;
  longlong lVar17;
  ulonglong uVar18;
  longlong lVar19;
  int *piVar20;
  longlong lVar21;
  ulonglong uVar22;
  ushort uVar23;
  ulonglong uVar24;
  longlong lVar25;
  float fVar26;
  float fVar30;
  float fVar31;
  float fVar32;
  undefined1 auVar27 [16];
  undefined1 auVar28 [16];
  undefined1 auVar29 [16];
  undefined1 auVar33 [16];
  float fVar34;
  float fVar35;
  float fVar37;
  float fVar38;
  undefined1 auVar36 [16];
  float fVar39;
  float fVar40;
  float fVar41;
  float fVar42;
  float fVar43;
  float fVar44;
  float fVar45;
  float fVar46;
  float fVar47;
  undefined1 auVar48 [16];
  undefined1 auVar49 [16];
  undefined1 auVar50 [16];
  undefined1 auVar51 [16];
  undefined1 auVar52 [16];
  float fVar53;
  float fVar54;
  float fVar55;
  float fVar56;
  float fVar57;
  float fVar58;
  float fVar59;
  float fVar60;
  undefined1 auVar61 [16];
  float fVar62;
  float fVar63;
  float fVar64;
  float fVar65;
  float fVar66;
  float fVar67;
  float fVar68;
  float fVar69;
  undefined1 auStack_af8 [32];
  undefined *puStack_ad8;
  undefined1 uStack_ac8;
  ushort uStack_ac6;
  float fStack_ac4;
  float fStack_ac0;
  float fStack_abc;
  float *local_ab8;
  undefined8 local_ab0;
  ulonglong uStack_aa8;
  float afStack_a98 [4];
  undefined1 auStack_a88 [16];
  float fStack_a78;
  float fStack_a74;
  float fStack_a70;
  float fStack_a6c;
  float fStack_a68;
  float fStack_a64;
  float fStack_a60;
  float fStack_a5c;
  float fStack_a58;
  float fStack_a54;
  float fStack_a50;
  float fStack_a4c;
  float fStack_a48;
  float fStack_a44;
  float fStack_a40;
  float fStack_a3c;
  undefined1 (*pauStack_a38) [16];
  undefined8 uStack_a30;
  undefined8 uStack_a28;
  undefined8 uStack_a20;
  float fStack_a18;
  float fStack_a14;
  float fStack_a10;
  float fStack_a0c;
  undefined8 uStack_a08;
  undefined8 uStack_a00;
  undefined8 local_9f8;
  undefined8 uStack_9f0;
  float fStack_9e8;
  float fStack_9e4;
  float fStack_9e0;
  float fStack_9dc;
  float fStack_9d8;
  float fStack_9d4;
  float fStack_9d0;
  float fStack_9cc;
  float fStack_9c8;
  float fStack_9c4;
  float fStack_9c0;
  float fStack_9bc;
  undefined4 uStack_9b8;
  undefined4 uStack_9b4;
  undefined2 uStack_9b0;
  undefined8 uStack_9ac;
  undefined8 uStack_998;
  undefined8 uStack_990;
  undefined8 uStack_988;
  undefined8 uStack_980;
  undefined4 uStack_978;
  undefined4 uStack_974;
  undefined4 uStack_970;
  undefined4 uStack_96c;
  undefined4 uStack_968;
  undefined4 uStack_964;
  undefined4 uStack_960;
  undefined4 uStack_95c;
  undefined4 uStack_958;
  undefined4 uStack_954;
  undefined4 uStack_950;
  undefined4 uStack_94c;
  undefined4 uStack_948;
  undefined4 uStack_944;
  undefined4 uStack_940;
  undefined4 uStack_93c;
  undefined8 uStack_938;
  undefined8 uStack_930;
  undefined8 uStack_928;
  undefined2 uStack_920;
  undefined1 uStack_91e;
  undefined4 uStack_91c;
  undefined4 uStack_918;
  undefined2 uStack_914;
  undefined1 auStack_908 [1024];
  undefined1 (*pauStack_508) [16];
  undefined8 uStack_500;
  ulonglong auStack_4f8 [128];
  ulonglong local_f8;
  
  local_f8 = _DAT_143ac5f40 ^ (ulonglong)auStack_af8;
  local_ab0 = param_6;
  local_ab8 = param_4;
  if (*(longlong *)(param_1 + 8) != 0) {
    auVar49 = *(undefined1 (*) [16])(param_1 + 4);
    fVar60 = auVar49._12_4_;
    fVar26 = param_3[4] - *param_4;
    fVar30 = param_3[5] - param_4[1];
    fVar31 = param_3[6] - param_4[2];
    fVar32 = param_3[7] - param_4[3];
    fVar34 = param_4[4];
    fVar37 = param_4[5];
    fVar38 = param_4[6];
    fVar35 = param_4[7];
    fVar66 = *param_3 - *param_4;
    fVar67 = param_3[1] - param_4[1];
    fVar68 = param_3[2] - param_4[2];
    fVar69 = param_3[3] - param_4[3];
    fVar54 = auVar49._0_4_;
    fVar62 = param_3[0x14] * fVar54;
    fVar56 = auVar49._4_4_;
    fVar63 = param_3[0x15] * fVar56;
    fVar58 = auVar49._8_4_;
    fVar64 = param_3[0x16] * fVar58;
    fVar65 = param_3[0x17] * fVar60;
    fVar42 = (fVar38 * fVar67 - fVar68 * fVar37) + fVar35 * fVar66;
    fVar44 = (fVar34 * fVar68 - fVar66 * fVar38) + fVar35 * fVar67;
    fVar45 = (fVar37 * fVar66 - fVar67 * fVar34) + fVar35 * fVar68;
    fVar46 = (fVar35 * fVar69 - fVar69 * fVar35) + fVar35 * fVar69;
    fVar43 = fVar42 * fVar37 - fVar44 * fVar34;
    fVar44 = fVar44 * fVar38 - fVar45 * fVar37;
    fVar45 = fVar45 * fVar34 - fVar42 * fVar38;
    fVar46 = fVar46 * fVar35 - fVar46 * fVar35;
    fVar53 = (fVar30 * fVar38 - fVar31 * fVar37) + fVar26 * fVar35;
    fVar55 = (fVar31 * fVar34 - fVar26 * fVar38) + fVar30 * fVar35;
    fVar57 = (fVar26 * fVar37 - fVar30 * fVar34) + fVar31 * fVar35;
    fVar59 = (fVar32 * fVar35 - fVar32 * fVar35) + fVar32 * fVar35;
    fVar42 = (fVar44 + fVar44 + fVar66) * fVar54;
    fVar44 = (fVar45 + fVar45 + fVar67) * fVar56;
    fVar43 = (fVar43 + fVar43 + fVar68) * fVar58;
    fVar45 = (fVar46 + fVar46 + fVar69) * fVar60;
    fVar46 = fVar53 * fVar37 - fVar55 * fVar34;
    fVar55 = fVar55 * fVar38 - fVar57 * fVar37;
    fVar53 = fVar57 * fVar34 - fVar53 * fVar38;
    fVar57 = fVar59 * fVar35 - fVar59 * fVar35;
    auVar49._4_4_ = -(uint)(0.0 < fVar63);
    auVar49._0_4_ = -(uint)(0.0 < fVar62);
    auVar49._8_4_ = -(uint)(0.0 < fVar64);
    auVar49._12_4_ = -(uint)(0.0 < fVar65);
    iVar13 = movmskps((int)param_6,auVar49);
    fVar54 = (fVar55 + fVar55 + fVar26) * fVar54;
    fVar56 = (fVar53 + fVar53 + fVar30) * fVar56;
    fVar58 = (fVar46 + fVar46 + fVar31) * fVar58;
    fVar60 = (fVar57 + fVar57 + fVar32) * fVar60;
    fVar26 = fVar62;
    fVar30 = fVar63;
    fVar31 = fVar64;
    fVar32 = fVar65;
    if (iVar13 == 0xf) {
      fVar26 = fVar62 + 0.02;
      fVar30 = fVar63 + 0.02;
      fVar31 = fVar64 + 0.02;
      fVar32 = fVar65 + 0.02;
    }
    fVar46 = param_3[0xe];
    lVar25 = (longlong)(int)fVar46;
    pauStack_508 = (undefined1 (*) [16])auStack_908;
    uVar22 = 0;
    uStack_500 = 0x40;
    fVar53 = fVar42;
    fVar55 = fVar44;
    fVar57 = fVar43;
    fVar59 = fVar45;
    if (0 < (int)fVar46) {
      fVar26 = param_3[0x10];
      fVar30 = param_3[0x11];
      fVar31 = param_3[0x12];
      fVar32 = param_3[0x13];
      fVar34 = -fVar34;
      fVar37 = -fVar37;
      fVar38 = -fVar38;
      uStack_500 = CONCAT44(fVar46,0x40);
      fVar59 = fVar35 * fVar26 + fVar32 * fVar34 + -fVar38 * fVar30 + fVar37 * fVar31;
      fVar39 = fVar38 * fVar26 + fVar32 * fVar37 + fVar35 * fVar30 + -fVar34 * fVar31;
      fVar40 = -fVar37 * fVar26 + fVar32 * fVar38 + fVar34 * fVar30 + fVar35 * fVar31;
      fVar41 = -fVar34 * fVar26 + fVar32 * fVar35 + -fVar37 * fVar30 + -fVar38 * fVar31;
      fVar55 = fVar39 + fVar39;
      fVar57 = fVar40 + fVar40;
      fVar26 = fVar35 * fVar66 + (fVar68 * fVar37 - fVar38 * fVar67);
      fVar30 = fVar35 * fVar67 + (fVar66 * fVar38 - fVar34 * fVar68);
      fVar31 = fVar35 * fVar68 + (fVar67 * fVar34 - fVar37 * fVar66);
      fVar32 = fVar35 * fVar69 + (fVar69 * fVar35 - fVar35 * fVar69);
      fVar53 = (fVar59 + fVar59) * fVar59;
      fVar47 = fVar30 * fVar34 - fVar26 * fVar37;
      fVar37 = fVar31 * fVar37 - fVar30 * fVar38;
      fVar34 = fVar26 * fVar38 - fVar31 * fVar34;
      fVar31 = fVar32 * fVar35 - fVar32 * fVar35;
      fVar35 = (1.0 - fVar55 * fVar39) - fVar57 * fVar40;
      fVar26 = (1.0 - fVar53) - fVar57 * fVar40;
      fVar30 = (1.0 - fVar53) - fVar55 * fVar39;
      fVar38 = (fVar59 + fVar59) * fVar41;
      fVar66 = fVar37 + fVar37 + fVar66;
      fVar67 = fVar34 + fVar34 + fVar67;
      fVar68 = fVar47 + fVar47 + fVar68;
      fVar69 = fVar31 + fVar31 + fVar69;
      fVar31 = fVar55 * fVar41 + fVar57 * fVar59;
      fVar32 = fVar57 * fVar41 + fVar55 * fVar59;
      fVar53 = fVar38 + fVar57 * fVar39;
      fVar34 = fVar57 * fVar59 - fVar55 * fVar41;
      fVar37 = fVar55 * fVar59 - fVar57 * fVar41;
      fVar38 = fVar57 * fVar39 - fVar38;
      lVar21 = 0x10;
      if (0x40 < (int)fVar46) {
        uStack_500 = CONCAT44(fVar46,fVar46);
        puStack_ad8 = &DAT_142f7aa00;
        pauStack_508 = (undefined1 (*) [16])
                       func_0x000142cadee0((int)fVar46 << 4,0x10,&DAT_142f7aa00,0);
      }
      pfVar5 = *(float **)(param_3 + 0xc);
      fVar55 = *pfVar5;
      fVar57 = pfVar5[1];
      fVar59 = pfVar5[2];
      auVar61._0_8_ =
           CONCAT44((fVar55 * fVar32 + fVar67 + fVar57 * fVar26 + fVar59 * fVar38) * param_1[5],
                    (fVar55 * fVar35 + fVar66 + fVar57 * fVar37 + fVar59 * fVar31) * param_1[4]);
      auVar61._8_4_ = (fVar55 * fVar34 + fVar68 + fVar57 * fVar53 + fVar59 * fVar30) * param_1[6];
      auVar61._12_4_ = (fVar55 * 0.0 + fVar69 + fVar57 * 0.0 + fVar59 * 0.0) * param_1[7];
      *pauStack_508 = auVar61;
      auVar33._8_4_ = auVar61._8_4_;
      auVar33._0_8_ = auVar61._0_8_;
      auVar33._12_4_ = auVar61._12_4_;
      if (1 < lVar25) {
        lVar17 = lVar25 + -1;
        do {
          pfVar5 = (float *)(lVar21 + *(longlong *)(param_3 + 0xc));
          fVar55 = *pfVar5;
          fVar57 = pfVar5[1];
          fVar59 = pfVar5[2];
          fVar39 = (fVar55 * fVar35 + fVar66 + fVar57 * fVar37 + fVar59 * fVar31) * param_1[4];
          fVar40 = (fVar55 * fVar32 + fVar67 + fVar57 * fVar26 + fVar59 * fVar38) * param_1[5];
          fVar41 = (fVar55 * fVar34 + fVar68 + fVar57 * fVar53 + fVar59 * fVar30) * param_1[6];
          fVar55 = (fVar55 * 0.0 + fVar69 + fVar57 * 0.0 + fVar59 * 0.0) * param_1[7];
          pfVar5 = (float *)(*pauStack_508 + lVar21);
          *pfVar5 = fVar39;
          pfVar5[1] = fVar40;
          pfVar5[2] = fVar41;
          pfVar5[3] = fVar55;
          lVar21 = lVar21 + 0x10;
          auVar10._4_4_ = fVar40;
          auVar10._0_4_ = fVar39;
          auVar10._8_4_ = fVar41;
          auVar10._12_4_ = fVar55;
          auVar33 = minps(auVar33,auVar10);
          auVar11._4_4_ = fVar40;
          auVar11._0_4_ = fVar39;
          auVar11._8_4_ = fVar41;
          auVar11._12_4_ = fVar55;
          auVar61 = maxps(auVar61,auVar11);
          lVar17 = lVar17 + -1;
        } while (lVar17 != 0);
      }
      fVar53 = (auVar61._0_4_ + auVar33._0_4_) * 0.5;
      fVar55 = (auVar61._4_4_ + auVar33._4_4_) * 0.5;
      fVar57 = (auVar61._8_4_ + auVar33._8_4_) * 0.5;
      fVar59 = (auVar61._12_4_ + auVar33._12_4_) * 0.5;
      fVar54 = fVar54 + (fVar53 - fVar42);
      fVar56 = fVar56 + (fVar55 - fVar44);
      fVar58 = fVar58 + (fVar57 - fVar43);
      fVar60 = fVar60 + (fVar59 - fVar45);
      uVar16 = uVar22;
      if (0 < (int)fVar46) {
        do {
          pfVar5 = (float *)(*pauStack_508 + uVar16);
          fVar34 = pfVar5[1];
          fVar37 = pfVar5[2];
          fVar38 = pfVar5[3];
          pfVar1 = (float *)(*pauStack_508 + uVar16);
          *pfVar1 = *pfVar5 - fVar53;
          pfVar1[1] = fVar34 - fVar55;
          pfVar1[2] = fVar37 - fVar57;
          pfVar1[3] = fVar38 - fVar59;
          lVar25 = lVar25 + -1;
          uVar16 = uVar16 + 0x10;
        } while (lVar25 != 0);
      }
      fVar26 = (auVar61._0_4_ - auVar33._0_4_) * 0.5 + fVar62 + 0.02;
      fVar30 = (auVar61._4_4_ - auVar33._4_4_) * 0.5 + fVar63 + 0.02;
      fVar31 = (auVar61._8_4_ - auVar33._8_4_) * 0.5 + fVar64 + 0.02;
      fVar32 = (auVar61._12_4_ - auVar33._12_4_) * 0.5 + fVar65 + 0.02;
    }
    auVar48._4_4_ = fVar55;
    auVar48._0_4_ = fVar53;
    auVar48._8_4_ = fVar57;
    auVar48._12_4_ = fVar59;
    auVar51._4_4_ = fVar55;
    auVar51._0_4_ = fVar53;
    auVar51._8_4_ = fVar57;
    auVar51._12_4_ = fVar59;
    uVar23 = *(ushort *)(param_3 + 0x1c);
    uVar18 = 1;
    uStack_a30 = *(undefined8 *)(param_3 + 0xe);
    local_9f8 = *(undefined8 *)(param_3 + 0x1c);
    uStack_9f0 = *(undefined8 *)(param_3 + 0x1e);
    uStack_a08 = *(undefined8 *)(param_3 + 0x18);
    uStack_a00 = *(undefined8 *)(param_3 + 0x1a);
    fStack_a48 = param_3[8];
    fStack_a44 = param_3[9];
    fStack_a40 = param_3[10];
    fStack_a3c = param_3[0xb];
    uStack_a28 = 0;
    uStack_a20 = 0x3f80000000000000;
    pauStack_a38 = pauStack_508;
    auStack_4f8[0] = *(ulonglong *)(param_1 + 8);
    fStack_a58 = fVar54;
    fStack_a54 = fVar56;
    fStack_a50 = fVar58;
    fStack_a4c = fVar60;
    fVar54 = fVar54 - fVar53;
    fVar56 = fVar56 - fVar55;
    fVar58 = fVar58 - fVar57;
    fVar60 = fVar60 - fVar59;
    uStack_91c = 0xffffffff;
    uVar16 = 0xffff;
    fStack_a18 = fVar62;
    fStack_a14 = fVar63;
    fStack_a10 = fVar64;
    fStack_a0c = fVar65;
    uStack_ac8 = 0;
    afStack_a98[0] = fVar54;
    afStack_a98[1] = fVar54;
    afStack_a98[2] = fVar54;
    afStack_a98[3] = fVar54;
    auVar27._0_4_ = param_3[8] * fVar54 + fVar53;
    auVar27._4_4_ = param_3[9] * fVar56 + fVar55;
    auVar27._8_4_ = param_3[10] * fVar58 + fVar57;
    auVar27._12_4_ = param_3[0xb] * fVar60 + fVar59;
    fStack_a68 = fVar53;
    fStack_a64 = fVar55;
    fStack_a60 = fVar57;
    fStack_a5c = fVar59;
    fStack_a78 = fVar58;
    fStack_a74 = fVar58;
    fStack_a70 = fVar58;
    fStack_a6c = fVar58;
    fStack_ac4 = 0.0;
    fStack_ac0 = 0.0;
    uStack_998 = 0;
    uStack_990 = 0;
    auVar49 = minps(auVar48,auVar27);
    uStack_938 = 0xffffffffffffffff;
    uStack_930 = 0xffffffffffffffff;
    uStack_928 = 0xffffffffffffffff;
    uStack_920 = 0;
    auVar33 = maxps(auVar51,auVar27);
    uStack_91e = 0;
    uStack_918 = 0;
    uStack_914 = 0xffff;
    uStack_988 = 0;
    uStack_980 = 0;
    auStack_a88._4_4_ = fVar56;
    auStack_a88._0_4_ = fVar56;
    auStack_a88._8_4_ = fVar56;
    auStack_a88._12_4_ = fVar56;
    uStack_978 = 0;
    uStack_974 = 0;
    uStack_970 = 0;
    uStack_96c = 0;
    uStack_968 = 0;
    uStack_964 = 0;
    uStack_960 = 0;
    uStack_95c = 0;
    uStack_958 = 0;
    uStack_954 = 0;
    uStack_950 = 0;
    uStack_94c = 0;
    uStack_948 = 0;
    uStack_944 = 0;
    uStack_940 = 0;
    uStack_93c = 0;
    uVar24 = uVar22;
    lVar25 = 1;
    uStack_ac6 = uVar23;
    do {
      pfVar5 = (float *)auStack_4f8[lVar25 + -1];
      iVar13 = (int)uVar18;
      lVar21 = lVar25 + -1;
      uStack_aa8 = (ulonglong)(iVar13 - 1);
      uVar18 = uStack_aa8;
      if ((*(ushort *)(pfVar5 + 7) & uVar23) != 0) {
        fVar42 = pfVar5[3] + fVar26;
        fVar43 = pfVar5[4] + fVar30;
        fVar44 = pfVar5[5] + fVar31;
        fVar45 = pfVar5[6] + fVar32;
        fVar34 = *pfVar5 - fVar26;
        fVar37 = pfVar5[1] - fVar30;
        fVar38 = pfVar5[2] - fVar31;
        fVar35 = pfVar5[3] - fVar32;
        auVar28._0_4_ = fVar42 - auVar49._0_4_;
        auVar28._4_4_ = fVar43 - auVar49._4_4_;
        auVar28._8_4_ = fVar44 - auVar49._8_4_;
        auVar28._12_4_ = fVar45 - auVar49._12_4_;
        auVar6._4_4_ = auVar33._4_4_ - fVar37;
        auVar6._0_4_ = auVar33._0_4_ - fVar34;
        auVar6._8_4_ = auVar33._8_4_ - fVar38;
        auVar6._12_4_ = auVar33._12_4_ - fVar35;
        uVar14 = movmskps((int)uVar16,auVar28 | auVar6);
        uVar16 = (ulonglong)uVar14;
        if ((uVar14 & 7) == 0) {
          fVar46 = (fVar42 - fVar34) * 0.5;
          fVar66 = (fVar43 - fVar37) * 0.5;
          fVar67 = (fVar44 - fVar38) * 0.5;
          fVar68 = (fVar45 - fVar35) * 0.5;
          fVar34 = fVar53 - (fVar42 + fVar34) * 0.5;
          fVar37 = fVar55 - (fVar43 + fVar37) * 0.5;
          fVar38 = fVar57 - (fVar44 + fVar38) * 0.5;
          fVar35 = fVar59 - (fVar45 + fVar35) * 0.5;
          auVar7._4_4_ = -(uint)(0.0 < ABS(fVar54 * fVar38 - fVar34 * fVar58) -
                                       (ABS(fVar54) * fVar67 + fVar46 * ABS(fVar58)));
          auVar7._0_4_ = -(uint)(0.0 < ABS(fVar58 * fVar37 - fVar38 * fVar56) -
                                       (ABS(fVar58) * fVar66 + fVar67 * ABS(fVar56)));
          auVar7._8_4_ = -(uint)(0.0 < ABS(fVar56 * fVar34 - fVar37 * fVar54) -
                                       (ABS(fVar56) * fVar46 + fVar66 * ABS(fVar54)));
          auVar7._12_4_ =
               -(uint)(0.0 < ABS(fVar60 * fVar35 - fVar35 * fVar60) -
                             (ABS(fVar60) * fVar68 + fVar68 * ABS(fVar60)));
          uVar14 = movmskps(uVar14,auVar7);
          uVar16 = (ulonglong)uVar14;
          if ((uVar14 & 7) == 0) {
            bVar4 = *(byte *)((longlong)pfVar5 + 0x1f);
            if (bVar4 == 0) {
              uVar16 = (ulonglong)*(byte *)((longlong)pfVar5 + 0x1e);
              auVar36._4_4_ = -(uint)(0.0 < afStack_a98[uVar16 * 4 + 1]);
              auVar36._0_4_ = -(uint)(0.0 < afStack_a98[uVar16 * 4]);
              auVar36._8_4_ = -(uint)(0.0 < afStack_a98[uVar16 * 4 + 2]);
              auVar36._12_4_ = -(uint)(0.0 < *(float *)(auStack_a88 + uVar16 * 0x10 + -4));
              iVar15 = movmskps((uint)*(byte *)((longlong)pfVar5 + 0x1e) * 2,auVar36);
              if (iVar15 == 0xf) {
                lVar19 = 0x20;
                lVar17 = (longlong)(int)pfVar5[6] << 5;
              }
              else {
                lVar17 = 0x20;
                lVar19 = (longlong)(int)pfVar5[6] << 5;
              }
              uVar24 = (ulonglong)(uint)fStack_ac0;
              auStack_4f8[lVar21] = lVar17 + (longlong)pfVar5;
              fStack_ac4 = (float)((int)uVar22 + 1);
              uVar22 = (ulonglong)(uint)fStack_ac4;
              uVar16 = (longlong)pfVar5 + lVar19;
              auStack_4f8[lVar25] = uVar16;
              lVar21 = lVar25 + 1;
              uVar18 = (ulonglong)(iVar13 + 1);
            }
            else {
              fStack_ac0 = (float)((int)uVar24 + 1);
              fStack_abc = pfVar5[6];
              iVar13 = 0;
              piVar20 = (int *)((longlong)(int)fStack_abc * 0x20 + *(longlong *)(param_1 + 0xc));
              if (bVar4 != 0) {
                do {
                  if ((*(ushort *)(piVar20 + 7) & uVar23) != 0) {
                    fStack_9e8 = 0.0;
                    fStack_9e4 = 0.0;
                    fStack_9e0 = 0.0;
                    fStack_9dc = 0.0;
                    fStack_9d8 = 0.0;
                    fStack_9d4 = 0.0;
                    fStack_9d0 = 0.0;
                    fStack_9cc = 0.0;
                    fStack_9c8 = 0.0;
                    fStack_9c4 = 0.0;
                    fStack_9c0 = 0.0;
                    fStack_9bc = 0.0;
                    uStack_9b8 = 0xffffffff;
                    uStack_9b0 = 0xffff;
                    lVar25 = *(longlong *)(param_1 + 10);
                    uStack_9b4 = 0;
                    uStack_9ac = 0;
                    puVar2 = (undefined8 *)(lVar25 + (longlong)*piVar20 * 0x10);
                    uStack_998 = *puVar2;
                    uStack_990 = puVar2[1];
                    puVar2 = (undefined8 *)(lVar25 + (longlong)piVar20[1] * 0x10);
                    uStack_988 = *puVar2;
                    uStack_980 = puVar2[1];
                    puVar3 = (undefined4 *)(lVar25 + (longlong)piVar20[2] * 0x10);
                    uStack_978 = *puVar3;
                    uStack_974 = puVar3[1];
                    uStack_970 = puVar3[2];
                    uStack_96c = puVar3[3];
                    cVar12 = FUN_142cce430(&uStack_998,&fStack_9e8,&fStack_a68);
                    uVar23 = uStack_ac6;
                    if (cVar12 != '\0') {
                      fVar66 = *param_1 * fStack_9e8;
                      fVar67 = param_1[1] * fStack_9e4;
                      fVar68 = param_1[2] * fStack_9e0;
                      fVar69 = param_1[3] * fStack_9dc;
                      uStack_ac8 = 1;
                      fVar34 = local_ab8[4];
                      fVar37 = local_ab8[5];
                      fVar38 = local_ab8[6];
                      fVar35 = local_ab8[7];
                      fVar42 = fVar35 * fVar66 + (fVar68 * fVar37 - fVar38 * fVar67);
                      fVar43 = fVar35 * fVar67 + (fVar66 * fVar38 - fVar34 * fVar68);
                      fVar44 = fVar35 * fVar68 + (fVar67 * fVar34 - fVar37 * fVar66);
                      fVar45 = fVar35 * fVar69 + (fVar69 * fVar35 - fVar35 * fVar69);
                      fVar46 = fVar43 * fVar34 - fVar42 * fVar37;
                      fVar43 = fVar44 * fVar37 - fVar43 * fVar38;
                      fVar42 = fVar42 * fVar38 - fVar44 * fVar34;
                      fVar35 = fVar45 * fVar35 - fVar45 * fVar35;
                      fVar34 = local_ab8[1];
                      fVar37 = local_ab8[2];
                      fVar38 = local_ab8[3];
                      *param_2 = fVar43 + fVar43 + fVar66 + *local_ab8;
                      param_2[1] = fVar42 + fVar42 + fVar67 + fVar34;
                      param_2[2] = fVar46 + fVar46 + fVar68 + fVar37;
                      param_2[3] = fVar35 + fVar35 + fVar69 + fVar38;
                      auVar61 = *(undefined1 (*) [16])(local_ab8 + 4);
                      fVar34 = auVar61._0_4_;
                      fVar37 = auVar61._4_4_;
                      fVar38 = auVar61._8_4_;
                      fVar35 = auVar61._12_4_;
                      param_2[0xc] = (float)((int)fStack_abc + iVar13);
                      fVar42 = fVar35 * fStack_9d8 + (fStack_9d0 * fVar37 - fVar38 * fStack_9d4);
                      fVar43 = fVar35 * fStack_9d4 + (fStack_9d8 * fVar38 - fVar34 * fStack_9d0);
                      fVar44 = fVar35 * fStack_9d0 + (fStack_9d4 * fVar34 - fVar37 * fStack_9d8);
                      fVar45 = fVar35 * fStack_9cc + (fStack_9cc * fVar35 - fVar35 * fStack_9cc);
                      fVar46 = fVar43 * fVar34 - fVar42 * fVar37;
                      fVar37 = fVar44 * fVar37 - fVar43 * fVar38;
                      fVar34 = fVar42 * fVar38 - fVar44 * fVar34;
                      fVar38 = fVar45 * fVar35 - fVar45 * fVar35;
                      param_2[8] = fStack_9c8;
                      param_2[9] = fStack_9c4;
                      param_2[10] = fStack_9c0;
                      param_2[0xb] = fStack_9bc;
                      auVar29._0_4_ = fVar37 + fVar37 + fStack_9d8;
                      auVar29._4_4_ = fVar34 + fVar34 + fStack_9d4;
                      auVar29._8_4_ = fVar46 + fVar46 + fStack_9d0;
                      auVar29._12_4_ = fVar38 + fVar38 + fStack_9cc;
                      *(undefined1 (*) [16])(param_2 + 4) = auVar29;
                      *(short *)(param_2 + 0xd) = (short)piVar20[6];
                      *(undefined2 *)((longlong)param_2 + 0x36) =
                           *(undefined2 *)((longlong)piVar20 + 0x1a);
                      *(undefined2 *)(param_2 + 0xe) = 0xffff;
                      if (param_5 != (code *)0x0) {
                        iVar15 = (*param_5)(param_2,local_ab0);
                        if (iVar15 == 1) goto LAB_142caf624;
                        uVar23 = uStack_ac6;
                        if (iVar15 != 2) goto LAB_142caf5ed;
                      }
                      fStack_a48 = fStack_9c8;
                      fStack_a44 = fStack_9c4;
                      fStack_a40 = fStack_9c0;
                      fStack_a3c = fStack_9bc;
                      auVar50._4_4_ = fVar55;
                      auVar50._0_4_ = fVar53;
                      auVar50._8_4_ = fVar57;
                      auVar50._12_4_ = fVar59;
                      auVar52._4_4_ = fVar55;
                      auVar52._0_4_ = fVar53;
                      auVar52._8_4_ = fVar57;
                      auVar52._12_4_ = fVar59;
                      fVar34 = fStack_9c8 * fVar54 + fVar53;
                      fVar37 = fStack_9c4 * fVar56 + fVar55;
                      fVar38 = fStack_9c0 * fVar58 + fVar57;
                      fVar35 = fStack_9bc * fVar60 + fVar59;
                      auVar8._4_4_ = fVar37;
                      auVar8._0_4_ = fVar34;
                      auVar8._8_4_ = fVar38;
                      auVar8._12_4_ = fVar35;
                      auVar49 = minps(auVar50,auVar8);
                      auVar9._4_4_ = fVar37;
                      auVar9._0_4_ = fVar34;
                      auVar9._8_4_ = fVar38;
                      auVar9._12_4_ = fVar35;
                      auVar33 = maxps(auVar52,auVar9);
                      uVar23 = uStack_ac6;
                    }
                  }
LAB_142caf5ed:
                  iVar13 = iVar13 + 1;
                  piVar20 = piVar20 + 8;
                } while (iVar13 < (int)(uint)bVar4);
              }
              uVar16 = 0;
              uVar24 = (ulonglong)(uint)fStack_ac0;
              uVar22 = (ulonglong)(uint)fStack_ac4;
              uVar18 = uStack_aa8;
            }
          }
        }
      }
      lVar25 = lVar21;
    } while (0 < (int)uVar18);
LAB_142caf624:
    param_2[0xf] = fStack_ac4;
    param_2[0x10] = fStack_ac0;
    if (pauStack_508 != (undefined1 (*) [16])auStack_908) {
      func_0x000142cadf00();
    }
  }
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_f8 ^ (ulonglong)auStack_af8);
}

