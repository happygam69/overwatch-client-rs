
void FUN_142cd31f0(float *param_1,longlong *param_2,float *param_3,float param_4,longlong param_5)

{
  float *pfVar1;
  float fVar2;
  undefined8 uVar3;
  ulonglong uVar4;
  ulonglong uVar5;
  ulonglong uVar6;
  uint uVar7;
  ulonglong uVar8;
  int iVar9;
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
  
  fVar21 = param_3[4];
  fVar11 = param_3[5];
  fVar2 = param_3[6];
  fVar16 = param_3[7];
  fVar17 = (float)param_2[4] * param_4;
  fVar18 = (float)((ulonglong)param_2[4] >> 0x20) * param_4;
  fVar19 = *(float *)(param_2 + 5) * param_4;
  fVar20 = param_4 * 0.0;
  fVar10 = fVar16 * fVar17 + (fVar19 * fVar11 - fVar2 * fVar18);
  fVar12 = fVar16 * fVar18 + (fVar17 * fVar2 - fVar21 * fVar19);
  fVar13 = fVar16 * fVar19 + (fVar18 * fVar21 - fVar11 * fVar17);
  fVar14 = fVar16 * fVar20 + (fVar20 * fVar16 - fVar16 * fVar20);
  fVar15 = fVar12 * fVar21 - fVar10 * fVar11;
  fVar12 = fVar13 * fVar11 - fVar12 * fVar2;
  fVar10 = fVar10 * fVar2 - fVar13 * fVar21;
  fVar16 = fVar14 * fVar16 - fVar14 * fVar16;
  fVar21 = param_3[1];
  fVar11 = param_3[2];
  fVar2 = param_3[3];
  *param_1 = fVar12 + fVar12 + fVar17 + *param_3;
  param_1[1] = fVar10 + fVar10 + fVar18 + fVar21;
  param_1[2] = fVar15 + fVar15 + fVar19 + fVar11;
  param_1[3] = fVar16 + fVar16 + fVar20 + fVar2;
  fVar21 = *(float *)((longlong)param_2 + 0x2c);
  param_1[0xc] = fVar21;
  param_1[0xd] = *(float *)(param_2 + 6);
  param_1[0xe] = *(float *)((longlong)param_2 + 0x34);
  fVar11 = param_4 * param_4 * param_4 * *(float *)(param_2 + 7);
  param_1[0xf] = fVar11;
  param_1[0x10] = param_4 * param_4 * *(float *)((longlong)param_2 + 0x3c);
  fVar11 = (float)FUN_1426cea00(fVar11 * 0.2387324,0x3eaaaaab);
  iVar9 = (int)fVar21 << 4;
  param_1[0x11] = fVar11;
  if (param_5 == 0) {
    uVar3 = func_0x000142cadee0(iVar9,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    *(undefined8 *)(param_1 + 4) = uVar3;
    uVar3 = func_0x000142cadee0((int)param_1[0xd] << 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    *(undefined8 *)(param_1 + 6) = uVar3;
    uVar3 = func_0x000142cadee0(param_1[0xd],0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    *(undefined8 *)(param_1 + 8) = uVar3;
    uVar3 = func_0x000142cadee0((int)param_1[0xe] << 2,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  }
  else {
    uVar3 = FUN_142cede40(param_5,iVar9,0);
    *(undefined8 *)(param_1 + 4) = uVar3;
    uVar3 = FUN_142cede40(param_5,(int)param_1[0xd] << 4,0);
    *(undefined8 *)(param_1 + 6) = uVar3;
    uVar3 = FUN_142cede40(param_5,param_1[0xd],0);
    *(undefined8 *)(param_1 + 8) = uVar3;
    uVar3 = FUN_142cede40(param_5,(int)param_1[0xe] << 2,0);
  }
  uVar4 = 0;
  *(undefined8 *)(param_1 + 10) = uVar3;
  uVar5 = uVar4;
  uVar6 = uVar4;
  if (0 < (int)param_1[0xc]) {
    do {
      fVar21 = param_3[4];
      fVar11 = param_3[5];
      fVar2 = param_3[6];
      fVar16 = param_3[7];
      iVar9 = (int)uVar5;
      uVar3 = *(undefined8 *)(*param_2 + (longlong)iVar9 * 0xc);
      fVar17 = (float)uVar3 * param_4;
      fVar18 = (float)((ulonglong)uVar3 >> 0x20) * param_4;
      fVar19 = *(float *)(*param_2 + 8 + (longlong)iVar9 * 0xc) * param_4;
      fVar20 = param_4 * 0.0;
      fVar10 = fVar16 * fVar17 + (fVar19 * fVar11 - fVar2 * fVar18);
      fVar12 = fVar16 * fVar18 + (fVar17 * fVar2 - fVar21 * fVar19);
      fVar13 = fVar16 * fVar19 + (fVar18 * fVar21 - fVar11 * fVar17);
      fVar14 = fVar16 * fVar20 + (fVar20 * fVar16 - fVar16 * fVar20);
      fVar15 = fVar12 * fVar21 - fVar10 * fVar11;
      fVar12 = fVar13 * fVar11 - fVar12 * fVar2;
      fVar10 = fVar10 * fVar2 - fVar13 * fVar21;
      fVar16 = fVar14 * fVar16 - fVar14 * fVar16;
      fVar21 = param_3[1];
      fVar11 = param_3[2];
      fVar2 = param_3[3];
      pfVar1 = (float *)(uVar6 + *(longlong *)(param_1 + 4));
      *pfVar1 = fVar12 + fVar12 + fVar17 + *param_3;
      pfVar1[1] = fVar10 + fVar10 + fVar18 + fVar21;
      pfVar1[2] = fVar15 + fVar15 + fVar19 + fVar11;
      pfVar1[3] = fVar16 + fVar16 + fVar20 + fVar2;
      uVar5 = (ulonglong)(iVar9 + 1U);
      uVar6 = uVar6 + 0x10;
    } while ((int)(iVar9 + 1U) < (int)param_1[0xc]);
  }
  uVar5 = uVar4;
  uVar6 = uVar4;
  uVar8 = uVar4;
  if (0 < (int)param_1[0xd]) {
    do {
      fVar21 = param_3[4];
      fVar11 = param_3[5];
      fVar2 = param_3[6];
      fVar16 = param_3[7];
      uVar7 = (int)uVar8 + 1;
      pfVar1 = (float *)(param_2[1] + uVar6);
      fVar10 = *pfVar1;
      fVar12 = pfVar1[1];
      fVar13 = pfVar1[2];
      fVar14 = pfVar1[3];
      fVar15 = fVar16 * fVar10 + (fVar13 * fVar11 - fVar12 * fVar2);
      fVar17 = fVar16 * fVar12 + (fVar10 * fVar2 - fVar13 * fVar21);
      fVar16 = fVar16 * fVar13 + (fVar12 * fVar21 - fVar10 * fVar11);
      fVar18 = fVar17 * fVar21 - fVar15 * fVar11;
      fVar11 = fVar16 * fVar11 - fVar17 * fVar2;
      fVar21 = fVar15 * fVar2 - fVar16 * fVar21;
      fVar10 = fVar11 + fVar11 + fVar10;
      fVar12 = fVar21 + fVar21 + fVar12;
      fVar13 = fVar18 + fVar18 + fVar13;
      fVar21 = *param_3;
      fVar11 = param_3[1];
      fVar2 = param_3[2];
      pfVar1 = (float *)(uVar6 + *(longlong *)(param_1 + 6));
      *pfVar1 = fVar10;
      pfVar1[1] = fVar12;
      pfVar1[2] = fVar13;
      pfVar1[3] = fVar10 * fVar21 + fVar12 * fVar11 + fVar13 * fVar2 + fVar14 * param_4;
      *(undefined1 *)(uVar5 + *(longlong *)(param_1 + 8)) = *(undefined1 *)(uVar5 + param_2[3]);
      uVar5 = uVar5 + 1;
      uVar6 = uVar6 + 0x10;
      uVar8 = (ulonglong)uVar7;
    } while ((int)uVar7 < (int)param_1[0xd]);
  }
  uVar5 = uVar4;
  if (0 < (int)param_1[0xe]) {
    do {
      uVar7 = (int)uVar4 + 1;
      uVar4 = (ulonglong)uVar7;
      *(undefined4 *)(uVar5 + *(longlong *)(param_1 + 10)) = *(undefined4 *)(uVar5 + param_2[2]);
      uVar5 = uVar5 + 4;
    } while ((int)uVar7 < (int)param_1[0xe]);
  }
  return;
}

