
void FUN_142ce4ae0(longlong param_1,float param_2)

{
  float *pfVar1;
  float *pfVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  longlong lVar6;
  longlong lVar7;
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
  longlong lVar19;
  ulonglong uVar20;
  ulonglong uVar21;
  longlong lVar22;
  longlong lVar23;
  uint uVar24;
  ulonglong uVar25;
  float fVar26;
  float fVar27;
  float fVar28;
  float fVar29;
  
  uVar20 = 0;
  uVar21 = uVar20;
  uVar25 = uVar20;
  if (0 < *(short *)(param_1 + 0xf6)) {
    do {
      lVar23 = *(longlong *)(param_1 + 0x88);
      uVar24 = (int)uVar25 + 1;
      lVar6 = *(longlong *)(param_1 + 0x110);
      lVar7 = *(longlong *)(param_1 + 0x90);
      lVar22 = (longlong)*(short *)(lVar23 + 2 + uVar20);
      lVar19 = (longlong)*(short *)(lVar23 + uVar20);
      lVar23 = (longlong)*(short *)(lVar23 + 4 + uVar20);
      fVar3 = *(float *)(uVar21 + 4 + lVar7);
      fVar4 = *(float *)(uVar21 + 8 + lVar7);
      uVar20 = uVar20 + 6;
      pfVar1 = (float *)(lVar6 + lVar22 * 0x10);
      fVar8 = *pfVar1;
      fVar9 = pfVar1[1];
      fVar10 = pfVar1[2];
      fVar11 = pfVar1[3];
      pfVar1 = (float *)(lVar6 + lVar19 * 0x10);
      pfVar2 = (float *)(lVar6 + lVar23 * 0x10);
      fVar12 = *pfVar2;
      fVar13 = pfVar2[1];
      fVar14 = pfVar2[2];
      fVar15 = pfVar2[3];
      fVar5 = *(float *)(uVar21 + lVar7);
      fVar26 = (fVar12 - (fVar8 + *pfVar1 + fVar12) * 0.33333334) * param_2;
      fVar27 = (fVar13 - (fVar9 + pfVar1[1] + fVar13) * 0.33333334) * param_2;
      fVar28 = (fVar14 - (fVar10 + pfVar1[2] + fVar14) * 0.33333334) * param_2;
      fVar29 = (fVar15 - (fVar11 + pfVar1[3] + fVar15) * 0.33333334) * param_2;
      pfVar1 = (float *)(lVar6 + lVar19 * 0x10);
      fVar16 = pfVar1[1];
      fVar17 = pfVar1[2];
      fVar18 = pfVar1[3];
      pfVar2 = (float *)(lVar6 + lVar19 * 0x10);
      *pfVar2 = fVar5 * fVar26 + *pfVar1;
      pfVar2[1] = fVar5 * fVar27 + fVar16;
      pfVar2[2] = fVar5 * fVar28 + fVar17;
      pfVar2[3] = fVar5 * fVar29 + fVar18;
      pfVar1 = (float *)(*(longlong *)(param_1 + 0x110) + lVar22 * 0x10);
      *pfVar1 = fVar8 + fVar3 * fVar26;
      pfVar1[1] = fVar9 + fVar3 * fVar27;
      pfVar1[2] = fVar10 + fVar3 * fVar28;
      pfVar1[3] = fVar11 + fVar3 * fVar29;
      pfVar1 = (float *)(*(longlong *)(param_1 + 0x110) + lVar23 * 0x10);
      *pfVar1 = fVar12 + fVar4 * fVar26;
      pfVar1[1] = fVar13 + fVar4 * fVar27;
      pfVar1[2] = fVar14 + fVar4 * fVar28;
      pfVar1[3] = fVar15 + fVar4 * fVar29;
      uVar21 = uVar21 + 0xc;
      uVar25 = (ulonglong)uVar24;
    } while ((int)uVar24 < (int)*(short *)(param_1 + 0xf6));
  }
  return;
}

