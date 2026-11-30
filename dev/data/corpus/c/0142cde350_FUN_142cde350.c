
void FUN_142cde350(float *param_1,longlong param_2,longlong param_3)

{
  int iVar1;
  float fVar2;
  byte bVar3;
  uint uVar4;
  undefined1 auVar5 [16];
  undefined8 uVar6;
  char cVar7;
  undefined2 uVar8;
  uint uVar9;
  float *pfVar10;
  float *pfVar11;
  undefined8 uVar12;
  longlong lVar13;
  int iVar14;
  float fVar15;
  float fVar16;
  float fVar18;
  float fVar19;
  undefined1 in_XMM2 [16];
  undefined1 auVar17 [16];
  float fVar20;
  float fVar21;
  float fVar22;
  float fVar23;
  float local_res8 [2];
  
  *(undefined8 *)(param_1 + 4) = *(undefined8 *)(param_3 + 0x88);
  param_1[0xe] = 0.0;
  param_1[0xf] = 0.0;
  param_1[0x17] = *(float *)(param_3 + 0x80);
  *(undefined8 *)(param_1 + 0x56) = *(undefined8 *)(param_3 + 0xf0);
  *(longlong *)(param_1 + 0x52) = param_2;
  param_1[0x50] = 0.0;
  param_1[0x51] = 0.0;
  if (param_2 == 0) {
    uVar8 = FUN_142cc3c80(param_3);
    *(undefined2 *)(param_1 + 0x16) = uVar8;
    func_0x000142cc4460(uVar8,0);
    func_0x000142cc4400(*(undefined2 *)(param_1 + 0x16),0);
    cVar7 = '\0';
    param_1[0x54] = 0.0;
    param_1[0x55] = 0.0;
  }
  else {
    *(undefined2 *)(param_1 + 0x16) = *(undefined2 *)(param_2 + 0x58);
    *(undefined8 *)(param_1 + 0x54) = *(undefined8 *)(param_2 + 0x140);
    cVar7 = *(char *)(param_2 + 0x160) + '\x01';
    *(float **)(param_2 + 0x140) = param_1;
  }
  *(char *)(param_1 + 0x58) = cVar7;
  fVar15 = 0.0;
  fVar21 = *(float *)(param_3 + 0x90);
  fVar22 = *(float *)(param_3 + 0x94);
  fVar2 = *(float *)(param_3 + 0x98);
  fVar23 = *(float *)(param_3 + 0x9c);
  local_res8[0] = 1.0;
  *param_1 = fVar21;
  param_1[1] = fVar22;
  param_1[2] = fVar2;
  param_1[3] = fVar23;
  if (0.0 <= fVar21) {
    pfVar10 = local_res8;
    if (fVar21 <= 1.0) {
      pfVar10 = param_1;
    }
    fVar15 = *pfVar10;
  }
  *param_1 = fVar15;
  param_1[0x20] = *(float *)(param_3 + 0xa0);
  param_1[0x21] = *(float *)(param_3 + 0xa4);
  *(undefined1 *)(param_1 + 0x22) = 0;
  *(undefined1 *)((longlong)param_1 + 0x89) = *(undefined1 *)(param_3 + 0xb0);
  uVar12 = *(undefined8 *)(param_3 + 200);
  *(undefined8 *)(param_1 + 0x24) = *(undefined8 *)(param_3 + 0xc0);
  *(undefined8 *)(param_1 + 0x26) = uVar12;
  uVar12 = *(undefined8 *)(param_3 + 0xd8);
  *(undefined8 *)(param_1 + 0x28) = *(undefined8 *)(param_3 + 0xd0);
  *(undefined8 *)(param_1 + 0x2a) = uVar12;
  uVar12 = *(undefined8 *)(param_3 + 0xe0);
  uVar6 = *(undefined8 *)(param_3 + 0xe8);
  param_1[0x1a] = -NAN;
  param_1[0x1b] = -NAN;
  *(undefined8 *)(param_1 + 0x2c) = uVar12;
  *(undefined8 *)(param_1 + 0x2e) = uVar6;
  param_1[0x18] = -NAN;
  param_1[0x19] = -NAN;
  *(undefined8 *)(param_1 + 0x30) = *(undefined8 *)(param_1 + 0x24);
  *(undefined8 *)(param_1 + 0x32) = *(undefined8 *)(param_1 + 0x26);
  iVar14 = 0;
  param_1[0x1c] = 0.0;
  param_1[0x34] = param_1[0x28];
  param_1[0x35] = param_1[0x29];
  param_1[0x36] = param_1[0x2a];
  param_1[0x37] = param_1[0x2b];
  *(undefined8 *)(param_1 + 0x38) = *(undefined8 *)(param_1 + 0x2c);
  *(undefined8 *)(param_1 + 0x3a) = *(undefined8 *)(param_1 + 0x2e);
  *(undefined8 *)(param_1 + 0x3c) = *(undefined8 *)(param_1 + 0x24);
  *(undefined8 *)(param_1 + 0x3e) = *(undefined8 *)(param_1 + 0x26);
  param_1[0x40] = param_1[0x28];
  param_1[0x41] = param_1[0x29];
  param_1[0x42] = param_1[0x2a];
  param_1[0x43] = param_1[0x2b];
  param_1[0x44] = param_1[0x2c];
  param_1[0x45] = param_1[0x2d];
  param_1[0x46] = param_1[0x2e];
  param_1[0x47] = param_1[0x2f];
  uVar4 = *(uint *)(*(longlong *)(param_1 + 4) + 0x20);
  pfVar11 = (float *)func_0x000142cadee0(uVar4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  *(float **)(param_1 + 0x1e) = pfVar11;
  pfVar10 = param_1 + 0x1e;
  if (((0 < (int)uVar4) && (0xf < uVar4)) &&
     ((pfVar10 < pfVar11 || ((float *)((longlong)(int)(uVar4 - 1) + (longlong)pfVar11) < pfVar10))))
  {
    uVar9 = uVar4 & 0x8000000f;
    if ((int)uVar9 < 0) {
      uVar9 = (uVar9 - 1 | 0xfffffff0) + 1;
    }
    iVar14 = 0;
    do {
      iVar14 = iVar14 + 0x10;
    } while (iVar14 < (int)(uVar4 - uVar9));
    iVar1 = (uVar4 - uVar9) + 0xf;
    FUN_142efe950(pfVar11,0xff,(longlong)((int)(iVar1 + (iVar1 >> 0x1f & 0xfU)) >> 4) << 4);
  }
  for (lVar13 = (longlong)iVar14; lVar13 < (int)uVar4; lVar13 = lVar13 + 1) {
    *(undefined1 *)(lVar13 + *(longlong *)pfVar10) = 0xff;
  }
  param_1[6] = 0.0;
  param_1[7] = 0.0;
  param_1[8] = 0.0;
  param_1[9] = 0.0;
  if (0 < (int)*(float *)(param_3 + 0x20)) {
    param_1[8] = *(float *)(param_3 + 0x20);
    func_0x000142cadf00(0);
    uVar12 = func_0x000142cadee0((int)param_1[8] << 6,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    *(undefined8 *)(param_1 + 6) = uVar12;
  }
  param_1[10] = 0.0;
  param_1[0xb] = 0.0;
  param_1[0xc] = 0.0;
  param_1[0xd] = 0.0;
  param_1[0x12] = 0.0;
  param_1[0x13] = 0.0;
  param_1[0x10] = 0.0;
  param_1[0x11] = 0.0;
  param_1[0x14] = 0.0;
  param_1[0x15] = 0.0;
  *(undefined1 *)(param_1 + 0x48) = 0;
  bVar3 = *(byte *)(param_3 + 0xa8);
  *(byte *)((longlong)param_1 + 0x121) = bVar3;
  fVar15 = *(float *)(param_3 + 0x10);
  fVar21 = *(float *)(param_3 + 0x14);
  fVar22 = *(float *)(param_3 + 0x18);
  fVar2 = *(float *)(param_3 + 0x1c);
  fVar23 = fVar15 * fVar15 + fVar21 * fVar21 + fVar22 * fVar22;
  auVar17._4_4_ = -(uint)(1.17549435e-35 < fVar23);
  auVar17._0_4_ = -(uint)(1.17549435e-35 < fVar23);
  auVar17._8_4_ = -(uint)(1.17549435e-35 < fVar23);
  auVar17._12_4_ = -(uint)(1.17549435e-35 < fVar23);
  iVar14 = movmskps((uint)bVar3,auVar17);
  if (iVar14 == 0xf) {
    auVar5._4_4_ = fVar23;
    auVar5._0_4_ = fVar23;
    auVar5._8_4_ = fVar23;
    auVar5._12_4_ = fVar23;
    auVar17 = rsqrtps(in_XMM2,auVar5);
    fVar16 = auVar17._0_4_;
    fVar18 = auVar17._4_4_;
    fVar19 = auVar17._8_4_;
    fVar20 = auVar17._12_4_;
    fVar15 = ((0.5 - fVar16 * fVar16 * fVar23 * 0.5) * fVar16 + fVar16) * fVar15;
    fVar21 = ((0.5 - fVar18 * fVar18 * fVar23 * 0.5) * fVar18 + fVar18) * fVar21;
    fVar22 = ((0.5 - fVar19 * fVar19 * fVar23 * 0.5) * fVar19 + fVar19) * fVar22;
    param_1[0x4c] = fVar15;
    param_1[0x4d] = fVar21;
    param_1[0x4e] = fVar22;
    param_1[0x4f] = ((0.5 - fVar20 * fVar20 * fVar23 * 0.5) * fVar20 + fVar20) * fVar2;
    fVar2 = *(float *)(param_3 + 0xac);
    param_1[0x4c] = fVar15;
    param_1[0x4d] = fVar21;
    param_1[0x4e] = fVar22;
    param_1[0x4f] = -fVar2;
  }
  else {
    param_1[0x4c] = 0.0;
    param_1[0x4d] = 0.0;
    param_1[0x4e] = 0.0;
    param_1[0x4f] = 1.0;
  }
  return;
}

