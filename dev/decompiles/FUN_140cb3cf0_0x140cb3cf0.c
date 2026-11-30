
void FUN_140cb3cf0(longlong param_1,longlong param_2,float param_3,float param_4,float param_5)

{
  uint *puVar1;
  ulonglong uVar2;
  float fVar3;
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  undefined1 auVar11 [16];
  undefined1 auVar12 [16];
  undefined1 auVar13 [16];
  undefined1 auVar14 [16];
  undefined1 auVar15 [16];
  undefined1 auVar16 [16];
  undefined1 auVar17 [16];
  float fVar18;
  float fVar19;
  float local_78;
  float fStack_74;
  float fStack_70;
  float fStack_6c;
  
  puVar1 = (uint *)(param_1 + 0x10d0);
  if ((*(float *)(param_1 + 0x610) == 0.0) && ((*puVar1 & 0x80000c) != 0)) {
    fVar7 = *(float *)(param_1 + 0x1150);
    fVar8 = *(float *)(param_1 + 0x1154);
    uVar2 = *(ulonglong *)(param_1 + 0x1150);
    fVar9 = *(float *)(param_1 + 0x1158);
    fVar6 = *(float *)(param_1 + 0x115c);
    fVar19 = 0.0;
    fVar10 = fVar8 * fVar8 + fVar7 * fVar7 + fVar9 * fVar9;
    if (1.17549435e-36 < fVar10) {
      auVar15 = rsqrtss(ZEXT416((uint)fVar10),ZEXT416((uint)fVar10));
      fVar19 = auVar15._0_4_;
      fVar19 = fVar10 * (3.0 - fVar10 * fVar19 * fVar19) * fVar19 * 0.5;
    }
    param_4 = fVar19 - param_4;
    if (DAT_1439b0b00 == '\0') {
      if ((DAT_1439b0b28 != '\0') && (1.1920929e-05 < *(float *)(param_1 + 0x5d0))) {
        param_4 = (param_4 * *(float *)(param_1 + 0x470)) / *(float *)(param_1 + 0x5d0);
      }
      fVar4 = (float)func_0x000140cc1cb0();
      fVar10 = 0.0;
      if (0.0 <= param_4) {
        fVar10 = param_4;
      }
      fVar5 = (float)func_0x000140ca72b0(param_1);
      fVar3 = -fVar8;
      fVar5 = (fVar10 * param_5 + param_3) * fVar4 * fVar5;
      auVar13._0_8_ = CONCAT44(fVar8,fVar8) ^ 0x8000000080000000;
      auVar13._8_4_ = fVar3;
      auVar13._12_4_ = fVar3;
      auVar12._4_12_ = auVar13._4_12_;
      if (fVar5 <= fVar19) {
        fVar19 = fVar5;
      }
      auVar12._0_4_ = fVar3 * fVar3 + -fVar7 * -fVar7 + -fVar9 * -fVar9;
      fVar10 = auVar12._0_4_;
    }
    else {
      fVar10 = *(float *)(param_1 + 0x5d0);
      fVar4 = 0.0;
      if (0.0 <= param_4) {
        fVar4 = param_4;
      }
      fVar5 = *(float *)(param_1 + 0x470);
      fVar3 = (float)func_0x000140ca72b0();
      fVar18 = -fVar9;
      fVar3 = fVar3 * (fVar4 * param_5 * fVar5 + param_3 * fVar10);
      auVar11._0_8_ = uVar2 ^ 0x8000000080000000;
      auVar11._8_4_ = fVar18;
      auVar11._12_4_ = -fVar6;
      auVar12._4_12_ = auVar11._4_12_;
      if (fVar3 <= fVar19) {
        fVar19 = fVar3;
      }
      auVar12._0_4_ = -fVar7 * -fVar7 + -fVar8 * -fVar8 + fVar18 * fVar18;
      fVar10 = auVar12._0_4_;
    }
    fStack_6c = -fVar6;
    fStack_70 = -fVar9;
    fStack_74 = -fVar8;
    local_78 = -fVar7;
    if (1.17549435e-36 <= fVar10) {
      fVar7 = local_78 * local_78;
      fVar8 = fStack_74 * fStack_74;
      fVar9 = fStack_70 * fStack_70;
      auVar16._0_4_ = fVar8 + fVar7 + fVar9;
      auVar16._4_4_ = fVar8 + fVar7 + fVar9;
      auVar16._8_4_ = fVar8 + fVar7 + fVar9;
      auVar16._12_4_ = fVar8 + fVar7 + fVar9;
      auVar15 = rsqrtps(auVar12,auVar16);
      fVar7 = auVar15._0_4_;
      fVar8 = auVar15._4_4_;
      fVar9 = auVar15._8_4_;
      fVar6 = auVar15._12_4_;
      local_78 = local_78 * (3.0 - fVar7 * fVar7 * auVar16._0_4_) * fVar7 * 0.5;
      fStack_74 = fStack_74 * (3.0 - fVar8 * fVar8 * auVar16._4_4_) * fVar8 * 0.5;
      fStack_70 = fStack_70 * (3.0 - fVar9 * fVar9 * auVar16._8_4_) * fVar9 * 0.5;
      fStack_6c = fStack_6c * (3.0 - fVar6 * fVar6 * auVar16._12_4_) * fVar6 * 0.5;
    }
    local_78 = fVar19 * local_78;
    fStack_74 = fVar19 * fStack_74;
    fStack_70 = fVar19 * fStack_70;
    fStack_6c = fVar19 * fStack_6c;
  }
  else {
    fVar7 = 0.0;
    fVar8 = *(float *)(param_2 + 0x34) * *(float *)(param_2 + 0x34) +
            *(float *)(param_2 + 0x30) * *(float *)(param_2 + 0x30) +
            *(float *)(param_2 + 0x38) * *(float *)(param_2 + 0x38);
    if (1.17549435e-36 < fVar8) {
      auVar15 = rsqrtss(ZEXT416((uint)fVar8),ZEXT416((uint)fVar8));
      fVar7 = auVar15._0_4_;
      fVar7 = fVar8 * (3.0 - fVar8 * fVar7 * fVar7) * fVar7 * 0.5;
    }
    param_4 = fVar7 - param_4;
    if (DAT_1439b0b00 == '\0') {
      if ((DAT_1439b0b28 != '\0') && (1.1920929e-05 < *(float *)(param_1 + 0x5d0))) {
        param_4 = (param_4 * *(float *)(param_1 + 0x470)) / *(float *)(param_1 + 0x5d0);
      }
      fVar8 = *(float *)(param_1 + 0x5d0);
      fVar9 = 0.0;
      if (0.0 <= param_4) {
        fVar9 = param_4;
      }
      fVar6 = *(float *)(param_1 + 0x470);
      if (((*puVar1 & 0x800000) != 0) && (0.0 < *(float *)(param_1 + 0x4dc))) {
        fVar8 = *(float *)(param_1 + 0x63c);
        fVar6 = *(float *)(param_1 + 0x4dc);
      }
      if (fVar8 <= fVar6) {
        fVar8 = (fVar8 - fVar6) * 0.75 + fVar6;
      }
      fVar6 = (float)func_0x000140ca72b0();
      fVar6 = fVar6 * fVar8 * (fVar9 * param_5 + param_3);
    }
    else {
      fVar8 = *(float *)(param_1 + 0x5d0);
      fVar9 = 0.0;
      if (0.0 <= param_4) {
        fVar9 = param_4;
      }
      fVar19 = *(float *)(param_1 + 0x470);
      fVar6 = (float)func_0x000140ca72b0();
      fVar6 = fVar6 * (fVar9 * param_5 * fVar19 + param_3 * fVar8);
    }
    fVar8 = *(float *)(param_2 + 0x34);
    local_78 = -*(float *)(param_2 + 0x30);
    fStack_74 = -fVar8;
    fStack_70 = -*(float *)(param_2 + 0x38);
    fStack_6c = -*(float *)(param_2 + 0x3c);
    auVar15._0_8_ = CONCAT44(fVar8,fVar8) ^ 0x8000000080000000;
    auVar15._8_4_ = fStack_74;
    auVar15._12_4_ = fStack_74;
    if (fVar6 <= fVar7) {
      fVar7 = fVar6;
    }
    auVar14._4_12_ = auVar15._4_12_;
    auVar14._0_4_ = fStack_74 * fStack_74 + local_78 * local_78 + fStack_70 * fStack_70;
    if (1.17549435e-36 <= auVar14._0_4_) {
      fVar8 = local_78 * local_78;
      fVar9 = fStack_74 * fStack_74;
      fVar6 = fStack_70 * fStack_70;
      auVar17._0_4_ = fVar9 + fVar8 + fVar6;
      auVar17._4_4_ = fVar9 + fVar8 + fVar6;
      auVar17._8_4_ = fVar9 + fVar8 + fVar6;
      auVar17._12_4_ = fVar9 + fVar8 + fVar6;
      auVar15 = rsqrtps(auVar14,auVar17);
      fVar8 = auVar15._0_4_;
      fVar9 = auVar15._4_4_;
      fVar6 = auVar15._8_4_;
      fVar19 = auVar15._12_4_;
      local_78 = local_78 * (3.0 - fVar8 * fVar8 * auVar17._0_4_) * fVar8 * 0.5;
      fStack_74 = fStack_74 * (3.0 - fVar9 * fVar9 * auVar17._4_4_) * fVar9 * 0.5;
      fStack_70 = fStack_70 * (3.0 - fVar6 * fVar6 * auVar17._8_4_) * fVar6 * 0.5;
      fStack_6c = fStack_6c * (3.0 - fVar19 * fVar19 * auVar17._12_4_) * fVar19 * 0.5;
    }
    local_78 = fVar7 * local_78;
    fStack_74 = fVar7 * fStack_74;
    fStack_70 = fVar7 * fStack_70;
    fStack_6c = fVar7 * fStack_6c;
  }
  FUN_140c993e0(puVar1,&local_78);
  return;
}

