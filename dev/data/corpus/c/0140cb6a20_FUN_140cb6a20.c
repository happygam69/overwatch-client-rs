
// WARNING: Instruction at (ram,0x000140cb6e45) overlaps instruction at (ram,0x000140cb6e43)
// 
// WARNING: Control flow encountered bad instruction data
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_140cb6a20(longlong *param_1,char param_2)

{
  byte *pbVar1;
  undefined4 uVar2;
  code *pcVar3;
  int ****ppppiVar4;
  undefined8 uVar5;
  int iVar6;
  int iVar7;
  int iVar8;
  longlong lVar9;
  int ******ppppppiVar10;
  int ******ppppppiVar11;
  int *piVar12;
  char *pcVar13;
  longlong *plVar14;
  undefined8 uVar15;
  longlong lVar16;
  byte bVar17;
  uint uVar18;
  uint uVar19;
  int ******ppppppiVar20;
  ulonglong uVar21;
  ulonglong uVar23;
  ulonglong uVar24;
  uint *puVar25;
  int ******ppppppiVar26;
  int *piVar27;
  int ******ppppppiVar28;
  ulonglong uVar29;
  int iVar30;
  int *****pppppiVar31;
  char *pcVar32;
  byte bVar33;
  ulonglong in_R10;
  undefined1 *puVar34;
  bool bVar35;
  bool bVar36;
  char cVar37;
  char cVar38;
  float fVar39;
  float fVar40;
  int extraout_XMM0_Da;
  int extraout_XMM0_Db;
  int extraout_XMM0_Dc;
  int extraout_XMM0_Dd;
  float fVar41;
  int aiStack_f8 [2];
  undefined1 auStack_f0 [8];
  int *****apppppiStack_e8 [2];
  uint uStack_d8;
  byte abStack_d4 [12];
  int *****apppppiStack_c8 [2];
  undefined4 uStack_b8;
  float fStack_b4;
  undefined8 uStack_b0;
  ulonglong auStack_a8 [2];
  undefined4 uStack_98;
  float fStack_94;
  undefined8 uStack_90;
  undefined4 uStack_88;
  float fStack_84;
  undefined4 uStack_80;
  undefined4 uStack_7c;
  float fStack_78;
  undefined4 uStack_74;
  ulonglong local_68;
  int ****local_5f [6];
  char *pcVar22;
  
  ppppppiVar28 = (int ******)local_5f;
  ppppppiVar26 = (int ******)aiStack_f8;
  piVar27 = aiStack_f8;
  piVar12 = aiStack_f8;
  local_68 = _DAT_143ac5f40 ^ (ulonglong)aiStack_f8;
  uVar19 = *(uint *)(param_1 + 0x21a);
  bVar35 = (uVar19 >> 1 & 1) != 0;
  puVar34 = (undefined1 *)register0x00000020;
  fVar39 = (float)func_0x000140ca71c0(param_1,bVar35,1);
  fVar41 = 0.02;
  if (0.02 <= fVar39) {
    fVar41 = fVar39;
  }
  fVar40 = (float)func_0x000140ca70f0(param_1,bVar35,1);
  uStack_74 = 0xffffffff;
  fVar39 = fVar41 * 0.1;
  if (fVar41 * 0.1 <= fVar40) {
    fVar39 = fVar40;
  }
  uStack_98 = 0;
  uStack_90 = 0;
  fStack_b4 = fVar39 + fVar41;
  uStack_b8 = 0;
  uStack_b0 = 0;
  uStack_88 = 0;
  uStack_80 = 0;
  uStack_7c = 0;
  fStack_94 = fVar41;
  fStack_84 = fStack_b4;
  fStack_78 = fVar41;
  func_0x000142cbd160(param_1[0x35b],&uStack_98);
  (**(code **)(*param_1 + 0x98))(param_1);
  lVar9 = 0x5b4;
  if ((uVar19 >> 1 & 1) == 0) {
    lVar9 = 0x5a8;
  }
  fVar40 = *(float *)(lVar9 + (longlong)param_1);
  fVar39 = fVar39 + fVar40;
  FUN_140ca4eb0(param_1,fVar41,fVar39);
  *(float *)(param_1 + 0x34e) = (fVar39 * 0.5 + fVar41) - fVar40;
  if (param_2 == '\0') goto LAB_140cb6f67;
  pppppiVar31 = (int *****)&uStack_d8;
  uVar29 = 0x1e2421a4798a328;
  uVar19 = 0xb308170d;
  uVar24 = (param_1[1] + 0x1e2421a4798a328U >> 0x22 | (param_1[1] + 0x1e2421a4798a328U) * 0x40000000
           ) ^ 0xe1379e3cb308170d;
  uVar23 = uVar24 >> 0x2b;
  puVar25 = (uint *)(uVar23 | uVar24 << 0x15);
  func_0x000142018990(auStack_a8,&uStack_b8,abStack_d4);
  uVar24 = *(ulonglong *)(puVar25 + (ulonglong)uStack_d8 * 2 + 0x44) & CONCAT44(fStack_b4,uStack_b8)
  ;
  iVar30 = (int)((*(ulonglong *)(puVar25 + (ulonglong)uStack_d8 * 2 + 0x44) & auStack_a8[0]) >>
                (abStack_d4[0] & 0x3f));
  uVar24 = uVar24 - (uVar24 >> 1 & 0x5555555555555555);
  uVar24 = (uVar24 >> 2 & 0x3333333333333333) + (uVar24 & 0x3333333333333333);
  uVar24 = *(ulonglong *)
            (*(longlong *)(puVar25 + 0x20) +
            ((((uVar24 >> 4) + uVar24 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)*(byte *)((ulonglong)uStack_d8 + 0x130 + (longlong)puVar25)) * 8);
  ppppppiVar20 = apppppiStack_c8;
  cVar38 = '\0';
  apppppiStack_c8[0] =
       (int *****)
       (((uVar24 >> 0x38 | uVar24 << 8) + 0x4d79452d486f9431 ^
         *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
       (ulonglong)DAT_1438480f3);
  cVar37 = (longlong)apppppiStack_c8[0] < 0;
  ppppppiVar10 = (int ******)func_0x000140543440();
  iVar6 = (int)ppppppiVar10;
  ppppppiVar11 = (int ******)apppppiStack_c8[0];
  if (cVar38 == cVar37) {
    if (cVar38 == cVar37) {
      if (cVar38 == cVar37) {
        piVar27 = aiStack_f8;
        if (cVar38 != cVar37) {
          *(int *)ppppppiVar10 = *(int *)ppppppiVar10 + iVar6;
          piVar12 = aiStack_f8;
          goto code_r0x000140cb6cdd;
        }
      }
      else {
        *(char *)ppppppiVar10 = *(char *)ppppppiVar10 + (char)ppppppiVar10;
        ppppppiVar11 = ppppppiVar10;
        piVar27 = aiStack_f8;
      }
      goto code_r0x000140cb6ce9;
    }
    ppppppiVar28 = (int ******)(ulonglong)((int)ppppppiVar28 - 0x1c);
    uVar24 = (ulonglong)(iVar6 + 0xe423b69b);
    uVar18 = (int)ppppppiVar20 - 0x4f;
    uVar21 = (ulonglong)uVar18;
    piVar27 = (int *)auStack_f0;
    if (SCARRY4((int)ppppppiVar20,-0x4f)) {
      cVar37 = (char)uVar23;
      puVar25 = (uint *)CONCAT71((int7)((ulonglong)puVar25 >> 8),cVar37 + '|');
      ppppppiVar20 = (int ******)
                     CONCAT71((uint7)CONCAT21((short)(uVar18 >> 0x10),-(char)(uVar18 >> 8)),0xd7);
      ppppppiVar26 = apppppiStack_e8;
      bVar35 = false;
      ppppppiVar10 = (int ******)apppppiStack_e8[0];
      iVar30 = aiStack_f8[0];
      apppppiStack_e8[0] = (int *****)ppppppiVar28;
      if (SCARRY1(cVar37,'|')) {
        puVar25 = (uint *)((longlong)ppppppiVar20 * 5 + 0x49);
        *puVar25 = *puVar25 >> 0x10 | *puVar25 << 0x10;
        ppppppiVar20[0xb] = pppppiVar31;
        *(int *)(ppppppiVar20 + 0x10) = extraout_XMM0_Da;
        *(int *)((longlong)ppppppiVar20 + 0x84) = extraout_XMM0_Db;
        *(int *)(ppppppiVar20 + 0x11) = extraout_XMM0_Dc;
        *(int *)((longlong)ppppppiVar20 + 0x8c) = extraout_XMM0_Dd;
        return;
      }
code_r0x000140cb6cd7:
      piVar12 = (int *)ppppppiVar26;
      if (bVar35) {
        return;
      }
      goto code_r0x000140cb6cdd;
    }
  }
  else {
    if (cVar38 == cVar37) {
code_r0x000140cb6cdd:
      iVar30 = iVar30 + -0x12750d84;
      ppppppiVar11 = ppppppiVar10;
      piVar27 = piVar12;
      if (iVar30 < 0) {
        *(char *)ppppppiVar10 = *(char *)ppppppiVar10 + (char)ppppppiVar10;
        if ((ppppppiVar10 != ppppppiVar20) && (*puVar25 < 0xb308170d)) {
          do {
            if ((uVar19 <= *puVar25) || (0xe < (byte)in_R10)) break;
            ppppppiVar20 = ppppppiVar10 + -0xc;
            iVar8 = 0;
            *(undefined8 *)((longlong)piVar12 + -8) = 0x140cc5fa2;
            iVar6 = FUN_142dfc8e0(ppppppiVar20);
            iVar30 = iRam5555555555555595;
            uVar24 = 0;
            if (0 < iRam5555555555555595) {
              do {
                pcVar3 = *(code **)(**(longlong **)(uVar24 * 8 + lRam555555555555558d) + 0x18);
                *(undefined8 *)((longlong)piVar12 + -8) = 0x140cc5fc6;
                iVar7 = (*pcVar3)();
                if (iVar7 == iVar6) {
                  pcVar3 = *(code **)(**(longlong **)(uVar24 * 8 + lRam555555555555558d) + 0x28);
                  *(undefined8 *)((longlong)piVar12 + -8) = 0x140cc6145;
                  iVar8 = (*pcVar3)();
                  goto LAB_140cc5fd7;
                }
                uVar19 = (int)uVar24 + 1;
                uVar24 = (ulonglong)uVar19;
              } while ((int)uVar19 < iVar30);
            }
            uVar24 = 0xff;
LAB_140cc5fd7:
            *(undefined8 *)((longlong)piVar12 + -8) = 0x140cc5fdf;
            iVar6 = FUN_142dfc900(ppppppiVar20);
            iVar30 = *(int *)((longlong)ppppppiVar28 + 0x1c);
            piVar27 = *(int **)((longlong)piVar12 + 0x40);
            if (iVar30 == -1) {
              iVar30 = (uint)*(byte *)(ppppppiVar28 + 2) + *piVar27;
            }
            *(undefined8 *)((longlong)piVar12 + -8) = 0x140cc600d;
            FUN_1406264c0(ppppppiVar28,uVar24 & 0xff,8);
            *(undefined8 *)((longlong)piVar12 + -8) = 0x140cc601f;
            FUN_1406264c0(ppppppiVar28,iVar6 - iVar8 & 0xff,8);
            *(undefined8 *)((longlong)piVar12 + -8) = 0x140cc6024;
            uVar15 = func_0x000140cc71d0();
            ppppiVar4 = (*ppppppiVar20)[2];
            *(undefined8 *)((longlong)piVar12 + -8) = 0x140cc6033;
            lVar9 = (*(code *)ppppiVar4)(ppppppiVar20);
            uVar5 = *(undefined8 *)(lVar9 + 0x10);
            *(undefined8 *)((longlong)piVar12 + -8) = 0x140cc6045;
            FUN_142dfff10(ppppppiVar20,uVar5,ppppppiVar28,uVar15);
            iVar7 = *(int *)((longlong)ppppppiVar28 + 0x1c);
            if (iVar7 == -1) {
              iVar7 = (uint)*(byte *)(ppppppiVar28 + 2) + *piVar27;
            }
            lVar16 = (longlong)(iVar6 - iVar8);
            uVar19 = *(uint *)((longlong)piVar12 + 0xf8);
            uVar18 = (uint)(iVar7 - iVar30) >> 3;
            lVar9 = *(longlong *)
                     (*(longlong *)(*(longlong *)((longlong)piVar12 + 0x50) + 0x70) +
                     (uVar24 & 0xff) * 0x10);
            piVar27 = (int *)(lVar9 + 0x14 + lVar16 * 0x28);
            *piVar27 = *piVar27 + uVar18;
            piVar27 = (int *)(lVar9 + 4 + lVar16 * 0x28);
            *piVar27 = *piVar27 + 1;
            piVar27 = (int *)(lVar9 + lVar16 * 0x28);
            if (uVar19 <= (uint)(iVar7 - iVar30)) {
              *(undefined1 **)((longlong)piVar12 + -8) = &LAB_140cc6157;
              FUN_140cc6270(ppppppiVar28,iVar30);
              break;
            }
            ppppppiVar11 = *(int *******)((longlong)piVar12 + 0xe8);
            uVar19 = uVar19 + (iVar30 - iVar7);
            bVar33 = *(char *)((longlong)piVar12 + 0x30) + 1;
            *(uint *)((longlong)piVar12 + 0xf8) = uVar19;
            *(byte *)((longlong)piVar12 + 0x30) = bVar33;
            pppppiVar31 = *ppppppiVar11;
            if (*pppppiVar31 != (int ****)0x0) {
              *pppppiVar31[1] = (int ***)*pppppiVar31;
              (*pppppiVar31)[1] = (int ***)pppppiVar31[1];
            }
            pppppiVar31[1] = (int ****)0x0;
            *pppppiVar31 = (int ****)0x0;
            LOCK();
            ppppppiVar10 = ppppppiVar10 + -0xb;
            iVar30 = *(int *)ppppppiVar10;
            *(int *)ppppppiVar10 = *(int *)ppppppiVar10 + -1;
            UNLOCK();
            if (iVar30 == 1) {
              ppppiVar4 = (*ppppppiVar20)[1];
              *(undefined8 *)((longlong)piVar12 + -8) = 0x140cc6101;
              (*(code *)ppppiVar4)(ppppppiVar20);
              ppppppiVar11 = *(int *******)((longlong)piVar12 + 0xe8);
              bVar33 = *(byte *)((longlong)piVar12 + 0x30);
            }
            in_R10 = (ulonglong)bVar33;
            piVar27[4] = piVar27[4] + uVar18;
            *piVar27 = *piVar27 + 1;
            if ((int)uVar18 < piVar27[2]) {
              piVar27[2] = uVar18;
            }
            if (piVar27[3] < (int)uVar18) {
              piVar27[3] = uVar18;
            }
            ppppppiVar10 = (int ******)*ppppppiVar11;
            puVar25 = *(uint **)((longlong)piVar12 + 0x38);
          } while (ppppppiVar10 != ppppppiVar11);
        }
        iVar30 = *(int *)((longlong)piVar12 + 0x68);
        *(undefined4 *)((longlong)piVar12 + 0x20) = 4;
        *(undefined8 *)((longlong)piVar12 + -8) = 0x140cc6179;
        FUN_140cc6310(ppppppiVar28,0,iVar30,*(undefined1 *)((longlong)piVar12 + 0xe0));
        *(undefined4 *)((longlong)piVar12 + 0x20) = 4;
        *(undefined8 *)((longlong)piVar12 + -8) = 0x140cc6195;
        FUN_140cc6310(ppppppiVar28,0,iVar30 + 4,*(undefined1 *)((longlong)piVar12 + 0x30));
        return;
      }
    }
    else {
      piVar27 = aiStack_f8;
      if (cVar38 == cVar37) {
        bVar35 = SCARRY4(*(int *)ppppppiVar10,iVar6);
        *(int *)ppppppiVar10 = *(int *)ppppppiVar10 + iVar6;
        goto code_r0x000140cb6cd7;
      }
    }
code_r0x000140cb6ce9:
    uVar29 = (ulonglong)(*(uint *)(ppppppiVar11 + -0xd174e97) & 0x4798a328);
    uVar21 = (longlong)ppppppiVar11 << 0x2b | (ulonglong)ppppppiVar11 >> 0x15;
    uVar24 = (ulonglong)-iVar30;
  }
  if (((uVar21 & uVar24) != 0) && (lVar9 = *(longlong *)((uVar21 & uVar24) + 0x128), lVar9 != 0)) {
    *(undefined8 *)((longlong)piVar27 + -8) = 0x140cb6d1b;
    iVar30 = func_0x000142086f00(lVar9);
    if (iVar30 == 2) {
      *(undefined8 *)((longlong)piVar27 + -8) = 0x140cb6d28;
      iVar30 = FUN_142086e80(lVar9);
      if (iVar30 != 2) goto LAB_140cb6f67;
    }
  }
  pcVar32 = (char *)((longlong)ppppppiVar28 + -0x75);
  uVar24 = (param_1[1] + uVar29 >> 0x22 | (param_1[1] + uVar29) * 0x40000000) ^ 0xe1379e3cb308170d;
  uVar21 = uVar24 >> 0x2b | uVar24 << 0x15;
  *(undefined8 *)((longlong)piVar27 + -8) = 0x140cb6d58;
  func_0x000142001f80((char *)((longlong)ppppppiVar28 + -0x59),
                      (char *)((longlong)ppppppiVar28 + -0x49),
                      (char *)((longlong)ppppppiVar28 + -0x79));
  uVar24 = *(ulonglong *)(uVar21 + 0x110 + (ulonglong)*(uint *)((longlong)ppppppiVar28 + -0x75) * 8)
  ;
  uVar23 = uVar24 & *(ulonglong *)((longlong)ppppppiVar28 + -0x49);
  iVar30 = (int)((uVar24 & *(ulonglong *)((longlong)ppppppiVar28 + -0x59)) >>
                ((byte)*(undefined4 *)((longlong)ppppppiVar28 + -0x79) & 0x3f));
  uVar23 = uVar23 - (uVar23 >> 1 & 0x5555555555555555);
  uVar24 = (uVar23 >> 2 & 0x3333333333333333) + (uVar23 & 0x3333333333333333);
  uVar24 = *(ulonglong *)
            (*(longlong *)(uVar21 + 0x80) +
            ((((uVar24 >> 4) + uVar24 & 0xf0f0f0f0f0f0f0f) * 0x101010101010101 >> 0x38) +
            (ulonglong)
            *(byte *)((ulonglong)*(uint *)((longlong)ppppppiVar28 + -0x75) + 0x130 + uVar21)) * 8);
  pcVar22 = (char *)((longlong)ppppppiVar28 + -0x69);
  bVar35 = false;
  uVar24 = ((uVar24 >> 0x38 | uVar24 << 8) + 0x4d79452d486f9431 ^
            *(ulonglong *)(_DAT_143b79598 + 0x198) ^ 0xec99e783d64e4c83) + 0xcd85133c0ae6db91 ^
           (ulonglong)DAT_1438480f3;
  bVar36 = uVar24 == 0;
  *(ulonglong *)((longlong)ppppppiVar28 + -0x69) = uVar24;
  *(undefined8 *)((longlong)piVar27 + -8) = 0x140cb6e21;
  piVar12 = (int *)func_0x000140543440();
  if (bVar35 || bVar36) {
    if (!bVar35 && !bVar36) {
      uRamea8007ebf68ae881 = (char)piVar12;
                    // WARNING: Bad instruction - Truncating control flow here
      halt_baddata();
    }
  }
  else {
    if (bVar35 || bVar36) {
      iVar30 = iVar30 + -0x72;
      uVar19 = (int)pcVar22 + 0xa21a76b4;
      pcVar22 = (char *)(ulonglong)uVar19;
      uVar23 = rdtsc();
      pcVar13 = (char *)(uVar23 & 0xffffffff);
      if (0xea < (byte)uVar24) {
        *pcVar13 = *pcVar13 + (char)uVar23;
        *pcVar13 = *pcVar13 + (char)uVar23;
        pbVar1 = (byte *)(pcVar13 + -0x75);
        bVar33 = *pbVar1;
        bVar17 = (byte)uVar19;
        *pbVar1 = *pbVar1 + bVar17;
        puVar34[(longlong)pcVar32 * 4 + 0x47] =
             (puVar34[(longlong)pcVar32 * 4 + 0x47] - (char)pcVar32) - CARRY1(bVar33,bVar17);
        pcVar22[-0x7d] = pcVar22[-0x7d] & bVar17;
        *(uint *)(pcVar13 + -0x73) = *(int *)(pcVar13 + -0x73) + uVar19;
        *(char **)((longlong)piVar27 + -8) = pcVar22;
        pcVar13[-0x75] = pcVar13[-0x75] | bVar17;
        return;
      }
    }
    else {
      if (!bVar35 && !bVar36) goto code_r0x000140cb6e5c;
      *piVar12 = *piVar12 + (int)piVar12;
    }
    *(longlong *)(pcVar22 + -0x543877c4) = *(longlong *)(pcVar22 + -0x543877c4) << 4;
  }
code_r0x000140cb6e5c:
  uVar24 = (*(ulonglong *)((longlong)ppppppiVar28 + -0x69) << 0x2b |
           *(ulonglong *)((longlong)ppppppiVar28 + -0x69) >> 0x15) & (longlong)-iVar30;
  lVar9 = *(longlong *)(uVar24 + 0x298);
  if ((lVar9 == 0) || ((*(ulonglong *)(uVar24 + 0x230) & 0x180000000) != 0)) {
    fVar41 = *(float *)(uVar24 + 0xe0);
  }
  else {
    *(undefined8 *)((longlong)piVar27 + -8) = 0x140cb6e9e;
    FUN_1405c2ea0(lVar9,(char *)((longlong)ppppppiVar28 + -0x69));
    fVar41 = *(float *)(uVar24 + 0xe0) * *(float *)((longlong)ppppppiVar28 + -0x69);
  }
  uVar2 = *(undefined4 *)((longlong)param_1 + 0x10ec);
  *(undefined4 *)((longlong)ppppppiVar28 + -0x69) = uVar2;
  *(undefined4 *)((longlong)ppppppiVar28 + -0x65) = uVar2;
  *(undefined4 *)((longlong)ppppppiVar28 + -0x61) = uVar2;
  pcVar32 = (char *)((longlong)ppppppiVar28 + -0x5d);
  pcVar32[0] = '\0';
  pcVar32[1] = '\0';
  pcVar32[2] = '\0';
  pcVar32[3] = '\0';
  *(undefined8 *)((longlong)piVar27 + -8) = 0x140cb6edd;
  FUN_142001a40(uVar24,(char *)((longlong)ppppppiVar28 + -0x69));
  if (1.1920929e-07 < ABS(fVar41 - *(float *)((longlong)param_1 + 0x10ec))) {
    uVar24 = (param_1[1] + uVar29 >> 0x22 | (param_1[1] + uVar29) * 0x40000000) ^ 0xe1379e3cb308170d
    ;
    lVar9 = *(longlong *)((uVar24 >> 0x2b | uVar24 << 0x15) + 0x28);
    *(undefined8 *)((longlong)piVar27 + -8) = 0x140cb6f38;
    plVar14 = (longlong *)
              func_0x000140c28eb0((lVar9 + 0x8de7b99822d387dfU ^ 0x8ef3269b22f53799) +
                                  0xb9e8ebfc25914309);
    if (plVar14 != (longlong *)0x0) {
      pcVar3 = *(code **)(*plVar14 + 0x18);
      *(undefined1 **)((longlong)piVar27 + -8) = &LAB_140cb6f4f;
      (*pcVar3)(plVar14,0x5d);
    }
  }
LAB_140cb6f67:
  uVar24 = *(ulonglong *)((longlong)ppppppiVar28 + -9);
                    // WARNING: Subroutine does not return
  *(undefined8 *)((longlong)piVar27 + -8) = 0x140cb6f73;
  FUN_1426c3d40(uVar24 ^ (ulonglong)piVar27);
}

