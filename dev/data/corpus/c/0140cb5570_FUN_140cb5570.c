
void FUN_140cb5570(float *param_1)

{
  float fVar1;
  char cVar2;
  float fVar3;
  float fVar6;
  undefined1 auVar4 [16];
  undefined1 auVar5 [16];
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float local_a8;
  float fStack_a4;
  float fStack_a0;
  float fStack_98;
  float fStack_94;
  float fStack_90;
  float local_88;
  float fStack_84;
  float fStack_80;
  
  cVar2 = FUN_140cb83b0(&local_a8);
  if (cVar2 != '\0') {
    fVar10 = fStack_80 * fStack_94 - fStack_84 * fStack_90;
    fVar11 = local_88 * fStack_90 - fStack_80 * fStack_98;
    fVar12 = fStack_84 * fStack_98 - local_88 * fStack_94;
    fVar3 = fVar10 * local_a8;
    fVar6 = fVar11 * fStack_a4;
    auVar4._8_4_ = fVar12 * fStack_a0;
    auVar4._4_4_ = auVar4._8_4_;
    auVar4._0_4_ = auVar4._8_4_;
    auVar4._12_4_ = auVar4._8_4_;
    fVar7 = fVar6 + fVar3 + auVar4._8_4_;
    fVar8 = fVar6 + fVar3 + auVar4._8_4_;
    fVar9 = fVar6 + fVar3 + auVar4._8_4_;
    auVar5._4_4_ = fVar8;
    auVar5._0_4_ = fVar7;
    auVar5._8_4_ = fVar9;
    auVar5._12_4_ = fVar6 + fVar3 + auVar4._8_4_;
    auVar5 = rcpps(auVar4,auVar5);
    fVar3 = *param_1;
    fVar6 = param_1[1];
    fVar1 = param_1[2];
    fVar7 = (2.0 - auVar5._0_4_ * fVar7) * auVar5._0_4_;
    fVar8 = (2.0 - auVar5._4_4_ * fVar8) * auVar5._4_4_;
    fVar9 = (2.0 - auVar5._8_4_ * fVar9) * auVar5._8_4_;
    fVar13 = (fStack_a4 * fStack_90 - fStack_a0 * fStack_94) * fVar7;
    fVar14 = (fStack_a0 * fStack_98 - local_a8 * fStack_90) * fVar8;
    fVar15 = (local_a8 * fStack_94 - fStack_a4 * fStack_98) * fVar9;
    *param_1 = fVar8 * fVar11 * fVar6 + fVar7 * fVar10 * fVar3 + fVar9 * fVar12 * fVar1;
    param_1[1] = (fStack_80 * local_a8 - local_88 * fStack_a0) * fVar8 * fVar6 +
                 (fStack_84 * fStack_a0 - fStack_80 * fStack_a4) * fVar7 * fVar3 +
                 (local_88 * fStack_a4 - fStack_84 * local_a8) * fVar9 * fVar1;
    param_1[2] = fVar14 * fVar6 + fVar13 * fVar3 + fVar15 * fVar1;
    param_1[3] = fVar14 * fVar6 + fVar13 * fVar3 + fVar15 * fVar1;
  }
  return;
}

