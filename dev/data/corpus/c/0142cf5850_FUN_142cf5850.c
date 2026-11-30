
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_142cf5850(undefined1 (*param_1) [16],float *param_2,int param_3)

{
  float fVar1;
  float fVar2;
  float fVar3;
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  float fVar11;
  bool bVar12;
  int iVar13;
  undefined4 in_EAX;
  int iVar14;
  longlong lVar15;
  longlong lVar16;
  float *pfVar17;
  float *pfVar18;
  float *pfVar19;
  int iVar20;
  longlong lVar21;
  int iVar22;
  float fVar23;
  float fVar24;
  float fVar25;
  float fVar26;
  float fVar31;
  float fVar33;
  undefined1 in_XMM2 [16];
  undefined1 auVar27 [16];
  undefined1 auVar28 [16];
  undefined1 auVar29 [16];
  float fVar32;
  undefined1 auVar30 [16];
  float fVar34;
  float fVar35;
  float fVar36;
  float fVar37;
  float fVar38;
  float fVar39;
  float fVar40;
  
  auVar27 = *param_1;
  fVar1 = auVar27._0_4_;
  fVar2 = auVar27._4_4_;
  fVar3 = auVar27._8_4_;
  fVar34 = fVar1 * fVar1 + fVar2 * fVar2 + fVar3 * fVar3;
  auVar4._4_4_ = -(uint)(fVar34 < 1.17549435e-35);
  auVar4._0_4_ = -(uint)(fVar34 < 1.17549435e-35);
  auVar4._8_4_ = -(uint)(fVar34 < 1.17549435e-35);
  auVar4._12_4_ = -(uint)(fVar34 < 1.17549435e-35);
  iVar14 = movmskps(in_EAX,auVar4);
  if (iVar14 == 0xf) {
    return auVar27._0_8_;
  }
  iVar22 = 0;
  auVar27._4_4_ = fVar34;
  auVar27._0_4_ = fVar34;
  auVar27._8_4_ = fVar34;
  auVar27._12_4_ = fVar34;
  auVar27 = rsqrtps(in_XMM2,auVar27);
  bVar12 = false;
  fVar23 = auVar27._0_4_;
  fVar31 = auVar27._4_4_;
  fVar40 = auVar27._8_4_;
  fVar35 = fVar1;
  fVar36 = fVar2;
  if (0 < param_3) {
    lVar21 = 0;
    pfVar19 = param_2;
    do {
      fVar35 = *pfVar19;
      fVar36 = pfVar19[1];
      fVar11 = pfVar19[2];
      fVar24 = fVar35 * ((0.5 - fVar23 * fVar23 * fVar34 * 0.5) * fVar23 + fVar23) * fVar1 +
               fVar36 * ((0.5 - fVar31 * fVar31 * fVar34 * 0.5) * fVar31 + fVar31) * fVar2 +
               fVar11 * ((0.5 - fVar40 * fVar40 * fVar34 * 0.5) * fVar40 + fVar40) * fVar3;
      auVar28._4_4_ = -(uint)(fVar24 < 0.0);
      auVar28._0_4_ = -(uint)(fVar24 < 0.0);
      auVar28._8_4_ = -(uint)(fVar24 < 0.0);
      auVar28._12_4_ = -(uint)(fVar24 < 0.0);
      iVar14 = movmskps(iVar14,auVar28);
      if (iVar14 == 0xf) {
        lVar15 = 0;
        bVar12 = true;
        fVar24 = fVar1 * fVar35 + fVar2 * fVar36 + fVar3 * fVar11;
        fVar35 = fVar1 - fVar24 * fVar35;
        fVar36 = fVar2 - fVar24 * fVar36;
        if (0 < param_3) {
          iVar14 = 0xf;
          pfVar17 = param_2;
          do {
            if (lVar15 != lVar21) {
              fVar25 = fVar35 * *pfVar17 + fVar36 * pfVar17[1] +
                       (fVar3 - fVar24 * fVar11) * pfVar17[2];
              auVar29._4_4_ = -(uint)(fVar25 < 0.0);
              auVar29._0_4_ = -(uint)(fVar25 < 0.0);
              auVar29._8_4_ = -(uint)(fVar25 < 0.0);
              auVar29._12_4_ = -(uint)(fVar25 < 0.0);
              iVar14 = movmskps(iVar14,auVar29);
              if (iVar14 == 0xf) goto LAB_142cf59aa;
            }
            lVar15 = lVar15 + 1;
            pfVar17 = pfVar17 + 4;
            if (param_3 <= lVar15) break;
          } while( true );
        }
        goto LAB_142cf5bb3;
      }
LAB_142cf59aa:
      iVar22 = iVar22 + 1;
      lVar21 = lVar21 + 1;
      pfVar19 = pfVar19 + 4;
    } while (iVar22 < param_3);
    fVar35 = fVar1;
    fVar36 = fVar2;
    if (bVar12) {
      iVar22 = 0;
      fVar35 = 0.0;
      fVar36 = 0.0;
      if (0 < param_3 + -1) {
        lVar21 = 0;
        iVar20 = 1;
        pfVar19 = param_2;
        do {
          fVar34 = *pfVar19;
          fVar23 = pfVar19[1];
          fVar31 = pfVar19[2];
          fVar40 = fVar1 * fVar34 + fVar2 * fVar23 + fVar3 * fVar31;
          auVar5._4_4_ = -(uint)(0.0 <= fVar40);
          auVar5._0_4_ = -(uint)(0.0 <= fVar40);
          auVar5._8_4_ = -(uint)(0.0 <= fVar40);
          auVar5._12_4_ = -(uint)(0.0 <= fVar40);
          iVar14 = movmskps(iVar14,auVar5);
          pfVar17 = pfVar19;
          lVar15 = lVar21;
          iVar13 = iVar20;
          if (iVar14 != 0xf) {
            for (; iVar13 < param_3; iVar13 = iVar13 + 1) {
              fVar35 = pfVar17[4];
              fVar36 = pfVar17[5];
              fVar11 = pfVar17[6];
              fVar24 = fVar35 * fVar1 + fVar36 * fVar2 + fVar11 * fVar3;
              auVar6._4_4_ = -(uint)(0.0 <= fVar24);
              auVar6._0_4_ = -(uint)(0.0 <= fVar24);
              auVar6._8_4_ = -(uint)(0.0 <= fVar24);
              auVar6._12_4_ = -(uint)(0.0 <= fVar24);
              iVar14 = movmskps(iVar14,auVar6);
              if (iVar14 != 0xf) {
                fVar25 = fVar34 * fVar35 + fVar23 * fVar36 + fVar31 * fVar11;
                auVar7._4_4_ = -(uint)(0.99878204 < fVar25 * fVar25);
                auVar7._0_4_ = -(uint)(0.99878204 < fVar25 * fVar25);
                auVar7._8_4_ = -(uint)(0.99878204 < fVar25 * fVar25);
                auVar7._12_4_ = -(uint)(0.99878204 < fVar25 * fVar25);
                iVar14 = movmskps(iVar14,auVar7);
                if (iVar14 != 0xf) {
                  auVar8._4_4_ = DAT_14306ad20._4_4_ - fVar25 * fVar25;
                  auVar8._0_4_ = (float)DAT_14306ad20 - fVar25 * fVar25;
                  auVar8._8_4_ = DAT_14306ad20._8_4_ - fVar25 * fVar25;
                  auVar8._12_4_ = DAT_14306ad20._12_4_ - fVar25 * fVar25;
                  auVar27 = divps(_DAT_14306ad20,auVar8);
                  fVar37 = (fVar25 * fVar24 - fVar40) * auVar27._0_4_;
                  fVar38 = (fVar25 * fVar24 - fVar40) * auVar27._4_4_;
                  fVar39 = (fVar25 * fVar24 - fVar40) * auVar27._8_4_;
                  fVar26 = (fVar25 * fVar40 - fVar24) * auVar27._0_4_;
                  fVar32 = (fVar25 * fVar40 - fVar24) * auVar27._4_4_;
                  fVar33 = (fVar25 * fVar40 - fVar24) * auVar27._8_4_;
                  auVar9._4_4_ = -(uint)(fVar38 < 0.0);
                  auVar9._0_4_ = -(uint)(fVar37 < 0.0);
                  auVar9._8_4_ = -(uint)(fVar39 < 0.0);
                  auVar9._12_4_ = -(uint)((fVar25 * fVar24 - fVar40) * auVar27._12_4_ < 0.0);
                  iVar14 = movmskps(iVar14,auVar9);
                  if ((iVar14 != 0xf) &&
                     (auVar10._4_4_ = -(uint)(fVar32 < 0.0), auVar10._0_4_ = -(uint)(fVar26 < 0.0),
                     auVar10._8_4_ = -(uint)(fVar33 < 0.0),
                     auVar10._12_4_ = -(uint)((fVar25 * fVar40 - fVar24) * auVar27._12_4_ < 0.0),
                     iVar14 = movmskps(iVar14,auVar10), iVar14 != 0xf)) {
                    lVar16 = 0;
                    fVar35 = fVar34 * fVar37 + fVar1 + fVar35 * fVar26;
                    fVar36 = fVar23 * fVar38 + fVar2 + fVar36 * fVar32;
                    pfVar18 = param_2;
                    if (0 < param_3) {
                      do {
                        if ((lVar16 != lVar21) && (lVar16 != lVar15 + 1)) {
                          fVar24 = fVar35 * *pfVar18 + fVar36 * pfVar18[1] +
                                   (fVar31 * fVar39 + fVar3 + fVar11 * fVar33) * pfVar18[2];
                          auVar30._4_4_ = -(uint)(fVar24 < 0.0);
                          auVar30._0_4_ = -(uint)(fVar24 < 0.0);
                          auVar30._8_4_ = -(uint)(fVar24 < 0.0);
                          auVar30._12_4_ = -(uint)(fVar24 < 0.0);
                          iVar14 = movmskps(iVar14,auVar30);
                          if (iVar14 == 0xf) goto LAB_142cf5bce;
                        }
                        lVar16 = lVar16 + 1;
                        pfVar18 = pfVar18 + 4;
                        if (param_3 <= lVar16) break;
                      } while( true );
                    }
                    goto LAB_142cf5bb3;
                  }
                }
              }
LAB_142cf5bce:
              pfVar17 = pfVar17 + 4;
              lVar15 = lVar15 + 1;
            }
          }
          iVar22 = iVar22 + 1;
          iVar20 = iVar20 + 1;
          lVar21 = lVar21 + 1;
          pfVar19 = pfVar19 + 4;
          fVar35 = 0.0;
          fVar36 = 0.0;
        } while (iVar22 < param_3 + -1);
      }
    }
  }
LAB_142cf5bb3:
  return CONCAT44(fVar36,fVar35);
}

