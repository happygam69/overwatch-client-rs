
void FUN_142ce0060(longlong param_1,float *param_2,int param_3)

{
  float *pfVar1;
  float *pfVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  longlong lVar6;
  undefined1 auVar7 [16];
  float fVar8;
  float fVar9;
  float fVar10;
  undefined4 in_EAX;
  uint uVar11;
  longlong lVar12;
  longlong lVar13;
  longlong lVar14;
  longlong lVar15;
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
  
  fVar25 = *(float *)(param_1 + 0x2b8);
  if (fVar25 != 0.0) {
    fVar5 = *param_2;
    fVar8 = param_2[1];
    fVar9 = param_2[2];
    fVar10 = param_2[3];
    auVar7._4_4_ = -(uint)((float)((uint)fVar8 & 0x7f800000) == INFINITY);
    auVar7._0_4_ = -(uint)((float)((uint)fVar5 & 0x7f800000) == INFINITY);
    auVar7._8_4_ = -(uint)((float)((uint)fVar9 & 0x7f800000) == INFINITY);
    auVar7._12_4_ = -(uint)((float)((uint)fVar10 & 0x7f800000) == INFINITY);
    uVar11 = movmskps(in_EAX,auVar7);
    if (((uVar11 & 7) == 0) && (((uint)fVar25 & 0x7f800000) != 0x7f800000)) {
      fVar18 = *(float *)(param_1 + 0x1f0);
      fVar20 = *(float *)(param_1 + 500);
      fVar22 = *(float *)(param_1 + 0x1f8);
      fVar24 = *(float *)(param_1 + 0x1fc);
      lVar15 = *(longlong *)(param_1 + 0x70);
      lVar6 = *(longlong *)(param_1 + 0x10);
      lVar13 = (longlong)(param_3 * 3);
      lVar12 = (longlong)*(short *)(lVar15 + lVar13 * 2);
      lVar14 = (longlong)*(short *)(lVar15 + 2 + lVar13 * 2);
      lVar15 = (longlong)*(short *)(lVar15 + 4 + lVar13 * 2);
      fVar16 = fVar24 * fVar5 + (fVar22 * fVar8 - fVar9 * fVar20);
      fVar19 = fVar24 * fVar8 + (fVar18 * fVar9 - fVar5 * fVar22);
      fVar21 = fVar24 * fVar9 + (fVar20 * fVar5 - fVar8 * fVar18);
      fVar23 = fVar24 * fVar10 + (fVar24 * fVar10 - fVar10 * fVar24);
      fVar3 = *(float *)(lVar6 + lVar14 * 4);
      fVar4 = *(float *)(lVar6 + lVar15 * 4);
      fVar17 = fVar16 * fVar20 - fVar19 * fVar18;
      fVar20 = fVar19 * fVar22 - fVar21 * fVar20;
      fVar22 = fVar21 * fVar18 - fVar16 * fVar22;
      fVar24 = fVar23 * fVar24 - fVar23 * fVar24;
      fVar18 = (fVar20 + fVar20 + fVar5) * fVar25;
      fVar20 = (fVar22 + fVar22 + fVar8) * fVar25;
      fVar22 = (fVar17 + fVar17 + fVar9) * fVar25;
      fVar25 = (fVar24 + fVar24 + fVar10) * fVar25;
      fVar5 = *(float *)(lVar6 + lVar12 * 4);
      pfVar1 = (float *)(*(longlong *)(param_1 + 0x128) + lVar12 * 0x10);
      fVar8 = pfVar1[1];
      fVar9 = pfVar1[2];
      fVar10 = pfVar1[3];
      pfVar2 = (float *)(*(longlong *)(param_1 + 0x128) + lVar12 * 0x10);
      *pfVar2 = fVar5 * fVar18 + *pfVar1;
      pfVar2[1] = fVar5 * fVar20 + fVar8;
      pfVar2[2] = fVar5 * fVar22 + fVar9;
      pfVar2[3] = fVar5 * fVar25 + fVar10;
      pfVar1 = (float *)(*(longlong *)(param_1 + 0x128) + lVar14 * 0x10);
      fVar5 = pfVar1[1];
      fVar8 = pfVar1[2];
      fVar9 = pfVar1[3];
      pfVar2 = (float *)(*(longlong *)(param_1 + 0x128) + lVar14 * 0x10);
      *pfVar2 = fVar3 * fVar18 + *pfVar1;
      pfVar2[1] = fVar3 * fVar20 + fVar5;
      pfVar2[2] = fVar3 * fVar22 + fVar8;
      pfVar2[3] = fVar3 * fVar25 + fVar9;
      pfVar1 = (float *)(*(longlong *)(param_1 + 0x128) + lVar15 * 0x10);
      fVar5 = pfVar1[1];
      fVar8 = pfVar1[2];
      fVar9 = pfVar1[3];
      pfVar2 = (float *)(*(longlong *)(param_1 + 0x128) + lVar15 * 0x10);
      *pfVar2 = fVar4 * fVar18 + *pfVar1;
      pfVar2[1] = fVar4 * fVar20 + fVar5;
      pfVar2[2] = fVar4 * fVar22 + fVar8;
      pfVar2[3] = fVar4 * fVar25 + fVar9;
    }
  }
  return;
}

