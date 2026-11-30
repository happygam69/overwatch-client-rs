
void FUN_140c13160(longlong param_1,ulonglong *param_2,float *param_3,char param_4)

{
  undefined1 uVar1;
  int iVar2;
  float fVar3;
  undefined8 uVar4;
  float fVar5;
  undefined1 auVar6 [16];
  float fVar7;
  float fVar8;
  float fVar9;
  undefined1 auVar10 [16];
  float fVar11;
  float fVar12;
  ulonglong uVar13;
  ulonglong uVar14;
  
  uVar14 = param_2[1];
  fVar12 = (float)*param_2;
  fVar11 = (float)uVar14;
  uVar13 = *param_2 & 0xffffffff;
  fVar5 = fVar12 * fVar12 + fVar11 * fVar11;
  if (1.17549435e-36 <= fVar5) {
    auVar6._4_4_ = fVar5;
    auVar6._0_4_ = fVar5;
    auVar6._8_4_ = fVar5;
    auVar6._12_4_ = fVar5;
    auVar6 = rsqrtps(ZEXT416((uint)fVar5),auVar6);
    fVar3 = auVar6._0_4_;
    fVar8 = auVar6._4_4_;
    fVar9 = auVar6._8_4_;
    fVar7 = auVar6._12_4_;
    uVar13 = CONCAT44((3.0 - fVar8 * fVar8 * fVar5) * fVar8 * 0.5 * 0.0,
                      fVar12 * (3.0 - fVar3 * fVar3 * fVar5) * fVar3 * 0.5);
    uVar14 = CONCAT44((float)(uVar14 >> 0x20) * (3.0 - fVar7 * fVar7 * fVar5) * fVar7 * 0.5,
                      fVar11 * (3.0 - fVar9 * fVar9 * fVar5) * fVar9 * 0.5);
  }
  fVar3 = (float)FUN_1426ce1e4(param_1,param_2,param_3,param_4,uVar13,uVar14);
  fVar5 = *param_3;
  fVar12 = param_3[1];
  fVar11 = param_3[2];
  fVar8 = fVar5 * fVar5 + fVar11 * fVar11;
  if (1.17549435e-36 <= fVar8) {
    auVar10._4_4_ = fVar8;
    auVar10._0_4_ = fVar8;
    auVar10._8_4_ = fVar8;
    auVar10._12_4_ = fVar8;
    rsqrtps(ZEXT416((uint)(fVar11 * fVar11)),auVar10);
  }
  fVar8 = (float)FUN_1426ce1e4();
  fVar5 = fVar12 * fVar12 + fVar5 * fVar5 + fVar11 * fVar11;
  fVar12 = 0.0;
  if (1.17549435e-36 < fVar5) {
    auVar6 = rsqrtss(ZEXT416((uint)fVar5),ZEXT416((uint)fVar5));
    fVar12 = auVar6._0_4_;
    fVar12 = fVar5 * (3.0 - fVar5 * fVar12 * fVar12) * fVar12 * 0.5;
  }
  uVar4 = func_0x0001426c40f0(fVar3 - fVar8);
  fVar5 = (float)((ulonglong)uVar4 >> 0x20) * fVar12;
  fVar12 = (float)uVar4 * fVar12;
  if (param_4 != '\0') {
    fVar3 = (float)(int)*(char *)(param_1 + 8);
    fVar9 = (float)(int)*(char *)(param_1 + 9);
    fVar11 = fVar3 * 0.007874016;
    fVar8 = fVar9 * 0.007874016;
    fVar3 = (fVar9 * fVar9 + fVar3 * fVar3) * 6.200012e-05;
    if (1.17549435e-36 < fVar3) {
      auVar6 = rsqrtss(ZEXT416((uint)fVar3),ZEXT416((uint)fVar3));
      fVar9 = auVar6._0_4_;
      fVar3 = fVar3 * (3.0 - fVar3 * fVar9 * fVar9) * fVar9 * 0.5;
      if (1.0 < fVar3) {
        auVar6 = rcpss(ZEXT416((uint)fVar3),ZEXT416((uint)fVar3));
        fVar3 = (2.0 - fVar3 * auVar6._0_4_) * auVar6._0_4_;
        fVar8 = fVar3 * fVar8;
        fVar11 = fVar3 * fVar11;
      }
    }
    fVar12 = fVar11 + fVar12;
    fVar5 = fVar8 + fVar5;
  }
  fVar12 = fVar12 * 127.0;
  if (0.0 <= fVar12) {
    fVar12 = fVar12 + 0.5;
  }
  else {
    fVar12 = fVar12 - 0.5;
  }
  iVar2 = (int)fVar12;
  if (iVar2 < -0x7f) {
    uVar1 = 0x81;
  }
  else {
    uVar1 = (undefined1)iVar2;
    if (0x7f < iVar2) {
      uVar1 = 0x7f;
    }
  }
  fVar5 = fVar5 * 127.0;
  *(undefined1 *)(param_1 + 8) = uVar1;
  if (0.0 <= fVar5) {
    fVar5 = fVar5 + 0.5;
  }
  else {
    fVar5 = fVar5 - 0.5;
  }
  iVar2 = (int)fVar5;
  if (iVar2 < -0x7f) {
    *(undefined1 *)(param_1 + 9) = 0x81;
  }
  else {
    uVar1 = (undefined1)iVar2;
    if (0x7f < iVar2) {
      uVar1 = 0x7f;
    }
    *(undefined1 *)(param_1 + 9) = uVar1;
  }
  return;
}

