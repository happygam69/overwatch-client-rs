
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cdeca0(longlong param_1,longlong param_2,float *param_3)

{
  undefined8 *puVar1;
  undefined8 *puVar2;
  float *pfVar3;
  short sVar4;
  undefined8 uVar5;
  longlong lVar6;
  undefined1 auVar7 [16];
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  char cVar12;
  int iVar13;
  longlong lVar14;
  longlong lVar15;
  longlong lVar16;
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
  undefined1 auVar27 [16];
  float fVar28;
  float fVar29;
  float fVar30;
  float fStack_a8;
  float fStack_a4;
  float fStack_a0;
  float fStack_9c;
  float fStack_98;
  float fStack_94;
  float fStack_90;
  float fStack_8c;
  
  if (*(char *)(param_1 + 0x88) != '\0') {
    iVar13 = *(int *)(param_1 + 0x24);
    lVar14 = (longlong)iVar13;
    if (iVar13 != 0) {
      *(undefined1 *)(param_1 + 0x120) = 0;
      if (*(char *)(param_1 + 0x89) == '\0') {
        fVar8 = param_3[8];
        fVar18 = param_3[9];
        fVar9 = param_3[10];
        fVar10 = param_3[0xb];
        fVar11 = param_3[7];
        fVar28 = -param_3[4];
        fVar29 = -param_3[5];
        fVar30 = -param_3[6];
        auVar27 = divps(_DAT_142fa62f0,*(undefined1 (*) [16])(param_3 + 8));
        if (0 < iVar13) {
          lVar15 = 0;
          lVar16 = lVar15;
          do {
            uVar5 = *(undefined8 *)(*(longlong *)(param_1 + 0x18) + 0x34 + lVar16);
            sVar4 = *(short *)(*(longlong *)(param_1 + 0x18) + 0x30 + lVar16);
            cVar12 = func_0x000142cb4920(uVar5);
            if (cVar12 == '\0') {
              func_0x000142cb47f0(uVar5,&fStack_a8,&fStack_98);
              fVar23 = fVar11 * fStack_98 + fStack_8c * fVar28 + -fVar30 * fStack_94 +
                       fVar29 * fStack_90;
              fVar24 = fVar30 * fStack_98 + fStack_8c * fVar29 + fVar11 * fStack_94 +
                       -fVar28 * fStack_90;
              fVar25 = -fVar29 * fStack_98 + fStack_8c * fVar30 + fVar28 * fStack_94 +
                       fVar11 * fStack_90;
              fVar26 = -fVar28 * fStack_98 + fStack_8c * fVar11 + -fVar29 * fStack_94 +
                       -fVar30 * fStack_90;
              fVar17 = 1.0 / SQRT(fVar26 * fVar26 + fVar25 * fVar25 +
                                  fVar24 * fVar24 + fVar23 * fVar23);
              pfVar3 = (float *)(*(longlong *)(param_1 + 0x38) + 0x10 + lVar15);
              *pfVar3 = fVar17 * fVar23;
              pfVar3[1] = fVar17 * fVar24;
              pfVar3[2] = fVar17 * fVar25;
              pfVar3[3] = fVar17 * fVar26;
              fVar19 = fStack_a8 - *param_3;
              fVar20 = fStack_a4 - param_3[1];
              fVar21 = fStack_a0 - param_3[2];
              fVar22 = fStack_9c - param_3[3];
              fVar17 = fVar11 * fVar19 + (fVar21 * fVar29 - fVar30 * fVar20);
              fVar23 = fVar11 * fVar20 + (fVar19 * fVar30 - fVar28 * fVar21);
              fVar24 = fVar11 * fVar21 + (fVar20 * fVar28 - fVar29 * fVar19);
              fVar25 = fVar11 * fVar22 + (fVar22 * fVar11 - fVar11 * fVar22);
              fVar26 = fVar23 * fVar28 - fVar17 * fVar29;
              fVar23 = fVar24 * fVar29 - fVar23 * fVar30;
              fVar17 = fVar17 * fVar30 - fVar24 * fVar28;
              fVar24 = fVar25 * fVar11 - fVar25 * fVar11;
              pfVar3 = (float *)(lVar15 + *(longlong *)(param_1 + 0x38));
              *pfVar3 = (fVar23 + fVar23 + fVar19) *
                        (float)(auVar27._0_4_ & -(uint)(1.17549435e-35 < ABS(fVar8)));
              pfVar3[1] = (fVar17 + fVar17 + fVar20) *
                          (float)(auVar27._4_4_ & -(uint)(1.17549435e-35 < ABS(fVar18)));
              pfVar3[2] = (fVar26 + fVar26 + fVar21) *
                          (float)(auVar27._8_4_ & -(uint)(1.17549435e-35 < ABS(fVar9)));
              pfVar3[3] = (fVar24 + fVar24 + fVar22) *
                          (float)(auVar27._12_4_ & -(uint)(1.17549435e-35 < ABS(fVar10)));
              lVar6 = *(longlong *)(param_2 + 0x10);
              puVar1 = (undefined8 *)((int)sVar4 * *(int *)(param_2 + 0x18) + lVar6);
              uVar5 = puVar1[1];
              puVar2 = (undefined8 *)(*(longlong *)(param_1 + 0x38) + 0x20 + lVar15);
              *puVar2 = *puVar1;
              puVar2[1] = uVar5;
              lVar15 = lVar15 + 0x30;
              fVar17 = *(float *)(param_1 + 0x13c);
              fVar23 = *(float *)(param_1 + 0x130) * fStack_a8 +
                       *(float *)(param_1 + 0x134) * fStack_a4 +
                       *(float *)(param_1 + 0x138) * fStack_a0;
              auVar7._4_4_ = -(uint)(fVar17 < fVar23);
              auVar7._0_4_ = -(uint)(fVar17 < fVar23);
              auVar7._8_4_ = -(uint)(fVar17 < fVar23);
              auVar7._12_4_ = -(uint)(fVar17 < fVar23);
              iVar13 = movmskps((int)lVar6,auVar7);
              if (iVar13 == 0xf) {
                *(undefined1 *)(param_1 + 0x120) = 1;
              }
            }
            lVar16 = lVar16 + 0x40;
            lVar14 = lVar14 + -1;
          } while (lVar14 != 0);
        }
      }
      else if (0 < iVar13) {
        lVar15 = 0;
        lVar16 = lVar15;
        do {
          uVar5 = *(undefined8 *)(*(longlong *)(param_1 + 0x18) + 0x34 + lVar16);
          sVar4 = *(short *)(*(longlong *)(param_1 + 0x18) + 0x30 + lVar16);
          cVar12 = func_0x000142cb4920(uVar5);
          if (cVar12 == '\0') {
            func_0x000142cb47f0(uVar5,&fStack_a8,&fStack_98);
            fStack_a8 = fStack_a8 + *(float *)(param_1 + 0x90);
            fStack_a4 = fStack_a4 + *(float *)(param_1 + 0x94);
            fStack_a0 = fStack_a0 + *(float *)(param_1 + 0x98);
            fStack_9c = fStack_9c + *(float *)(param_1 + 0x9c);
            puVar1 = (undefined8 *)(*(longlong *)(param_1 + 0x38) + 0x10 + lVar15);
            *puVar1 = CONCAT44(fStack_94,fStack_98);
            puVar1[1] = CONCAT44(fStack_8c,fStack_90);
            puVar1 = (undefined8 *)(lVar15 + *(longlong *)(param_1 + 0x38));
            *puVar1 = CONCAT44(fStack_a4,fStack_a8);
            puVar1[1] = CONCAT44(fStack_9c,fStack_a0);
            lVar6 = *(longlong *)(param_2 + 0x10);
            puVar1 = (undefined8 *)((int)sVar4 * *(int *)(param_2 + 0x18) + lVar6);
            uVar5 = puVar1[1];
            puVar2 = (undefined8 *)(*(longlong *)(param_1 + 0x38) + 0x20 + lVar15);
            *puVar2 = *puVar1;
            puVar2[1] = uVar5;
            lVar15 = lVar15 + 0x30;
            fVar8 = *(float *)(param_1 + 0x13c);
            fVar18 = *(float *)(param_1 + 0x130) * fStack_a8 +
                     *(float *)(param_1 + 0x134) * fStack_a4 +
                     *(float *)(param_1 + 0x138) * fStack_a0;
            auVar27._4_4_ = -(uint)(fVar8 < fVar18);
            auVar27._0_4_ = -(uint)(fVar8 < fVar18);
            auVar27._8_4_ = -(uint)(fVar8 < fVar18);
            auVar27._12_4_ = -(uint)(fVar8 < fVar18);
            iVar13 = movmskps((int)lVar6,auVar27);
            if (iVar13 == 0xf) {
              *(undefined1 *)(param_1 + 0x120) = 1;
            }
          }
          lVar16 = lVar16 + 0x40;
          lVar14 = lVar14 + -1;
        } while (lVar14 != 0);
      }
      FUN_142d11840(param_1 + 0x40,param_2,*(undefined8 *)(param_1 + 0x38));
    }
  }
  return;
}

