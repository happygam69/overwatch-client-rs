// FUN_14209c420 undefined FUN_14209c420(void)
// size 706
// callers: []
// callees: [{"name": "FUN_14209a5b0", "address": "14209a5b0"}, {"name": "FUN_142efe2b0", "address": "142efe2b0"}]


// WARNING: Instruction at (ram,0x00014209cfe3) overlaps instruction at (ram,0x00014209cfe2)
// 
// WARNING: Control flow encountered bad instruction data
// WARNING: Removing unreachable block (ram,0x00014209c8b0)
// WARNING: Removing unreachable block (ram,0x00014209c8c3)
// WARNING: Removing unreachable block (ram,0x00014209c8c6)
// WARNING: Removing unreachable block (ram,0x00014209c7fd)
// WARNING: Removing unreachable block (ram,0x00014209c810)
// WARNING: Removing unreachable block (ram,0x00014209c813)
// WARNING: Removing unreachable block (ram,0x00014209cd63)
// WARNING: Removing unreachable block (ram,0x00014209cd3a)
// WARNING: Removing unreachable block (ram,0x00014209cd40)
// WARNING: Removing unreachable block (ram,0x0001420b3537)
// WARNING: Removing unreachable block (ram,0x00014209cd48)
// WARNING: Removing unreachable block (ram,0x00014209e145)
// WARNING: Removing unreachable block (ram,0x00014209e14a)
// WARNING: Removing unreachable block (ram,0x00014209e18f)
// WARNING: Removing unreachable block (ram,0x00014209e24a)
// WARNING: Removing unreachable block (ram,0x00014209e24c)
// WARNING: Removing unreachable block (ram,0x00014209e25a)
// WARNING: Removing unreachable block (ram,0x00014209e242)
// WARNING: Removing unreachable block (ram,0x00014209e248)
// WARNING: Removing unreachable block (ram,0x24542348)
// WARNING: Removing unreachable block (ram,0x00014209e24e)
// WARNING: Removing unreachable block (ram,0x00014209e25e)
// WARNING: Removing unreachable block (ram,0x00014209e266)
// WARNING: Removing unreachable block (ram,0x00014209e262)
// WARNING: Removing unreachable block (ram,0x00014209e27b)
// WARNING: Removing unreachable block (ram,0x00014209e27f)
// WARNING: Removing unreachable block (ram,0x00014209e283)
// WARNING: Removing unreachable block (ram,0x00014209cd5a)
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_14209c420(longlong param_1)

