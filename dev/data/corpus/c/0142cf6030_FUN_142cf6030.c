
void FUN_142cf6030(float *param_1,float *param_2)

{
  undefined1 auVar1 [16];
  float fVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  undefined4 in_EAX;
  int iVar10;
  uint uVar11;
  uint uVar12;
  uint uVar13;
  uint uVar14;
  undefined1 auVar15 [16];
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  float fVar21;
  float fVar22;
  float fVar23;
  undefined1 auVar24 [16];
  undefined1 auVar25 [16];
  
  fVar16 = param_1[0x14];
  fVar17 = param_1[0x15];
  fVar18 = param_1[0x16];
  fVar19 = param_1[0x17];
  fVar2 = *param_2;
  fVar3 = param_2[1];
  fVar4 = param_2[2];
  fVar5 = param_2[3];
  auVar25._4_4_ = -(uint)(fVar17 < fVar3);
  auVar25._0_4_ = -(uint)(fVar16 < fVar2);
  auVar25._8_4_ = -(uint)(fVar18 < fVar4);
  auVar25._12_4_ = -(uint)(fVar19 < fVar5);
  iVar10 = movmskps(in_EAX,auVar25);
  if (iVar10 == 0xf) {
    auVar15._4_4_ = -(uint)(1.1920929e-07 < 1.0 - fVar17);
    auVar15._0_4_ = -(uint)(1.1920929e-07 < 1.0 - fVar16);
    auVar15._8_4_ = -(uint)(1.1920929e-07 < 1.0 - fVar18);
    auVar15._12_4_ = -(uint)(1.1920929e-07 < 1.0 - fVar19);
    iVar10 = movmskps(0xf,auVar15);
    if (iVar10 == 0xf) {
      fVar20 = param_1[0x10];
      fVar21 = param_1[0x11];
      fVar22 = param_1[0x12];
      fVar23 = param_1[0x13];
      fVar6 = param_1[4];
      fVar7 = param_1[5];
      fVar8 = param_1[6];
      fVar9 = param_1[7];
      auVar24._0_4_ = fVar2 - fVar16;
      auVar24._4_4_ = fVar3 - fVar17;
      auVar24._8_4_ = fVar4 - fVar18;
      auVar24._12_4_ = fVar5 - fVar19;
      auVar1._4_4_ = 1.0 - fVar17;
      auVar1._0_4_ = 1.0 - fVar16;
      auVar1._8_4_ = 1.0 - fVar18;
      auVar1._12_4_ = 1.0 - fVar19;
      auVar25 = divps(auVar24,auVar1);
      param_1[0xc] = (*param_1 - param_1[0xc]) * auVar25._0_4_ + param_1[0xc];
      param_1[0xd] = (param_1[1] - param_1[0xd]) * auVar25._4_4_ + param_1[0xd];
      param_1[0xe] = (param_1[2] - param_1[0xe]) * auVar25._8_4_ + param_1[0xe];
      param_1[0xf] = (param_1[3] - param_1[0xf]) * auVar25._12_4_ + param_1[0xf];
      fVar16 = fVar21 * fVar7 + fVar20 * fVar6;
      fVar17 = fVar20 * fVar6 + fVar21 * fVar7;
      fVar18 = fVar23 * fVar9 + fVar22 * fVar8;
      fVar19 = fVar22 * fVar8 + fVar23 * fVar9;
      param_1[0x14] = fVar2;
      param_1[0x15] = fVar3;
      param_1[0x16] = fVar4;
      param_1[0x17] = fVar5;
      uVar11 = -(uint)(0.0 < fVar18 + fVar16);
      uVar12 = -(uint)(0.0 < fVar19 + fVar17);
      uVar13 = -(uint)(0.0 < fVar16 + fVar18);
      uVar14 = -(uint)(0.0 < fVar17 + fVar19);
      fVar20 = ((float)(~uVar11 & (uint)-fVar6 | uVar11 & (uint)fVar6) - fVar20) * auVar25._0_4_ +
               fVar20;
      fVar21 = ((float)(~uVar12 & (uint)-fVar7 | uVar12 & (uint)fVar7) - fVar21) * auVar25._4_4_ +
               fVar21;
      fVar22 = ((float)(~uVar13 & (uint)-fVar8 | uVar13 & (uint)fVar8) - fVar22) * auVar25._8_4_ +
               fVar22;
      fVar23 = ((float)(~uVar14 & (uint)-fVar9 | uVar14 & (uint)fVar9) - fVar23) * auVar25._12_4_ +
               fVar23;
      fVar16 = 1.0 / SQRT(fVar23 * fVar23 + fVar22 * fVar22 + fVar21 * fVar21 + fVar20 * fVar20);
      param_1[0x10] = fVar16 * fVar20;
      param_1[0x11] = fVar16 * fVar21;
      param_1[0x12] = fVar16 * fVar22;
      param_1[0x13] = fVar16 * fVar23;
    }
  }
  return;
}

