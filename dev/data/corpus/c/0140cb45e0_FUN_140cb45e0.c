
void FUN_140cb45e0(longlong param_1,longlong param_2)

{
  undefined1 auVar1 [16];
  char cVar2;
  float fVar3;
  undefined8 uVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  undefined1 auVar8 [16];
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float local_res8 [2];
  float local_res10 [2];
  float local_res18 [2];
  undefined8 local_88;
  float fStack_80;
  float fStack_7c;
  
  fVar6 = *(float *)(param_2 + 0x84);
  local_res10[0] = 0.0;
  if (0.0 <= fVar6) {
    local_res10[0] = fVar6;
  }
  local_res18[0] = 0.0;
  if (fVar6 <= 0.0) {
    local_res18[0] = fVar6;
  }
  fVar12 = 0.0;
  local_res18[0] = -local_res18[0];
  local_res8[0] = ABS(*(float *)(param_2 + 0x80));
  FUN_140cb3990(local_res8[0],local_res10,0x11);
  FUN_140cb3990(param_1,local_res18,0x12);
  FUN_140cb3990(param_1,local_res8,0x13);
  fVar6 = local_res8[0];
  if ((0.0 <= local_res8[0]) &&
     (*(float *)(param_2 + 0x80) <= 0.0 && *(float *)(param_2 + 0x80) != 0.0)) {
    fVar6 = -local_res8[0];
  }
  if (1.0 <= fVar6) {
    fVar6 = 1.0;
  }
  fVar3 = local_res10[0] - local_res18[0];
  if (fVar6 <= -1.0) {
    fVar6 = -1.0;
  }
  *(float *)(param_2 + 0x80) = fVar6;
  if (1.0 <= fVar3) {
    fVar3 = 1.0;
  }
  if (fVar3 <= -1.0) {
    fVar3 = -1.0;
  }
  *(float *)(param_2 + 0x84) = fVar3;
  if (*(int *)(param_1 + 0x968) < 1) {
    return;
  }
  fStack_80 = (float)*(undefined8 *)(param_2 + 0x48);
  local_88._0_4_ = (float)*(undefined8 *)(param_2 + 0x40);
  fVar6 = fStack_80 * fStack_80 + (float)local_88 * (float)local_88;
  if (fVar6 < 1.17549435e-36) {
LAB_140cb4770:
    fVar3 = 0.0;
    fVar13 = 0.0;
    fVar14 = 1.0;
    fStack_7c = 0.0;
  }
  else {
    fStack_7c = (float)((ulonglong)*(undefined8 *)(param_2 + 0x48) >> 0x20);
    auVar8._4_4_ = fVar6;
    auVar8._0_4_ = fVar6;
    auVar8._8_4_ = fVar6;
    auVar8._12_4_ = fVar6;
    auVar8 = rsqrtps(ZEXT416((uint)fVar6),auVar8);
    fVar3 = auVar8._0_4_;
    fVar13 = auVar8._4_4_;
    fVar14 = auVar8._8_4_;
    fVar5 = auVar8._12_4_;
    fVar10 = (3.0 - fVar3 * fVar3 * fVar6) * fVar3 * 0.5;
    fVar3 = (float)local_88 * fVar10;
    fVar13 = (3.0 - fVar13 * fVar13 * fVar6) * fVar13 * 0.5 * 0.0;
    fVar14 = fStack_80 * (3.0 - fVar14 * fVar14 * fVar6) * fVar14 * 0.5;
    fStack_7c = fStack_7c * (3.0 - fVar5 * fVar5 * fVar6) * fVar5 * 0.5;
    if (fVar10 * fVar6 < 0.0) goto LAB_140cb4770;
  }
  local_88._0_4_ = fVar3;
  local_88._4_4_ = fVar13;
  fStack_80 = fVar14;
  cVar2 = FUN_140cb3b10(param_1,&local_88,2);
  fVar6 = (float)local_88;
  if (cVar2 == '\0') {
    return;
  }
  if (((fVar3 == (float)local_88) && (fVar13 == local_88._4_4_)) && (fVar14 == fStack_80)) {
    return;
  }
  local_88 = (ulonglong)(uint)(float)local_88;
  fVar13 = fStack_80 * fStack_80 + fVar6 * fVar6;
  if (1.17549435e-36 <= fVar13) {
    auVar1._4_4_ = fVar13;
    auVar1._0_4_ = fVar13;
    auVar1._8_4_ = fVar13;
    auVar1._12_4_ = fVar13;
    auVar8 = rsqrtps(ZEXT416((uint)fVar13),auVar1);
    fVar5 = auVar8._0_4_;
    fVar10 = auVar8._4_4_;
    fVar7 = auVar8._8_4_;
    fVar9 = auVar8._12_4_;
    fVar11 = (3.0 - fVar5 * fVar5 * fVar13) * fVar5 * 0.5;
    fVar6 = fVar6 * fVar11;
    fVar5 = fStack_80 * (3.0 - fVar7 * fVar7 * fVar13) * fVar7 * 0.5;
    fStack_7c = fStack_7c * (3.0 - fVar9 * fVar9 * fVar13) * fVar9 * 0.5;
    local_88 = CONCAT44((3.0 - fVar10 * fVar10 * fVar13) * fVar10 * 0.5 * 0.0,fVar6);
    fStack_80 = fVar5;
    if (0.0 <= fVar11 * fVar13) goto LAB_140cb4851;
  }
  fVar6 = 0.0;
  fVar5 = 1.0;
LAB_140cb4851:
  fVar13 = *(float *)(param_2 + 0x80);
  fVar10 = *(float *)(param_2 + 0x84);
  fVar7 = fVar10 * fVar10 + fVar13 * fVar13;
  if (1.17549435e-36 < fVar7) {
    auVar8 = rsqrtss(ZEXT416((uint)fVar7),ZEXT416((uint)fVar7));
    fVar9 = auVar8._0_4_;
    fVar7 = fVar7 * (3.0 - fVar7 * fVar9 * fVar9) * fVar9 * 0.5;
  }
  else {
    fVar7 = 0.0;
  }
  if ((fVar13 == 0.0) && (fVar10 == 0.0)) {
    fVar13 = 0.0;
  }
  else {
    fVar13 = (float)FUN_1426ce1e4(fVar13);
  }
  if ((fVar3 == 0.0) && (fVar14 == 0.0)) {
    fVar3 = 0.0;
  }
  else {
    fVar3 = (float)FUN_1426ce1e4(fVar3);
  }
  if ((fVar6 != 0.0) || (fVar5 != 0.0)) {
    fVar12 = (float)FUN_1426ce1e4(fVar6);
  }
  uVar4 = func_0x0001426c40f0(fVar13 - (fVar12 - fVar3));
  *(float *)(param_2 + 0x80) = (float)uVar4 * fVar7;
  *(float *)(param_2 + 0x84) = (float)((ulonglong)uVar4 >> 0x20) * fVar7;
  return;
}