{
  int *piVar1;
  float *pfVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  char cVar6;
  undefined1 uVar7;
  int iVar8;
  ulonglong uVar9;
  undefined8 uVar10;
  int iVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  undefined4 uVar15;
  undefined4 uVar16;
  double dVar17;
  int iVar18;
  char cVar19;
  int iVar20;
  longlong lVar21;
  undefined1 *puVar22;
  undefined8 *puVar23;
  undefined4 *puVar24;
  undefined4 *puVar25;
  undefined8 uVar26;
  int iVar27;
  uint uVar28;
  undefined2 uVar34;
  longlong lVar29;
  ulonglong uVar30;
  float *pfVar31;
  ushort *puVar32;
  ulonglong uVar33;
  char *pcVar35;
  uint *puVar36;
  undefined8 uVar37;
  float *pfVar38;
  undefined8 *puVar39;
  undefined4 *puVar40;
  uint *puVar41;
  ushort uVar42;
  longlong lVar43;
  uint *puVar44;
  float *pfVar45;
  longlong lVar46;
  uint uVar47;
  uint uVar48;
  bool bVar49;
  undefined4 uVar50;
  float fVar51;
  float fVar52;
  float fVar53;
  float fVar54;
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
  undefined1 auStack_228 [52];
  short local_1f4 [2];
  longlong lStack_1f0;
  longlong local_1e8;
  undefined8 local_1e0;
  float local_1c8;
  longlong local_1a8;
  undefined4 local_128 [12];
  int local_f8;
  int iStack_f4;
  undefined4 uStack_f0;
  int iStack_ec;
  undefined8 local_e8;
  int local_e0;
  ulonglong local_d8;
  
  dVar17 = _DAT_1441407f8;
  fVar56 = _DAT_143a7fde4;
  puVar40 = local_128;
  puVar39 = (undefined8 *)auStack_228;
  puVar22 = auStack_228;
  local_d8 = _DAT_143ac5f40 ^ (ulonglong)auStack_228;
  local_1c8 = _DAT_143a7fde4;
  lVar46 = (longlong)*(int *)(param_1 + 0x28);
  FUN_14209a5b0(*(longlong *)(param_1 + 0x20),lVar46 * 0x10 + *(longlong *)(param_1 + 0x20),
                &LAB_14209ad60);
  *(undefined4 *)(param_1 + 0x38) = 0;
  if (0 < lVar46) {
    lVar21 = 0;
    do {
      lVar29 = *(longlong *)(param_1 + 0x20);
      lVar43 = lVar21 + 1;
      iVar20 = *(int *)(lVar29 + lVar21 * 0x10);
      iVar8 = *(int *)(lVar29 + 4 + lVar21 * 0x10);
      if (iVar20 != iVar8) {
        cVar19 = *(char *)(lVar29 + 8 + lVar21 * 0x10);
        cVar6 = *(char *)(lVar29 + 9 + lVar21 * 0x10);
        iStack_ec = *(int *)(lVar29 + 0xc + lVar21 * 0x10);
        uStack_f0._0_2_ = CONCAT11(cVar6,cVar19);
        local_e0 = 1;
        if (lVar43 < lVar46) {
          pcVar35 = (char *)(lVar43 * 0x10 + 8 + lVar29);
          do {
            if ((((2 < local_e0) || (*(int *)(pcVar35 + -8) != iVar20)) ||
                (*(int *)(pcVar35 + -4) != iVar8)) ||
               ((*pcVar35 != cVar19 || (pcVar35[1] != cVar6)))) break;
            piVar1 = (int *)(pcVar35 + 4);
            lVar43 = lVar43 + 1;
            pcVar35 = pcVar35 + 0x10;
            (&iStack_ec)[local_e0] = *piVar1;
            local_e0 = local_e0 + 1;
          } while (lVar43 < lVar46);
        }
        iVar18 = local_e0;
        iVar11 = *(int *)(param_1 + 0x3c) * 2;
        iVar27 = iVar11 >> 1;
        uVar48 = *(int *)(param_1 + 0x38) + 1;
        local_f8 = iVar20;
        iStack_f4 = iVar8;
        if (iVar27 < (int)uVar48) {
          uVar28 = uVar48;
          if ((iVar27 != 0) && (uVar28 = iVar27 + (iVar11 >> 2), (int)uVar28 < (int)uVar48)) {
            uVar28 = uVar48;
          }
          lVar21 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar28 * 0x1c,1);
          if (lVar21 == 0) {
            lVar21 = *(longlong *)(param_1 + 0x30);
            uVar48 = *(uint *)(param_1 + 0x3c) >> 0x1f;
            uVar28 = (int)(*(uint *)(param_1 + 0x3c) * 2) >> 1;
            if (lVar21 == 0) goto LAB_14209c62f;
          }
          else {
            uVar48 = 0;
          }
          uVar47 = *(uint *)(param_1 + 0x38);
          if ((int)uVar28 < (int)*(uint *)(param_1 + 0x38)) {
            uVar47 = uVar28;
          }
          local_1e0 = FUN_142efe2b0(lVar21,*(undefined8 *)(param_1 + 0x30),
                                    (longlong)(int)uVar47 * 0x1c);
          if (-1 < *(int *)(param_1 + 0x3c)) {
            func_0x000140578190(&PTR_PTR_143a01d18,*(undefined8 *)(param_1 + 0x30));
          }
          *(undefined8 *)(param_1 + 0x30) = local_1e0;
          *(uint *)(param_1 + 0x3c) = uVar28 & 0x7fffffff | uVar48 << 0x1f;
          *(uint *)(param_1 + 0x38) = uVar47;
        }
        lVar29 = (longlong)*(int *)(param_1 + 0x38) * 0x1c;
        lVar21 = *(longlong *)(param_1 + 0x30);
        piVar1 = (int *)(lVar29 + lVar21);
        *piVar1 = local_f8;
        piVar1[1] = iStack_f4;
        piVar1[2] = uStack_f0;
        piVar1[3] = iStack_ec;
        *(undefined8 *)(lVar29 + 0x10 + lVar21) = local_e8;
        *(int *)(lVar29 + 0x18 + lVar21) = iVar18;
        *(int *)(param_1 + 0x38) = *(int *)(param_1 + 0x38) + 1;
      }
LAB_14209c62f:
      lVar21 = lVar43;
    } while (lVar43 < lVar46);
  }
  func_0x00014202f800(*(undefined8 *)(param_1 + 0x50),local_1f4);
  if (local_1f4[0] != -1) {
    uVar30 = *(longlong *)(*(longlong *)(param_1 + 0x50) + 8) + 0x1e2421a4798a328;
    uVar30 = (uVar30 >> 0x22 | uVar30 * 0x40000000) ^ 0xe1379e3cb308170d;
    lVar46 = *(longlong *)((uVar30 >> 0x2b | uVar30 << 0x15) + 0x28);
    *(undefined4 *)(param_1 + 0x48) = 0;
    uVar30 = lVar46 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799;
    lVar46 = uVar30 + 0xb9e8ebfc25914309;
    local_1e8 = lVar46;
    local_1a8 = (longlong)*(int *)(param_1 + 0x38);
    puVar22 = auStack_228;
    if (0 < (longlong)*(int *)(param_1 + 0x38)) {
      lVar21 = uVar30 + 0xb9e8ebfc25914315;
      lVar43 = 0;
      local_1e0 = 0;
      lStack_1f0 = lVar21;
      do {
        puVar41 = (uint *)(lVar43 * 0x1c + *(longlong *)(param_1 + 0x30));
        if (*(char *)(lVar46 + 8) != '\0') {
                    // WARNING: Subroutine does not return
          puVar39[-1] = 0x14209c789;
          FUN_1407a2610(lVar21);
        }
        lVar43 = (ulonglong)(*puVar41 & 0xfff) * 0x10;
        uVar30 = (*(ulonglong *)(lVar46 + 0x18) ^ 0x73cc01350b9bc072) + 0x704e4dbd364c5bd3;
        uVar30 = uVar30 >> 0x26 | uVar30 * 0x4000000;
        iVar20 = *(int *)(lVar43 + 0x18317a531d116c14 + uVar30);
        if (iVar20 != 0) {
          puVar36 = *(uint **)(lVar43 + 0x18317a531d116c0c + uVar30);
          puVar44 = puVar36 + (ulonglong)(iVar20 - 1) * 4;
          for (; puVar36 <= puVar44; puVar36 = puVar36 + 4) {
            if (*puVar36 == *puVar41) {
              lVar43 = *(longlong *)(puVar36 + 2);
              goto LAB_14209c7f4;
            }
          }
        }
        lVar43 = 0;
LAB_14209c7f4:
        puVar39[0xd] = lVar43;
        if (*(char *)(lVar46 + 8) != '\0') {
                    // WARNING: Subroutine does not return
          puVar39[-1] = 0x14209c835;
          FUN_1407a2610(lVar21);
        }
        uVar30 = (*(ulonglong *)(lVar46 + 0x18) ^ 0x73cc01350b9bc072) + 0x704e4dbd364c5bd3;
        uVar30 = uVar30 >> 0x26 | uVar30 * 0x4000000;
        lVar29 = (ulonglong)(puVar41[1] & 0xfff) * 0x10;
        iVar20 = *(int *)(lVar29 + 0x18317a531d116c14 + uVar30);
        if (iVar20 != 0) {
          puVar36 = *(uint **)(lVar29 + 0x18317a531d116c0c + uVar30);
          puVar44 = puVar36 + (ulonglong)(iVar20 - 1) * 4;
          for (; puVar36 <= puVar44; puVar36 = puVar36 + 4) {
            if (*puVar36 == puVar41[1]) {
              lVar29 = *(longlong *)(puVar36 + 2);
              goto LAB_14209c8a7;
            }
          }
        }
        lVar29 = 0;
LAB_14209c8a7:
        puVar39[5] = lVar29;
        fVar60 = 0.0;
        fVar59 = 0.0;
        fVar58 = 0.0;
        fVar57 = 0.0;
        if (lVar43 != lVar29) {
          if ((lVar43 == 0) || ((char)puVar41[2] != '\0')) {
            cVar19 = '\0';
          }
          else {
            cVar19 = '\x01';
          }
          *(char *)(puVar39 + 4) = cVar19;
          if ((lVar29 == 0) || (*(char *)((longlong)puVar41 + 9) != '\0')) {
            bVar49 = false;
          }
          else {
            bVar49 = true;
          }
          if ((cVar19 != '\0') || (bVar49)) {
            lVar43 = (longlong)(int)puVar41[6];
            fVar61 = 0.0;
            uVar42 = 1;
            uVar37 = 0xffff0000ffffffff;
            if (0 < lVar43) {
              puVar41 = puVar41 + 3;
              fVar62 = fVar57;
              fVar63 = fVar58;
              fVar64 = fVar59;
              fVar65 = fVar60;
              do {
                pfVar45 = (float *)((longlong)(int)*puVar41 * 0x110 + *(longlong *)(param_1 + 0x10))
                ;
                uVar48 = (uint)*(short *)(pfVar45 + 0x40);
                if (0 < *(short *)(pfVar45 + 0x40)) {
                  pfVar2 = pfVar45 + 0x30;
                  if (cVar19 == '\0') {
                    iVar20 = 0;
                    lVar46 = 0;
                    if (3 < (int)uVar48) {
                      pfVar31 = pfVar45 + 0x10;
                      uVar28 = (uVar48 - 4 >> 2) + 1;
                      puVar32 = (ushort *)((longlong)pfVar45 + 0x52);
                      uVar30 = (ulonglong)uVar28;
                      iVar20 = uVar28 * 4;
                      lVar46 = (ulonglong)uVar28 * 4;
                      do {
                        if (pfVar31[-0xc] < fVar61) {
                          fVar57 = pfVar31[-0x10];
                          fVar58 = pfVar31[-0xf];
                          fVar59 = pfVar31[-0xe];
                          fVar60 = pfVar31[-0xd];
                          fVar62 = *pfVar2;
                          fVar63 = pfVar45[0x31];
                          fVar64 = pfVar45[0x32];
                          fVar65 = pfVar45[0x33];
                          if (bVar49) {
                            uVar42 = puVar32[-0x19];
                            pfVar38 = pfVar45 + 0x3e;
                            fVar57 = fVar62 * 0.01 + fVar57;
                            fVar58 = fVar63 * 0.01 + fVar58;
                            fVar59 = fVar64 * 0.01 + fVar59;
                            fVar60 = fVar65 * 0.01 + fVar60;
                          }
                          else {
                            uVar42 = puVar32[-0x18];
                            pfVar38 = pfVar45 + 0x3c;
                          }
                          uVar37 = *(undefined8 *)pfVar38;
                          fVar61 = pfVar31[-0xc];
                        }
                        if (*pfVar31 < fVar61) {
                          fVar57 = pfVar31[-4];
                          fVar58 = pfVar31[-3];
                          fVar59 = pfVar31[-2];
                          fVar60 = pfVar31[-1];
                          fVar62 = *pfVar2;
                          fVar63 = pfVar45[0x31];
                          fVar64 = pfVar45[0x32];
                          fVar65 = pfVar45[0x33];
                          if (bVar49) {
                            uVar42 = puVar32[-1];
                            pfVar38 = pfVar45 + 0x3e;
                            fVar57 = fVar62 * 0.01 + fVar57;
                            fVar58 = fVar63 * 0.01 + fVar58;
                            fVar59 = fVar64 * 0.01 + fVar59;
                            fVar60 = fVar65 * 0.01 + fVar60;
                          }
                          else {
                            uVar42 = *puVar32;
                            pfVar38 = pfVar45 + 0x3c;
                          }
                          uVar37 = *(undefined8 *)pfVar38;
                          fVar61 = *pfVar31;
                        }
                        if (pfVar31[0xc] < fVar61) {
                          fVar57 = pfVar31[8];
                          fVar58 = pfVar31[9];
                          fVar59 = pfVar31[10];
                          fVar60 = pfVar31[0xb];
                          fVar62 = *pfVar2;
                          fVar63 = pfVar45[0x31];
                          fVar64 = pfVar45[0x32];
                          fVar65 = pfVar45[0x33];
                          if (bVar49) {
                            uVar42 = puVar32[0x17];
                            pfVar38 = pfVar45 + 0x3e;
                            fVar57 = fVar62 * 0.01 + fVar57;
                            fVar58 = fVar63 * 0.01 + fVar58;
                            fVar59 = fVar64 * 0.01 + fVar59;
                            fVar60 = fVar65 * 0.01 + fVar60;
                          }
                          else {
                            uVar42 = puVar32[0x18];
                            pfVar38 = pfVar45 + 0x3c;
                          }
                          uVar37 = *(undefined8 *)pfVar38;
                          fVar61 = pfVar31[0xc];
                        }
                        if (pfVar31[0x18] < fVar61) {
                          fVar57 = pfVar31[0x14];
                          fVar58 = pfVar31[0x15];
                          fVar59 = pfVar31[0x16];
                          fVar60 = pfVar31[0x17];
                          fVar62 = *pfVar2;
                          fVar63 = pfVar45[0x31];
                          fVar64 = pfVar45[0x32];
                          fVar65 = pfVar45[0x33];
                          if (bVar49) {
                            uVar42 = puVar32[0x2f];
                            pfVar38 = pfVar45 + 0x3e;
                            fVar57 = fVar62 * 0.01 + fVar57;
                            fVar58 = fVar63 * 0.01 + fVar58;
                            fVar59 = fVar64 * 0.01 + fVar59;
                            fVar60 = fVar65 * 0.01 + fVar60;
                          }
                          else {
                            uVar42 = puVar32[0x30];
                            pfVar38 = pfVar45 + 0x3c;
                          }
                          uVar37 = *(undefined8 *)pfVar38;
                          fVar61 = pfVar31[0x18];
                        }
                        pfVar31 = pfVar31 + 0x30;
                        puVar32 = puVar32 + 0x60;
                        uVar30 = uVar30 - 1;
                      } while (uVar30 != 0);
                      if ((int)uVar48 <= iVar20) goto LAB_14209cbcb;
                    }
                    pfVar31 = pfVar45 + lVar46 * 0xc;
                    puVar32 = (ushort *)((longlong)iVar20 * 0x30 + 0x22 + (longlong)pfVar45);
                    uVar30 = (ulonglong)(uVar48 - iVar20);
                    do {
                      if (pfVar31[4] < fVar61) {
                        fVar57 = *pfVar31;
                        fVar58 = pfVar31[1];
                        fVar59 = pfVar31[2];
                        fVar60 = pfVar31[3];
                        fVar62 = *pfVar2;
                        fVar63 = pfVar45[0x31];
                        fVar64 = pfVar45[0x32];
                        fVar65 = pfVar45[0x33];
                        if (bVar49) {
                          uVar42 = puVar32[-1];
                          pfVar38 = pfVar45 + 0x3e;
                          fVar57 = fVar62 * 0.01 + fVar57;
                          fVar58 = fVar63 * 0.01 + fVar58;
                          fVar59 = fVar64 * 0.01 + fVar59;
                          fVar60 = fVar65 * 0.01 + fVar60;
                        }
                        else {
                          uVar42 = *puVar32;
                          pfVar38 = pfVar45 + 0x3c;
                        }
                        uVar37 = *(undefined8 *)pfVar38;
                        fVar61 = pfVar31[4];
                      }
                      pfVar31 = pfVar31 + 0xc;
                      puVar32 = puVar32 + 0x18;
                      uVar30 = uVar30 - 1;
                    } while (uVar30 != 0);
                  }
                  else {
                    uVar30 = (ulonglong)uVar48;
                    puVar32 = (ushort *)((longlong)pfVar45 + 0x22);
                    pfVar31 = pfVar45;
                    do {
                      if (pfVar31[4] < fVar61) {
                        fVar62 = *pfVar2;
                        fVar63 = pfVar45[0x31];
                        fVar64 = pfVar45[0x32];
                        fVar65 = pfVar45[0x33];
                        if (bVar49) {
                          uVar42 = puVar32[-1];
                          fVar57 = *pfVar31 + fVar62 * 0.01;
                          fVar58 = pfVar31[1] + fVar63 * 0.01;
                          fVar59 = pfVar31[2] + fVar64 * 0.01;
                          fVar60 = pfVar31[3] + fVar65 * 0.01;
                          pfVar38 = pfVar45 + 0x3e;
                        }
                        else {
                          uVar42 = *puVar32;
                          fVar57 = *pfVar31 - fVar62 * 0.01;
                          fVar58 = pfVar31[1] - fVar63 * 0.01;
                          fVar59 = pfVar31[2] - fVar64 * 0.01;
                          fVar60 = pfVar31[3] - fVar65 * 0.01;
                          pfVar38 = pfVar45 + 0x3c;
                        }
                        uVar37 = *(undefined8 *)pfVar38;
                        fVar61 = pfVar31[4];
                      }
                      puVar32 = puVar32 + 0x18;
                      pfVar31 = pfVar31 + 0xc;
                      uVar30 = uVar30 - 1;
                    } while (uVar30 != 0);
                  }
LAB_14209cbcb:
                  cVar19 = *(char *)(puVar39 + 4);
                }
                puVar41 = puVar41 + 1;
                lVar43 = lVar43 + -1;
              } while (lVar43 != 0);
              if ((fVar61 <= -0.5) &&
                 ((((short)((ulonglong)uVar37 >> 0x30) != -1 || ((int)uVar37 != -1)) ||
                  ((short)((ulonglong)uVar37 >> 0x20) != 0)))) {
                if (bVar49) {
                  lVar46 = puVar39[5];
                  lVar21 = puVar39[0xd];
                }
                else {
                  lVar46 = puVar39[0xd];
                  lVar21 = puVar39[5];
                }
                puVar39[-1] = 0x14209cc45;
                func_0x000142018990(puVar40 + -0x1e,puVar40 + -0x1c,(longlong)puVar39 + 0x54,
                                    puVar39 + 10);
                uVar50 = *(undefined4 *)((longlong)puVar39 + 0x54);
                uVar30 = *(ulonglong *)(puVar40 + -0x1e);
                uVar9 = *(ulonglong *)(lVar46 + 0x110 + (ulonglong)*(uint *)(puVar39 + 10) * 8);
                uVar33 = *(ulonglong *)(puVar40 + -0x1c) & uVar9;
                uVar33 = uVar33 - (uVar33 >> 1 & 0x5555555555555555);
                uVar33 = (uVar33 >> 2 & 0x3333333333333333) + (uVar33 & 0x3333333333333333);
                uVar33 = *(ulonglong *)
                          (*(longlong *)(lVar46 + 0x80) +
                          ((((uVar33 >> 4) + uVar33 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38
                           ) + (ulonglong)
                               *(byte *)((ulonglong)*(uint *)(puVar39 + 10) + 0x130 + lVar46)) * 8);
                puVar39[5] = ((uVar33 >> 0x38 | uVar33 << 8) + 0x4d79452d486f9431 ^
                              *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) +
                             0xcd85133c0ae6db91 ^ (ulonglong)DAT_1438480f3;
                puVar39[-1] = 0x14209cd28;
                func_0x000140543440();
                uVar30 = (puVar39[5] << 0x2b | (ulonglong)puVar39[5] >> 0x15) &
                         (longlong)-(int)((uVar30 & uVar9) >> ((byte)uVar50 & 0x3f));
                puVar39[-1] = 0x14209cd91;
                puVar22 = (undefined1 *)func_0x0001407b0820(puVar39 + 6);
                uVar7 = *puVar22;
                puVar39[-1] = 0x14209cd9c;
                cVar19 = func_0x000141c5d780(lVar46,uVar7);
                if ((uVar30 == 0) || (cVar19 == '\0')) {
                  puVar39[-1] = 0x14209ceca;
                  func_0x000142048160(puVar40 + -0x1a,puVar40 + -0x18,(longlong)puVar39 + 0x5c,
                                      puVar39 + 0xb);
                  uVar50 = *(undefined4 *)((longlong)puVar39 + 0x5c);
                  uVar30 = *(ulonglong *)(puVar40 + -0x1a);
                  uVar9 = *(ulonglong *)(lVar46 + 0x110 + (ulonglong)*(uint *)(puVar39 + 0xb) * 8);
                  uVar33 = *(ulonglong *)(puVar40 + -0x18) & uVar9;
                  uVar33 = uVar33 - (uVar33 >> 1 & 0x5555555555555555);
                  uVar33 = (uVar33 >> 2 & 0x3333333333333333) + (uVar33 & 0x3333333333333333);
                  uVar33 = *(ulonglong *)
                            (*(longlong *)(lVar46 + 0x80) +
                            ((((uVar33 >> 4) + uVar33 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >>
                             0x38) + (ulonglong)
                                     *(byte *)((ulonglong)*(uint *)(puVar39 + 0xb) + 0x130 + lVar46)
                            ) * 8);
                  puVar23 = puVar39 + 5;
                  uVar33 = ((uVar33 >> 0x38 | uVar33 << 8) + 0x4d79452d486f9431 ^
                            *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) +
                           0xcd85133c0ae6db91 ^ (ulonglong)DAT_1438480f3;
                  bVar49 = (POPCOUNT(uVar33 & 0xff) & 1U) == 0;
                  puVar39[5] = uVar33;
                  puVar39[-1] = 0x14209cfad;
                  pcVar35 = (char *)func_0x000140543440(puVar23);
                  if (bVar49) {
                    if (!bVar49) goto code_r0x00014209cfb6;
LAB_14209cfeb:
                    uVar33 = puVar39[5];
                  }
                  else {
                    if (!bVar49) goto LAB_14209cfeb;
                    *pcVar35 = *pcVar35 + (char)pcVar35;
code_r0x00014209cfb6:
                    uVar26 = *puVar39;
                    uVar34 = (undefined2)((ulonglong)puVar23 >> 8);
                    uVar10 = rdtsc();
                    puVar40 = (undefined4 *)(ulonglong)((int)puVar40 + 0x952184c5);
                    uVar42 = (ushort)puVar39[1];
                    uVar37 = CONCAT71((int7)((ulonglong)uVar37 >> 8),0x86);
                    puVar39[1] = 0x14209cfd6;
                    func_0x00014209e551(-(char)puVar23,
                                        CONCAT62((int6)(CONCAT44((int)(uVar33 >> 0x20),
                                                                 (int)((ulonglong)uVar10 >> 0x20))
                                                       >> 0x10),
                                                 CONCAT11((char)((ulonglong)uVar10 >> 0x28) + ';',
                                                          (char)((ulonglong)uVar10 >> 0x20))));
                    uVar10 = puVar39[2];
                    cVar19 = 0xffffffd7 < (uint)uVar26;
                    puVar39[2] = &UNK_14209cfe7;
                    uVar33 = func_0x0001420ad6d2(CONCAT11(-((char)((ushort)uVar34 >> 8) + -0x1a),
                                                          (char)uVar34 + '`'),uVar10);
                    pcVar35 = (char *)((ulonglong)((uint)uVar26 + 0x28) - 0x74b7ff85);
                    *pcVar35 = *pcVar35 + 'D' + cVar19;
                    uVar33 = uVar33 & 0xffffffffffffff28;
                    puVar39 = puVar39 + 3;
                  }
                  uVar30 = (uVar33 << 0x2b | uVar33 >> 0x15) &
                           (longlong)-(int)((uVar30 & uVar9) >> ((byte)uVar50 & 0x3f));
                  if (uVar30 == 0) goto LAB_14209d2bf;
                  *(undefined8 *)((longlong)puVar39 + -8) = 0x14209d015;
                  func_0x000142cba7a0(uVar37);
                  lVar43 = *(longlong *)(uVar30 + 0x30);
                  if (lVar43 != 0) {
                    *(undefined8 *)((longlong)puVar39 + -8) = 0x14209d031;
                    FUN_1420d0ff0(puVar40 + -0x14,lVar43,uVar37);
                    fVar56 = (float)puVar40[-0x11];
                    fVar3 = (float)puVar40[-0x13];
                    fVar4 = (float)puVar40[-0x12];
                    fVar5 = (float)puVar40[-0x14];
                    *(undefined8 *)(puVar40 + -2) = 0;
                    *puVar40 = 0xffffffff;
                    puVar40[1] = 0;
                    *(undefined8 *)(puVar40 + 2) = 0;
                    fVar51 = (fVar62 * fVar3 - fVar63 * fVar5) + fVar64 * fVar56;
                    fVar53 = fVar57 - (float)puVar40[-0x10];
                    fVar54 = fVar58 - (float)puVar40[-0xf];
                    fVar55 = fVar59 - (float)puVar40[-0xe];
                    fVar12 = (float)puVar40[-0x14];
                    fVar13 = (float)puVar40[-0x13];
                    fVar14 = (float)puVar40[-0x12];
                    fVar52 = (fVar53 * fVar13 - fVar54 * fVar12) + fVar55 * fVar56;
                    *(undefined8 *)(puVar40 + -0xc) = 0;
                    *(undefined8 *)(puVar40 + -10) = 0;
                    *(undefined8 *)(puVar40 + -8) = 0;
                    *(undefined8 *)(puVar40 + -6) = 0;
                    *(undefined8 *)(puVar40 + -4) = 0xc7efffffe0000000;
                    *(undefined8 *)((longlong)puVar39 + -8) = 0x14209d14e;
                    uVar26 = func_0x000140564e70(lVar43);
                    puVar40[6] = (((fVar55 * fVar12 - fVar53 * fVar14) + fVar54 * fVar56) * fVar14 -
                                 fVar52 * fVar13) * 2.0 + fVar53;
                    puVar40[7] = (fVar52 * fVar12 -
                                 ((fVar54 * fVar14 - fVar55 * fVar13) + fVar53 * fVar56) * fVar14) *
                                 2.0 + fVar54;
                    *(undefined8 *)(puVar40 + 4) = uVar26;
                    *(undefined8 *)((longlong)puVar39 + -8) = 0x14209d16f;
                    uVar50 = FUN_1426ce1e4((fVar51 * fVar5 -
                                           ((fVar63 * fVar4 - fVar64 * fVar3) + fVar62 * fVar56) *
                                           fVar4) * 2.0 + fVar63,
                                           (((fVar64 * fVar5 - fVar62 * fVar4) + fVar63 * fVar56) *
                                            fVar4 - fVar51 * fVar3) * 2.0 + fVar62);
                    puVar40[8] = uVar50;
                    puVar40[9] = _DAT_143a1aa78;
                    puVar40[10] = _DAT_143a1aa7c;
                    puVar40[0xb] = 0;
                    *(undefined8 *)((longlong)puVar39 + -8) = 0x14209d1a4;
                    func_0x0001409c4b20(lVar43,uVar37,puVar40 + -0xc);
                    fVar56 = *(float *)((longlong)puVar39 + 0x60);
                  }
                  if ((short)uVar42 < 0) {
                    uVar42 = 1;
                  }
                  *(undefined8 *)((longlong)puVar39 + -8) = 0x14209d1bd;
                  puVar24 = (undefined4 *)FUN_14209aad0(param_1 + 0x40);
                  puVar24[4] = *(undefined4 *)(lVar46 + 0x138);
                  puVar25 = (undefined4 *)(lVar21 + 0x138);
                  if (lVar21 == 0) {
                    puVar25 = (undefined4 *)&DAT_1441880e8;
                  }
                  puVar24[5] = *puVar25;
                  puVar24[8] = fVar57;
                  puVar24[9] = fVar58;
                  puVar24[10] = fVar59;
                  puVar24[0xb] = fVar60;
                  puVar24[0xc] = fVar62;
                  puVar24[0xd] = fVar63;
                  puVar24[0xe] = fVar64;
                  puVar24[0xf] = fVar65;
                  puVar24[0x10] = -fVar61;
                  *(ushort *)(puVar24 + 0x15) = uVar42;
                }
                else {
                  uVar26 = *(undefined8 *)(uVar30 + 0x90);
                  if ((((short)((ulonglong)uVar26 >> 0x30) != -1) || ((int)uVar26 != -1)) ||
                     (((short)((ulonglong)uVar26 >> 0x20) != 0 ||
                      (dVar17 < (double)fVar56 + *(double *)(uVar30 + 0xc0))))) goto LAB_14209d2bf;
                  *(double *)(uVar30 + 0xc0) = dVar17;
                  if (*(longlong *)(uVar30 + 0x128) != 0) {
                    puVar39[-1] = 0x14209ce1d;
                    iVar20 = func_0x000142086f00();
                    if (iVar20 == 1) goto LAB_14209d2bf;
                  }
                  if ((short)uVar42 < 0) {
                    lVar43 = *(longlong *)(uVar30 + 0x250);
                    uVar42 = 1;
                    if (lVar43 != 0) {
                      puVar39[-1] = 0x14209ce4a;
                      FUN_141b3c890(lVar43,puVar40 + 0xc,1);
                      uVar42 = *(ushort *)(puVar40 + 0xc) & 0x7fff;
                    }
                  }
                  puVar39[-1] = 0x14209ce5e;
                  puVar23 = (undefined8 *)func_0x000142cba7a0(uVar37);
                  puVar39[-1] = 0x14209ce6a;
                  puVar24 = (undefined4 *)FUN_14209aad0(param_1 + 0x40);
                  puVar24[4] = *(undefined4 *)(lVar46 + 0x138);
                  puVar25 = (undefined4 *)(lVar21 + 0x138);
                  if (lVar21 == 0) {
                    puVar25 = (undefined4 *)&DAT_1441880e8;
                  }
                  puVar24[5] = *puVar25;
                  puVar24[8] = fVar57;
                  puVar24[9] = fVar58;
                  puVar24[10] = fVar59;
                  puVar24[0xb] = fVar60;
                  puVar24[0xc] = fVar62;
                  puVar24[0xd] = fVar63;
                  puVar24[0xe] = fVar64;
                  puVar24[0xf] = fVar65;
                  puVar24[0x10] = -fVar61;
                  *(ushort *)(puVar24 + 0x15) = uVar42;
                  *(undefined8 *)(puVar24 + 2) = *puVar23;
                }
                lVar46 = ((longlong)*(int *)(param_1 + 0x3060) + 1) * 0x60;
                *(undefined4 *)(lVar46 + param_1) = *puVar24;
                *(undefined4 *)(lVar46 + 4 + param_1) = puVar24[1];
                *(undefined8 *)(lVar46 + 8 + param_1) = *(undefined8 *)(puVar24 + 2);
                *(undefined4 *)(lVar46 + 0x10 + param_1) = puVar24[4];
                *(undefined4 *)(lVar46 + 0x14 + param_1) = puVar24[5];
                uVar50 = puVar24[9];
                uVar15 = puVar24[10];
                uVar16 = puVar24[0xb];
                puVar25 = (undefined4 *)(lVar46 + 0x20 + param_1);
                *puVar25 = puVar24[8];
                puVar25[1] = uVar50;
                puVar25[2] = uVar15;
                puVar25[3] = uVar16;
                uVar37 = *(undefined8 *)(puVar24 + 0xe);
                puVar23 = (undefined8 *)(lVar46 + 0x30 + param_1);
                *puVar23 = *(undefined8 *)(puVar24 + 0xc);
                puVar23[1] = uVar37;
                *(undefined4 *)(lVar46 + 0x40 + param_1) = puVar24[0x10];
                *(undefined4 *)(lVar46 + 0x44 + param_1) = puVar24[0x11];
                *(undefined4 *)(lVar46 + 0x48 + param_1) = puVar24[0x12];
                *(undefined4 *)(lVar46 + 0x4c + param_1) = puVar24[0x13];
                *(undefined4 *)(lVar46 + 0x50 + param_1) = puVar24[0x14];
                *(undefined2 *)(lVar46 + 0x54 + param_1) = *(undefined2 *)(puVar24 + 0x15);
                uVar48 = *(int *)(param_1 + 0x3060) + 1U & 0x8000007f;
                if ((int)uVar48 < 0) {
                  uVar48 = (uVar48 - 1 | 0xffffff80) + 1;
                }
                *(uint *)(param_1 + 0x3060) = uVar48;
                iVar20 = *(int *)(param_1 + 0x3064) + 1;
                if (0x80 < iVar20) {
                  iVar20 = 0x80;
                }
                *(int *)(param_1 + 0x3064) = iVar20;
              }
LAB_14209d2bf:
              lVar21 = *(longlong *)((longlong)puVar39 + 0x38);
              lVar46 = *(longlong *)((longlong)puVar39 + 0x40);
            }
          }
        }
        lVar43 = *(longlong *)((longlong)puVar39 + 0x48) + 1;
        *(longlong *)((longlong)puVar39 + 0x48) = lVar43;
        puVar22 = (undefined1 *)puVar39;
      } while (lVar43 < *(longlong *)(puVar40 + -0x20));
    }
    *(undefined4 *)(param_1 + 0x3068 + (longlong)*(int *)(param_1 + 0x3158) * 4) =
         *(undefined4 *)(param_1 + 0x48);
    *(int *)(param_1 + 0x3158) = (*(int *)(param_1 + 0x3158) + 1) % 0x3c;
    iVar20 = *(int *)(param_1 + 0x315c);
    if (*(int *)(param_1 + 0x315c) < *(int *)(param_1 + 0x48)) {
      iVar20 = *(int *)(param_1 + 0x48);
    }
    *(int *)(param_1 + 0x315c) = iVar20;
  }
  uVar30 = *(ulonglong *)(puVar40 + 0x14);
                    // WARNING: Subroutine does not return
  *(undefined8 *)(puVar22 + -8) = 0x14209d399;
  FUN_1426c3d40(uVar30 ^ (ulonglong)puVar22);
}

