
undefined4 FUN_142cca320(float *param_1,float *param_2)

{
  undefined1 auVar1 [16];
  undefined1 auVar2 [16];
  undefined1 auVar3 [16];
  float fVar4;
  undefined4 in_EAX;
  int iVar5;
  float fVar6;
  undefined1 auVar7 [16];
  undefined1 auVar8 [16];
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  
  fVar6 = *param_1;
  fVar10 = param_1[1];
  fVar4 = param_1[2];
  fVar15 = param_1[4] - fVar6;
  fVar16 = param_1[5] - fVar10;
  fVar17 = param_1[6] - fVar4;
  fVar13 = fVar15 * fVar15 + fVar16 * fVar16 + fVar17 * fVar17;
  fVar14 = (*param_2 - fVar6) * fVar15 + (param_2[1] - fVar10) * fVar16 +
           (param_2[2] - fVar4) * fVar17;
  auVar8._4_4_ = -(uint)(fVar14 <= 0.0);
  auVar8._0_4_ = -(uint)(fVar14 <= 0.0);
  auVar8._8_4_ = -(uint)(fVar14 <= 0.0);
  auVar8._12_4_ = -(uint)(fVar14 <= 0.0);
  iVar5 = movmskps(in_EAX,auVar8);
  fVar9 = fVar6;
  fVar11 = fVar10;
  fVar12 = fVar4;
  if (((iVar5 != 0xf) && (1.17549435e-35 < fVar13)) &&
     (auVar1._4_4_ = -(uint)(fVar13 <= fVar14), auVar1._0_4_ = -(uint)(fVar13 <= fVar14),
     auVar1._8_4_ = -(uint)(fVar13 <= fVar14), auVar1._12_4_ = -(uint)(fVar13 <= fVar14),
     iVar5 = movmskps(iVar5,auVar1), fVar9 = param_1[4], fVar11 = param_1[5], fVar12 = param_1[6],
     iVar5 != 0xf)) {
    auVar7._4_4_ = fVar14;
    auVar7._0_4_ = fVar14;
    auVar7._8_4_ = fVar14;
    auVar7._12_4_ = fVar14;
    auVar3._4_4_ = fVar13;
    auVar3._0_4_ = fVar13;
    auVar3._8_4_ = fVar13;
    auVar3._12_4_ = fVar13;
    auVar8 = divps(auVar7,auVar3);
    fVar9 = auVar8._0_4_ * fVar15 + fVar6;
    fVar11 = auVar8._4_4_ * fVar16 + fVar10;
    fVar12 = auVar8._8_4_ * fVar17 + fVar4;
  }
  fVar9 = *param_2 - fVar9;
  fVar11 = param_2[1] - fVar11;
  fVar12 = param_2[2] - fVar12;
  fVar6 = (param_1[8] + param_2[4]) * (param_1[8] + param_2[4]);
  fVar10 = fVar9 * fVar9 + fVar11 * fVar11 + fVar12 * fVar12;
  auVar2._4_4_ = -(uint)(fVar10 < fVar6);
  auVar2._0_4_ = -(uint)(fVar10 < fVar6);
  auVar2._8_4_ = -(uint)(fVar10 < fVar6);
  auVar2._12_4_ = -(uint)(fVar10 < fVar6);
  iVar5 = movmskps(iVar5,auVar2);
  return CONCAT31((int3)((uint)iVar5 >> 8),iVar5 == 0xf);
}

