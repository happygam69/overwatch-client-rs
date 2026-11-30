
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cf81d0(longlong *param_1)

{
  float *pfVar1;
  uint *puVar2;
  float *pfVar3;
  undefined8 *puVar4;
  undefined8 *puVar5;
  float *pfVar6;
  uint *puVar7;
  float *pfVar8;
  char cVar9;
  longlong lVar10;
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
  float fVar13;
  float fVar14;
  uint uVar15;
  uint uVar16;
  uint uVar17;
  uint uVar18;
  uint uVar19;
  uint uVar20;
  uint uVar21;
  undefined8 uVar22;
  undefined8 uVar23;
  undefined8 uVar24;
  int iVar25;
  longlong lVar26;
  longlong lVar27;
  ulonglong uVar28;
  ulonglong uVar29;
  ulonglong uVar30;
  ulonglong uVar31;
  uint uVar32;
  longlong lVar33;
  ulonglong uVar34;
  float fVar35;
  float fVar47;
  undefined1 auVar36 [16];
  undefined1 auVar37 [16];
  undefined1 auVar38 [16];
  undefined1 auVar39 [16];
  undefined1 auVar40 [16];
  undefined1 auVar41 [16];
  undefined1 auVar42 [16];
  undefined1 auVar43 [16];
  undefined1 auVar44 [16];
  undefined1 auVar45 [16];
  undefined1 auVar46 [16];
  float fVar48;
  float fVar49;
  float fVar50;
  float fVar51;
  float fVar53;
  float fVar54;
  float fVar55;
  float fVar56;
  undefined1 auVar52 [16];
  float fVar57;
  float fVar58;
  float fVar59;
  float fVar60;
  float fVar62;
  float fVar63;
  undefined1 auVar61 [16];
  float fVar64;
  float fVar65;
  float fVar66;
  float fVar67;
  float fVar68;
  float fVar69;
  float fVar70;
  float fVar71;
  float fVar72;
  float fVar73;
  float fVar74;
  float fVar75;
  float fVar76;
  float fVar77;
  float fVar78;
  float fVar79;
  float fVar80;
  float fVar81;
  undefined1 auStack_1d8 [32];
  float fStack_1b8;
  float fStack_1b4;
  float fStack_1b0;
  float fStack_1ac;
  undefined8 uStack_1a8;
  undefined8 uStack_1a0;
  undefined1 auStack_198 [8];
  undefined1 auStack_190 [8];
  undefined1 auStack_188 [16];
  undefined1 auStack_178 [16];
  float fStack_168;
  float fStack_164;
  float fStack_160;
  float fStack_15c;
  float fStack_158;
  float fStack_154;
  float fStack_150;
  float fStack_14c;
  float fStack_148;
  float fStack_144;
  float fStack_140;
  float fStack_13c;
  longlong lStack_138;
  longlong lStack_130;
  longlong lStack_128;
  longlong lStack_120;
  longlong lStack_118;
  longlong lStack_110;
  undefined4 uStack_108;
  undefined4 uStack_104;
  undefined4 uStack_100;
  undefined4 uStack_fc;
  longlong lStack_f8;
  longlong lStack_f0;
  longlong lStack_e8;
  ulonglong local_d8;
  
  local_d8 = _DAT_143ac5f40 ^ (ulonglong)auStack_1d8;
  FUN_142cfd1c0(auStack_198);
  lVar26 = *param_1;
  uVar29 = 0;
  fVar13 = *(float *)(param_1 + 10);
  fVar51 = *(float *)((longlong)param_1 + 0x54);
  fVar50 = *(float *)(param_1 + 0xb);
  fVar14 = *(float *)((longlong)param_1 + 0x5c);
  fVar72 = *(float *)(lVar26 + 0x1a0);
  fVar74 = *(float *)(lVar26 + 0x1a4);
  uStack_1a8 = *(undefined8 *)(lVar26 + 0x1a0);
  fVar76 = *(float *)(lVar26 + 0x1a8);
  fVar77 = *(float *)(lVar26 + 0x1ac);
  uStack_1a0 = *(undefined8 *)(lVar26 + 0x1a8);
  lVar10 = *(longlong *)(lVar26 + 0x288);
  lVar26 = *(longlong *)(lVar26 + 0x390);
  uVar28 = uVar29;
  uVar30 = uVar29;
  uVar31 = uVar29;
  uVar34 = uVar29;
  if (0 < (int)param_1[0x18]) {
    do {
      lVar33 = param_1[0x15];
      lVar27 = (longlong)*(int *)(uVar34 + param_1[0x12]) * 0x1c0;
      pfVar3 = (float *)(lVar27 + 0x60 + lVar10);
      fStack_168 = *pfVar3;
      fStack_164 = pfVar3[1];
      fStack_160 = pfVar3[2];
      fStack_15c = pfVar3[3];
      puVar4 = (undefined8 *)(lVar27 + 0x50 + lVar10);
      uVar22 = *puVar4;
      uVar23 = puVar4[1];
      *(undefined8 *)(uVar30 + lVar33) = uVar22;
      ((undefined8 *)(uVar30 + lVar33))[1] = uVar23;
      pfVar3 = (float *)(uVar30 + 0x10 + param_1[0x15]);
      *pfVar3 = fStack_168;
      pfVar3[1] = fStack_164;
      pfVar3[2] = fStack_160;
      pfVar3[3] = fStack_15c;
      cVar9 = *(char *)(lVar27 + 0x1ac + lVar10);
      if (cVar9 == '\x02') {
        lVar33 = param_1[0x16];
        *(undefined8 *)(uVar30 + lVar33) = 0;
        ((undefined8 *)(uVar30 + lVar33))[1] = 0;
        puVar4 = (undefined8 *)(uVar30 + 0x10 + param_1[0x16]);
        *puVar4 = 0;
        puVar4[1] = 0;
        lVar33 = param_1[0x17];
        *(undefined8 *)(uVar28 + lVar33) = 0;
        ((undefined8 *)(uVar28 + lVar33))[1] = 0;
        puVar4 = (undefined8 *)(uVar28 + 0x10 + lVar33);
        *puVar4 = 0;
        puVar4[1] = 0;
        puVar4 = (undefined8 *)(uVar28 + 0x20 + lVar33);
        *puVar4 = 0;
        puVar4[1] = 0;
        puVar4 = (undefined8 *)(uVar28 + 0x30 + lVar33);
        *puVar4 = 0;
        puVar4[1] = 0;
      }
      else if (cVar9 == '\x01') {
        lVar33 = param_1[0x16];
        puVar4 = (undefined8 *)(lVar27 + 0x30 + lVar10);
        uVar24 = puVar4[1];
        *(undefined8 *)(uVar30 + lVar33) = *puVar4;
        ((undefined8 *)(uVar30 + lVar33))[1] = uVar24;
        puVar4 = (undefined8 *)(lVar27 + 0x40 + lVar10);
        uVar24 = puVar4[1];
        puVar5 = (undefined8 *)(uVar30 + 0x10 + param_1[0x16]);
        *puVar5 = *puVar4;
        puVar5[1] = uVar24;
        lVar33 = param_1[0x17];
        *(undefined8 *)(uVar28 + lVar33) = 0;
        ((undefined8 *)(uVar28 + lVar33))[1] = 0;
        puVar4 = (undefined8 *)(uVar28 + 0x10 + lVar33);
        *puVar4 = 0;
        puVar4[1] = 0;
        puVar4 = (undefined8 *)(uVar28 + 0x20 + lVar33);
        *puVar4 = 0;
        puVar4[1] = 0;
        puVar4 = (undefined8 *)(uVar28 + 0x30 + lVar33);
        *puVar4 = 0;
        puVar4[1] = 0;
        puVar4 = (undefined8 *)(lVar27 + 0x80 + lVar10);
        *puVar4 = uVar22;
        puVar4[1] = uVar23;
        pfVar3 = (float *)(lVar27 + 0x90 + lVar10);
        *pfVar3 = fStack_168;
        pfVar3[1] = fStack_164;
        pfVar3[2] = fStack_160;
        pfVar3[3] = fStack_15c;
      }
      else {
        pfVar3 = (float *)(lVar27 + 0xf0 + lVar10);
        fVar60 = *pfVar3;
        fVar62 = pfVar3[1];
        fVar63 = pfVar3[2];
        fVar47 = fStack_164 + fStack_164;
        fVar70 = fStack_160 + fStack_160;
        fVar54 = (fStack_168 + fStack_168) * fStack_15c;
        fVar48 = (fStack_168 + fStack_168) * fStack_168;
        fVar57 = (1.0 - fVar47 * fStack_164) - fVar70 * fStack_160;
        fVar58 = (1.0 - fVar48) - fVar70 * fStack_160;
        fVar59 = (1.0 - fVar48) - fVar47 * fStack_164;
        pfVar3 = (float *)(lVar27 + 0x110 + lVar10);
        fVar48 = *pfVar3;
        fVar49 = pfVar3[1];
        fVar35 = pfVar3[2];
        fVar78 = fVar47 * fStack_15c + fVar70 * fStack_168;
        fVar79 = fVar70 * fStack_15c + fVar47 * fStack_168;
        fVar80 = fVar54 + fVar70 * fStack_164;
        fVar67 = fVar70 * fStack_168 - fVar47 * fStack_15c;
        fVar69 = fVar47 * fStack_168 - fVar70 * fStack_15c;
        fVar54 = fVar70 * fStack_164 - fVar54;
        pfVar3 = (float *)(lVar27 + 0x100 + lVar10);
        fVar47 = *pfVar3;
        fVar70 = pfVar3[1];
        fVar65 = pfVar3[2];
        fVar64 = fVar69 * fVar47 + fVar78 * fVar48 + fVar57 * fVar60;
        fVar66 = fVar69 * fVar70 + fVar78 * fVar49 + fVar57 * fVar62;
        fVar68 = fVar69 * fVar65 + fVar78 * fVar35 + fVar57 * fVar63;
        fVar71 = fVar54 * fVar48 + fVar58 * fVar47 + fVar79 * fVar60;
        fVar73 = fVar54 * fVar49 + fVar58 * fVar70 + fVar79 * fVar62;
        fVar75 = fVar54 * fVar35 + fVar58 * fVar65 + fVar79 * fVar63;
        lVar33 = param_1[0x17];
        fVar53 = fVar68 * fVar54 + fVar66 * fVar58 + fVar64 * fVar79;
        fVar55 = fVar68 * fVar59 + fVar66 * fVar80 + fVar64 * fVar67;
        fVar56 = fVar68 * 0.0 + fVar66 * 0.0 + fVar64 * 0.0;
        pfVar3 = (float *)(uVar28 + lVar33);
        *pfVar3 = fVar68 * fVar78 + fVar66 * fVar69 + fVar64 * fVar57;
        pfVar3[1] = fVar53;
        pfVar3[2] = fVar55;
        pfVar3[3] = fVar56;
        fVar69 = fVar59 * fVar75 + fVar80 * fVar73 + fVar67 * fVar71;
        pfVar3 = (float *)(uVar28 + 0x10 + lVar33);
        *pfVar3 = fVar53;
        pfVar3[1] = fVar54 * fVar75 + fVar58 * fVar73 + fVar79 * fVar71;
        pfVar3[2] = fVar69;
        pfVar3[3] = fVar56;
        pfVar3 = (float *)(uVar28 + 0x20 + lVar33);
        *pfVar3 = fVar55;
        pfVar3[1] = fVar69;
        pfVar3[2] = fVar59 * (fVar59 * fVar35 + fVar80 * fVar65 + fVar67 * fVar63) +
                    fVar80 * (fVar59 * fVar49 + fVar80 * fVar70 + fVar67 * fVar62) +
                    fVar67 * (fVar59 * fVar48 + fVar80 * fVar47 + fVar67 * fVar60);
        pfVar3[3] = fVar56;
        puVar4 = (undefined8 *)(uVar28 + 0x30 + lVar33);
        *puVar4 = 0;
        puVar4[1] = 0;
        pfVar3 = (float *)(lVar27 + 0x140 + lVar10);
        fVar62 = *pfVar3;
        fVar63 = pfVar3[1];
        fVar48 = pfVar3[2];
        lVar33 = param_1[0x17];
        fVar49 = *(float *)(lVar27 + 0x16c + lVar10) * *(float *)(lVar27 + 0x164 + lVar10);
        fVar60 = *(float *)(lVar27 + 0x168 + lVar10);
        pfVar1 = (float *)(uVar28 + 0x10 + lVar33);
        auStack_178 = _DAT_142f84a00;
        pfVar8 = (float *)(lVar27 + 0x130 + lVar10);
        pfVar3 = (float *)(uVar28 + lVar33);
        pfVar6 = (float *)(lVar27 + 0x30 + lVar10);
        fStack_148 = (fVar49 * fVar72 + *pfVar8) * fVar60 * fVar13 + *pfVar6;
        fStack_144 = (fVar49 * fVar74 + pfVar8[1]) * fVar60 * fVar51 + pfVar6[1];
        fStack_140 = (fVar49 * fVar76 + pfVar8[2]) * fVar60 * fVar50 + pfVar6[2];
        fStack_13c = (fVar49 * fVar77 + pfVar8[3]) * fVar60 * fVar14 + pfVar6[3];
        pfVar6 = (float *)(uVar28 + 0x20 + lVar33);
        pfVar8 = (float *)(lVar27 + 0x40 + lVar10);
        fVar60 = (fVar63 * *pfVar1 + fVar62 * *pfVar3 + fVar48 * *pfVar6) * fVar13 + *pfVar8;
        fVar49 = (fVar63 * pfVar1[1] + fVar62 * pfVar3[1] + fVar48 * pfVar6[1]) * fVar51 + pfVar8[1]
        ;
        fVar35 = (fVar63 * pfVar1[2] + fVar62 * pfVar3[2] + fVar48 * pfVar6[2]) * fVar50 + pfVar8[2]
        ;
        fVar62 = (fVar63 * pfVar1[3] + fVar62 * pfVar3[3] + fVar48 * pfVar6[3]) * fVar14 + pfVar8[3]
        ;
        if (*(char *)(lVar27 + 0x1b7 + lVar10) != '\0') {
          pfVar3 = (float *)(lVar27 + 0xb0 + lVar10);
          fVar63 = *pfVar3;
          fVar48 = pfVar3[1];
          fVar47 = pfVar3[2];
          pfVar3 = (float *)(lVar27 + 0xc0 + lVar10);
          fVar70 = *pfVar3;
          fVar65 = pfVar3[1];
          fVar67 = pfVar3[2];
          fVar55 = (fStack_160 * fVar49 - fVar35 * fStack_164) + fStack_15c * fVar60;
          fVar57 = (fStack_168 * fVar35 - fVar60 * fStack_160) + fStack_15c * fVar49;
          fVar58 = (fStack_164 * fVar60 - fVar49 * fStack_168) + fStack_15c * fVar35;
          fVar59 = (fStack_15c * fVar62 - fVar62 * fStack_15c) + fStack_15c * fVar62;
          pfVar3 = (float *)(lVar27 + 0xd0 + lVar10);
          fVar69 = *pfVar3;
          fVar54 = pfVar3[1];
          fVar53 = pfVar3[2];
          fVar56 = fVar55 * fStack_164 - fVar57 * fStack_168;
          fVar57 = fVar57 * fStack_160 - fVar58 * fStack_164;
          fVar55 = fVar58 * fStack_168 - fVar55 * fStack_160;
          fVar81 = fVar59 * fStack_15c - fVar59 * fStack_15c;
          fVar60 = fVar57 + fVar57 + fVar60;
          fVar49 = fVar55 + fVar55 + fVar49;
          fVar35 = fVar56 + fVar56 + fVar35;
          fVar68 = (float)DAT_142f84a00;
          fVar59 = fVar49 * fVar70 + fVar60 * fVar63 + fVar35 * fVar69;
          fVar64 = fVar49 * fVar65 + fVar60 * fVar48 + fVar35 * fVar54;
          fVar66 = fVar49 * fVar67 + fVar60 * fVar47 + fVar35 * fVar53;
          fVar55 = -fVar60;
          fVar56 = -fVar49;
          fVar57 = -fVar35;
          fVar58 = -fVar68;
          fVar78 = (fVar66 * fVar49 - fVar35 * fVar64) * fVar13;
          fVar79 = (fVar59 * fVar35 - fVar60 * fVar66) * fVar51;
          fVar80 = (fVar64 * fVar60 - fVar49 * fVar59) * fVar50;
          fVar73 = ((fVar48 * fVar57 + fVar63 * fVar68 + fVar47 * fVar49) - fVar68) * fVar13 +
                   fVar63;
          fVar75 = ((fVar48 * fVar58 + fVar63 * fVar35 + fVar47 * fVar55) - fVar66) * fVar51 +
                   fVar48;
          fVar47 = ((fVar48 * fVar60 + fVar63 * fVar56 + fVar47 * fVar58) - -fVar64) * fVar50 +
                   fVar47;
          fVar66 = ((fVar65 * fVar57 + fVar70 * fVar68 + fVar67 * fVar49) - -fVar66) * fVar13 +
                   fVar70;
          fVar71 = ((fVar65 * fVar58 + fVar70 * fVar35 + fVar67 * fVar55) - -fVar68) * fVar51 +
                   fVar65;
          fVar67 = ((fVar65 * fVar60 + fVar70 * fVar56 + fVar67 * fVar58) - fVar59) * fVar50 +
                   fVar67;
          fVar57 = ((fVar54 * fVar57 + fVar69 * fVar68 + fVar53 * fVar49) - fVar64) * fVar13 +
                   fVar69;
          fVar55 = ((fVar54 * fVar58 + fVar69 * fVar35 + fVar53 * fVar55) - -fVar59) * fVar51 +
                   fVar54;
          fVar53 = ((fVar54 * fVar60 + fVar69 * fVar56 + fVar53 * fVar58) - -fVar68) * fVar50 +
                   fVar53;
          fVar65 = fVar71 * fVar53 - fVar67 * fVar55;
          fVar69 = fVar67 * fVar57 - fVar66 * fVar53;
          fVar54 = fVar66 * fVar55 - fVar71 * fVar57;
          fVar63 = fVar65 * fVar73;
          fVar48 = fVar69 * fVar75;
          fVar70 = fVar54 * fVar47;
          auVar52._0_4_ = fVar48 + fVar63 + fVar70;
          auVar52._4_4_ = fVar48 + fVar63 + fVar70;
          auVar52._8_4_ = fVar48 + fVar63 + fVar70;
          auVar52._12_4_ = fVar48 + fVar63 + fVar70;
          auVar36 = divps(_DAT_142fa62f0,auVar52);
          fVar60 = fVar60 - (fVar69 * fVar79 + fVar65 * fVar78 + fVar54 * fVar80) *
                            (float)(auVar36._0_4_ & -(uint)(1.17549435e-35 < ABS(auVar52._0_4_)) |
                                   ~-(uint)(1.17549435e-35 < ABS(auVar52._0_4_)) & (uint)fVar68);
          fVar49 = fVar49 - ((fVar80 * fVar57 - fVar78 * fVar53) * fVar75 +
                             (fVar79 * fVar53 - fVar80 * fVar55) * fVar73 +
                            (fVar78 * fVar55 - fVar79 * fVar57) * fVar47) *
                            (float)(auVar36._4_4_ & -(uint)(1.17549435e-35 < ABS(auVar52._4_4_)) |
                                   ~-(uint)(1.17549435e-35 < ABS(auVar52._4_4_)) &
                                   DAT_142f84a00._4_4_);
          fVar35 = fVar35 - ((fVar78 * fVar67 - fVar80 * fVar66) * fVar75 +
                             (fVar80 * fVar71 - fVar79 * fVar67) * fVar73 +
                            (fVar79 * fVar66 - fVar78 * fVar71) * fVar47) *
                            (float)(auVar36._8_4_ & -(uint)(1.17549435e-35 < ABS(auVar52._8_4_)) |
                                   ~-(uint)(1.17549435e-35 < ABS(auVar52._8_4_)) &
                                   DAT_142f84a00._8_4_);
          fVar62 = (fVar81 + fVar81 + fVar62) -
                   (float)(auVar36._12_4_ & -(uint)(1.17549435e-35 < ABS(auVar52._12_4_)) |
                          ~-(uint)(1.17549435e-35 < ABS(auVar52._12_4_)) & DAT_142f84a00._12_4_) *
                   0.0;
          fVar63 = (fVar35 * fStack_164 - fVar49 * fStack_160) + fStack_15c * fVar60;
          fVar48 = (fVar60 * fStack_160 - fVar35 * fStack_168) + fStack_15c * fVar49;
          fVar47 = (fVar49 * fStack_168 - fVar60 * fStack_164) + fStack_15c * fVar35;
          fVar70 = (fVar62 * fStack_15c - fVar62 * fStack_15c) + fStack_15c * fVar62;
          fVar65 = fVar48 * fStack_168 - fVar63 * fStack_164;
          fVar48 = fVar47 * fStack_164 - fVar48 * fStack_160;
          fVar63 = fVar63 * fStack_160 - fVar47 * fStack_168;
          fVar47 = fVar70 * fStack_15c - fVar70 * fStack_15c;
          fVar60 = fVar48 + fVar48 + fVar60;
          fVar49 = fVar63 + fVar63 + fVar49;
          fVar35 = fVar65 + fVar65 + fVar35;
          fVar62 = fVar47 + fVar47 + fVar62;
        }
        if (*(char *)((longlong)param_1 + 0x8a) != '\0') {
          *(undefined1 (*) [16])(lVar27 + 0x130 + lVar10) = _DAT_142f84a00;
          puVar4 = (undefined8 *)(lVar27 + 0x140 + lVar10);
          *puVar4 = 0;
          puVar4[1] = 0;
        }
        fVar63 = *(float *)(lVar27 + 0x174 + lVar10);
        auVar36._0_4_ = (float)DAT_14306ad20 - fVar63 * fVar13;
        auVar36._4_4_ = DAT_14306ad20._4_4_ - fVar63 * fVar51;
        auVar36._8_4_ = DAT_14306ad20._8_4_ - fVar63 * fVar50;
        auVar36._12_4_ = DAT_14306ad20._12_4_ - fVar63 * fVar14;
        fVar63 = *(float *)(lVar27 + 0x170 + lVar10);
        auVar36 = minps(auVar36,_DAT_14306ad20);
        auVar52 = maxps(_DAT_142f84a00,auVar36);
        auVar61._0_4_ = (float)DAT_14306ad20 - fVar63 * fVar13;
        auVar61._4_4_ = DAT_14306ad20._4_4_ - fVar63 * fVar51;
        auVar61._8_4_ = DAT_14306ad20._8_4_ - fVar63 * fVar50;
        auVar61._12_4_ = DAT_14306ad20._12_4_ - fVar63 * fVar14;
        auVar36 = minps(auVar61,_DAT_14306ad20);
        auVar36 = maxps(_DAT_142f84a00,auVar36);
        pfVar3 = (float *)(uVar30 + param_1[0x16]);
        *pfVar3 = auVar36._0_4_ * fStack_148;
        pfVar3[1] = auVar36._4_4_ * fStack_144;
        pfVar3[2] = auVar36._8_4_ * fStack_140;
        pfVar3[3] = auVar36._12_4_ * fStack_13c;
        pfVar3 = (float *)(uVar30 + 0x10 + param_1[0x16]);
        *pfVar3 = auVar52._0_4_ * fVar60;
        pfVar3[1] = auVar52._4_4_ * fVar49;
        pfVar3[2] = auVar52._8_4_ * fVar35;
        pfVar3[3] = auVar52._12_4_ * fVar62;
        puVar4 = (undefined8 *)(lVar27 + 0x50 + lVar10);
        uVar22 = *puVar4;
        uVar23 = puVar4[1];
        puVar4 = (undefined8 *)(lVar27 + 0xa0 + lVar10);
        *puVar4 = 0;
        puVar4[1] = 0;
        puVar4 = (undefined8 *)(lVar27 + 0x60 + lVar10);
        uVar24 = puVar4[1];
        puVar5 = (undefined8 *)(lVar27 + 0x90 + lVar10);
        *puVar5 = *puVar4;
        puVar5[1] = uVar24;
        puVar4 = (undefined8 *)(lVar27 + 0x80 + lVar10);
        *puVar4 = uVar22;
        puVar4[1] = uVar23;
        fStack_158 = fStack_15c;
        fStack_154 = fStack_15c;
        fStack_150 = fStack_15c;
        fStack_14c = fStack_15c;
      }
      uVar32 = (int)uVar31 + 1;
      uVar28 = uVar28 + 0x40;
      uVar30 = uVar30 + 0x20;
      uVar31 = (ulonglong)uVar32;
      uVar34 = uVar34 + 4;
    } while ((int)uVar32 < (int)param_1[0x18]);
  }
  lStack_f8 = param_1[0x15];
  lStack_138 = param_1[10];
  lStack_130 = param_1[0xb];
  lStack_128 = param_1[0xc];
  lStack_120 = param_1[0xd];
  lStack_f0 = param_1[0x16];
  lStack_118 = param_1[0xe];
  lStack_110 = param_1[0xf];
  lStack_e8 = param_1[0x17];
  uStack_108 = (undefined4)param_1[0x10];
  uStack_104 = *(undefined4 *)((longlong)param_1 + 0x84);
  uStack_100 = (undefined4)param_1[0x11];
  uStack_fc = *(undefined4 *)((longlong)param_1 + 0x8c);
  uVar28 = uVar29;
  uVar30 = uVar29;
  fStack_1b8 = fVar13;
  fStack_1b4 = fVar51;
  fStack_1b0 = fVar50;
  fStack_1ac = fVar14;
  if (0 < *(int *)((longlong)param_1 + 0xc4)) {
    do {
      ConstraintDispatch((longlong)*(int *)(param_1[0x14] + uVar30) * 0xe0 + lVar26,*param_1,
                         &lStack_138);
      uVar32 = (int)uVar28 + 1;
      uVar28 = (ulonglong)uVar32;
      uVar30 = uVar30 + 4;
    } while ((int)uVar32 < *(int *)((longlong)param_1 + 0xc4));
  }
  FUN_142d1a220(param_1 + 1,&lStack_138);
  FUN_142cfd1c0(auStack_190);
  uVar28 = uVar29;
  if (0 < (int)param_1[0x10]) {
    do {
      uVar30 = uVar29;
      uVar31 = uVar29;
      if (0 < *(int *)((longlong)param_1 + 0xc4)) {
        do {
          func_0x000142cd9ff0((longlong)*(int *)(param_1[0x14] + uVar30) * 0xe0 + lVar26,*param_1,
                              &lStack_138);
          uVar32 = (int)uVar31 + 1;
          uVar30 = uVar30 + 4;
          uVar31 = (ulonglong)uVar32;
        } while ((int)uVar32 < *(int *)((longlong)param_1 + 0xc4));
      }
      FUN_142d1bec0(param_1 + 1,&lStack_138);
      uVar32 = (int)uVar28 + 1;
      uVar28 = (ulonglong)uVar32;
    } while ((int)uVar32 < (int)param_1[0x10]);
  }
  FUN_142d1c690(param_1 + 1);
  auVar52 = _DAT_1435ed080;
  auVar36 = _DAT_142f84b70;
  uVar28 = uVar29;
  uVar30 = uVar29;
  uVar31 = uVar29;
  if (0 < (int)param_1[0x18]) {
    do {
      lVar33 = (longlong)*(int *)(param_1[0x12] + uVar31) * 0x1c0;
      if (*(char *)(lVar33 + 0x1ac + lVar10) != '\x02') {
        lVar27 = param_1[0x16];
        pfVar3 = (float *)(uVar28 + lVar27);
        fVar72 = *pfVar3;
        fVar74 = pfVar3[1];
        fVar76 = pfVar3[2];
        fVar77 = pfVar3[3];
        pfVar3 = (float *)(uVar28 + 0x10 + lVar27);
        auVar40._4_4_ = -(uint)((float)((uint)fVar74 & 0x7f800000) == INFINITY);
        auVar40._0_4_ = -(uint)((float)((uint)fVar72 & 0x7f800000) == INFINITY);
        auVar40._8_4_ = -(uint)((float)((uint)fVar76 & 0x7f800000) == INFINITY);
        auVar40._12_4_ = -(uint)((float)((uint)fVar77 & 0x7f800000) == INFINITY);
        uVar32 = movmskps((int)lVar27,auVar40);
        if (((uVar32 & 7) != 0) ||
           (auVar37._4_4_ = -(uint)((float)((uint)pfVar3[1] & 0x7f800000) == INFINITY),
           auVar37._0_4_ = -(uint)((float)((uint)*pfVar3 & 0x7f800000) == INFINITY),
           auVar37._8_4_ = -(uint)((float)((uint)pfVar3[2] & 0x7f800000) == INFINITY),
           auVar37._12_4_ = -(uint)((float)((uint)pfVar3[3] & 0x7f800000) == INFINITY),
           uVar32 = movmskps(uVar32,auVar37), fVar60 = *pfVar3, fVar62 = pfVar3[1],
           fVar63 = pfVar3[2], fVar48 = pfVar3[3], (uVar32 & 7) != 0)) {
          fVar72 = 0.0;
          fVar74 = 0.0;
          fVar76 = 0.0;
          fVar77 = 0.0;
          fVar60 = fVar72;
          fVar62 = fVar74;
          fVar63 = fVar76;
          fVar48 = fVar77;
        }
        fVar49 = fVar72 * fVar13 * fVar72 * fVar13 + fVar74 * fVar51 * fVar74 * fVar51 +
                 fVar76 * fVar50 * fVar76 * fVar50;
        auVar38._4_4_ = -(uint)(16.0 < fVar49);
        auVar38._0_4_ = -(uint)(16.0 < fVar49);
        auVar38._8_4_ = -(uint)(16.0 < fVar49);
        auVar38._12_4_ = -(uint)(16.0 < fVar49);
        iVar25 = movmskps(uVar32,auVar38);
        auVar61 = _DAT_14306ad20;
        if (iVar25 == 0xf) {
          fVar49 = SQRT(fVar49);
          auVar11._4_4_ = fVar49;
          auVar11._0_4_ = fVar49;
          auVar11._8_4_ = fVar49;
          auVar11._12_4_ = fVar49;
          auVar61 = divps(auVar36,auVar11);
        }
        if (*(char *)(lVar33 + 0x1b5 + lVar10) == '\0') {
          fVar49 = fVar60 * fVar13 * fVar60 * fVar13 + fVar62 * fVar51 * fVar62 * fVar51 +
                   fVar63 * fVar50 * fVar63 * fVar50;
          auVar39._4_4_ = -(uint)(0.6168503 < fVar49);
          auVar39._0_4_ = -(uint)(0.6168503 < fVar49);
          auVar39._8_4_ = -(uint)(0.6168503 < fVar49);
          auVar39._12_4_ = -(uint)(0.6168503 < fVar49);
          iVar25 = movmskps(iVar25,auVar39);
          if (iVar25 == 0xf) {
            fVar49 = SQRT(fVar49);
            auVar12._4_4_ = fVar49;
            auVar12._0_4_ = fVar49;
            auVar12._8_4_ = fVar49;
            auVar12._12_4_ = fVar49;
            auVar40 = divps(auVar52,auVar12);
            auVar61 = minps(auVar61,auVar40);
          }
        }
        fVar60 = auVar61._0_4_ * fVar60;
        fVar62 = auVar61._4_4_ * fVar62;
        fVar63 = auVar61._8_4_ * fVar63;
        fVar72 = auVar61._0_4_ * fVar72;
        fVar74 = auVar61._4_4_ * fVar74;
        fVar76 = auVar61._8_4_ * fVar76;
        fVar77 = auVar61._12_4_ * fVar77;
        pfVar3 = (float *)(param_1[0x15] + uVar28);
        fVar49 = pfVar3[1];
        fVar35 = pfVar3[2];
        fVar47 = pfVar3[3];
        pfVar1 = (float *)(param_1[0x15] + uVar28);
        *pfVar1 = fVar72 * fVar13 + *pfVar3;
        pfVar1[1] = fVar74 * fVar51 + fVar49;
        pfVar1[2] = fVar76 * fVar50 + fVar35;
        pfVar1[3] = fVar77 * fVar14 + fVar47;
        pfVar3 = (float *)(param_1[0x15] + 0x10 + uVar28);
        fVar49 = *pfVar3;
        fVar35 = pfVar3[1];
        fVar47 = pfVar3[2];
        fVar70 = pfVar3[3];
        fVar65 = (fVar62 * fVar47 + fVar60 * fVar70 + fVar63 * -fVar35) * fVar13 * 0.5 + fVar49;
        fVar67 = (fVar62 * fVar70 + fVar60 * -fVar47 + fVar63 * fVar49) * fVar51 * 0.5 + fVar35;
        fVar69 = (fVar62 * -fVar49 + fVar60 * fVar35 + fVar63 * fVar70) * fVar50 * 0.5 + fVar47;
        fVar70 = (fVar62 * -fVar35 + fVar60 * -fVar49 + fVar63 * -fVar47) * fVar14 * 0.5 + fVar70;
        fVar49 = fVar70 * fVar70 + fVar69 * fVar69 + fVar67 * fVar67 + fVar65 * fVar65;
        if (1.17549435e-35 < fVar49) {
          fVar49 = 1.0 / SQRT(fVar49);
          pfVar3 = (float *)(param_1[0x15] + 0x10 + uVar28);
          *pfVar3 = fVar49 * fVar65;
          pfVar3[1] = fVar49 * fVar67;
          pfVar3[2] = fVar49 * fVar69;
          pfVar3[3] = fVar49 * fVar70;
        }
        pfVar3 = (float *)(uVar28 + param_1[0x16]);
        *pfVar3 = fVar72;
        pfVar3[1] = fVar74;
        pfVar3[2] = fVar76;
        pfVar3[3] = fVar77;
        pfVar3 = (float *)(uVar28 + 0x10 + param_1[0x16]);
        *pfVar3 = fVar60;
        pfVar3[1] = fVar62;
        pfVar3[2] = fVar63;
        pfVar3[3] = auVar61._12_4_ * fVar48;
      }
      uVar32 = (int)uVar30 + 1;
      uVar28 = uVar28 + 0x20;
      uVar30 = (ulonglong)uVar32;
      uVar31 = uVar31 + 4;
    } while ((int)uVar32 < (int)param_1[0x18]);
  }
  FUN_142cfd1c0(auStack_188);
  uVar28 = uVar29;
  if (0 < *(int *)((longlong)param_1 + 0x84)) {
    do {
      uVar30 = uVar29;
      uVar31 = uVar29;
      if (0 < *(int *)((longlong)param_1 + 0xc4)) {
        do {
          func_0x000142cd9ef0((longlong)*(int *)(param_1[0x14] + uVar30) * 0xe0 + lVar26,*param_1,
                              &lStack_138);
          uVar32 = (int)uVar31 + 1;
          uVar30 = uVar30 + 4;
          uVar31 = (ulonglong)uVar32;
        } while ((int)uVar32 < *(int *)((longlong)param_1 + 0xc4));
      }
      uStack_1a8 = 0x3e4ccccd3e4ccccd;
      uStack_1a0 = 0x3e4ccccd3e4ccccd;
      FUN_142d1b8e0(param_1 + 1,&lStack_138,&uStack_1a8);
      uVar32 = (int)uVar28 + 1;
      uVar28 = (ulonglong)uVar32;
    } while ((int)uVar32 < *(int *)((longlong)param_1 + 0x84));
  }
  iVar25 = (int)param_1[0x18];
  uVar28 = uVar29;
  uVar30 = uVar29;
  uVar31 = uVar29;
  if (0 < iVar25) {
    do {
      lVar26 = (longlong)*(int *)(param_1[0x12] + uVar31) * 0x1c0 + lVar10;
      if (*(char *)(lVar26 + 0x1ac) != '\x02') {
        pfVar3 = (float *)(param_1[0x15] + uVar30);
        fVar51 = *pfVar3;
        fVar50 = pfVar3[1];
        fVar14 = pfVar3[2];
        fVar72 = pfVar3[3];
        auVar41._4_4_ = -(uint)((float)((uint)fVar50 & 0x7f800000) == INFINITY);
        auVar41._0_4_ = -(uint)((float)((uint)fVar51 & 0x7f800000) == INFINITY);
        auVar41._8_4_ = -(uint)((float)((uint)fVar14 & 0x7f800000) == INFINITY);
        auVar41._12_4_ = -(uint)((float)((uint)fVar72 & 0x7f800000) == INFINITY);
        uVar32 = movmskps((int)param_1[0x12],auVar41);
        if ((uVar32 & 7) == 0) {
          pfVar3 = (float *)(param_1[0x15] + 0x10 + uVar30);
          fVar74 = *pfVar3;
          fVar76 = pfVar3[1];
          fVar77 = pfVar3[2];
          fVar60 = pfVar3[3];
          auVar42._4_4_ = -(uint)((float)((uint)fVar76 & 0x7f800000) == INFINITY);
          auVar42._0_4_ = -(uint)((float)((uint)fVar74 & 0x7f800000) == INFINITY);
          auVar42._8_4_ = -(uint)((float)((uint)fVar77 & 0x7f800000) == INFINITY);
          auVar42._12_4_ = -(uint)((float)((uint)fVar60 & 0x7f800000) == INFINITY);
          uVar32 = movmskps(uVar32,auVar42);
          if (uVar32 == 0) {
            fVar62 = *(float *)(lVar26 + 0x70);
            fVar63 = *(float *)(lVar26 + 0x74);
            fVar48 = *(float *)(lVar26 + 0x78);
            fVar49 = *(float *)(lVar26 + 0x7c);
            *(float *)(lVar26 + 0x50) = fVar51;
            *(float *)(lVar26 + 0x54) = fVar50;
            *(float *)(lVar26 + 0x58) = fVar14;
            *(float *)(lVar26 + 0x5c) = fVar72;
            *(float *)(lVar26 + 0x60) = fVar74;
            *(float *)(lVar26 + 100) = fVar76;
            *(float *)(lVar26 + 0x68) = fVar77;
            *(float *)(lVar26 + 0x6c) = fVar60;
            *(float *)(lVar26 + 0x20) = fVar74;
            *(float *)(lVar26 + 0x24) = fVar76;
            *(float *)(lVar26 + 0x28) = fVar77;
            *(float *)(lVar26 + 0x2c) = fVar60;
            fVar35 = fVar60 * fVar62 + (fVar48 * fVar76 - fVar77 * fVar63);
            fVar47 = fVar60 * fVar63 + (fVar62 * fVar77 - fVar74 * fVar48);
            fVar70 = fVar60 * fVar48 + (fVar63 * fVar74 - fVar76 * fVar62);
            fVar65 = fVar60 * fVar49 + (fVar49 * fVar60 - fVar60 * fVar49);
            fVar67 = fVar47 * fVar74 - fVar35 * fVar76;
            fVar76 = fVar70 * fVar76 - fVar47 * fVar77;
            fVar74 = fVar35 * fVar77 - fVar70 * fVar74;
            fVar77 = fVar65 * fVar60 - fVar65 * fVar60;
            *(float *)(lVar26 + 0x10) = fVar51 - (fVar76 + fVar76 + fVar62);
            *(float *)(lVar26 + 0x14) = fVar50 - (fVar74 + fVar74 + fVar63);
            *(float *)(lVar26 + 0x18) = fVar14 - (fVar67 + fVar67 + fVar48);
            *(float *)(lVar26 + 0x1c) = fVar72 - (fVar77 + fVar77 + fVar49);
          }
        }
        puVar2 = (uint *)(uVar30 + param_1[0x16]);
        uVar15 = puVar2[1];
        uVar16 = puVar2[2];
        uVar17 = puVar2[3];
        auVar43._4_4_ = -(uint)((float)(uVar15 & 0x7f800000) == INFINITY);
        auVar43._0_4_ = -(uint)((float)(*puVar2 & 0x7f800000) == INFINITY);
        auVar43._8_4_ = -(uint)((float)(uVar16 & 0x7f800000) == INFINITY);
        auVar43._12_4_ = -(uint)((float)(uVar17 & 0x7f800000) == INFINITY);
        uVar32 = movmskps(uVar32,auVar43);
        if ((uVar32 & 7) == 0) {
          puVar7 = (uint *)(uVar30 + 0x10 + param_1[0x16]);
          uVar18 = *puVar7;
          uVar19 = puVar7[1];
          uVar20 = puVar7[2];
          uVar21 = puVar7[3];
          auVar44._4_4_ = -(uint)((float)(uVar19 & 0x7f800000) == INFINITY);
          auVar44._0_4_ = -(uint)((float)(uVar18 & 0x7f800000) == INFINITY);
          auVar44._8_4_ = -(uint)((float)(uVar20 & 0x7f800000) == INFINITY);
          auVar44._12_4_ = -(uint)((float)(uVar21 & 0x7f800000) == INFINITY);
          uVar32 = movmskps(uVar32,auVar44);
          if ((uVar32 & 7) == 0) {
            *(uint *)(lVar26 + 0x30) = *puVar2;
            *(uint *)(lVar26 + 0x34) = uVar15;
            *(uint *)(lVar26 + 0x38) = uVar16;
            *(uint *)(lVar26 + 0x3c) = uVar17;
            *(uint *)(lVar26 + 0x40) = uVar18;
            *(uint *)(lVar26 + 0x44) = uVar19;
            *(uint *)(lVar26 + 0x48) = uVar20;
            *(uint *)(lVar26 + 0x4c) = uVar21;
          }
        }
        FUN_142cb30f0(lVar26,*param_1);
      }
      iVar25 = (int)param_1[0x18];
      uVar32 = (int)uVar28 + 1;
      uVar28 = (ulonglong)uVar32;
      uVar30 = uVar30 + 0x20;
      uVar31 = uVar31 + 4;
    } while ((int)uVar32 < iVar25);
  }
  *(undefined1 *)(param_1 + 0x1b) = 1;
  if (*(char *)((longlong)param_1 + 0x89) != '\0') {
    fVar51 = 3.4028235e+38;
    uVar28 = uVar29;
    uVar30 = uVar29;
    if (0 < iVar25) {
      do {
        lVar26 = (longlong)*(int *)(param_1[0x12] + uVar30) * 0x1c0;
        fVar50 = fVar51;
        if (*(char *)(lVar26 + 0x1ac + lVar10) != '\x02') {
          if (*(char *)(lVar26 + 0x1ad + lVar10) != '\0') {
            pfVar3 = (float *)(lVar26 + 0x40 + lVar10);
            fVar50 = *pfVar3 * *pfVar3 + pfVar3[1] * pfVar3[1] + pfVar3[2] * pfVar3[2];
            auVar45._4_4_ = -(uint)(0.007615436 < fVar50);
            auVar45._0_4_ = -(uint)(0.007615436 < fVar50);
            auVar45._8_4_ = -(uint)(0.007615436 < fVar50);
            auVar45._12_4_ = -(uint)(0.007615436 < fVar50);
            iVar25 = movmskps((int)param_1[0x12],auVar45);
            if (iVar25 != 0xf) {
              pfVar3 = (float *)(lVar26 + 0x30 + lVar10);
              fVar50 = *pfVar3 * *pfVar3 + pfVar3[1] * pfVar3[1] + pfVar3[2] * pfVar3[2];
              auVar46._4_4_ = -(uint)(0.0025000002 < fVar50);
              auVar46._0_4_ = -(uint)(0.0025000002 < fVar50);
              auVar46._8_4_ = -(uint)(0.0025000002 < fVar50);
              auVar46._12_4_ = -(uint)(0.0025000002 < fVar50);
              iVar25 = movmskps(iVar25,auVar46);
              if (iVar25 != 0xf) {
                fVar50 = fVar13 + *(float *)(lVar26 + 0x17c + lVar10);
                *(float *)(lVar26 + 0x17c + lVar10) = fVar50;
                if (fVar51 <= fVar50) {
                  fVar50 = fVar51;
                }
                goto LAB_142cf912a;
              }
            }
          }
          *(undefined4 *)(lVar26 + 0x17c + lVar10) = 0;
          fVar50 = 0.0;
        }
LAB_142cf912a:
        fVar51 = fVar50;
        uVar32 = (int)uVar28 + 1;
        uVar28 = (ulonglong)uVar32;
        uVar30 = uVar30 + 4;
      } while ((int)uVar32 < (int)param_1[0x18]);
      if (fVar51 < 0.5) goto LAB_142cf91b0;
      uVar28 = uVar29;
      if (0 < (int)param_1[0x18]) {
        do {
          uVar29 = uVar29 + 4;
          uVar32 = (int)uVar28 + 1;
          lVar26 = (longlong)*(int *)(param_1[0x12] + -4 + uVar29) * 0x1c0;
          puVar4 = (undefined8 *)(lVar26 + 0x30 + lVar10);
          *puVar4 = 0;
          puVar4[1] = 0;
          puVar4 = (undefined8 *)(lVar26 + 0x40 + lVar10);
          *puVar4 = 0;
          puVar4[1] = 0;
          puVar4 = (undefined8 *)(lVar26 + 0x130 + lVar10);
          *puVar4 = 0;
          puVar4[1] = 0;
          puVar4 = (undefined8 *)(lVar26 + 0x140 + lVar10);
          *puVar4 = 0;
          puVar4[1] = 0;
          uVar28 = (ulonglong)uVar32;
        } while ((int)uVar32 < (int)param_1[0x18]);
      }
    }
    *(undefined1 *)(param_1 + 0x1b) = 0;
  }
LAB_142cf91b0:
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_d8 ^ (ulonglong)auStack_1d8);
}

