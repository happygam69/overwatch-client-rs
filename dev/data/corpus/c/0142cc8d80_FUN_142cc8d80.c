
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

undefined8 FUN_142cc8d80(float *param_1,undefined1 (*param_2) [16])

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  undefined1 auVar6 [16];
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
  undefined1 auVar13 [16];
  undefined1 auVar14 [16];
  undefined1 auVar15 [16];
  undefined1 auVar16 [16];
  undefined1 auVar17 [16];
  undefined1 auVar18 [16];
  undefined1 auVar19 [16];
  float fVar20;
  float fVar21;
  float fVar22;
  undefined8 uVar23;
  undefined8 uVar24;
  undefined8 uVar25;
  undefined8 uVar26;
  int iVar27;
  uint uVar28;
  ulonglong uVar29;
  float fVar30;
  float fVar32;
  undefined1 auVar31 [16];
  float fVar33;
  float fVar34;
  float fVar35;
  float fVar36;
  float fVar37;
  float fVar38;
  float fVar39;
  float fVar40;
  float fVar41;
  float fVar42;
  float fVar43;
  float fVar44;
  float fVar45;
  float fVar46;
  float fVar47;
  float fVar48;
  float fVar49;
  float fVar50;
  float fVar51;
  float fVar52;
  float fVar53;
  float fVar54;
  float fVar55;
  float fVar56;
  float fVar57;
  float fVar58;
  float fVar59;
  float fVar60;
  float fVar61;
  float fVar62;
  float fVar63;
  float fVar64;
  float fVar65;
  float fVar66;
  float fVar67;
  float fVar68;
  float fVar69;
  float fVar70;
  float fVar71;
  float fVar72;
  float fVar73;
  
  auVar18 = _DAT_142fa62f0;
  auVar31 = param_2[5];
  fVar53 = auVar31._0_4_;
  fVar52 = auVar31._4_4_;
  fVar54 = auVar31._8_4_;
  fVar33 = auVar31._12_4_;
  fVar51 = *(float *)param_2[10];
  fVar32 = *(float *)(param_2[10] + 4);
  fVar20 = *(float *)(param_2[10] + 8);
  fVar47 = *(float *)(param_2[10] + 0xc);
  fVar30 = *(float *)*param_2;
  fVar21 = *(float *)(*param_2 + 4);
  fVar22 = *(float *)(*param_2 + 8);
  fVar49 = *(float *)(*param_2 + 0xc);
  fVar43 = fVar53 - fVar30;
  fVar46 = fVar52 - fVar21;
  fVar48 = fVar54 - fVar22;
  fVar50 = fVar33 - fVar49;
  fVar70 = fVar51 - fVar53;
  fVar71 = fVar32 - fVar52;
  fVar72 = fVar20 - fVar54;
  fVar73 = fVar47 - fVar33;
  fVar34 = fVar43 * fVar30 + fVar46 * fVar21 + fVar48 * fVar22;
  fVar59 = fVar43 * fVar53 + fVar46 * fVar52 + fVar48 * fVar54;
  fVar35 = -fVar34;
  fVar38 = -fVar34;
  fVar40 = -fVar34;
  fVar34 = -fVar34;
  fVar36 = fVar51 - fVar30;
  fVar39 = fVar32 - fVar21;
  fVar41 = fVar20 - fVar22;
  fVar42 = fVar47 - fVar49;
  fVar60 = fVar36 * fVar30 + fVar39 * fVar21 + fVar41 * fVar22;
  fVar68 = fVar36 * fVar51 + fVar39 * fVar32 + fVar41 * fVar20;
  fVar61 = -fVar60;
  fVar62 = -fVar60;
  fVar63 = -fVar60;
  fVar60 = -fVar60;
  fVar64 = fVar70 * fVar53 + fVar71 * fVar52 + fVar72 * fVar54;
  fVar69 = fVar70 * fVar51 + fVar71 * fVar32 + fVar72 * fVar20;
  fVar65 = -fVar64;
  fVar66 = -fVar64;
  fVar67 = -fVar64;
  fVar64 = -fVar64;
  fVar55 = fVar39 * fVar43 - fVar46 * fVar36;
  fVar56 = fVar41 * fVar46 - fVar48 * fVar39;
  fVar57 = fVar36 * fVar48 - fVar43 * fVar41;
  fVar58 = fVar42 * fVar50 - fVar50 * fVar42;
  fVar37 = (fVar20 * fVar52 - fVar54 * fVar32) * fVar56 +
           (fVar51 * fVar54 - fVar53 * fVar20) * fVar57 +
           (fVar32 * fVar53 - fVar52 * fVar51) * fVar55;
  fVar44 = (fVar22 * fVar32 - fVar20 * fVar21) * fVar56 +
           (fVar30 * fVar20 - fVar51 * fVar22) * fVar57 +
           (fVar21 * fVar51 - fVar32 * fVar30) * fVar55;
  fVar45 = (fVar54 * fVar21 - fVar22 * fVar52) * fVar56 +
           (fVar53 * fVar22 - fVar30 * fVar54) * fVar57 +
           (fVar52 * fVar30 - fVar21 * fVar53) * fVar55;
  auVar1._4_4_ = -(uint)(fVar38 <= 0.0);
  auVar1._0_4_ = -(uint)(fVar35 <= 0.0);
  auVar1._8_4_ = -(uint)(fVar40 <= 0.0);
  auVar1._12_4_ = -(uint)(fVar34 <= 0.0);
  iVar27 = movmskps((int)&stack0x00000000,auVar1);
  if ((iVar27 == 0xf) &&
     (auVar2._4_4_ = -(uint)(fVar62 <= 0.0), auVar2._0_4_ = -(uint)(fVar61 <= 0.0),
     auVar2._8_4_ = -(uint)(fVar63 <= 0.0), auVar2._12_4_ = -(uint)(fVar60 <= 0.0),
     iVar27 = movmskps(0xf,auVar2), iVar27 == 0xf)) {
    *(undefined8 *)param_2[3] = 0x3f8000003f800000;
    *(undefined8 *)(param_2[3] + 8) = 0x3f8000003f800000;
    *(undefined4 *)param_2[0x14] = 1;
    *param_1 = -fVar30;
    param_1[1] = -fVar21;
    param_1[2] = -fVar22;
    param_1[3] = -fVar49;
    uVar29 = 0;
  }
  else {
    auVar3._4_4_ = -(uint)(fVar59 <= 0.0);
    auVar3._0_4_ = -(uint)(fVar59 <= 0.0);
    auVar3._8_4_ = -(uint)(fVar59 <= 0.0);
    auVar3._12_4_ = -(uint)(fVar59 <= 0.0);
    iVar27 = movmskps(iVar27,auVar3);
    if ((iVar27 == 0xf) &&
       (auVar4._4_4_ = -(uint)(fVar66 <= 0.0), auVar4._0_4_ = -(uint)(fVar65 <= 0.0),
       auVar4._8_4_ = -(uint)(fVar67 <= 0.0), auVar4._12_4_ = -(uint)(fVar64 <= 0.0),
       iVar27 = movmskps(0xf,auVar4), iVar27 == 0xf)) {
      *(undefined8 *)param_2[8] = 0x3f8000003f800000;
      *(undefined8 *)(param_2[8] + 8) = 0x3f8000003f800000;
      uVar23 = *(undefined8 *)param_2[6];
      uVar24 = *(undefined8 *)(param_2[6] + 8);
      *(undefined4 *)param_2[0x14] = 1;
      uVar25 = *(undefined8 *)param_2[7];
      uVar26 = *(undefined8 *)(param_2[7] + 8);
      *param_2 = auVar31;
      *(undefined8 *)param_2[1] = uVar23;
      *(undefined8 *)(param_2[1] + 8) = uVar24;
      uVar23 = *(undefined8 *)param_2[8];
      uVar24 = *(undefined8 *)(param_2[8] + 8);
      *(undefined8 *)param_2[2] = uVar25;
      *(undefined8 *)(param_2[2] + 8) = uVar26;
      uVar25 = *(undefined8 *)param_2[9];
      uVar26 = *(undefined8 *)(param_2[9] + 8);
      *(undefined8 *)param_2[3] = uVar23;
      *(undefined8 *)(param_2[3] + 8) = uVar24;
      *(undefined8 *)param_2[4] = uVar25;
      *(undefined8 *)(param_2[4] + 8) = uVar26;
      *param_1 = -fVar53;
      param_1[1] = -fVar52;
      param_1[2] = -fVar54;
      param_1[3] = -fVar33;
      uVar29 = 0;
    }
    else {
      auVar31._4_4_ = -(uint)(fVar68 <= 0.0);
      auVar31._0_4_ = -(uint)(fVar68 <= 0.0);
      auVar31._8_4_ = -(uint)(fVar68 <= 0.0);
      auVar31._12_4_ = -(uint)(fVar68 <= 0.0);
      iVar27 = movmskps(iVar27,auVar31);
      if ((iVar27 == 0xf) &&
         (auVar5._4_4_ = -(uint)(fVar69 <= 0.0), auVar5._0_4_ = -(uint)(fVar69 <= 0.0),
         auVar5._8_4_ = -(uint)(fVar69 <= 0.0), auVar5._12_4_ = -(uint)(fVar69 <= 0.0),
         iVar27 = movmskps(0xf,auVar5), iVar27 == 0xf)) {
        *(undefined8 *)param_2[0xd] = 0x3f8000003f800000;
        *(undefined8 *)(param_2[0xd] + 8) = 0x3f8000003f800000;
        uVar23 = *(undefined8 *)param_2[0xb];
        uVar24 = *(undefined8 *)(param_2[0xb] + 8);
        *(undefined4 *)param_2[0x14] = 1;
        uVar25 = *(undefined8 *)param_2[0xc];
        uVar26 = *(undefined8 *)(param_2[0xc] + 8);
        *(float *)*param_2 = fVar51;
        *(float *)(*param_2 + 4) = fVar32;
        *(float *)(*param_2 + 8) = fVar20;
        *(float *)(*param_2 + 0xc) = fVar47;
        *(undefined8 *)param_2[1] = uVar23;
        *(undefined8 *)(param_2[1] + 8) = uVar24;
        uVar23 = *(undefined8 *)param_2[0xd];
        uVar24 = *(undefined8 *)(param_2[0xd] + 8);
        *(undefined8 *)param_2[2] = uVar25;
        *(undefined8 *)(param_2[2] + 8) = uVar26;
        uVar25 = *(undefined8 *)param_2[0xe];
        uVar26 = *(undefined8 *)(param_2[0xe] + 8);
        *(undefined8 *)param_2[3] = uVar23;
        *(undefined8 *)(param_2[3] + 8) = uVar24;
        *(undefined8 *)param_2[4] = uVar25;
        *(undefined8 *)(param_2[4] + 8) = uVar26;
        *param_1 = -fVar51;
        param_1[1] = -fVar32;
        param_1[2] = -fVar20;
        param_1[3] = -fVar47;
        uVar29 = 0;
      }
      else {
        auVar6._4_4_ = -(uint)(0.0 < fVar59);
        auVar6._0_4_ = -(uint)(0.0 < fVar59);
        auVar6._8_4_ = -(uint)(0.0 < fVar59);
        auVar6._12_4_ = -(uint)(0.0 < fVar59);
        iVar27 = movmskps(iVar27,auVar6);
        if (((iVar27 == 0xf) &&
            (auVar7._4_4_ = -(uint)(0.0 < fVar38), auVar7._0_4_ = -(uint)(0.0 < fVar35),
            auVar7._8_4_ = -(uint)(0.0 < fVar40), auVar7._12_4_ = -(uint)(0.0 < fVar34),
            iVar27 = movmskps(0xf,auVar7), iVar27 == 0xf)) &&
           (auVar8._4_4_ = -(uint)(fVar45 <= 0.0), auVar8._0_4_ = -(uint)(fVar45 <= 0.0),
           auVar8._8_4_ = -(uint)(fVar45 <= 0.0), auVar8._12_4_ = -(uint)(fVar45 <= 0.0),
           iVar27 = movmskps(0xf,auVar8), iVar27 == 0xf)) {
          *(undefined4 *)param_2[0x14] = 2;
          auVar9._4_4_ = fVar38 + fVar59;
          auVar9._0_4_ = fVar35 + fVar59;
          auVar9._8_4_ = fVar40 + fVar59;
          auVar9._12_4_ = fVar34 + fVar59;
          auVar31 = divps(auVar18,auVar9);
          *(float *)param_2[8] = auVar31._0_4_ * fVar35;
          *(float *)(param_2[8] + 4) = auVar31._4_4_ * fVar38;
          *(float *)(param_2[8] + 8) = auVar31._8_4_ * fVar40;
          *(float *)(param_2[8] + 0xc) = auVar31._12_4_ * fVar34;
          *(float *)param_2[3] = auVar31._0_4_ * fVar59;
          *(float *)(param_2[3] + 4) = auVar31._4_4_ * fVar59;
          *(float *)(param_2[3] + 8) = auVar31._8_4_ * fVar59;
          *(float *)(param_2[3] + 0xc) = auVar31._12_4_ * fVar59;
          fVar51 = (fVar53 + fVar30) * fVar46 - (fVar52 + fVar21) * fVar43;
          fVar52 = (fVar52 + fVar21) * fVar48 - (fVar54 + fVar22) * fVar46;
          fVar53 = (fVar54 + fVar22) * fVar43 - (fVar53 + fVar30) * fVar48;
          fVar54 = (fVar33 + fVar49) * fVar50 - (fVar33 + fVar49) * fVar50;
          *param_1 = fVar53 * fVar48 - fVar51 * fVar46;
          param_1[1] = fVar51 * fVar43 - fVar52 * fVar48;
          param_1[2] = fVar52 * fVar46 - fVar53 * fVar43;
          param_1[3] = fVar54 * fVar50 - fVar54 * fVar50;
          uVar29 = 0;
        }
        else {
          auVar10._4_4_ = -(uint)(0.0 < fVar68);
          auVar10._0_4_ = -(uint)(0.0 < fVar68);
          auVar10._8_4_ = -(uint)(0.0 < fVar68);
          auVar10._12_4_ = -(uint)(0.0 < fVar68);
          iVar27 = movmskps(iVar27,auVar10);
          if (((iVar27 == 0xf) &&
              (auVar11._4_4_ = -(uint)(0.0 < fVar62), auVar11._0_4_ = -(uint)(0.0 < fVar61),
              auVar11._8_4_ = -(uint)(0.0 < fVar63), auVar11._12_4_ = -(uint)(0.0 < fVar60),
              iVar27 = movmskps(0xf,auVar11), iVar27 == 0xf)) &&
             (auVar12._4_4_ = -(uint)(fVar44 <= 0.0), auVar12._0_4_ = -(uint)(fVar44 <= 0.0),
             auVar12._8_4_ = -(uint)(fVar44 <= 0.0), auVar12._12_4_ = -(uint)(fVar44 <= 0.0),
             iVar27 = movmskps(0xf,auVar12), iVar27 == 0xf)) {
            *(undefined4 *)param_2[0x14] = 2;
            *(float *)param_2[5] = fVar51;
            *(float *)(param_2[5] + 4) = fVar32;
            *(float *)(param_2[5] + 8) = fVar20;
            *(float *)(param_2[5] + 0xc) = fVar47;
            auVar13._4_4_ = fVar62 + fVar68;
            auVar13._0_4_ = fVar61 + fVar68;
            auVar13._8_4_ = fVar63 + fVar68;
            auVar13._12_4_ = fVar60 + fVar68;
            auVar31 = divps(auVar18,auVar13);
            *(float *)param_2[0xd] = auVar31._0_4_ * fVar61;
            *(float *)(param_2[0xd] + 4) = auVar31._4_4_ * fVar62;
            *(float *)(param_2[0xd] + 8) = auVar31._8_4_ * fVar63;
            *(float *)(param_2[0xd] + 0xc) = auVar31._12_4_ * fVar60;
            uVar23 = *(undefined8 *)param_2[0xb];
            uVar24 = *(undefined8 *)(param_2[0xb] + 8);
            *(float *)param_2[3] = auVar31._0_4_ * fVar68;
            *(float *)(param_2[3] + 4) = auVar31._4_4_ * fVar68;
            *(float *)(param_2[3] + 8) = auVar31._8_4_ * fVar68;
            *(float *)(param_2[3] + 0xc) = auVar31._12_4_ * fVar68;
            uVar25 = *(undefined8 *)param_2[0xc];
            uVar26 = *(undefined8 *)(param_2[0xc] + 8);
            *(undefined8 *)param_2[6] = uVar23;
            *(undefined8 *)(param_2[6] + 8) = uVar24;
            uVar23 = *(undefined8 *)param_2[0xd];
            uVar24 = *(undefined8 *)(param_2[0xd] + 8);
            *(undefined8 *)param_2[7] = uVar25;
            *(undefined8 *)(param_2[7] + 8) = uVar26;
            uVar25 = *(undefined8 *)param_2[0xe];
            uVar26 = *(undefined8 *)(param_2[0xe] + 8);
            *(undefined8 *)param_2[8] = uVar23;
            *(undefined8 *)(param_2[8] + 8) = uVar24;
            *(undefined8 *)param_2[9] = uVar25;
            *(undefined8 *)(param_2[9] + 8) = uVar26;
            fVar53 = fVar39 * (fVar51 + fVar30) - (fVar32 + fVar21) * fVar36;
            fVar52 = fVar41 * (fVar32 + fVar21) - (fVar20 + fVar22) * fVar39;
            fVar54 = fVar36 * (fVar20 + fVar22) - (fVar51 + fVar30) * fVar41;
            fVar33 = fVar42 * (fVar47 + fVar49) - (fVar47 + fVar49) * fVar42;
            *param_1 = fVar41 * fVar54 - fVar53 * fVar39;
            param_1[1] = fVar36 * fVar53 - fVar52 * fVar41;
            param_1[2] = fVar39 * fVar52 - fVar54 * fVar36;
            param_1[3] = fVar42 * fVar33 - fVar33 * fVar42;
            uVar29 = 0;
          }
          else {
            auVar14._4_4_ = -(uint)(0.0 < fVar69);
            auVar14._0_4_ = -(uint)(0.0 < fVar69);
            auVar14._8_4_ = -(uint)(0.0 < fVar69);
            auVar14._12_4_ = -(uint)(0.0 < fVar69);
            iVar27 = movmskps(iVar27,auVar14);
            if (((iVar27 == 0xf) &&
                (auVar15._4_4_ = -(uint)(0.0 < fVar66), auVar15._0_4_ = -(uint)(0.0 < fVar65),
                auVar15._8_4_ = -(uint)(0.0 < fVar67), auVar15._12_4_ = -(uint)(0.0 < fVar64),
                iVar27 = movmskps(0xf,auVar15), iVar27 == 0xf)) &&
               (auVar16._4_4_ = -(uint)(fVar37 <= 0.0), auVar16._0_4_ = -(uint)(fVar37 <= 0.0),
               auVar16._8_4_ = -(uint)(fVar37 <= 0.0), auVar16._12_4_ = -(uint)(fVar37 <= 0.0),
               iVar27 = movmskps(0xf,auVar16), iVar27 == 0xf)) {
              *(undefined4 *)param_2[0x14] = 2;
              *(float *)*param_2 = fVar51;
              *(float *)(*param_2 + 4) = fVar32;
              *(float *)(*param_2 + 8) = fVar20;
              *(float *)(*param_2 + 0xc) = fVar47;
              auVar17._4_4_ = fVar66 + fVar69;
              auVar17._0_4_ = fVar65 + fVar69;
              auVar17._8_4_ = fVar67 + fVar69;
              auVar17._12_4_ = fVar64 + fVar69;
              auVar31 = divps(auVar18,auVar17);
              *(float *)param_2[0xd] = auVar31._0_4_ * fVar65;
              *(float *)(param_2[0xd] + 4) = auVar31._4_4_ * fVar66;
              *(float *)(param_2[0xd] + 8) = auVar31._8_4_ * fVar67;
              *(float *)(param_2[0xd] + 0xc) = auVar31._12_4_ * fVar64;
              uVar23 = *(undefined8 *)param_2[0xb];
              uVar24 = *(undefined8 *)(param_2[0xb] + 8);
              *(float *)param_2[8] = auVar31._0_4_ * fVar69;
              *(float *)(param_2[8] + 4) = auVar31._4_4_ * fVar69;
              *(float *)(param_2[8] + 8) = auVar31._8_4_ * fVar69;
              *(float *)(param_2[8] + 0xc) = auVar31._12_4_ * fVar69;
              uVar25 = *(undefined8 *)param_2[0xc];
              uVar26 = *(undefined8 *)(param_2[0xc] + 8);
              *(undefined8 *)param_2[1] = uVar23;
              *(undefined8 *)(param_2[1] + 8) = uVar24;
              uVar23 = *(undefined8 *)param_2[0xd];
              uVar24 = *(undefined8 *)(param_2[0xd] + 8);
              *(undefined8 *)param_2[2] = uVar25;
              *(undefined8 *)(param_2[2] + 8) = uVar26;
              uVar25 = *(undefined8 *)param_2[0xe];
              uVar26 = *(undefined8 *)(param_2[0xe] + 8);
              *(undefined8 *)param_2[3] = uVar23;
              *(undefined8 *)(param_2[3] + 8) = uVar24;
              *(undefined8 *)param_2[4] = uVar25;
              *(undefined8 *)(param_2[4] + 8) = uVar26;
              fVar30 = fVar71 * (fVar51 + fVar53) - (fVar32 + fVar52) * fVar70;
              fVar32 = fVar72 * (fVar32 + fVar52) - (fVar20 + fVar54) * fVar71;
              fVar52 = fVar70 * (fVar20 + fVar54) - (fVar51 + fVar53) * fVar72;
              fVar33 = fVar73 * (fVar47 + fVar33) - (fVar47 + fVar33) * fVar73;
              fVar53 = fVar32 * fVar71 - fVar52 * fVar70;
              fVar52 = fVar52 * fVar72 - fVar30 * fVar71;
              fVar54 = fVar30 * fVar70 - fVar32 * fVar72;
              fVar33 = fVar33 * fVar73 - fVar33 * fVar73;
              uVar28 = 0;
            }
            else {
              fVar33 = fVar44 + fVar37 + fVar45;
              fVar47 = fVar44 + fVar37 + fVar45;
              fVar49 = fVar44 + fVar37 + fVar45;
              fVar34 = fVar44 + fVar37 + fVar45;
              auVar18._4_4_ = -(uint)(fVar47 <= 0.0);
              auVar18._0_4_ = -(uint)(fVar33 <= 0.0);
              auVar18._8_4_ = -(uint)(fVar49 <= 0.0);
              auVar18._12_4_ = -(uint)(fVar34 <= 0.0);
              uVar28 = movmskps(iVar27,auVar18);
              if (uVar28 == 0xf) {
                return 0;
              }
              auVar19._4_4_ = fVar47;
              auVar19._0_4_ = fVar33;
              auVar19._8_4_ = fVar49;
              auVar19._12_4_ = fVar34;
              auVar31 = divps(_DAT_142fa62f0,auVar19);
              *(undefined4 *)param_2[0x14] = 3;
              fVar33 = auVar31._0_4_;
              fVar47 = auVar31._4_4_;
              fVar49 = auVar31._8_4_;
              fVar34 = auVar31._12_4_;
              *(float *)param_2[8] = fVar33 * fVar44;
              *(float *)(param_2[8] + 4) = fVar47 * fVar44;
              *(float *)(param_2[8] + 8) = fVar49 * fVar44;
              *(float *)(param_2[8] + 0xc) = fVar34 * fVar44;
              *(float *)param_2[3] = fVar33 * fVar37;
              *(float *)(param_2[3] + 4) = fVar47 * fVar37;
              *(float *)(param_2[3] + 8) = fVar49 * fVar37;
              *(float *)(param_2[3] + 0xc) = fVar34 * fVar37;
              *(float *)param_2[0xd] = fVar33 * fVar45;
              *(float *)(param_2[0xd] + 4) = fVar47 * fVar45;
              *(float *)(param_2[0xd] + 8) = fVar49 * fVar45;
              *(float *)(param_2[0xd] + 0xc) = fVar34 * fVar45;
              fVar33 = (fVar53 + fVar30 + fVar51) * fVar56 + (fVar52 + fVar21 + fVar32) * fVar57 +
                       (fVar54 + fVar22 + fVar20) * fVar55;
              fVar52 = (float)(~-(uint)(0.0 < -fVar33) & (uint)-fVar56 |
                              (uint)fVar56 & -(uint)(0.0 < -fVar33));
              fVar54 = (float)(~-(uint)(0.0 < -fVar33) & (uint)-fVar57 |
                              (uint)fVar57 & -(uint)(0.0 < -fVar33));
              fVar53 = (float)(~-(uint)(0.0 < -fVar33) & (uint)-fVar55 |
                              (uint)fVar55 & -(uint)(0.0 < -fVar33));
              fVar33 = (float)(~-(uint)(0.0 < -fVar33) & (uint)-fVar58 |
                              (uint)fVar58 & -(uint)(0.0 < -fVar33));
            }
            uVar29 = (ulonglong)uVar28;
            *param_1 = fVar52;
            param_1[1] = fVar54;
            param_1[2] = fVar53;
            param_1[3] = fVar33;
          }
        }
      }
    }
  }
                    // WARNING: Read-only address (ram,0x000142fa62f0) is written
  return CONCAT71((int7)(uVar29 >> 8),1);
}

