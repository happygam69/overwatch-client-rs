
void FUN_142ce0540(longlong *param_1)

{
  float *pfVar1;
  short sVar2;
  longlong lVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  float fVar21;
  float fVar22;
  float fVar23;
  float fVar24;
  float fVar25;
  float fVar26;
  float fVar27;
  float fVar28;
  float fVar29;
  float fVar30;
  float fVar31;
  float fVar32;
  float fVar33;
  float fVar34;
  float fVar35;
  float fVar36;
  float fVar37;
  float fVar38;
  float fVar39;
  float fVar40;
  float fVar41;
  float fVar42;
  float fVar43;
  float fVar44;
  float fVar45;
  float fVar46;
  float fVar47;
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
  float fVar58;
  undefined8 uVar59;
  short *psVar60;
  float *pfVar61;
  longlong lVar62;
  longlong lVar63;
  float *pfVar64;
  float *pfVar65;
  float *pfVar66;
  uint uVar67;
  ulonglong uVar68;
  
  sVar2 = *(short *)((longlong)param_1 + 0xea);
  uVar68 = (ulonglong)sVar2;
  if (*(short *)((longlong)param_1 + 0xfa) < 1) {
    if (sVar2 < *(short *)((longlong)param_1 + 0xe4)) {
      lVar62 = uVar68 << 4;
      do {
        lVar63 = param_1[0x29];
        uVar67 = (int)uVar68 + 1;
        uVar68 = (ulonglong)uVar67;
        uVar59 = ((undefined8 *)(lVar62 + *param_1))[1];
        *(undefined8 *)(lVar62 + lVar63) = *(undefined8 *)(lVar62 + *param_1);
        ((undefined8 *)(lVar62 + lVar63))[1] = uVar59;
        lVar62 = lVar62 + 0x10;
      } while ((int)uVar67 < (int)*(short *)((longlong)param_1 + 0xe4));
    }
  }
  else if (sVar2 < *(short *)((longlong)param_1 + 0xe4)) {
    lVar62 = uVar68 * 8;
    lVar63 = uVar68 << 4;
    do {
      lVar3 = param_1[0x2f];
      uVar67 = (int)uVar68 + 1;
      uVar68 = (ulonglong)uVar67;
      psVar60 = (short *)(param_1[0xc] + lVar62);
      lVar62 = lVar62 + 8;
      pfVar1 = (float *)(lVar63 + param_1[0xb]);
      fVar4 = *pfVar1;
      fVar5 = pfVar1[1];
      fVar6 = pfVar1[2];
      fVar7 = pfVar1[3];
      pfVar1 = (float *)(lVar63 + *param_1);
      fVar8 = *pfVar1;
      fVar9 = pfVar1[1];
      fVar10 = pfVar1[2];
      pfVar64 = (float *)((longlong)*psVar60 * 0x40 + lVar3);
      pfVar65 = (float *)((longlong)psVar60[1] * 0x40 + lVar3);
      pfVar66 = (float *)((longlong)psVar60[2] * 0x40 + lVar3);
      pfVar61 = (float *)((longlong)psVar60[3] * 0x40 + lVar3);
      fVar11 = pfVar64[5];
      fVar12 = pfVar64[6];
      fVar13 = pfVar64[7];
      fVar14 = pfVar64[1];
      fVar15 = pfVar64[2];
      fVar16 = pfVar64[3];
      fVar17 = pfVar64[9];
      fVar18 = pfVar64[10];
      fVar19 = pfVar64[0xb];
      fVar20 = pfVar65[1];
      fVar21 = pfVar65[2];
      fVar22 = pfVar65[3];
      fVar23 = pfVar64[0xd];
      fVar24 = pfVar64[0xe];
      fVar25 = pfVar64[0xf];
      fVar26 = pfVar66[1];
      fVar27 = pfVar66[2];
      fVar28 = pfVar66[3];
      fVar29 = pfVar61[1];
      fVar30 = pfVar61[2];
      fVar31 = pfVar61[3];
      fVar32 = pfVar65[0xd];
      fVar33 = pfVar65[0xe];
      fVar34 = pfVar65[0xf];
      fVar35 = pfVar66[0xd];
      fVar36 = pfVar66[0xe];
      fVar37 = pfVar66[0xf];
      fVar38 = pfVar61[0xd];
      fVar39 = pfVar61[0xe];
      fVar40 = pfVar61[0xf];
      fVar41 = pfVar65[9];
      fVar42 = pfVar65[10];
      fVar43 = pfVar65[0xb];
      fVar44 = pfVar65[5];
      fVar45 = pfVar65[6];
      fVar46 = pfVar65[7];
      fVar47 = pfVar66[9];
      fVar48 = pfVar66[10];
      fVar49 = pfVar66[0xb];
      fVar50 = pfVar61[9];
      fVar51 = pfVar61[10];
      fVar52 = pfVar61[0xb];
      fVar53 = pfVar66[5];
      fVar54 = pfVar66[6];
      fVar55 = pfVar66[7];
      fVar56 = pfVar61[5];
      fVar57 = pfVar61[6];
      fVar58 = pfVar61[7];
      pfVar1 = (float *)(lVar63 + param_1[0x29]);
      *pfVar1 = (fVar8 * *pfVar64 + pfVar64[0xc] + fVar9 * pfVar64[4] + fVar10 * pfVar64[8]) * fVar4
                + 0.0 + (fVar8 * *pfVar65 + pfVar65[0xc] + fVar9 * pfVar65[4] + fVar10 * pfVar65[8])
                        * fVar5 +
                (fVar8 * *pfVar66 + pfVar66[0xc] + fVar9 * pfVar66[4] + fVar10 * pfVar66[8]) * fVar6
                + (fVar8 * *pfVar61 + pfVar61[0xc] + fVar9 * pfVar61[4] + fVar10 * pfVar61[8]) *
                  fVar7;
      pfVar1[1] = (fVar8 * fVar14 + fVar23 + fVar9 * fVar11 + fVar10 * fVar17) * fVar4 + 0.0 +
                  (fVar8 * fVar20 + fVar32 + fVar9 * fVar44 + fVar10 * fVar41) * fVar5 +
                  (fVar8 * fVar26 + fVar35 + fVar9 * fVar53 + fVar10 * fVar47) * fVar6 +
                  (fVar8 * fVar29 + fVar38 + fVar9 * fVar56 + fVar10 * fVar50) * fVar7;
      pfVar1[2] = (fVar8 * fVar15 + fVar24 + fVar9 * fVar12 + fVar10 * fVar18) * fVar4 + 0.0 +
                  (fVar8 * fVar21 + fVar33 + fVar9 * fVar45 + fVar10 * fVar42) * fVar5 +
                  (fVar8 * fVar27 + fVar36 + fVar9 * fVar54 + fVar10 * fVar48) * fVar6 +
                  (fVar8 * fVar30 + fVar39 + fVar9 * fVar57 + fVar10 * fVar51) * fVar7;
      pfVar1[3] = (fVar8 * fVar16 + fVar25 + fVar9 * fVar13 + fVar10 * fVar19) * fVar4 + 0.0 +
                  (fVar8 * fVar22 + fVar34 + fVar9 * fVar46 + fVar10 * fVar43) * fVar5 +
                  (fVar8 * fVar28 + fVar37 + fVar9 * fVar55 + fVar10 * fVar49) * fVar6 +
                  (fVar8 * fVar31 + fVar40 + fVar9 * fVar58 + fVar10 * fVar52) * fVar7;
      lVar63 = lVar63 + 0x10;
    } while ((int)uVar67 < (int)*(short *)((longlong)param_1 + 0xe4));
    return;
  }
  return;
}

