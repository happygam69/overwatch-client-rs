
undefined8 FUN_142cff840(longlong *param_1,longlong param_2,float *param_3)

{
  float *pfVar1;
  int iVar2;
  undefined1 auVar3 [16];
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  int iVar9;
  longlong lVar10;
  int *piVar11;
  longlong lVar12;
  int *piVar13;
  int *piVar14;
  int *piVar15;
  int iVar16;
  int *piVar17;
  uint uVar18;
  longlong lVar19;
  int *piVar20;
  int *piVar21;
  int *piVar22;
  float fVar23;
  float fVar24;
  undefined1 auVar25 [16];
  
  iVar9 = FUN_142cffdb0();
  for (lVar10 = *(longlong *)(param_2 + 0x48); lVar10 != 0; lVar10 = *(longlong *)(lVar10 + 0x20)) {
    fVar23 = *(float *)(lVar10 + 0x40) * *(float *)(lVar10 + 0x30) +
             *(float *)(lVar10 + 0x44) * *(float *)(lVar10 + 0x34) +
             *(float *)(lVar10 + 0x48) * *(float *)(lVar10 + 0x38);
    auVar25._4_4_ = -(uint)(fVar23 < 1.17549435e-35);
    auVar25._0_4_ = -(uint)(fVar23 < 1.17549435e-35);
    auVar25._8_4_ = -(uint)(fVar23 < 1.17549435e-35);
    auVar25._12_4_ = -(uint)(fVar23 < 1.17549435e-35);
    iVar9 = movmskps(iVar9,auVar25);
    if (iVar9 == 0xf) {
      return 0;
    }
  }
  iVar9 = *(int *)(param_2 + 0x10);
  *(int *)((longlong)param_1 + 0x24) = iVar9;
  iVar16 = *(int *)(param_2 + 0x24);
  *(int *)(param_1 + 2) = iVar16;
  iVar2 = *(int *)(param_2 + 0x3c);
  *(int *)((longlong)param_1 + 0x3c) = iVar2;
  if ((iVar9 < 4) || (iVar16 < 4)) {
    return 0;
  }
  *(int *)(param_1 + 4) = iVar9;
  *(int *)(param_1 + 7) = iVar2;
  iVar9 = (iVar2 + iVar9 * 2) * 0x38 + iVar16 * 0x50;
  lVar10 = func_0x000142cadee0(iVar9,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  *param_1 = lVar10;
  FUN_142efe950(lVar10,0,(longlong)iVar9);
  piVar22 = (int *)0x0;
  param_1[1] = *param_1;
  lVar10 = (longlong)(int)param_1[2] * 0x50 + *param_1;
  param_1[3] = lVar10;
  param_1[6] = (longlong)(int)param_1[4] * 0x70 + lVar10;
  lVar10 = *(longlong *)(param_2 + 0x48);
  if (0 < (int)param_1[2]) {
    fVar23 = *param_3;
    fVar4 = param_3[1];
    fVar5 = param_3[2];
    fVar6 = param_3[3];
    piVar11 = piVar22;
    piVar15 = piVar22;
    do {
      auVar25 = *(undefined1 (*) [16])(lVar10 + 0x30);
      lVar12 = param_1[1];
      fVar24 = *(float *)(lVar10 + 0x40);
      fVar7 = *(float *)(lVar10 + 0x44);
      fVar8 = *(float *)(lVar10 + 0x48);
      iVar9 = (int)piVar11;
      *(int *)(lVar12 + 0x28 + (longlong)piVar15) = iVar9;
      *(int *)(lVar12 + 0x40 + (longlong)piVar15) = iVar9;
      piVar11 = (int *)(ulonglong)(iVar9 + 1U);
      *(undefined1 *)(lVar12 + 0x48 + (longlong)piVar15) = 0;
      *(undefined8 *)(lVar12 + 0x18 + (longlong)piVar15) = 0;
      *(undefined8 *)(lVar12 + 8 + (longlong)piVar15) = 0;
      *(undefined8 *)(lVar12 + 0x10 + (longlong)piVar15) = 0;
      fVar24 = auVar25._0_4_ * fVar24 + auVar25._4_4_ * fVar7 + auVar25._8_4_ * fVar8;
      auVar3._4_4_ = fVar24;
      auVar3._0_4_ = fVar24;
      auVar3._8_4_ = fVar24;
      auVar3._12_4_ = fVar24;
      auVar25 = divps(auVar25,auVar3);
      pfVar1 = (float *)(lVar12 + 0x30 + (longlong)piVar15);
      *pfVar1 = auVar25._0_4_ + fVar23;
      pfVar1[1] = auVar25._4_4_ + fVar4;
      pfVar1[2] = auVar25._8_4_ + fVar5;
      pfVar1[3] = auVar25._12_4_ + fVar6;
      piVar15 = piVar15 + 0x14;
      lVar10 = *(longlong *)(lVar10 + 0x20);
    } while ((int)(iVar9 + 1U) < (int)param_1[2]);
  }
  iVar9 = *(int *)((longlong)param_1 + 0x24);
  piVar11 = piVar22;
  piVar15 = piVar22;
  piVar14 = piVar22;
  piVar21 = piVar22;
  piVar13 = piVar22;
  if (0 < iVar9) {
    do {
      piVar17 = (int *)(param_1[3] + (longlong)piVar13);
      iVar16 = (int)piVar14;
      *piVar17 = iVar16;
      *(longlong *)(piVar17 + 2) = (longlong)(int)piVar11 * 0x38 + param_1[6];
      piVar17[4] = 0;
      piVar17[5] = 0;
      piVar14 = piVar22;
      if (iVar16 != 0) {
        piVar14 = piVar17 + -0x1c;
      }
      *(int **)(piVar17 + 6) = piVar14;
      piVar14 = piVar22;
      if (iVar16 != *(int *)((longlong)param_1 + 0x24) + -1) {
        piVar14 = piVar17 + 0x1c;
      }
      *(int **)(piVar17 + 8) = piVar14;
      piVar17[0xc] = 0;
      piVar17[0xd] = 0;
      piVar17[0xe] = 0;
      piVar17[0xf] = 0;
      piVar17[0x10] = 0;
      piVar17[0x11] = 0;
      piVar17[0x12] = 0;
      piVar17[0x13] = 0;
      piVar17[0x14] = 0;
      piVar17[0x15] = 0;
      piVar17[0x16] = 0;
      piVar17[0x17] = 0;
      piVar17[0x18] = 0;
      piVar17[0x19] = 0;
      lVar19 = (longlong)piVar15 * 0x38;
      lVar10 = *(longlong *)(*(longlong *)(param_2 + 8) + 0x20 + (longlong)piVar21);
      lVar12 = lVar10;
      do {
        piVar15 = (int *)((longlong)piVar15 + 1);
        piVar14 = (int *)(param_1[6] + lVar19);
        lVar19 = lVar19 + 0x38;
        *(int **)(piVar14 + 4) = piVar17;
        *(longlong *)(piVar14 + 2) =
             (longlong)**(int **)(*(longlong *)(lVar12 + 0x28) + 0x10) * 0x50 + param_1[1];
        *piVar14 = (int)piVar11;
        piVar11 = (int *)(ulonglong)((int)piVar11 + 1);
        piVar14[8] = 0;
        piVar14[9] = 0;
        piVar14[6] = 0;
        piVar14[7] = 0;
        piVar14[10] = 0;
        piVar14[0xb] = 0;
        *(longlong *)(piVar14 + 0xc) =
             (longlong)*(int *)(*(longlong *)(*(longlong *)(lVar12 + 0x28) + 8) + 0x28) * 0x70 +
             param_1[3];
        iVar9 = piVar17[0x18] + 1;
        lVar12 = *(longlong *)(*(longlong *)(lVar12 + 0x18) + 0x28);
        piVar17[0x18] = iVar9;
      } while (lVar12 != lVar10);
      piVar14 = piVar22;
      piVar20 = piVar22;
      if (0 < iVar9) {
        do {
          lVar12 = (longlong)piVar20 * 0x38 + *(longlong *)(piVar17 + 2);
          lVar10 = lVar12;
          if (piVar20 == (int *)0x0) {
            lVar10 = (longlong)iVar9 * 0x38 + *(longlong *)(piVar17 + 2);
          }
          *(longlong *)(lVar12 + 0x18) = lVar10 + -0x38;
          if ((int)piVar14 == piVar17[0x18] + -1) {
            lVar10 = *(longlong *)(piVar17 + 2);
          }
          else {
            lVar10 = lVar12 + 0x38;
          }
          *(longlong *)(lVar12 + 0x20) = lVar10;
          uVar18 = (int)piVar14 + 1;
          iVar9 = piVar17[0x18];
          piVar14 = (int *)(ulonglong)uVar18;
          piVar20 = (int *)((longlong)piVar20 + 1);
        } while ((int)uVar18 < iVar9);
      }
      FUN_142d00180(piVar17);
      iVar9 = *(int *)((longlong)param_1 + 0x24);
      piVar14 = (int *)(ulonglong)(iVar16 + 1U);
      piVar21 = piVar21 + 0x14;
      piVar13 = piVar13 + 0x1c;
    } while ((int)(iVar16 + 1U) < iVar9);
  }
  lVar10 = param_1[3];
  param_1[9] = lVar10;
  piVar11 = piVar22;
  piVar15 = piVar22;
  if (0 < iVar9) {
    do {
      lVar12 = lVar10 + (longlong)piVar15;
      piVar14 = piVar22;
      piVar21 = piVar22;
      if (0 < *(int *)(lVar12 + 0x60)) {
        do {
          lVar10 = *(longlong *)(lVar12 + 8) + (longlong)piVar21;
          if (*(longlong *)(lVar10 + 0x28) == 0) {
            iVar9 = *(int *)(*(longlong *)(lVar10 + 0x30) + 0x60);
            if (0 < iVar9) {
              lVar19 = *(longlong *)(*(longlong *)(lVar10 + 0x30) + 8);
              piVar13 = piVar22;
              do {
                if (*(longlong *)(lVar19 + 0x30) == lVar12) {
                  *(longlong *)(lVar10 + 0x28) = lVar19;
                  *(longlong *)(lVar19 + 0x28) = lVar10;
                  break;
                }
                piVar13 = (int *)((longlong)piVar13 + 1);
                lVar19 = lVar19 + 0x38;
              } while ((longlong)piVar13 < (longlong)iVar9);
            }
          }
          uVar18 = (int)piVar14 + 1;
          piVar14 = (int *)(ulonglong)uVar18;
          piVar21 = piVar21 + 0xe;
        } while ((int)uVar18 < *(int *)(lVar12 + 0x60));
        lVar10 = param_1[3];
      }
      uVar18 = (int)piVar11 + 1;
      piVar11 = (int *)(ulonglong)uVar18;
      piVar15 = piVar15 + 0x1c;
    } while ((int)uVar18 < *(int *)((longlong)param_1 + 0x24));
  }
  FUN_142cfffd0(param_1);
  return 1;
}

