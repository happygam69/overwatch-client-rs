
void FUN_142cd2e10(float *param_1,float *param_2)

{
  float fVar1;
  float fVar2;
  float fVar3;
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
  undefined8 uVar14;
  undefined8 uVar15;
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
  float local_c8;
  float fStack_c4;
  float fStack_c0;
  float fStack_bc;
  
  fVar1 = param_2[4];
  fVar2 = param_2[5];
  fVar3 = param_2[6];
  fVar4 = param_2[7];
  fVar5 = param_2[8];
  fVar6 = param_2[9];
  fVar7 = param_2[10];
  fVar8 = param_2[0xb];
  fVar9 = *param_2;
  fVar10 = param_2[1];
  fVar11 = param_2[2];
  fVar12 = param_2[3];
  fVar20 = fVar5 - fVar1;
  fVar23 = fVar6 - fVar2;
  fVar25 = fVar7 - fVar3;
  fVar27 = fVar8 - fVar4;
  fVar32 = fVar1 - fVar9;
  fVar33 = fVar2 - fVar10;
  fVar34 = fVar3 - fVar11;
  fVar35 = fVar4 - fVar12;
  fVar16 = fVar23 * fVar32 - fVar33 * fVar20;
  fVar18 = fVar25 * fVar33 - fVar34 * fVar23;
  fVar19 = fVar20 * fVar34 - fVar32 * fVar25;
  fVar28 = 1.0 / SQRT(fVar18 * fVar18 + fVar19 * fVar19 + fVar16 * fVar16);
  fVar18 = fVar28 * fVar18;
  fVar19 = fVar28 * fVar19;
  fVar16 = fVar28 * fVar16;
  fVar28 = fVar28 * (fVar27 * fVar35 - fVar35 * fVar27);
  param_1[0xc] = fVar18;
  param_1[0xd] = fVar19;
  param_1[0xe] = fVar16;
  param_1[0xf] = fVar18 * fVar9 + fVar19 * fVar10 + fVar16 * fVar11;
  uVar14 = *(undefined8 *)(param_2 + 0x10);
  uVar15 = *(undefined8 *)(param_2 + 0x12);
  fVar29 = param_2[0x14];
  fVar30 = param_2[0x15];
  fVar31 = param_2[0x16];
  fVar13 = param_2[0x17];
  if (*(char *)(param_2 + 0x1e) == '\x01') {
    fVar21 = param_2[0xc] - fVar9;
    fVar24 = param_2[0xd] - fVar10;
    fVar26 = param_2[0xe] - fVar11;
    fVar17 = fVar21 * fVar18 + fVar24 * fVar19 + fVar26 * fVar16;
    fVar22 = fVar21 * fVar33 - fVar24 * fVar32;
    fVar33 = fVar24 * fVar34 - fVar26 * fVar33;
    fVar34 = fVar26 * fVar32 - fVar21 * fVar34;
    fVar21 = 1.0 / SQRT(fVar33 * fVar33 + fVar34 * fVar34 + fVar22 * fVar22);
    fVar32 = (float)(~-(uint)(1.1920929e-06 < fVar17) & (uint)(fVar21 * fVar33) |
                    -(uint)(1.1920929e-06 < fVar17) & (uint)fVar18);
    fVar33 = (float)(~-(uint)(1.1920929e-06 < fVar17) & (uint)(fVar21 * fVar34) |
                    -(uint)(1.1920929e-06 < fVar17) & (uint)fVar19);
    fVar34 = (float)(~-(uint)(1.1920929e-06 < fVar17) & (uint)(fVar21 * fVar22) |
                    -(uint)(1.1920929e-06 < fVar17) & (uint)fVar16);
    fVar35 = (float)(~-(uint)(1.1920929e-06 < fVar17) &
                     (uint)(fVar21 * ((param_2[0xf] - fVar12) * fVar35 -
                                     (param_2[0xf] - fVar12) * fVar35)) |
                    -(uint)(1.1920929e-06 < fVar17) & (uint)fVar28);
  }
  else {
    fVar32 = -fVar18;
    fVar33 = -fVar19;
    fVar34 = -fVar16;
    fVar35 = -fVar28;
  }
  param_1[0x10] = fVar32;
  param_1[0x11] = fVar33;
  param_1[0x12] = fVar34;
  param_1[0x13] = fVar35;
  param_1[0x10] = fVar32;
  param_1[0x11] = fVar33;
  param_1[0x12] = fVar34;
  param_1[0x13] = fVar32 * fVar9 + fVar33 * fVar10 + fVar34 * fVar11;
  if (*(char *)((longlong)param_2 + 0x79) == '\x01') {
    local_c8 = (float)uVar14;
    fStack_c4 = (float)((ulonglong)uVar14 >> 0x20);
    fStack_c0 = (float)uVar15;
    fStack_bc = (float)((ulonglong)uVar15 >> 0x20);
    local_c8 = local_c8 - fVar1;
    fStack_c4 = fStack_c4 - fVar2;
    fStack_c0 = fStack_c0 - fVar3;
    fVar33 = local_c8 * fVar18 + fStack_c4 * fVar19 + fStack_c0 * fVar16;
    fVar34 = fVar23 * local_c8 - fStack_c4 * fVar20;
    fVar23 = fVar25 * fStack_c4 - fStack_c0 * fVar23;
    fVar25 = fVar20 * fStack_c0 - local_c8 * fVar25;
    fVar32 = 1.0 / SQRT(fVar23 * fVar23 + fVar25 * fVar25 + fVar34 * fVar34);
    fVar20 = (float)(~-(uint)(1.1920929e-06 < fVar33) & (uint)(fVar32 * fVar23) |
                    -(uint)(1.1920929e-06 < fVar33) & (uint)fVar18);
    fVar23 = (float)(~-(uint)(1.1920929e-06 < fVar33) & (uint)(fVar32 * fVar25) |
                    -(uint)(1.1920929e-06 < fVar33) & (uint)fVar19);
    fVar25 = (float)(~-(uint)(1.1920929e-06 < fVar33) & (uint)(fVar32 * fVar34) |
                    -(uint)(1.1920929e-06 < fVar33) & (uint)fVar16);
    fVar27 = (float)(~-(uint)(1.1920929e-06 < fVar33) &
                     (uint)(fVar32 * (fVar27 * (fStack_bc - fVar4) - (fStack_bc - fVar4) * fVar27))
                    | -(uint)(1.1920929e-06 < fVar33) & (uint)fVar28);
  }
  else {
    fVar20 = -fVar18;
    fVar23 = -fVar19;
    fVar25 = -fVar16;
    fVar27 = -fVar28;
  }
  param_1[0x14] = fVar20;
  param_1[0x15] = fVar23;
  param_1[0x16] = fVar25;
  param_1[0x17] = fVar27;
  param_1[0x14] = fVar20;
  param_1[0x15] = fVar23;
  param_1[0x16] = fVar25;
  param_1[0x17] = fVar20 * fVar1 + fVar23 * fVar2 + fVar25 * fVar3;
  if (*(char *)((longlong)param_2 + 0x7a) == '\x01') {
    fVar29 = fVar29 - fVar5;
    fVar30 = fVar30 - fVar6;
    fVar31 = fVar31 - fVar7;
    fVar23 = fVar29 * fVar18 + fVar30 * fVar19 + fVar31 * fVar16;
    fVar20 = (fVar10 - fVar6) * fVar29 - fVar30 * (fVar9 - fVar5);
    fVar30 = (fVar11 - fVar7) * fVar30 - fVar31 * (fVar10 - fVar6);
    fVar29 = (fVar9 - fVar5) * fVar31 - fVar29 * (fVar11 - fVar7);
    fVar31 = 1.0 / SQRT(fVar30 * fVar30 + fVar29 * fVar29 + fVar20 * fVar20);
    fVar18 = (float)(~-(uint)(1.1920929e-06 < fVar23) & (uint)(fVar31 * fVar30) |
                    -(uint)(1.1920929e-06 < fVar23) & (uint)fVar18);
    fVar19 = (float)(~-(uint)(1.1920929e-06 < fVar23) & (uint)(fVar31 * fVar29) |
                    -(uint)(1.1920929e-06 < fVar23) & (uint)fVar19);
    fVar16 = (float)(~-(uint)(1.1920929e-06 < fVar23) & (uint)(fVar31 * fVar20) |
                    -(uint)(1.1920929e-06 < fVar23) & (uint)fVar16);
    fVar28 = (float)(~-(uint)(1.1920929e-06 < fVar23) &
                     (uint)(fVar31 * ((fVar12 - fVar8) * (fVar13 - fVar8) -
                                     (fVar13 - fVar8) * (fVar12 - fVar8))) |
                    -(uint)(1.1920929e-06 < fVar23) & (uint)fVar28);
  }
  else {
    fVar18 = -fVar18;
    fVar19 = -fVar19;
    fVar16 = -fVar16;
    fVar28 = -fVar28;
  }
  param_1[4] = fVar1;
  param_1[5] = fVar2;
  param_1[6] = fVar3;
  param_1[7] = fVar4;
  param_1[0x18] = fVar18;
  param_1[0x19] = fVar19;
  param_1[0x1a] = fVar16;
  param_1[0x1b] = fVar28;
  *param_1 = fVar9;
  param_1[1] = fVar10;
  param_1[2] = fVar11;
  param_1[3] = fVar12;
  param_1[8] = fVar5;
  param_1[9] = fVar6;
  param_1[10] = fVar7;
  param_1[0xb] = fVar8;
  param_1[0x1c] = (fVar1 + fVar9 + fVar5) * 0.33333334;
  param_1[0x1d] = (fVar2 + fVar10 + fVar6) * 0.33333334;
  param_1[0x1e] = (fVar3 + fVar11 + fVar7) * 0.33333334;
  param_1[0x1f] = (fVar4 + fVar12 + fVar8) * 0.33333334;
  param_1[0x18] = fVar18;
  param_1[0x19] = fVar19;
  param_1[0x1a] = fVar16;
  param_1[0x1b] = fVar18 * fVar5 + fVar19 * fVar6 + fVar16 * fVar7;
  return;
}

