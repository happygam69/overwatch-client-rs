
// WARNING: Instruction at (ram,0x0001420a1549) overlaps instruction at (ram,0x0001420a1547)
// 
// WARNING: Removing unreachable block (ram,0x0001420a1516)
// WARNING: Removing unreachable block (ram,0x0001420a1522)
// WARNING: Removing unreachable block (ram,0x0001420a1547)
// WARNING: Heritage AFTER dead removal. Example location: s0xfffffffffffff550 : 0x0001420a2098
// WARNING: Globals starting with '_' overlap smaller symbols at the same address
// WARNING: Restarted to delay deadcode elimination for space: stack

void FUN_1420a1300(longlong *param_1,undefined1 (*param_2) [16],uint *param_3,int *param_4,
                  longlong param_5,undefined4 param_6)

{
  float *pfVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  char cVar8;
  longlong lVar9;
  longlong lVar10;
  float *pfVar11;
  int iVar12;
  ulonglong uVar13;
  longlong lVar14;
  undefined2 uVar15;
  short sVar16;
  int iVar17;
  ulonglong uVar18;
  ulonglong uVar19;
  int iVar20;
  longlong lVar21;
  ushort uVar22;
  float fVar27;
  float fVar28;
  undefined1 auVar23 [16];
  undefined1 auVar24 [16];
  undefined1 auVar25 [16];
  undefined1 auVar26 [16];
  float fVar29;
  float fVar30;
  float fVar35;
  float fVar36;
  float fVar37;
  float fVar39;
  float fVar41;
  undefined1 auVar31 [16];
  undefined1 auVar32 [16];
  undefined1 auVar33 [16];
  float fVar38;
  float fVar40;
  float fVar42;
  undefined1 auVar34 [16];
  float fVar43;
  float fVar44;
  float fVar45;
  float fVar48;
  float fVar49;
  float fVar50;
  float fVar51;
  float fVar52;
  float fVar53;
  float fVar54;
  float fVar55;
  float fVar56;
  float fVar57;
  undefined1 auVar46 [16];
  undefined1 auVar47 [16];
  float fVar60;
  undefined1 auVar58 [16];
  undefined1 auVar59 [16];
  float fVar61;
  undefined1 auVar62 [16];
  float fVar63;
  undefined1 auVar64 [16];
  undefined1 auVar65 [16];
  undefined1 auVar66 [16];
  undefined1 auStack_ad8 [32];
  undefined1 uStack_ab8;
  undefined2 uStack_ab6;
  short sStack_ab4;
  float local_ab0;
  uint local_aac;
  ulonglong local_aa8;
  ulonglong uStack_a98;
  longlong local_a90;
  undefined1 local_a88 [8];
  float local_a80;
  float fStack_a7c;
  ulonglong uStack_a78;
  longlong local_a70;
  undefined1 (*local_a68) [16];
  uint *local_a60;
  int *local_a58;
  float local_a48;
  float fStack_a44;
  float fStack_a40;
  float fStack_a3c;
  undefined1 local_a18 [48];
  undefined1 local_9e8 [16];
  undefined1 local_9d8 [16];
  undefined1 local_9c8 [16];
  undefined1 local_9b8 [16];
  float *local_9a8;
  undefined4 local_9a0;
  undefined8 local_998;
  undefined8 uStack_990;
  float local_988;
  float fStack_984;
  float fStack_980;
  float fStack_97c;
  undefined8 local_978;
  undefined8 uStack_970;
  undefined2 local_968;
  undefined1 local_966;
  ushort local_958;
  undefined6 uStack_956;
  undefined2 local_950;
  undefined8 local_948;
  undefined8 uStack_940;
  undefined8 local_938;
  undefined8 uStack_930;
  undefined8 local_928;
  undefined8 uStack_920;
  float local_918;
  undefined4 local_914;
  undefined2 local_910 [2];
  float local_90c [261];
  float local_4f8 [256];
  ulonglong local_f8;
  
  local_f8 = _DAT_143ac5f40 ^ (ulonglong)auStack_ad8;
  *param_3 = 0xffffffff;
  *param_4 = -1;
  local_a90 = param_5;
  local_a68 = param_2;
  local_a60 = param_3;
  local_a58 = param_4;
  auVar32 = _local_a88;
  if ((*(char *)((longlong)param_1 + 0x3c) == '\0') || ((int)param_1[7] == 0)) goto LAB_1420a2436;
  lVar21 = *param_1;
  local_a70 = *(longlong *)(lVar21 + 0x8b0);
  lVar9 = 0x580;
  if ((*(uint *)(lVar21 + 0x420) >> 0x19 & 1) == 0) {
    lVar9 = 0x470;
  }
  uStack_a78 = *(ulonglong *)(lVar9 + lVar21);
  uVar18 = *(longlong *)(lVar21 + 8) + 0x1e2421a4798a328;
  uVar18 = (uVar18 >> 0x22 | uVar18 * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar19 = uVar18 >> 0x2b | uVar18 << 0x15;
  func_0x000142001f80(&uStack_a98,&local_958,&local_ab0,&local_aac);
  uVar18 = *(ulonglong *)(uVar19 + 0x110 + (ulonglong)local_aac * 8);
  uVar13 = CONCAT62(uStack_956,local_958) & uVar18;
  uVar13 = uVar13 - (uVar13 >> 1 & 0x5555555555555555);
  uVar13 = (uVar13 >> 2 & 0x3333333333333333) + (uVar13 & 0x3333333333333333);
  uVar13 = *(ulonglong *)
            (*(longlong *)(uVar19 + 0x80) +
            ((((uVar13 >> 4) + uVar13 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)((ulonglong)local_aac + 0x130 + uVar19)) * 8);
                    // WARNING: Read-only address (ram,0x000142fa62f0) is written
  local_aa8 = ((uVar13 >> 0x38 | uVar13 << 8) + 0x4d79452d486f9431 ^
               *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
              (ulonglong)DAT_1438480f3;
  func_0x000140543440();
                    // WARNING: Read-only address (ram,0x000142fa62f0) is written
  uVar18 = (local_aa8 << 0x2b | local_aa8 >> 0x15) &
           (longlong)-(int)((uStack_a98 & uVar18) >> (local_ab0._0_1_ & 0x3f));
  _local_a88 = *(undefined1 (*) [16])(uVar18 + 0xe0);
  fVar2 = local_a88._0_4_;
  fVar6 = local_a88._12_4_;
  local_a18._0_16_ = *(undefined1 (*) [16])(uVar18 + 0xd0);
  fVar3 = local_a18._0_4_;
  fVar4 = local_a18._4_4_;
  fVar5 = local_a18._8_4_;
  fVar7 = local_a18._12_4_;
  auVar32 = *(undefined1 (*) [16])(uVar18 + 0xf0);
  fVar30 = auVar32._12_4_;
  if (*(longlong *)(uVar18 + 0x298) != 0) {
                    // WARNING: Subroutine does not return
    FUN_141ffab90(uVar18,&local_a48);
  }
  fVar27 = local_a88._4_4_;
  fVar28 = local_a88._8_4_;
  fVar38 = auVar32._8_4_;
  if (((fVar2 < 0.01) || (fVar27 < 0.01)) || (fVar28 < 0.01)) goto LAB_1420a2436;
  fVar40 = *(float *)(param_5 + 0x450);
  fVar42 = *(float *)(param_5 + 0x454);
  fVar60 = *(float *)(param_5 + 0x458);
  fVar61 = *(float *)(param_5 + 0x45c);
  lVar21 = (longlong)*(int *)(param_5 + 0x498);
  fVar36 = auVar32._0_4_;
  fVar43 = fVar40 - fVar36;
  fVar37 = auVar32._4_4_;
  fVar48 = fVar42 - fVar37;
  fVar51 = fVar60 - fVar38;
  fVar54 = fVar61 - fVar30;
  uVar18 = 0;
  fVar29 = (fVar48 * fVar5 - fVar51 * fVar4) + fVar7 * fVar43;
  fVar35 = (fVar51 * fVar3 - fVar43 * fVar5) + fVar7 * fVar48;
  fVar39 = (fVar43 * fVar4 - fVar48 * fVar3) + fVar7 * fVar51;
  fVar41 = (fVar54 * fVar7 - fVar54 * fVar7) + fVar7 * fVar54;
  auVar66._0_4_ = (fVar35 * fVar5 - fVar39 * fVar4) * 2.0 + fVar43;
  auVar66._4_4_ = (fVar39 * fVar3 - fVar29 * fVar5) * 2.0 + fVar48;
  auVar66._8_4_ = (fVar29 * fVar4 - fVar35 * fVar3) * 2.0 + fVar51;
  auVar66._12_4_ = (fVar41 * fVar7 - fVar41 * fVar7) * 2.0 + fVar54;
  fVar48 = *(float *)(param_5 + 0x460) - fVar36;
  fVar51 = *(float *)(param_5 + 0x464) - fVar37;
  fVar54 = *(float *)(param_5 + 0x468) - fVar38;
  fVar55 = *(float *)(param_5 + 0x46c) - fVar30;
  auVar64 = divps(auVar66,_local_a88);
  fVar35 = (fVar51 * fVar5 - fVar54 * fVar4) + fVar48 * fVar7;
  fVar39 = (fVar54 * fVar3 - fVar48 * fVar5) + fVar51 * fVar7;
  fVar41 = (fVar48 * fVar4 - fVar51 * fVar3) + fVar54 * fVar7;
  fVar43 = (fVar55 * fVar7 - fVar55 * fVar7) + fVar55 * fVar7;
  fVar29 = *(float *)(param_5 + 0x480);
  auVar65._0_4_ = (fVar39 * fVar5 - fVar41 * fVar4) * 2.0 + fVar48;
  auVar65._4_4_ = (fVar41 * fVar3 - fVar35 * fVar5) * 2.0 + fVar51;
  auVar65._8_4_ = (fVar35 * fVar4 - fVar39 * fVar3) * 2.0 + fVar54;
  auVar65._12_4_ = (fVar43 * fVar7 - fVar43 * fVar7) * 2.0 + fVar55;
  auVar66 = divps(auVar65,_local_a88);
  local_9e8 = auVar66;
  fVar35 = auVar64._0_4_;
  fVar39 = auVar64._4_4_;
  fVar41 = auVar64._8_4_;
  fVar43 = auVar64._12_4_;
  if (lVar21 < 4) {
    if (0 < lVar21) {
      lVar9 = *(longlong *)(param_5 + 0x490);
      uVar13 = uVar18;
      goto LAB_1420a1b06;
    }
  }
  else {
    lVar9 = *(longlong *)(param_5 + 0x490);
    lVar10 = (lVar21 - 4U >> 2) + 1;
    pfVar11 = (float *)(lVar9 + 0x20);
    uVar13 = lVar10 * 4;
    do {
      fVar44 = (pfVar11[-8] + fVar40) - fVar36;
      fVar49 = (pfVar11[-7] + fVar42) - fVar37;
      fVar52 = (pfVar11[-6] + fVar60) - fVar38;
      fVar56 = (pfVar11[-5] + fVar61) - fVar30;
      fVar48 = (fVar49 * fVar5 - fVar52 * fVar4) + fVar44 * fVar7;
      fVar51 = (fVar52 * fVar3 - fVar44 * fVar5) + fVar49 * fVar7;
      fVar54 = (fVar44 * fVar4 - fVar49 * fVar3) + fVar52 * fVar7;
      fVar55 = (fVar56 * fVar7 - fVar56 * fVar7) + fVar56 * fVar7;
      auVar64._0_4_ = (fVar51 * fVar5 - fVar54 * fVar4) * 2.0 + fVar44;
      auVar64._4_4_ = (fVar54 * fVar3 - fVar48 * fVar5) * 2.0 + fVar49;
      auVar64._8_4_ = (fVar48 * fVar4 - fVar51 * fVar3) * 2.0 + fVar52;
      auVar64._12_4_ = (fVar55 * fVar7 - fVar55 * fVar7) * 2.0 + fVar56;
      auVar64 = divps(auVar64,_local_a88);
      pfVar1 = (float *)((longlong)pfVar11 + (longlong)&local_918 + -lVar9);
      *pfVar1 = auVar64._0_4_ - fVar35;
      pfVar1[1] = auVar64._4_4_ - fVar39;
      pfVar1[2] = auVar64._8_4_ - fVar41;
      pfVar1[3] = auVar64._12_4_ - fVar43;
      fVar44 = (pfVar11[-4] + fVar40) - fVar36;
      fVar49 = (pfVar11[-3] + fVar42) - fVar37;
      fVar52 = (pfVar11[-2] + fVar60) - fVar38;
      fVar56 = (pfVar11[-1] + fVar61) - fVar30;
      fVar48 = (fVar49 * fVar5 - fVar52 * fVar4) + fVar44 * fVar7;
      fVar51 = (fVar52 * fVar3 - fVar44 * fVar5) + fVar49 * fVar7;
      fVar54 = (fVar44 * fVar4 - fVar49 * fVar3) + fVar52 * fVar7;
      fVar55 = (fVar56 * fVar7 - fVar56 * fVar7) + fVar56 * fVar7;
      auVar23._0_4_ = (fVar51 * fVar5 - fVar54 * fVar4) * 2.0 + fVar44;
      auVar23._4_4_ = (fVar54 * fVar3 - fVar48 * fVar5) * 2.0 + fVar49;
      auVar23._8_4_ = (fVar48 * fVar4 - fVar51 * fVar3) * 2.0 + fVar52;
      auVar23._12_4_ = (fVar55 * fVar7 - fVar55 * fVar7) * 2.0 + fVar56;
      auVar64 = divps(auVar23,_local_a88);
      pfVar1 = (float *)((longlong)pfVar11 + (longlong)local_90c + -lVar9 + 4);
      *pfVar1 = auVar64._0_4_ - fVar35;
      pfVar1[1] = auVar64._4_4_ - fVar39;
      pfVar1[2] = auVar64._8_4_ - fVar41;
      pfVar1[3] = auVar64._12_4_ - fVar43;
      fVar44 = (fVar40 + *pfVar11) - fVar36;
      fVar49 = (fVar42 + pfVar11[1]) - fVar37;
      fVar52 = (fVar60 + pfVar11[2]) - fVar38;
      fVar56 = (fVar61 + pfVar11[3]) - fVar30;
      fVar48 = (fVar49 * fVar5 - fVar52 * fVar4) + fVar44 * fVar7;
      fVar51 = (fVar52 * fVar3 - fVar44 * fVar5) + fVar49 * fVar7;
      fVar54 = (fVar44 * fVar4 - fVar49 * fVar3) + fVar52 * fVar7;
      fVar55 = (fVar56 * fVar7 - fVar56 * fVar7) + fVar56 * fVar7;
      auVar24._0_4_ = (fVar51 * fVar5 - fVar54 * fVar4) * 2.0 + fVar44;
      auVar24._4_4_ = (fVar54 * fVar3 - fVar48 * fVar5) * 2.0 + fVar49;
      auVar24._8_4_ = (fVar48 * fVar4 - fVar51 * fVar3) * 2.0 + fVar52;
      auVar24._12_4_ = (fVar55 * fVar7 - fVar55 * fVar7) * 2.0 + fVar56;
      auVar64 = divps(auVar24,_local_a88);
      pfVar1 = (float *)((longlong)pfVar11 + (longlong)local_90c + -lVar9 + 0x14);
      *pfVar1 = auVar64._0_4_ - fVar35;
      pfVar1[1] = auVar64._4_4_ - fVar39;
      pfVar1[2] = auVar64._8_4_ - fVar41;
      pfVar1[3] = auVar64._12_4_ - fVar43;
      fVar44 = (pfVar11[4] + fVar40) - fVar36;
      fVar49 = (pfVar11[5] + fVar42) - fVar37;
      fVar52 = (pfVar11[6] + fVar60) - fVar38;
      fVar56 = (pfVar11[7] + fVar61) - fVar30;
      fVar48 = (fVar49 * fVar5 - fVar52 * fVar4) + fVar44 * fVar7;
      fVar51 = (fVar52 * fVar3 - fVar44 * fVar5) + fVar49 * fVar7;
      fVar54 = (fVar44 * fVar4 - fVar49 * fVar3) + fVar52 * fVar7;
      fVar55 = (fVar56 * fVar7 - fVar56 * fVar7) + fVar56 * fVar7;
      auVar25._0_4_ = (fVar51 * fVar5 - fVar54 * fVar4) * 2.0 + fVar44;
      auVar25._4_4_ = (fVar54 * fVar3 - fVar48 * fVar5) * 2.0 + fVar49;
      auVar25._8_4_ = (fVar48 * fVar4 - fVar51 * fVar3) * 2.0 + fVar52;
      auVar25._12_4_ = (fVar55 * fVar7 - fVar55 * fVar7) * 2.0 + fVar56;
      auVar64 = divps(auVar25,_local_a88);
      pfVar1 = (float *)((longlong)pfVar11 + (longlong)local_90c + -lVar9 + 0x24);
      *pfVar1 = auVar64._0_4_ - fVar35;
      pfVar1[1] = auVar64._4_4_ - fVar39;
      pfVar1[2] = auVar64._8_4_ - fVar41;
      pfVar1[3] = auVar64._12_4_ - fVar43;
      pfVar11 = pfVar11 + 0x10;
      lVar10 = lVar10 + -1;
    } while (lVar10 != 0);
    if ((longlong)uVar13 < lVar21) {
LAB_1420a1b06:
      pfVar11 = local_90c + uVar13 * 4 + 5;
      lVar10 = lVar21 - uVar13;
      do {
        pfVar1 = (float *)((longlong)pfVar11 + (lVar9 - (longlong)(local_90c + 5)));
        fVar44 = (*pfVar1 + fVar40) - fVar36;
        fVar49 = (pfVar1[1] + fVar42) - fVar37;
        fVar52 = (pfVar1[2] + fVar60) - fVar38;
        fVar56 = (pfVar1[3] + fVar61) - fVar30;
        fVar48 = (fVar49 * fVar5 - fVar52 * fVar4) + fVar7 * fVar44;
        fVar51 = (fVar52 * fVar3 - fVar44 * fVar5) + fVar7 * fVar49;
        fVar54 = (fVar44 * fVar4 - fVar49 * fVar3) + fVar7 * fVar52;
        fVar55 = (fVar56 * fVar7 - fVar56 * fVar7) + fVar7 * fVar56;
        auVar26._0_4_ = (fVar51 * fVar5 - fVar54 * fVar4) * 2.0 + fVar44;
        auVar26._4_4_ = (fVar54 * fVar3 - fVar48 * fVar5) * 2.0 + fVar49;
        auVar26._8_4_ = (fVar48 * fVar4 - fVar51 * fVar3) * 2.0 + fVar52;
        auVar26._12_4_ = (fVar55 * fVar7 - fVar55 * fVar7) * 2.0 + fVar56;
        auVar64 = divps(auVar26,_local_a88);
        *pfVar11 = auVar64._0_4_ - fVar35;
        pfVar11[1] = auVar64._4_4_ - fVar39;
        pfVar11[2] = auVar64._8_4_ - fVar41;
        pfVar11[3] = auVar64._12_4_ - fVar43;
        pfVar11 = pfVar11 + 4;
        lVar10 = lVar10 + -1;
      } while (lVar10 != 0);
    }
  }
  uStack_ab8 = 0;
  uVar13 = uVar18;
  _local_a88 = auVar32;
  if (0 < (int)param_1[7]) {
    do {
      iVar12 = (int)param_1[5];
      uVar22 = 1;
      local_aa8 = 0;
      uStack_ab6 = 0;
      local_ab0 = -NAN;
      iVar20 = (int)uVar18;
      if (iVar20 < iVar12) {
        lVar9 = param_1[1];
        local_aac = 0;
        local_aa8 = *(ulonglong *)(lVar9 + 0x28 + uVar13);
        uVar18 = *(ulonglong *)(lVar9 + 0x20 + uVar13);
        sVar16 = *(short *)(lVar9 + 0x30 + uVar13);
        uVar22 = *(ushort *)(lVar9 + 0x32 + uVar13);
        uStack_ab6 = *(undefined2 *)(lVar9 + 0x34 + uVar13);
      }
      else {
        iVar17 = *(int *)((longlong)param_1 + 0x2c) + iVar12;
        if (iVar20 < iVar17) {
          lVar10 = (longlong)(iVar20 - iVar12);
          local_aac = 1;
          lVar9 = param_1[2];
          local_aa8 = *(ulonglong *)(lVar9 + 0x38 + lVar10 * 0x50);
          uStack_ab6 = *(undefined2 *)(lVar9 + 0x44 + lVar10 * 0x50);
          uVar18 = *(ulonglong *)(lVar9 + 0x30 + lVar10 * 0x50);
          sVar16 = *(short *)(lVar9 + 0x40 + lVar10 * 0x50);
          uVar22 = *(ushort *)(lVar9 + 0x42 + lVar10 * 0x50);
        }
        else {
          iVar12 = (iVar20 - iVar12) - *(int *)((longlong)param_1 + 0x2c);
          if (iVar20 < (int)param_1[6] + iVar17) {
            lVar10 = (longlong)iVar12 * 0x70;
            lVar9 = param_1[3];
            local_aac = 2;
            local_aa8 = *(ulonglong *)(lVar10 + 0x58 + lVar9);
            sVar16 = *(short *)(lVar10 + 0x60 + lVar9);
            uVar22 = *(ushort *)(lVar10 + 0x62 + lVar9);
            uStack_ab6 = *(undefined2 *)(lVar10 + 100 + lVar9);
          }
          else {
            local_aac = 3;
            lVar9 = param_1[4];
            lVar10 = (longlong)(iVar12 - (int)param_1[6]) * 0x60;
            sVar16 = *(short *)(lVar10 + 0x58 + lVar9);
          }
          uVar18 = *(ulonglong *)(lVar10 + 0x50 + lVar9);
        }
      }
      sStack_ab4 = sVar16;
      if (((uVar18 == 0xffffffffffffffff) || ((uStack_a78 & uVar18) != 0)) &&
         (cVar8 = func_0x0001420af690(param_5,*param_1), cVar8 == '\0')) {
        if (sVar16 == -1) {
          fVar60 = 0.0;
          fVar61 = 0.0;
          fVar48 = 0.0;
          fVar51 = 1.0;
          fVar30 = 0.0;
          fVar38 = 0.0;
          fVar40 = 0.0;
          fVar42 = 0.0;
          auVar64 = _DAT_142fa62f0;
        }
        else {
          lVar10 = (longlong)sVar16;
          lVar9 = *(longlong *)(local_a70 + 0x20);
          pfVar11 = (float *)(lVar9 + 0x20 + lVar10 * 0x30);
          fVar30 = *pfVar11;
          fVar38 = pfVar11[1];
          fVar40 = pfVar11[2];
          fVar42 = pfVar11[3];
          pfVar11 = (float *)(lVar9 + lVar10 * 0x30);
          fVar60 = *pfVar11;
          fVar61 = pfVar11[1];
          fVar48 = pfVar11[2];
          fVar51 = pfVar11[3];
          auVar64 = *(undefined1 (*) [16])(lVar9 + 0x10 + lVar10 * 0x30);
        }
        fVar45 = fVar35 - fVar30;
        fVar50 = fVar39 - fVar38;
        fVar53 = fVar41 - fVar40;
        fVar57 = fVar43 - fVar42;
        local_a48 = fVar60;
        fStack_a44 = fVar61;
        fStack_a40 = fVar48;
        fStack_a3c = fVar51;
        lVar14 = 0;
        fVar63 = auVar64._0_4_;
        local_988 = (fVar29 / fVar2) / fVar63;
        fVar54 = (fVar50 * fVar48 - fVar53 * fVar61) + fVar51 * fVar45;
        fVar36 = (fVar53 * fVar60 - fVar45 * fVar48) + fVar51 * fVar50;
        fVar44 = (fVar45 * fVar61 - fVar50 * fVar60) + fVar51 * fVar53;
        fVar52 = (fVar57 * fVar51 - fVar57 * fVar51) + fVar51 * fVar57;
        fVar55 = auVar66._0_4_ - fVar30;
        fVar37 = auVar66._4_4_ - fVar38;
        fVar49 = auVar66._8_4_ - fVar40;
        fVar56 = auVar66._12_4_ - fVar42;
        auVar62._0_4_ = (fVar36 * fVar48 - fVar44 * fVar61) * 2.0 + fVar45;
        auVar62._4_4_ = (fVar44 * fVar60 - fVar54 * fVar48) * 2.0 + fVar50;
        auVar62._8_4_ = (fVar54 * fVar61 - fVar36 * fVar60) * 2.0 + fVar53;
        auVar62._12_4_ = (fVar52 * fVar51 - fVar52 * fVar51) * 2.0 + fVar57;
        local_9d8 = divps(auVar62,auVar64);
        fVar54 = (fVar37 * fVar48 - fVar49 * fVar61) + fVar55 * fVar51;
        fVar36 = (fVar49 * fVar60 - fVar55 * fVar48) + fVar37 * fVar51;
        fVar44 = (fVar55 * fVar61 - fVar37 * fVar60) + fVar49 * fVar51;
        fVar52 = (fVar56 * fVar51 - fVar56 * fVar51) + fVar56 * fVar51;
        auVar32._0_4_ = (fVar36 * fVar48 - fVar44 * fVar61) * 2.0 + fVar55;
        auVar32._4_4_ = (fVar44 * fVar60 - fVar54 * fVar48) * 2.0 + fVar37;
        auVar32._8_4_ = (fVar54 * fVar61 - fVar36 * fVar60) * 2.0 + fVar49;
        auVar32._12_4_ = (fVar52 * fVar51 - fVar52 * fVar51) * 2.0 + fVar56;
        local_9c8 = divps(auVar32,auVar64);
        lVar9 = lVar14;
        lVar10 = lVar14;
        if (0 < lVar21) {
          do {
            lVar10 = lVar10 + 1;
            fVar44 = (*(float *)((longlong)local_90c + lVar9 + 0x14) + fVar35) - fVar30;
            fVar49 = (*(float *)((longlong)local_90c + lVar9 + 0x18) + fVar39) - fVar38;
            fVar52 = (*(float *)((longlong)local_90c + lVar9 + 0x1c) + fVar41) - fVar40;
            fVar56 = (*(float *)((longlong)local_90c + lVar9 + 0x20) + fVar43) - fVar42;
            fVar54 = (fVar49 * fVar48 - fVar52 * fVar61) + fVar51 * fVar44;
            fVar55 = (fVar52 * fVar60 - fVar44 * fVar48) + fVar51 * fVar49;
            fVar36 = (fVar44 * fVar61 - fVar49 * fVar60) + fVar51 * fVar52;
            fVar37 = (fVar56 * fVar51 - fVar56 * fVar51) + fVar51 * fVar56;
            auVar31._0_4_ = (fVar55 * fVar48 - fVar36 * fVar61) * 2.0 + fVar44;
            auVar31._4_4_ = (fVar36 * fVar60 - fVar54 * fVar48) * 2.0 + fVar49;
            auVar31._8_4_ = (fVar54 * fVar61 - fVar55 * fVar60) * 2.0 + fVar52;
            auVar31._12_4_ = (fVar37 * fVar51 - fVar37 * fVar51) * 2.0 + fVar56;
            auVar32 = divps(auVar31,auVar64);
            *(float *)((longlong)local_4f8 + lVar9) = auVar32._0_4_ - local_9d8._0_4_;
            *(float *)((longlong)local_4f8 + lVar9 + 4) = auVar32._4_4_ - local_9d8._4_4_;
            *(float *)((longlong)local_4f8 + lVar9 + 8) = auVar32._8_4_ - local_9d8._8_4_;
            *(float *)((longlong)local_4f8 + lVar9 + 0xc) = auVar32._12_4_ - local_9d8._12_4_;
            lVar9 = lVar9 + 0x10;
          } while (lVar10 < lVar21);
        }
        local_968 = 0xffff;
        local_966 = *(undefined1 *)(param_5 + 0x4a4);
        local_9a8 = local_4f8;
        local_998 = 0;
        uStack_990 = 0x3f80000000000000;
        local_9a0 = *(undefined4 *)(param_5 + 0x498);
        local_978 = 0x3ba3d70a3ba3d70a;
        uStack_970 = 0x3ba3d70a3ba3d70a;
        local_918 = -NAN;
        local_910[0] = 0xffff;
        iVar12 = (int)param_1[5];
        fStack_984 = local_988;
        fStack_980 = local_988;
        fStack_97c = local_988;
        local_9b8._4_4_ = param_6;
        local_9b8._0_4_ = param_6;
        local_9b8._8_4_ = param_6;
        local_9b8._12_4_ = param_6;
        local_948 = 0;
        uStack_940 = 0;
        local_938 = 0;
        uStack_930 = 0;
        local_928 = 0;
        uStack_920 = 0;
        local_914 = 0;
        local_90c[0] = 0.0;
        local_90c[1] = 0.0;
        if (iVar20 < iVar12) {
          lVar9 = param_1[1] + uVar13;
          iVar17 = iVar20;
          if (*(char *)(lVar9 + 0x36) == '\0') {
            cVar8 = FUN_142ccdf40(lVar9,&local_948,local_9d8,&DAT_14349aba0);
            uVar15 = uStack_ab6;
          }
          else {
            auVar58 = ZEXT816(0);
            if (3 < lVar21) {
              pfVar11 = local_4f8 + 4;
              do {
                lVar14 = lVar14 + 4;
                fVar54 = pfVar11[-3] * pfVar11[-3] + pfVar11[-4] * pfVar11[-4] +
                         pfVar11[-2] * pfVar11[-2];
                if (fVar54 <= auVar58._0_4_) {
                  fVar54 = auVar58._0_4_;
                }
                fVar55 = pfVar11[1] * pfVar11[1] + *pfVar11 * *pfVar11 + pfVar11[2] * pfVar11[2];
                if (fVar55 <= fVar54) {
                  fVar55 = fVar54;
                }
                fVar54 = pfVar11[5] * pfVar11[5] + pfVar11[4] * pfVar11[4] + pfVar11[6] * pfVar11[6]
                ;
                fVar36 = pfVar11[8] * pfVar11[8];
                fVar37 = pfVar11[9] * pfVar11[9];
                fVar44 = pfVar11[10] * pfVar11[10];
                pfVar11 = pfVar11 + 0x10;
                if (fVar54 <= fVar55) {
                  fVar54 = fVar55;
                }
                auVar58._0_4_ = fVar37 + fVar36 + fVar44;
                auVar58._4_4_ = fVar37 + fVar36 + fVar44;
                auVar58._8_4_ = fVar37 + fVar36 + fVar44;
                auVar58._12_4_ = fVar37 + fVar36 + fVar44;
                if (auVar58._0_4_ <= fVar54) {
                  auVar58._0_4_ = fVar54;
                }
              } while (lVar14 < lVar21 + -3);
            }
            fVar54 = auVar58._0_4_;
            if (lVar14 < lVar21) {
              pfVar11 = local_4f8 + lVar14 * 4;
              do {
                lVar14 = lVar14 + 1;
                fVar54 = *pfVar11 * *pfVar11;
                fVar55 = pfVar11[1] * pfVar11[1];
                fVar36 = pfVar11[2] * pfVar11[2];
                pfVar11 = pfVar11 + 4;
                auVar33._0_4_ = fVar55 + fVar54 + fVar36;
                auVar33._4_4_ = fVar55 + fVar54 + fVar36;
                auVar33._8_4_ = fVar55 + fVar54 + fVar36;
                auVar33._12_4_ = fVar55 + fVar54 + fVar36;
                if (auVar33._0_4_ <= auVar58._0_4_) {
                  auVar33._0_4_ = auVar58._0_4_;
                }
                fVar54 = auVar33._0_4_;
                auVar58 = auVar33;
              } while (lVar14 < lVar21);
            }
            local_9a0 = 0;
            fVar55 = 0.0;
            if (1.17549435e-36 < fVar54) {
              auVar32 = rsqrtss(ZEXT416((uint)fVar54),ZEXT416((uint)fVar54));
              fVar55 = auVar32._0_4_;
              fVar55 = fVar54 * (3.0 - fVar54 * fVar55 * fVar55) * fVar55 * 0.5;
            }
            local_988 = fVar55 + local_988;
            fStack_984 = local_988;
            fStack_980 = local_988;
            fStack_97c = local_988;
            cVar8 = FUN_142cce830(lVar9,&local_948,local_9d8,&DAT_14349aba0);
            local_9a0 = *(undefined4 *)(local_a90 + 0x498);
            uVar15 = uStack_ab6;
          }
        }
        else {
          iVar17 = iVar20 - iVar12;
          iVar12 = *(int *)((longlong)param_1 + 0x2c) + iVar12;
          if (iVar20 < iVar12) {
            cVar8 = FUN_142ccd7b0((longlong)iVar17 * 0x50 + param_1[2],&local_948,local_9d8);
            uVar15 = uStack_ab6;
          }
          else {
            iVar17 = iVar17 - *(int *)((longlong)param_1 + 0x2c);
            if (iVar20 < iVar12 + (int)param_1[6]) {
              cVar8 = FUN_142cd3c80((longlong)iVar17 * 0x70 + param_1[3],&local_948,local_9d8);
              uVar15 = uStack_ab6;
            }
            else {
              iVar17 = iVar17 - (int)param_1[6];
              cVar8 = FUN_142caed10((longlong)iVar17 * 0x60 + param_1[4],&local_948,local_9d8,
                                    &DAT_14349aba0);
              uVar15 = uStack_ab6;
              if (cVar8 != '\0') {
                uVar22 = (ushort)local_914;
                uVar15 = local_914._2_2_;
                local_ab0 = local_918;
                if ((short)(ushort)local_914 < 0) {
                  FUN_141b3c890(*(undefined8 *)(*param_1 + 0x250),&local_958,local_914 & 0x7fff);
                  uVar22 = local_958 & 0x7fff;
                  uVar15 = local_950;
                }
              }
            }
          }
        }
        param_5 = local_a90;
        if (cVar8 == '\x01') {
          fVar44 = fVar63 * (float)local_938;
          fVar49 = auVar64._4_4_ * local_938._4_4_;
          fVar52 = auVar64._8_4_ * (float)uStack_930;
          fVar56 = auVar64._12_4_ * uStack_930._4_4_;
          fVar54 = (fVar52 * fVar61 - fVar49 * fVar48) + fVar51 * fVar44;
          fVar55 = (fVar44 * fVar48 - fVar52 * fVar60) + fVar51 * fVar49;
          fVar36 = (fVar49 * fVar60 - fVar44 * fVar61) + fVar51 * fVar52;
          fVar37 = (fVar56 * fVar51 - fVar56 * fVar51) + fVar51 * fVar56;
          fVar44 = ((fVar36 * fVar61 - fVar55 * fVar48) * 2.0 + fVar44) * fVar2;
          fVar36 = ((fVar54 * fVar48 - fVar36 * fVar60) * 2.0 + fVar49) * fVar27;
          fVar54 = ((fVar55 * fVar60 - fVar54 * fVar61) * 2.0 + fVar52) * fVar28;
          fVar55 = ((fVar37 * fVar51 - fVar37 * fVar51) * 2.0 + fVar56) * fVar6;
          fVar37 = (fVar54 * fVar4 - fVar36 * fVar5) + (float)local_a18._12_4_ * fVar44;
          fVar49 = (fVar44 * fVar5 - fVar54 * fVar3) + (float)local_a18._12_4_ * fVar36;
          fVar52 = (fVar36 * fVar3 - fVar44 * fVar4) + (float)local_a18._12_4_ * fVar54;
          fVar56 = (fVar55 * fVar7 - fVar55 * fVar7) + (float)local_a18._12_4_ * fVar55;
          fVar44 = (fVar52 * fVar4 - fVar49 * fVar5) * 2.0 + fVar44;
          fVar36 = (fVar37 * fVar5 - fVar52 * fVar3) * 2.0 + fVar36;
          fVar54 = (fVar49 * fVar3 - fVar37 * fVar4) * 2.0 + fVar54;
          auVar46._4_4_ = fVar36;
          auVar46._0_4_ = fVar36;
          auVar46._8_4_ = fVar36;
          auVar46._12_4_ = fVar36;
          auVar47._4_12_ = auVar46._4_12_;
          auVar47._0_4_ = fVar36 * fVar36 + fVar44 * fVar44 + fVar54 * fVar54;
          auVar32 = _local_a88;
          if (auVar47._0_4_ < 1.17549435e-36) break;
          fVar63 = fVar63 * (float)local_948;
          fVar50 = auVar64._4_4_ * local_948._4_4_;
          fVar53 = auVar64._8_4_ * (float)uStack_940;
          fVar57 = auVar64._12_4_ * uStack_940._4_4_;
          fVar37 = fVar44 * fVar44;
          fVar49 = fVar36 * fVar36;
          fVar52 = fVar54 * fVar54;
          *(undefined4 *)local_a68[3] = (undefined4)local_928;
          param_6 = (undefined4)local_928;
          auVar59._0_4_ = fVar49 + fVar37 + fVar52;
          auVar59._4_4_ = fVar49 + fVar37 + fVar52;
          auVar59._8_4_ = fVar49 + fVar37 + fVar52;
          auVar59._12_4_ = fVar49 + fVar37 + fVar52;
          auVar32 = rsqrtps(auVar47,auVar59);
          fVar37 = auVar32._0_4_;
          fVar49 = auVar32._4_4_;
          fVar52 = auVar32._8_4_;
          fVar45 = auVar32._12_4_;
          *(float *)local_a68[1] = (3.0 - fVar37 * fVar37 * auVar59._0_4_) * fVar37 * 0.5 * fVar44;
          *(float *)(local_a68[1] + 4) =
               (3.0 - fVar49 * fVar49 * auVar59._4_4_) * fVar49 * 0.5 * fVar36;
          *(float *)(local_a68[1] + 8) =
               (3.0 - fVar52 * fVar52 * auVar59._8_4_) * fVar52 * 0.5 * fVar54;
          *(float *)(local_a68[1] + 0xc) =
               (3.0 - fVar45 * fVar45 * auVar59._12_4_) * fVar45 * 0.5 *
               ((fVar56 * fVar7 - fVar56 * fVar7) * 2.0 + fVar55);
          fVar54 = (fVar53 * fVar61 - fVar50 * fVar48) + fVar51 * fVar63;
          fVar55 = (fVar63 * fVar48 - fVar53 * fVar60) + fVar51 * fVar50;
          fVar36 = (fVar50 * fVar60 - fVar63 * fVar61) + fVar51 * fVar53;
          fVar37 = (fVar57 * fVar51 - fVar57 * fVar51) + fVar51 * fVar57;
          fVar44 = ((fVar36 * fVar61 - fVar55 * fVar48) * 2.0 + fVar63 + fVar30) * fVar2;
          fVar48 = ((fVar54 * fVar48 - fVar36 * fVar60) * 2.0 + fVar50 + fVar38) * fVar27;
          fVar60 = ((fVar55 * fVar60 - fVar54 * fVar61) * 2.0 + fVar53 + fVar40) * fVar28;
          fVar61 = ((fVar37 * fVar51 - fVar37 * fVar51) * 2.0 + fVar57 + fVar42) * fVar6;
          fVar30 = (fVar60 * fVar4 - fVar48 * fVar5) + (float)local_a18._12_4_ * fVar44;
          fVar38 = (fVar44 * fVar5 - fVar60 * fVar3) + (float)local_a18._12_4_ * fVar48;
          fVar40 = (fVar48 * fVar3 - fVar44 * fVar4) + (float)local_a18._12_4_ * fVar60;
          fVar42 = (fVar61 * fVar7 - fVar61 * fVar7) + (float)local_a18._12_4_ * fVar61;
          auVar34._0_4_ = (fVar40 * fVar4 - fVar38 * fVar5) * 2.0 + fVar44 + (float)local_a88._0_4_;
          auVar34._4_4_ = (fVar30 * fVar5 - fVar40 * fVar3) * 2.0 + fVar48 + (float)local_a88._4_4_;
          auVar34._8_4_ = (fVar38 * fVar3 - fVar30 * fVar4) * 2.0 + fVar60 + local_a80;
          auVar34._12_4_ = (fVar42 * fVar7 - fVar42 * fVar7) * 2.0 + fVar61 + fStack_a7c;
          *local_a68 = auVar34;
          uVar18 = *(longlong *)(*param_1 + 8) + 0x1e2421a4798a328;
          *(ushort *)(local_a68[3] + 0xc) = uVar22;
          uVar18 = (uVar18 >> 0x22 | uVar18 * 0x40000000) ^ 0xe1379e3cb308170d;
          *(undefined2 *)(local_a68[3] + 0xe) = uVar15;
          *(ulonglong *)local_a68[4] = local_aa8;
          *(short *)(local_a68[3] + 8) = sStack_ab4;
          *(undefined8 *)(local_a68[2] + 8) = 0xffff0000ffffffff;
          *(ulonglong *)local_a68[2] = uVar18 >> 0x2b | uVar18 << 0x15;
          *(float *)(local_a68[3] + 4) = local_ab0;
          *local_a60 = local_aac;
          uStack_ab8 = 1;
          *local_a58 = iVar17;
          auVar66 = local_9e8;
        }
      }
      uVar18 = (ulonglong)(iVar20 + 1U);
      uVar13 = uVar13 + 0x40;
      auVar32 = _local_a88;
    } while ((int)(iVar20 + 1U) < (int)param_1[7]);
  }
LAB_1420a2436:
  _local_a88 = auVar32;
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_f8 ^ (ulonglong)auStack_ad8);
}

