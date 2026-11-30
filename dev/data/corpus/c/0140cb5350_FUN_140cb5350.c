
void FUN_140cb5350(float *param_1)

{
  char cVar1;
  float fVar2;
  float fVar5;
  undefined1 auVar3 [16];
  undefined1 auVar4 [16];
  float fVar6;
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
  float fStack_78;
  float fStack_74;
  float fStack_70;
  
  cVar1 = FUN_140cb83b0(&local_a8);
  if (cVar1 != '\0') {
    fVar10 = fStack_80 * fStack_94 - fStack_84 * fStack_90;
    fVar11 = local_88 * fStack_90 - fStack_80 * fStack_98;
    fVar12 = fStack_84 * fStack_98 - local_88 * fStack_94;
    fVar2 = fVar10 * local_a8;
    fVar5 = fVar11 * fStack_a4;
    auVar3._8_4_ = fVar12 * fStack_a0;
    auVar3._4_4_ = auVar3._8_4_;
    auVar3._0_4_ = auVar3._8_4_;
    auVar3._12_4_ = auVar3._8_4_;
    fVar6 = fVar5 + fVar2 + auVar3._8_4_;
    fVar7 = fVar5 + fVar2 + auVar3._8_4_;
    fVar8 = fVar5 + fVar2 + auVar3._8_4_;
    auVar4._4_4_ = fVar7;
    auVar4._0_4_ = fVar6;
    auVar4._8_4_ = fVar8;
    auVar4._12_4_ = fVar5 + fVar2 + auVar3._8_4_;
    auVar4 = rcpps(auVar3,auVar4);
    fVar9 = (2.0 - auVar4._0_4_ * fVar6) * auVar4._0_4_;
    fVar7 = (2.0 - auVar4._4_4_ * fVar7) * auVar4._4_4_;
    fVar8 = (2.0 - auVar4._8_4_ * fVar8) * auVar4._8_4_;
    fVar13 = (fStack_84 * fStack_a0 - fStack_80 * fStack_a4) * fVar9;
    fVar14 = (fStack_80 * local_a8 - local_88 * fStack_a0) * fVar7;
    fVar15 = (local_88 * fStack_a4 - fStack_84 * local_a8) * fVar8;
    fVar10 = fVar9 * fVar10;
    fVar11 = fVar7 * fVar11;
    fVar12 = fVar8 * fVar12;
    fVar9 = (fStack_a4 * fStack_90 - fStack_a0 * fStack_94) * fVar9;
    fVar7 = (fStack_a0 * fStack_98 - local_a8 * fStack_90) * fVar7;
    fVar8 = (local_a8 * fStack_94 - fStack_a4 * fStack_98) * fVar8;
    fVar2 = *param_1;
    fVar5 = param_1[1];
    fVar6 = param_1[2];
    *param_1 = -(fStack_74 * fVar11 + fStack_78 * fVar10 + fStack_70 * fVar12) +
               fVar5 * fVar11 + fVar2 * fVar10 + fVar6 * fVar12;
    param_1[1] = -(fStack_74 * fVar14 + fStack_78 * fVar13 + fStack_70 * fVar15) +
                 fVar5 * fVar14 + fVar2 * fVar13 + fVar6 * fVar15;
    param_1[2] = -(fStack_74 * fVar7 + fStack_78 * fVar9 + fStack_70 * fVar8) +
                 fVar5 * fVar7 + fVar2 * fVar9 + fVar6 * fVar8;
    param_1[3] = -(fStack_74 * fVar7 + fStack_78 * fVar9 + fStack_70 * fVar8) +
                 fVar5 * fVar7 + fVar2 * fVar9 + fVar6 * fVar8;
  }
  return;
}

