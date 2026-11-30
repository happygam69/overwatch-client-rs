
undefined8 FUN_142cd8260(longlong *param_1,longlong param_2,char *param_3)

{
  int iVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  longlong lVar5;
  undefined4 *puVar6;
  int *piVar7;
  longlong lVar8;
  int *piVar9;
  uint uVar10;
  ulonglong uVar11;
  ulonglong uVar12;
  uint *puVar13;
  ulonglong uVar14;
  ulonglong uVar15;
  uint uVar16;
  ulonglong uVar17;
  undefined4 *puVar18;
  longlong lVar19;
  ulonglong uVar20;
  
  uVar14 = 0;
  param_1[4] = 0;
  param_1[5] = 0;
  param_1[6] = 0;
  *param_1 = 0;
  param_1[1] = 0;
  param_1[2] = 0;
  param_1[3] = 0;
  param_1[7] = 0;
  iVar1 = *(int *)(param_2 + 0x10);
  *(int *)((longlong)param_1 + 0x2c) = iVar1;
  iVar2 = *(int *)(param_2 + 0x24);
  *(int *)(param_1 + 6) = iVar2;
  if (((0xfe < iVar1) || (0xff < iVar2)) || (0x7f < iVar2 + -2 + iVar1)) {
    return 0;
  }
  lVar5 = func_0x000142cadee0(iVar1 * 0xc,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  *param_1 = lVar5;
  uVar20 = uVar14;
  uVar12 = uVar14;
  uVar11 = uVar14;
  if (0 < *(int *)((longlong)param_1 + 0x2c)) {
    do {
      uVar16 = (int)uVar11 + 1;
      uVar20 = uVar20 + 0xc;
      puVar6 = (undefined4 *)(uVar12 + 0x30 + *(longlong *)(param_2 + 8));
      uVar3 = puVar6[1];
      uVar4 = puVar6[2];
      lVar5 = *param_1;
      *(undefined4 *)(lVar5 + -0xc + uVar20) = *puVar6;
      *(undefined4 *)(lVar5 + -8 + uVar20) = uVar3;
      *(undefined4 *)(lVar5 + -4 + uVar20) = uVar4;
      uVar12 = uVar12 + 0x50;
      uVar11 = (ulonglong)uVar16;
    } while ((int)uVar16 < *(int *)((longlong)param_1 + 0x2c));
  }
  uVar16 = 0;
  uVar20 = uVar14;
  for (lVar5 = *(longlong *)(param_2 + 0x48); lVar5 != 0; lVar5 = *(longlong *)(lVar5 + 0x20)) {
    uVar16 = (int)uVar20 + *(int *)(lVar5 + 0x60);
    uVar20 = (ulonglong)uVar16;
  }
  lVar5 = func_0x000142cadee0((int)param_1[6] << 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  param_1[1] = lVar5;
  puVar6 = (undefined4 *)
           func_0x000142cadee0((int)param_1[6] << 2,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  lVar5 = func_0x000142cadee0(uVar16 * 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  if (*param_3 == '\0') {
    puVar18 = puVar6;
    uVar20 = uVar14;
    for (lVar19 = *(longlong *)(param_2 + 0x48); lVar19 != 0; lVar19 = *(longlong *)(lVar19 + 0x20))
    {
      uVar3 = *(undefined4 *)(lVar19 + 0x34);
      uVar4 = *(undefined4 *)(lVar19 + 0x38);
      lVar8 = param_1[1];
      *(undefined4 *)(lVar8 + uVar20) = *(undefined4 *)(lVar19 + 0x30);
      *(undefined4 *)(lVar8 + 4 + uVar20) = uVar3;
      *(undefined4 *)(lVar8 + 8 + uVar20) = uVar4;
      *(float *)(param_1[1] + 0xc + uVar20) =
           *(float *)(lVar19 + 0x40) * *(float *)(lVar19 + 0x30) +
           *(float *)(lVar19 + 0x44) * *(float *)(lVar19 + 0x34) +
           *(float *)(lVar19 + 0x48) * *(float *)(lVar19 + 0x38);
      *puVar18 = *(undefined4 *)(lVar19 + 0x60);
      lVar8 = *(longlong *)(lVar19 + 8);
      do {
        *(undefined4 *)(lVar5 + uVar14 * 4) = *(undefined4 *)(*(longlong *)(lVar8 + 8) + 0x28);
        uVar14 = uVar14 + 1;
        lVar8 = *(longlong *)(lVar8 + 0x20);
      } while (lVar8 != *(longlong *)(lVar19 + 8));
      uVar20 = uVar20 + 0x10;
      puVar18 = puVar18 + 1;
    }
  }
  else {
    piVar7 = (int *)func_0x000142cadee0((int)param_1[6] << 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    lVar19 = *(longlong *)(param_2 + 0x48);
    if (lVar19 != 0) {
      puVar13 = (uint *)(piVar7 + 2);
      uVar20 = uVar14;
      uVar12 = uVar14;
      do {
        puVar13[-2] = (uint)uVar12;
        puVar13[-1] = (uint)SQRT(*(float *)(lVar19 + 0x54) * *(float *)(lVar19 + 0x54) +
                                 *(float *)(lVar19 + 0x50) * *(float *)(lVar19 + 0x50) +
                                 *(float *)(lVar19 + 0x5c) * *(float *)(lVar19 + 0x5c) +
                                 *(float *)(lVar19 + 0x58) * *(float *)(lVar19 + 0x58));
        lVar8 = *(longlong *)(lVar19 + 8);
        uVar11 = uVar14;
        do {
          lVar8 = *(longlong *)(lVar8 + 0x20);
          uVar16 = (int)uVar11 + 1;
          uVar11 = (ulonglong)uVar16;
        } while (lVar8 != *(longlong *)(lVar19 + 8));
        puVar13[1] = (uint)uVar20;
        uVar12 = (ulonglong)((uint)uVar12 + 1);
        *puVar13 = uVar16;
        uVar20 = (ulonglong)((uint)uVar20 + uVar16);
        lVar19 = *(longlong *)(lVar19 + 0x20);
        puVar13 = puVar13 + 4;
      } while (lVar19 != 0);
    }
    FUN_142cd68b0(piVar7,piVar7 + (longlong)(int)param_1[6] * 4,(longlong)(int)param_1[6],0);
    uVar20 = uVar14;
    for (lVar19 = *(longlong *)(param_2 + 0x48); lVar19 != 0; lVar19 = *(longlong *)(lVar19 + 0x20))
    {
      piVar9 = piVar7;
      uVar12 = uVar14;
      uVar11 = uVar14;
      uVar15 = 0xffffffffffffffff;
      uVar17 = uVar14;
      uVar16 = 0;
      if (0 < (int)param_1[6]) {
        do {
          uVar16 = (uint)uVar17;
          uVar15 = uVar11;
          if (*piVar9 == (int)uVar20) break;
          uVar16 = uVar16 + piVar9[2];
          uVar10 = (int)uVar12 + 1;
          piVar9 = piVar9 + 4;
          uVar12 = (ulonglong)uVar10;
          uVar11 = uVar11 + 1;
          uVar15 = 0xffffffffffffffff;
          uVar17 = (ulonglong)uVar16;
        } while ((int)uVar10 < (int)param_1[6]);
      }
      uVar3 = *(undefined4 *)(lVar19 + 0x34);
      uVar4 = *(undefined4 *)(lVar19 + 0x38);
      lVar8 = param_1[1];
      *(undefined4 *)(lVar8 + uVar15 * 0x10) = *(undefined4 *)(lVar19 + 0x30);
      *(undefined4 *)(lVar8 + 4 + uVar15 * 0x10) = uVar3;
      *(undefined4 *)(lVar8 + 8 + uVar15 * 0x10) = uVar4;
      *(float *)(param_1[1] + 0xc + uVar15 * 0x10) =
           *(float *)(lVar19 + 0x40) * *(float *)(lVar19 + 0x30) +
           *(float *)(lVar19 + 0x44) * *(float *)(lVar19 + 0x34) +
           *(float *)(lVar19 + 0x48) * *(float *)(lVar19 + 0x38);
      puVar6[uVar15] = *(undefined4 *)(lVar19 + 0x60);
      lVar8 = *(longlong *)(lVar19 + 8);
      puVar18 = (undefined4 *)(lVar5 + (longlong)(int)uVar16 * 4);
      do {
        *puVar18 = *(undefined4 *)(*(longlong *)(lVar8 + 8) + 0x28);
        lVar8 = *(longlong *)(lVar8 + 0x20);
        puVar18 = puVar18 + 1;
      } while (lVar8 != *(longlong *)(lVar19 + 8));
      uVar20 = (ulonglong)((int)uVar20 + 1);
    }
    func_0x000142cadf00(piVar7);
  }
  FUN_142cd7b80(param_1,puVar6,lVar5);
  func_0x000142cadf00(puVar6);
  func_0x000142cadf00(lVar5);
  FUN_142cd6e50(param_1);
  return 1;
}

