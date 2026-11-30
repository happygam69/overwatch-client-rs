
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cffc20(longlong param_1,float *param_2,undefined1 (*param_3) [16])

{
  longlong lVar1;
  float *pfVar2;
  undefined8 *puVar3;
  undefined8 *puVar4;
  undefined4 *puVar5;
  undefined4 *puVar6;
  bool bVar7;
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  undefined4 uVar15;
  undefined4 uVar16;
  undefined8 uVar17;
  uint uVar18;
  undefined1 (*in_RAX) [16];
  ulonglong uVar19;
  longlong lVar20;
  int iVar21;
  ulonglong uVar22;
  undefined4 uVar23;
  ulonglong uVar24;
  uint uVar25;
  ulonglong uVar26;
  uint uVar27;
  longlong lVar28;
  undefined1 auVar29 [16];
  undefined1 auVar30 [16];
  undefined1 auVar31 [16];
  
  uVar18 = *(uint *)(param_1 + 0x10);
  uVar19 = (ulonglong)uVar18;
  if (uVar18 != 0) {
    auVar29._0_8_ = (ulonglong)DAT_1435ed3c0 ^ 0x8000000080000000;
    auVar29._8_4_ = DAT_1435ed3c0._8_4_ ^ 0x80000000;
    auVar29._12_4_ = DAT_1435ed3c0._12_4_ ^ 0x80000000;
    auVar30 = _DAT_1435ed3c0;
    if (0 < (int)uVar18) {
      in_RAX = (undefined1 (*) [16])(*(longlong *)(param_1 + 8) + 0x30);
      do {
        auVar30 = minps(auVar30,*in_RAX);
        auVar29 = maxps(auVar29,*in_RAX);
        in_RAX = in_RAX + 5;
        uVar19 = uVar19 - 1;
      } while (uVar19 != 0);
    }
    auVar8._4_4_ = -(uint)(param_2[1] <= 0.0);
    auVar8._0_4_ = -(uint)(*param_2 <= 0.0);
    auVar8._8_4_ = -(uint)(param_2[2] <= 0.0);
    auVar8._12_4_ = -(uint)(param_2[3] <= 0.0);
    uVar18 = movmskps((int)in_RAX,auVar8);
    if ((uVar18 != 0xf) ||
       (auVar9._4_4_ = -(uint)(*(float *)(*param_3 + 4) <= 0.0),
       auVar9._0_4_ = -(uint)(*(float *)*param_3 <= 0.0),
       auVar9._8_4_ = -(uint)(*(float *)(*param_3 + 8) <= 0.0),
       auVar9._12_4_ = -(uint)(*(float *)(*param_3 + 0xc) <= 0.0), uVar18 = movmskps(0xf,auVar9),
       uVar18 != 0xf)) {
      iVar21 = *(int *)(param_1 + 0x10);
      auVar31._0_4_ = *param_2 * (auVar29._0_4_ - auVar30._0_4_);
      auVar31._4_4_ = param_2[1] * (auVar29._4_4_ - auVar30._4_4_);
      auVar31._8_4_ = param_2[2] * (auVar29._8_4_ - auVar30._8_4_);
      auVar31._12_4_ = param_2[3] * (auVar29._12_4_ - auVar30._12_4_);
      uVar19 = 0;
      auVar30 = maxps(auVar31,*param_3);
      uVar23 = 0;
      if (0 < iVar21) {
        uVar22 = uVar19;
        lVar20 = *(longlong *)(param_1 + 8);
        uVar25 = 1;
        do {
          lVar28 = lVar20;
          if (*(char *)(uVar22 + 0x48 + lVar20) == '\0') {
            pfVar2 = (float *)(uVar22 + 0x30 + lVar20);
            fVar11 = *pfVar2;
            fVar12 = pfVar2[1];
            fVar13 = pfVar2[2];
            fVar14 = pfVar2[3];
            uVar24 = uVar22;
            uVar27 = uVar25;
            if ((int)uVar25 < iVar21) {
              do {
                lVar1 = uVar24 + 0x50 + lVar20;
                if (*(char *)(uVar24 + 0x98 + lVar20) == '\0') {
                  auVar10._4_4_ = -(uint)(ABS(*(float *)(lVar1 + 0x34) - fVar12) < auVar30._4_4_);
                  auVar10._0_4_ = -(uint)(ABS(*(float *)(lVar1 + 0x30) - fVar11) < auVar30._0_4_);
                  auVar10._8_4_ = -(uint)(ABS(*(float *)(lVar1 + 0x38) - fVar13) < auVar30._8_4_);
                  auVar10._12_4_ = -(uint)(ABS(*(float *)(lVar1 + 0x3c) - fVar14) < auVar30._12_4_);
                  uVar18 = movmskps(uVar18,auVar10);
                  uVar18 = uVar18 & 7;
                  if ((char)uVar18 == '\a') {
                    *(undefined1 *)(lVar1 + 0x48) = 1;
                    lVar20 = *(longlong *)(param_1 + 8);
                    lVar28 = lVar20;
                  }
                }
                iVar21 = *(int *)(param_1 + 0x10);
                uVar27 = uVar27 + 1;
                uVar24 = uVar24 + 0x50;
              } while ((int)uVar27 < iVar21);
            }
          }
          uVar22 = uVar22 + 0x50;
          bVar7 = (int)uVar25 < iVar21;
          lVar20 = lVar28;
          uVar18 = uVar25;
          uVar25 = uVar25 + 1;
        } while (bVar7);
      }
      uVar22 = uVar19;
      uVar24 = uVar19;
      uVar26 = uVar19;
      if (0 < iVar21) {
        do {
          lVar20 = *(longlong *)(param_1 + 8);
          if (*(char *)(uVar19 + 0x48 + lVar20) == '\0') {
            uVar17 = ((undefined8 *)(uVar19 + lVar20))[1];
            uVar24 = (ulonglong)((int)uVar24 + 1);
            *(undefined8 *)(uVar22 + lVar20) = *(undefined8 *)(uVar19 + lVar20);
            ((undefined8 *)(uVar22 + lVar20))[1] = uVar17;
            puVar3 = (undefined8 *)(uVar19 + 0x10 + lVar20);
            uVar17 = puVar3[1];
            puVar4 = (undefined8 *)(uVar22 + 0x10 + lVar20);
            *puVar4 = *puVar3;
            puVar4[1] = uVar17;
            puVar3 = (undefined8 *)(uVar19 + 0x20 + lVar20);
            uVar17 = puVar3[1];
            puVar4 = (undefined8 *)(uVar22 + 0x20 + lVar20);
            *puVar4 = *puVar3;
            puVar4[1] = uVar17;
            puVar5 = (undefined4 *)(uVar19 + 0x30 + lVar20);
            uVar23 = puVar5[1];
            uVar15 = puVar5[2];
            uVar16 = puVar5[3];
            puVar6 = (undefined4 *)(uVar22 + 0x30 + lVar20);
            *puVar6 = *puVar5;
            puVar6[1] = uVar23;
            puVar6[2] = uVar15;
            puVar6[3] = uVar16;
            puVar3 = (undefined8 *)(uVar19 + 0x40 + lVar20);
            uVar17 = puVar3[1];
            puVar4 = (undefined8 *)(uVar22 + 0x40 + lVar20);
            *puVar4 = *puVar3;
            puVar4[1] = uVar17;
            uVar22 = uVar22 + 0x50;
          }
          uVar23 = (undefined4)uVar24;
          uVar18 = (int)uVar26 + 1;
          uVar19 = uVar19 + 0x50;
          uVar26 = (ulonglong)uVar18;
        } while ((int)uVar18 < *(int *)(param_1 + 0x10));
      }
      *(undefined4 *)(param_1 + 0x10) = uVar23;
    }
  }
  return;
}

