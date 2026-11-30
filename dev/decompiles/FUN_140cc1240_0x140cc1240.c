
void FUN_140cc1240(longlong *param_1)

{
  uint *puVar1;
  undefined1 auVar2 [16];
  float *pfVar3;
  float fVar5;
  float fVar6;
  undefined1 auVar4 [16];
  float fVar7;
  float fVar8;
  undefined1 auVar9 [16];
  float fVar10;
  float local_58;
  float fStack_54;
  float fStack_50;
  float fStack_4c;
  float local_48;
  float fStack_44;
  float fStack_40;
  undefined1 local_38 [48];
  
  local_58 = *(float *)(param_1 + 0x2a0);
  fStack_54 = *(float *)((longlong)param_1 + 0x1504);
  fStack_50 = *(float *)(param_1 + 0x2a1);
  fStack_4c = *(float *)((longlong)param_1 + 0x150c);
  puVar1 = (uint *)(param_1 + 0x21a);
  FUN_140c9f300(puVar1,&local_48);
  fVar10 = 0.0;
  fVar8 = fStack_54 * fStack_54 + local_58 * local_58 + fStack_50 * fStack_50;
  if (1.17549435e-36 < fVar8) {
    auVar9 = rsqrtss(ZEXT416((uint)fVar8),ZEXT416((uint)fVar8));
    fVar10 = auVar9._0_4_;
    fVar10 = fVar8 * (3.0 - fVar8 * fVar10 * fVar10) * fVar10 * 0.5;
  }
  if (ABS(fVar10) <= 1.1920929e-07) {
    return;
  }
  if ((*puVar1 & 0x80000c) != 0) {
    if (*(char *)((longlong)param_1 + 0x1a7d) != '\0') goto LAB_140cc1401;
    auVar9._4_4_ = fStack_50;
    auVar9._0_4_ = fStack_50;
    auVar9._8_4_ = fStack_50;
    auVar9._12_4_ = fStack_50;
    auVar4._4_12_ = auVar9._4_12_;
    auVar4._0_4_ = fStack_50 * fStack_50;
    fVar8 = fStack_54 * fStack_54 + local_58 * local_58 + auVar4._0_4_;
    if (1.17549435e-36 <= fVar8) {
      auVar2._4_4_ = fVar8;
      auVar2._0_4_ = fVar8;
      auVar2._8_4_ = fVar8;
      auVar2._12_4_ = fVar8;
      auVar9 = rsqrtps(auVar4,auVar2);
      fVar10 = auVar9._0_4_;
      fVar5 = auVar9._4_4_;
      fVar6 = auVar9._8_4_;
      fVar7 = auVar9._12_4_;
      fVar10 = (3.0 - fVar10 * fVar10 * fVar8) * fVar10 * 0.5;
      local_58 = local_58 * fVar10;
      fStack_54 = fStack_54 * (3.0 - fVar5 * fVar5 * fVar8) * fVar5 * 0.5;
      fStack_50 = fStack_50 * (3.0 - fVar6 * fVar6 * fVar8) * fVar6 * 0.5;
      fStack_4c = fStack_4c * (3.0 - fVar7 * fVar7 * fVar8) * fVar7 * 0.5;
      fVar10 = fVar10 * fVar8;
    }
    else {
      fVar10 = -1.0;
    }
    pfVar3 = (float *)FUN_140ca72d0(param_1,local_38);
    if (0.0 <= pfVar3[1] * fStack_44 + *pfVar3 * local_48 + pfVar3[2] * fStack_40) {
      fVar8 = fStack_44 * fStack_54 + local_48 * local_58 + fStack_40 * fStack_50;
      if (fVar10 <= fVar8) goto LAB_140cc13f8;
      local_58 = local_58 * fVar8;
      fStack_54 = fStack_54 * fVar8;
      fStack_50 = fStack_50 * fVar8;
      fStack_4c = fStack_4c * fVar8;
      *(float *)(param_1 + 0x2a0) = local_58;
      *(float *)((longlong)param_1 + 0x1504) = fStack_54;
      *(float *)(param_1 + 0x2a1) = fStack_50;
      *(float *)((longlong)param_1 + 0x150c) = fStack_4c;
    }
    else {
      local_58 = 0.0;
      fStack_54 = 0.0;
      fStack_50 = 0.0;
      fStack_4c = 0.0;
      *(undefined4 *)(param_1 + 0x2a0) = 0;
      *(undefined4 *)((longlong)param_1 + 0x1504) = 0;
      *(undefined4 *)(param_1 + 0x2a1) = 0;
      *(undefined4 *)((longlong)param_1 + 0x150c) = 0;
    }
    *puVar1 = *puVar1 | 0x8000000;
  }
LAB_140cc13f8:
  if (*(char *)((longlong)param_1 + 0x1a7d) == '\0') {
    return;
  }
LAB_140cc1401:
  (**(code **)(*param_1 + 0x88))(param_1,&local_58);
  *puVar1 = *puVar1 | 0x8000000;
  param_1[0x2a0] = 0;
  param_1[0x2a1] = 0;
  return;
}

