
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142ccad80(longlong param_1,longlong *param_2,undefined4 param_3)

{
  float *pfVar1;
  float *pfVar2;
  longlong lVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  longlong lVar9;
  longlong lVar10;
  undefined4 *puVar11;
  undefined4 *puVar12;
  int iVar13;
  longlong lVar14;
  float *pfVar15;
  int iVar16;
  int iVar17;
  int iVar18;
  undefined1 auVar19 [16];
  undefined1 auStack_278 [32];
  undefined *local_258;
  int aiStack_24c [129];
  ulonglong local_48;
  
  local_48 = _DAT_143ac5f40 ^ (ulonglong)auStack_278;
  iVar13 = *(int *)(param_1 + 0x2c);
  *(int *)(param_2 + 4) = iVar13;
  local_258 = &DAT_142f7aa00;
  lVar9 = func_0x000142cadee0(iVar13 << 5,0x10,&DAT_142f7aa00,0);
  param_2[2] = lVar9;
  FUN_142efe950(lVar9,0,(longlong)iVar13 << 5);
  iVar13 = *(int *)(param_1 + 0x38);
  puVar12 = (undefined4 *)param_2[2];
  *(int *)(param_2 + 3) = iVar13;
  local_258 = &DAT_142f7aa00;
  lVar9 = func_0x000142cadee0(iVar13 << 5,0x10,&DAT_142f7aa00,0);
  *param_2 = lVar9;
  FUN_142efe950(lVar9,0,(longlong)(int)param_2[3] << 5);
  auVar19 = maxps(_DAT_14311e0c0,_DAT_1435ecd10);
  iVar18 = 1;
  aiStack_24c[1] = param_3;
  iVar13 = 0;
  lVar9 = 1;
  pfVar15 = (float *)*param_2;
  do {
    lVar10 = (longlong)aiStack_24c[lVar9];
    lVar3 = *(longlong *)(param_1 + 0x30);
    lVar14 = lVar9 + -1;
    iVar17 = *(int *)(lVar3 + 0x40 + lVar10 * 0x50);
    if (iVar17 < iVar13) {
      iVar17 = iVar13;
    }
    iVar13 = iVar17;
    iVar17 = *(int *)(lVar3 + 0x3c + lVar10 * 0x50);
    if (iVar17 < 1) {
      pfVar15[6] = 0.0;
      *(undefined1 *)((longlong)pfVar15 + 0x1f) = 0;
      *(undefined1 *)((longlong)pfVar15 + 0x1e) = *(undefined1 *)(lVar3 + 0x30 + lVar10 * 0x50);
      *(undefined2 *)(pfVar15 + 7) = *(undefined2 *)(lVar3 + 0x44 + lVar10 * 0x50);
      aiStack_24c[lVar9] = *(int *)(lVar3 + 0x38 + lVar10 * 0x50);
      lVar14 = lVar9 + 1;
      aiStack_24c[lVar9 + 1] = *(int *)(lVar3 + 0x34 + lVar10 * 0x50);
      iVar17 = 1;
    }
    else {
      lVar9 = *(longlong *)(lVar3 + 0x28 + lVar10 * 0x50);
      iVar16 = 0;
      *(char *)((longlong)pfVar15 + 0x1f) = (char)iVar17;
      pfVar15[6] = (float)((longlong)puVar12 - param_2[2] >> 5);
      *(undefined1 *)((longlong)pfVar15 + 0x1e) = 3;
      *(undefined2 *)(pfVar15 + 7) = *(undefined2 *)(lVar3 + 0x44 + lVar10 * 0x50);
      if (0 < *(int *)(lVar3 + 0x3c + lVar10 * 0x50)) {
        puVar11 = (undefined4 *)(lVar9 + 0x3c);
        do {
          *puVar12 = puVar11[-1];
          iVar16 = iVar16 + 1;
          puVar12[1] = *puVar11;
          puVar12[2] = puVar11[1];
          puVar12[3] = puVar11[2];
          puVar12[4] = puVar11[3];
          puVar12[5] = puVar11[4];
          *(undefined2 *)(puVar12 + 6) = *(undefined2 *)(puVar11 + 5);
          *(undefined2 *)((longlong)puVar12 + 0x1a) = *(undefined2 *)((longlong)puVar11 + 0x16);
          *(undefined2 *)(puVar12 + 7) = *(undefined2 *)(puVar11 + 6);
          puVar12 = puVar12 + 8;
          puVar11 = puVar11 + 0x18;
        } while (iVar16 < *(int *)(lVar3 + 0x3c + lVar10 * 0x50));
      }
      iVar17 = -1;
    }
    pfVar1 = (float *)(lVar3 + lVar10 * 0x50);
    fVar4 = pfVar1[1];
    fVar5 = pfVar1[2];
    iVar18 = iVar18 + iVar17;
    pfVar2 = (float *)(lVar3 + 0x10 + lVar10 * 0x50);
    fVar6 = *pfVar2;
    fVar7 = pfVar2[1];
    fVar8 = pfVar2[2];
    *pfVar15 = *pfVar1 - auVar19._0_4_;
    pfVar15[1] = fVar4 - auVar19._4_4_;
    pfVar15[3] = auVar19._0_4_ + fVar6;
    pfVar15[4] = auVar19._4_4_ + fVar7;
    pfVar15[5] = auVar19._8_4_ + fVar8;
    pfVar15[2] = fVar5 - auVar19._8_4_;
    *(float **)(lVar3 + 0x20 + lVar10 * 0x50) = pfVar15;
    lVar9 = lVar14;
    pfVar15 = pfVar15 + 8;
  } while (iVar18 != 0);
  lVar9 = 1;
  iVar18 = 1;
  do {
    lVar10 = (longlong)aiStack_24c[lVar9];
    lVar3 = *(longlong *)(param_1 + 0x30);
    lVar14 = lVar9 + -1;
    iVar17 = iVar18 + -1;
    if (*(int *)(lVar3 + 0x3c + lVar10 * 0x50) < 1) {
      iVar17 = iVar18 + 1;
      lVar14 = *(longlong *)(lVar3 + 0x20 + lVar10 * 0x50);
      *(int *)(lVar14 + 0x18) =
           (int)(*(longlong *)
                  (lVar3 + 0x20 + (longlong)*(int *)(lVar3 + 0x38 + lVar10 * 0x50) * 0x50) - lVar14
                >> 5);
      aiStack_24c[lVar9] = *(int *)(lVar3 + 0x38 + lVar10 * 0x50);
      lVar14 = lVar9 + 1;
      aiStack_24c[lVar9 + 1] = *(int *)(lVar3 + 0x34 + lVar10 * 0x50);
    }
    lVar9 = lVar14;
    iVar18 = iVar17;
  } while (iVar17 != 0);
  *(int *)((longlong)param_2 + 0x24) = iVar13;
                    // WARNING: Subroutine does not return
  FUN_1426c3d40(local_48 ^ (ulonglong)auStack_278);
}

