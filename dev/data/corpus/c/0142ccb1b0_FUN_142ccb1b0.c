
int FUN_142ccb1b0(longlong param_1,undefined1 (*param_2) [16],uint param_3,undefined8 *param_4,
                 undefined1 (*param_5) [16])

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  undefined8 uVar13;
  undefined8 uVar14;
  undefined8 uVar15;
  undefined8 uVar16;
  undefined4 uVar17;
  int iVar18;
  uint uVar19;
  uint uVar20;
  uint uVar21;
  int iVar22;
  undefined8 *puVar23;
  undefined1 (*pauVar24) [16];
  longlong lVar25;
  undefined1 (*pauVar26) [16];
  undefined1 (*pauVar27) [16];
  int iVar28;
  uint uVar29;
  longlong lVar30;
  ulonglong uVar31;
  ushort uVar32;
  longlong lVar33;
  ushort *puVar34;
  longlong lVar35;
  ulonglong uVar36;
  ulonglong uVar37;
  undefined1 auVar38 [16];
  undefined1 auVar39 [16];
  float fVar40;
  float fVar41;
  float fVar42;
  float fVar43;
  float fVar44;
  float fVar45;
  float fVar46;
  float fVar47;
  undefined1 auStack_88 [8];
  float fStack_80;
  float fStack_7c;
  
  lVar33 = (longlong)(int)param_3;
  if ((int)param_3 < 5) {
    iVar28 = *(int *)(param_1 + 0x38);
    lVar30 = (longlong)iVar28;
    lVar25 = *(longlong *)(param_1 + 0x30);
    *(int *)(param_1 + 0x38) = iVar28 + 1;
    *(undefined8 *)(lVar25 + 0x20 + lVar30 * 0x50) = 0;
    *(undefined8 *)(lVar25 + 0x34 + lVar30 * 0x50) = 0xffffffffffffffff;
    *(undefined1 (**) [16])(lVar25 + 0x28 + lVar30 * 0x50) = param_2;
    *(uint *)(lVar25 + 0x3c + lVar30 * 0x50) = param_3;
    uVar8 = *(undefined8 *)(*param_2 + 8);
    puVar23 = (undefined8 *)(lVar25 + lVar30 * 0x50);
    *puVar23 = *(undefined8 *)*param_2;
    puVar23[1] = uVar8;
    uVar8 = *(undefined8 *)(param_2[1] + 8);
    puVar23 = (undefined8 *)(lVar25 + 0x10 + lVar30 * 0x50);
    *puVar23 = *(undefined8 *)param_2[1];
    puVar23[1] = uVar8;
    uVar32 = *(ushort *)(param_2[5] + 4);
    *(ushort *)(lVar25 + 0x44 + lVar30 * 0x50) = uVar32;
    if (1 < lVar33) {
      lVar33 = lVar33 + -1;
      puVar34 = (ushort *)(param_2[0xb] + 4);
      do {
        auVar38 = minps(*(undefined1 (*) [16])(lVar25 + lVar30 * 0x50),
                        *(undefined1 (*) [16])(puVar34 + -0x2a));
        auVar39 = maxps(*(undefined1 (*) [16])(lVar25 + 0x10 + lVar30 * 0x50),
                        *(undefined1 (*) [16])(puVar34 + -0x22));
        *(undefined1 (*) [16])(lVar25 + lVar30 * 0x50) = auVar38;
        *(undefined1 (*) [16])(lVar25 + 0x10 + lVar30 * 0x50) = auVar39;
        uVar32 = uVar32 | *puVar34;
        *(ushort *)(lVar25 + 0x44 + lVar30 * 0x50) = uVar32;
        lVar33 = lVar33 + -1;
        puVar34 = puVar34 + 0x30;
      } while (lVar33 != 0);
    }
    *(undefined4 *)(lVar25 + 0x40 + lVar30 * 0x50) = 1;
    *(undefined4 *)(lVar25 + 0x30 + lVar30 * 0x50) = 0xffffffff;
    return iVar28;
  }
  auVar38 = param_2[2];
  lVar25 = lVar33 + -1;
  auVar39 = auVar38;
  if (1 < lVar33) {
    pauVar24 = param_2 + 8;
    lVar30 = lVar25;
    do {
      auVar39 = minps(auVar39,*pauVar24);
      auVar38 = maxps(auVar38,*pauVar24);
      pauVar24 = pauVar24 + 6;
      lVar30 = lVar30 + -1;
    } while (lVar30 != 0);
  }
  auStack_88._0_4_ = auVar38._0_4_ - auVar39._0_4_;
  auStack_88._4_4_ = auVar38._4_4_ - auVar39._4_4_;
  fStack_80 = auVar38._8_4_ - auVar39._8_4_;
  if (((0.005 <= (float)auStack_88._0_4_) || (0.005 <= (float)auStack_88._4_4_)) ||
     (0.005 <= fStack_80)) {
    uVar37 = 0;
    uVar29 = 0;
    if ((((float)auStack_88._0_4_ <= (float)auStack_88._4_4_) ||
        (uVar19 = uVar29, (float)auStack_88._0_4_ <= fStack_80)) &&
       (uVar19 = 2, fStack_80 < (float)auStack_88._4_4_)) {
      uVar19 = 1;
    }
    lVar25 = 4;
    uVar36 = (ulonglong)uVar19;
    fStack_7c = auVar38._12_4_ - auVar39._12_4_;
    fVar40 = 1.0 / *(float *)(auStack_88 + uVar36 * 4);
    puVar23 = param_4 + 4;
    do {
      *(undefined4 *)(puVar23 + -4) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + -0x1c) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + -3) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + -0x14) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + -2) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + -0xc) = 0xff7fffff;
      *(undefined4 *)(puVar23 + -1) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + -4) = 0xff7fffff;
      *(undefined4 *)puVar23 = 0;
      *(undefined4 *)(puVar23 + 2) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x14) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 3) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x1c) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 4) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x24) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 5) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x2c) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 6) = 0;
      *(undefined4 *)(puVar23 + 8) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x44) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 9) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x4c) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 10) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x54) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0xb) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x5c) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0xc) = 0;
      *(undefined4 *)(puVar23 + 0xe) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x74) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0xf) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x7c) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x10) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x84) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x11) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x8c) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x12) = 0;
      *(undefined4 *)(puVar23 + 0x14) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0xa4) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x15) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0xac) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x16) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0xb4) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x17) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0xbc) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x18) = 0;
      *(undefined4 *)(puVar23 + 0x1a) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0xd4) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x1b) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0xdc) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x1c) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0xe4) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x1d) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0xec) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x1e) = 0;
      *(undefined4 *)(puVar23 + 0x20) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x104) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x21) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x10c) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x22) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x114) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x23) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x11c) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x24) = 0;
      *(undefined4 *)(puVar23 + 0x26) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x134) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x27) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x13c) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x28) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x144) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x29) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x14c) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x2a) = 0;
      *(undefined4 *)(puVar23 + 0x2c) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x164) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x2d) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x16c) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x2e) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x174) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x2f) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x17c) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x30) = 0;
      *(undefined4 *)(puVar23 + 0x32) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x194) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x33) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x19c) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x34) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x1a4) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x35) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x1ac) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x36) = 0;
      *(undefined4 *)(puVar23 + 0x38) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x1c4) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x39) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x1cc) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x3a) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x1d4) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x3b) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x1dc) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x3c) = 0;
      *(undefined4 *)(puVar23 + 0x3e) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 500) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x3f) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x1fc) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x40) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x204) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x41) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x20c) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x42) = 0;
      *(undefined4 *)(puVar23 + 0x44) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x224) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x45) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x22c) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x46) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x234) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x47) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x23c) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x48) = 0;
      *(undefined4 *)(puVar23 + 0x4a) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x254) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x4b) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x25c) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x4c) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x264) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x4d) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x26c) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x4e) = 0;
      *(undefined4 *)(puVar23 + 0x50) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x284) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x51) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x28c) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x52) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x294) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x53) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x29c) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x54) = 0;
      *(undefined4 *)(puVar23 + 0x56) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x2b4) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x57) = 0x7f7fffff;
      *(undefined4 *)((longlong)puVar23 + 700) = 0x7f7fffff;
      *(undefined4 *)(puVar23 + 0x58) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x2c4) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x59) = 0xff7fffff;
      *(undefined4 *)((longlong)puVar23 + 0x2cc) = 0xff7fffff;
      *(undefined4 *)(puVar23 + 0x5a) = 0;
      puVar23 = puVar23 + 0x60;
      lVar25 = lVar25 + -1;
    } while (lVar25 != 0);
    _auStack_88 = auVar39;
    fVar41 = *(float *)(auStack_88 + uVar36 * 4);
    uVar31 = uVar37;
    if (3 < lVar33) {
      pauVar24 = param_2 + 3;
      lVar25 = (lVar33 - 4U >> 2) + 1;
      uVar31 = lVar25 * 4;
      do {
        _auStack_88 = pauVar24[-1];
        uVar20 = (uint)((*(float *)(auStack_88 + uVar36 * 4) - fVar41) * 64.0 * fVar40);
        uVar21 = uVar29;
        if ((-1 < (int)uVar20) && (uVar21 = uVar20, 0x3f < (int)uVar20)) {
          uVar21 = 0x3f;
        }
        *(uint *)*pauVar24 = uVar21;
        lVar30 = (longlong)(int)uVar21;
        *(int *)(param_4 + lVar30 * 6 + 4) = *(int *)(param_4 + lVar30 * 6 + 4) + 1;
        auVar39 = maxps(*(undefined1 (*) [16])(param_4 + lVar30 * 6 + 2),pauVar24[-2]);
        auVar38 = minps(*(undefined1 (*) [16])(param_4 + lVar30 * 6),pauVar24[-3]);
        *(undefined1 (*) [16])(param_4 + lVar30 * 6) = auVar38;
        *(undefined1 (*) [16])(param_4 + lVar30 * 6 + 2) = auVar39;
        _auStack_88 = pauVar24[5];
        uVar20 = (uint)((*(float *)(auStack_88 + uVar36 * 4) - fVar41) * 64.0 * fVar40);
        uVar21 = uVar29;
        if ((-1 < (int)uVar20) && (uVar21 = uVar20, 0x3f < (int)uVar20)) {
          uVar21 = 0x3f;
        }
        *(uint *)pauVar24[6] = uVar21;
        lVar30 = (longlong)(int)uVar21;
        *(int *)(param_4 + lVar30 * 6 + 4) = *(int *)(param_4 + lVar30 * 6 + 4) + 1;
        auVar39 = maxps(*(undefined1 (*) [16])(param_4 + lVar30 * 6 + 2),pauVar24[4]);
        auVar38 = minps(*(undefined1 (*) [16])(param_4 + lVar30 * 6),pauVar24[3]);
        *(undefined1 (*) [16])(param_4 + lVar30 * 6) = auVar38;
        *(undefined1 (*) [16])(param_4 + lVar30 * 6 + 2) = auVar39;
        _auStack_88 = pauVar24[0xb];
        uVar20 = (uint)((*(float *)(auStack_88 + uVar36 * 4) - fVar41) * 64.0 * fVar40);
        uVar21 = uVar29;
        if ((-1 < (int)uVar20) && (uVar21 = uVar20, 0x3f < (int)uVar20)) {
          uVar21 = 0x3f;
        }
        *(uint *)pauVar24[0xc] = uVar21;
        lVar30 = (longlong)(int)uVar21;
        *(int *)(param_4 + lVar30 * 6 + 4) = *(int *)(param_4 + lVar30 * 6 + 4) + 1;
        auVar39 = maxps(*(undefined1 (*) [16])(param_4 + lVar30 * 6 + 2),pauVar24[10]);
        auVar38 = minps(*(undefined1 (*) [16])(param_4 + lVar30 * 6),pauVar24[9]);
        *(undefined1 (*) [16])(param_4 + lVar30 * 6) = auVar38;
        *(undefined1 (*) [16])(param_4 + lVar30 * 6 + 2) = auVar39;
        _auStack_88 = pauVar24[0x11];
        iVar22 = (int)((*(float *)(auStack_88 + uVar36 * 4) - fVar41) * 64.0 * fVar40);
        iVar28 = 0;
        if ((-1 < iVar22) && (iVar28 = iVar22, 0x3f < iVar22)) {
          iVar28 = 0x3f;
        }
        *(int *)pauVar24[0x12] = iVar28;
        lVar30 = (longlong)iVar28;
        *(int *)(param_4 + lVar30 * 6 + 4) = *(int *)(param_4 + lVar30 * 6 + 4) + 1;
        auVar38 = minps(*(undefined1 (*) [16])(param_4 + lVar30 * 6),pauVar24[0xf]);
        auVar39 = maxps(*(undefined1 (*) [16])(param_4 + lVar30 * 6 + 2),pauVar24[0x10]);
        pauVar24 = pauVar24 + 0x18;
        *(undefined1 (*) [16])(param_4 + lVar30 * 6) = auVar38;
        *(undefined1 (*) [16])(param_4 + lVar30 * 6 + 2) = auVar39;
        lVar25 = lVar25 + -1;
      } while (lVar25 != 0);
    }
    if ((longlong)uVar31 < lVar33) {
      pauVar24 = param_2 + uVar31 * 6 + 3;
      lVar25 = lVar33 - uVar31;
      do {
        _auStack_88 = pauVar24[-1];
        iVar22 = (int)((*(float *)(auStack_88 + uVar36 * 4) - fVar41) * 64.0 * fVar40);
        iVar28 = 0;
        if ((-1 < iVar22) && (iVar28 = iVar22, 0x3f < iVar22)) {
          iVar28 = 0x3f;
        }
        *(int *)*pauVar24 = iVar28;
        lVar30 = (longlong)iVar28;
        *(int *)(param_4 + lVar30 * 6 + 4) = *(int *)(param_4 + lVar30 * 6 + 4) + 1;
        auVar38 = minps(*(undefined1 (*) [16])(param_4 + lVar30 * 6),pauVar24[-3]);
        auVar39 = maxps(*(undefined1 (*) [16])(param_4 + lVar30 * 6 + 2),pauVar24[-2]);
        pauVar24 = pauVar24 + 6;
        *(undefined1 (*) [16])(param_4 + lVar30 * 6) = auVar38;
        *(undefined1 (*) [16])(param_4 + lVar30 * 6 + 2) = auVar39;
        lVar25 = lVar25 + -1;
      } while (lVar25 != 0);
    }
    *(undefined4 *)param_5[4] = *(undefined4 *)(param_4 + 4);
    lVar25 = 0x1f;
    uVar8 = param_4[1];
    lVar30 = 0x1f;
    *(undefined8 *)*param_5 = *param_4;
    *(undefined8 *)(*param_5 + 8) = uVar8;
    uVar8 = param_4[3];
    *(undefined8 *)param_5[1] = param_4[2];
    *(undefined8 *)(param_5[1] + 8) = uVar8;
    auVar38 = *param_5;
    pauVar24 = param_5;
    pauVar26 = (undefined1 (*) [16])(param_4 + 8);
    do {
      iVar28 = *(int *)pauVar24[4] + *(int *)pauVar26[1];
      *(int *)pauVar24[9] = iVar28;
      auVar38 = minps(auVar38,pauVar26[-1]);
      auVar39 = maxps(pauVar24[1],*pauVar26);
      pauVar24[5] = auVar38;
      pauVar24[6] = auVar39;
      *(int *)pauVar24[0xe] = *(int *)pauVar26[4] + iVar28;
      auVar38 = minps(auVar38,pauVar26[2]);
      auVar39 = maxps(auVar39,pauVar26[3]);
      pauVar24[10] = auVar38;
      pauVar24[0xb] = auVar39;
      lVar30 = lVar30 + -1;
      pauVar24 = pauVar24 + 10;
      pauVar26 = pauVar26 + 6;
    } while (lVar30 != 0);
    *(undefined4 *)(param_5[0x13a] + 4) = *(undefined4 *)(param_4 + 0x17e);
    uVar8 = param_4[0x17b];
    *(undefined8 *)param_5[0x138] = param_4[0x17a];
    *(undefined8 *)(param_5[0x138] + 8) = uVar8;
    uVar8 = param_4[0x17d];
    *(undefined8 *)param_5[0x139] = param_4[0x17c];
    *(undefined8 *)(param_5[0x139] + 8) = uVar8;
    pauVar24 = param_5 + 0x134;
    pauVar26 = (undefined1 (*) [16])(param_4 + 0x174);
    do {
      iVar28 = *(int *)(pauVar24[6] + 4) + *(int *)pauVar26[2];
      *(int *)(pauVar24[1] + 4) = iVar28;
      auVar39 = minps(pauVar24[4],*pauVar26);
      auVar38 = maxps(pauVar24[5],pauVar26[1]);
      pauVar24[-1] = auVar39;
      *pauVar24 = auVar38;
      *(int *)(pauVar24[-4] + 4) = *(int *)pauVar26[-1] + iVar28;
      auVar39 = minps(auVar39,pauVar26[-3]);
      auVar38 = maxps(auVar38,pauVar26[-2]);
      pauVar24[-6] = auVar39;
      pauVar24[-5] = auVar38;
      lVar25 = lVar25 + -1;
      pauVar24 = pauVar24 + -10;
      pauVar26 = pauVar26 + -6;
    } while (lVar25 != 0);
    fVar40 = 3.4028235e+38;
    pauVar24 = param_5 + 3;
    uVar36 = uVar37;
    do {
      uVar29 = (uint)uVar36;
      fVar44 = *(float *)(pauVar24[-2] + 4) - *(float *)(pauVar24[-3] + 4);
      fVar46 = *(float *)(pauVar24[-2] + 8) - *(float *)(pauVar24[-3] + 8);
      fVar41 = *(float *)(*pauVar24 + 4) - *(float *)(pauVar24[-1] + 4);
      fVar42 = *(float *)(*pauVar24 + 8) - *(float *)(pauVar24[-1] + 8);
      fVar46 = (*(float *)pauVar24[-2] - *(float *)pauVar24[-3]) * (fVar46 + fVar44) +
               fVar46 * fVar44;
      fVar41 = (*(float *)*pauVar24 - *(float *)pauVar24[-1]) * (fVar42 + fVar41) + fVar42 * fVar41;
      fVar45 = *(float *)(pauVar24[3] + 4) - *(float *)(pauVar24[2] + 4);
      fVar47 = *(float *)(pauVar24[3] + 8) - *(float *)(pauVar24[2] + 8);
      fVar42 = *(float *)(pauVar24[5] + 4) - *(float *)(pauVar24[4] + 4);
      fVar44 = *(float *)(pauVar24[5] + 8) - *(float *)(pauVar24[4] + 8);
      fVar46 = (float)*(int *)(pauVar24[1] + 4) * (fVar41 + fVar41) +
               (float)*(int *)pauVar24[1] * (fVar46 + fVar46);
      fVar41 = fVar46;
      if (fVar40 <= fVar46) {
        fVar41 = fVar40;
      }
      fVar45 = (*(float *)pauVar24[3] - *(float *)pauVar24[2]) * (fVar47 + fVar45) + fVar47 * fVar45
      ;
      fVar42 = (*(float *)pauVar24[5] - *(float *)pauVar24[4]) * (fVar44 + fVar42) + fVar44 * fVar42
      ;
      fVar44 = *(float *)(pauVar24[8] + 4) - *(float *)(pauVar24[7] + 4);
      fVar47 = *(float *)(pauVar24[8] + 8) - *(float *)(pauVar24[7] + 8);
      fVar45 = (float)*(int *)(pauVar24[6] + 4) * (fVar42 + fVar42) +
               (float)*(int *)pauVar24[6] * (fVar45 + fVar45);
      fVar42 = fVar45;
      if (fVar41 <= fVar45) {
        fVar42 = fVar41;
      }
      fVar43 = (*(float *)pauVar24[8] - *(float *)pauVar24[7]) * (fVar47 + fVar44) + fVar47 * fVar44
      ;
      fVar44 = *(float *)(pauVar24[10] + 4) - *(float *)(pauVar24[9] + 4);
      fVar47 = *(float *)(pauVar24[10] + 8) - *(float *)(pauVar24[9] + 8);
      uVar21 = uVar29;
      if (fVar40 <= fVar46) {
        uVar21 = (uint)uVar37;
      }
      uVar20 = uVar29 + 1;
      if (fVar41 <= fVar45) {
        uVar20 = uVar21;
      }
      fVar40 = (*(float *)pauVar24[10] - *(float *)pauVar24[9]) * (fVar47 + fVar44) +
               fVar47 * fVar44;
      fVar40 = (float)*(int *)(pauVar24[0xb] + 4) * (fVar40 + fVar40) +
               (float)*(int *)pauVar24[0xb] * (fVar43 + fVar43);
      uVar21 = uVar29 + 2;
      if (fVar42 <= fVar40) {
        uVar21 = uVar20;
        fVar40 = fVar42;
      }
      uVar37 = (ulonglong)uVar21;
      uVar36 = (ulonglong)(uVar29 + 3);
      pauVar24 = pauVar24 + 0xf;
    } while ((int)(uVar29 + 3) < 0x3f);
    iVar28 = *(int *)(param_1 + 0x38);
    lVar35 = (longlong)iVar28;
    iVar22 = -1;
    lVar25 = *(longlong *)(param_1 + 0x30);
    *(int *)(param_1 + 0x38) = iVar28 + 1;
    lVar30 = (longlong)(int)uVar21;
    auVar39 = minps(param_5[lVar30 * 5],param_5[lVar30 * 5 + 2]);
    auVar38 = maxps(param_5[lVar30 * 5 + 1],param_5[lVar30 * 5 + 3]);
    *(undefined8 *)(lVar25 + 0x20 + lVar35 * 0x50) = 0;
    *(undefined8 *)(lVar25 + 0x34 + lVar35 * 0x50) = 0xffffffffffffffff;
    *(undefined8 *)(lVar25 + 0x28 + lVar35 * 0x50) = 0;
    *(undefined8 *)(lVar25 + 0x3c + lVar35 * 0x50) = 0;
    *(undefined1 (*) [16])(lVar25 + lVar35 * 0x50) = auVar39;
    *(undefined1 (*) [16])(lVar25 + 0x10 + lVar35 * 0x50) = auVar38;
    *(uint *)(lVar25 + 0x30 + lVar35 * 0x50) = uVar19;
    *(undefined2 *)(lVar25 + 0x44 + lVar35 * 0x50) = 0;
    if (0 < lVar33) {
      pauVar24 = param_2;
      pauVar26 = param_2 + -6;
      do {
        pauVar27 = pauVar26;
        if (*(int *)pauVar24[3] <= (int)uVar21) {
          uVar8 = *(undefined8 *)(*pauVar24 + 8);
          iVar22 = iVar22 + 1;
          uVar17 = *(undefined4 *)pauVar26[6];
          uVar1 = *(undefined4 *)(pauVar26[6] + 4);
          uVar2 = *(undefined4 *)(pauVar26[6] + 8);
          uVar3 = *(undefined4 *)(pauVar26[6] + 0xc);
          pauVar27 = pauVar26 + 6;
          uVar4 = *(undefined4 *)pauVar26[7];
          uVar5 = *(undefined4 *)(pauVar26[7] + 4);
          uVar6 = *(undefined4 *)(pauVar26[7] + 8);
          uVar7 = *(undefined4 *)(pauVar26[7] + 0xc);
          uVar9 = *(undefined8 *)pauVar26[8];
          uVar10 = *(undefined8 *)(pauVar26[8] + 8);
          uVar11 = *(undefined8 *)pauVar26[9];
          uVar12 = *(undefined8 *)(pauVar26[9] + 8);
          uVar13 = *(undefined8 *)pauVar26[10];
          uVar14 = *(undefined8 *)(pauVar26[10] + 8);
          uVar15 = *(undefined8 *)pauVar26[0xb];
          uVar16 = *(undefined8 *)(pauVar26[0xb] + 8);
          *(undefined8 *)*pauVar27 = *(undefined8 *)*pauVar24;
          *(undefined8 *)(pauVar26[6] + 8) = uVar8;
          uVar8 = *(undefined8 *)(pauVar24[1] + 8);
          *(undefined8 *)pauVar26[7] = *(undefined8 *)pauVar24[1];
          *(undefined8 *)(pauVar26[7] + 8) = uVar8;
          uVar8 = *(undefined8 *)(pauVar24[2] + 8);
          *(undefined8 *)pauVar26[8] = *(undefined8 *)pauVar24[2];
          *(undefined8 *)(pauVar26[8] + 8) = uVar8;
          uVar8 = *(undefined8 *)(pauVar24[3] + 8);
          *(undefined8 *)pauVar26[9] = *(undefined8 *)pauVar24[3];
          *(undefined8 *)(pauVar26[9] + 8) = uVar8;
          pauVar26[10] = pauVar24[4];
          pauVar26[0xb] = pauVar24[5];
          *(undefined4 *)*pauVar24 = uVar17;
          *(undefined4 *)(*pauVar24 + 4) = uVar1;
          *(undefined4 *)(*pauVar24 + 8) = uVar2;
          *(undefined4 *)(*pauVar24 + 0xc) = uVar3;
          *(undefined4 *)pauVar24[1] = uVar4;
          *(undefined4 *)(pauVar24[1] + 4) = uVar5;
          *(undefined4 *)(pauVar24[1] + 8) = uVar6;
          *(undefined4 *)(pauVar24[1] + 0xc) = uVar7;
          *(undefined8 *)pauVar24[2] = uVar9;
          *(undefined8 *)(pauVar24[2] + 8) = uVar10;
          *(undefined8 *)pauVar24[3] = uVar11;
          *(undefined8 *)(pauVar24[3] + 8) = uVar12;
          *(undefined8 *)pauVar24[4] = uVar13;
          *(undefined8 *)(pauVar24[4] + 8) = uVar14;
          *(undefined8 *)pauVar24[5] = uVar15;
          *(undefined8 *)(pauVar24[5] + 8) = uVar16;
        }
        pauVar24 = pauVar24 + 6;
        lVar33 = lVar33 + -1;
        pauVar26 = pauVar27;
      } while (lVar33 != 0);
    }
    uVar17 = FUN_142ccb1b0(param_1,param_2,iVar22 + 1,param_4,param_5);
    *(undefined4 *)(lVar25 + 0x34 + lVar35 * 0x50) = uVar17;
    iVar18 = FUN_142ccb1b0(param_1,param_2 + ((longlong)iVar22 + 1) * 6,param_3 - (iVar22 + 1),
                           param_4,param_5);
    *(int *)(lVar25 + 0x38 + lVar35 * 0x50) = iVar18;
    lVar33 = *(longlong *)(param_1 + 0x30);
    lVar30 = (longlong)*(int *)(lVar25 + 0x34 + lVar35 * 0x50) * 0x50;
    iVar22 = *(int *)(lVar33 + 0x40 + (longlong)iVar18 * 0x50);
    if (iVar22 < *(int *)(lVar30 + 0x40 + lVar33)) {
      iVar22 = *(int *)(lVar30 + 0x40 + lVar33);
    }
    *(int *)(lVar25 + 0x40 + lVar35 * 0x50) = iVar22 + 1;
    *(ushort *)(lVar25 + 0x44 + lVar35 * 0x50) =
         *(ushort *)(lVar33 + 0x44 + (longlong)iVar18 * 0x50) | *(ushort *)(lVar30 + 0x44 + lVar33);
  }
  else {
    auVar38 = *param_2;
    auVar39 = param_2[1];
    pauVar24 = param_2;
    if (1 < lVar33) {
      do {
        auVar38 = minps(auVar38,pauVar24[6]);
        auVar39 = maxps(auVar39,pauVar24[7]);
        lVar25 = lVar25 + -1;
        pauVar24 = pauVar24 + 6;
      } while (lVar25 != 0);
    }
    fVar40 = auVar39._0_4_ - auVar38._0_4_;
    fVar41 = auVar39._4_4_ - auVar38._4_4_;
    fVar42 = auVar39._8_4_ - auVar38._8_4_;
    if ((fVar40 <= fVar41) || (fVar40 <= fVar42)) {
      uVar17 = 2;
      if (fVar42 < fVar41) {
        uVar17 = 1;
      }
    }
    else {
      uVar17 = 0;
    }
    iVar28 = *(int *)(param_1 + 0x38);
    lVar30 = (longlong)iVar28;
    uVar29 = param_3 >> 1;
    lVar33 = *(longlong *)(param_1 + 0x30);
    *(int *)(param_1 + 0x38) = iVar28 + 1;
    *(undefined8 *)(lVar33 + 0x20 + lVar30 * 0x50) = 0;
    *(undefined8 *)(lVar33 + 0x28 + lVar30 * 0x50) = 0;
    *(undefined8 *)(lVar33 + 0x3c + lVar30 * 0x50) = 0;
    *(undefined4 *)(lVar33 + 0x30 + lVar30 * 0x50) = uVar17;
    *(undefined2 *)(lVar33 + 0x44 + lVar30 * 0x50) = 0;
    *(undefined1 (*) [16])(lVar33 + lVar30 * 0x50) = auVar38;
    *(undefined8 *)(lVar33 + 0x34 + lVar30 * 0x50) = 0xffffffffffffffff;
    *(undefined1 (*) [16])(lVar33 + 0x10 + lVar30 * 0x50) = auVar39;
    uVar17 = FUN_142ccb1b0(param_1,param_2,uVar29,param_4,param_5);
    *(undefined4 *)(lVar33 + 0x34 + lVar30 * 0x50) = uVar17;
    iVar18 = FUN_142ccb1b0(param_1,param_2 + (ulonglong)uVar29 * 6,param_3 - uVar29,param_4,param_5)
    ;
    *(int *)(lVar33 + 0x38 + lVar30 * 0x50) = iVar18;
    lVar25 = *(longlong *)(param_1 + 0x30);
    lVar35 = (longlong)*(int *)(lVar33 + 0x34 + lVar30 * 0x50) * 0x50;
    iVar22 = *(int *)(lVar25 + 0x40 + (longlong)iVar18 * 0x50);
    if (iVar22 < *(int *)(lVar35 + 0x40 + lVar25)) {
      iVar22 = *(int *)(lVar35 + 0x40 + lVar25);
    }
    *(int *)(lVar33 + 0x40 + lVar30 * 0x50) = iVar22 + 1;
    *(ushort *)(lVar33 + 0x44 + lVar30 * 0x50) =
         *(ushort *)(lVar25 + 0x44 + (longlong)iVar18 * 0x50) | *(ushort *)(lVar35 + 0x44 + lVar25);
  }
  return iVar28;
}

