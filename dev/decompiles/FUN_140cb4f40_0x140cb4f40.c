
void FUN_140cb4f40(longlong param_1,longlong param_2,char param_3)

{
  float *pfVar1;
  float fVar2;
  undefined1 auVar3 [16];
  float fVar4;
  float fVar5;
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  undefined1 auVar10 [16];
  float fVar11;
  float fVar12;
  float fVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  float local_68;
  float fStack_64;
  float fStack_60;
  float fStack_5c;
  float local_58;
  float fStack_54;
  float fStack_50;
  float fStack_4c;
  float local_48;
  float fStack_44;
  float fStack_40;
  float fStack_3c;
  
  FUN_140c9f300(param_1 + 0x10d0,&local_58);
  fVar12 = 0.0;
  fVar11 = 0.0;
  fVar13 = *(float *)(param_1 + 0xc4) * fStack_54 + *(float *)(param_1 + 0xc0) * local_58 +
           *(float *)(param_1 + 200) * fStack_50;
  fVar14 = fVar13 * *(float *)(param_1 + 0xc0);
  fVar15 = fVar13 * *(float *)(param_1 + 0xc4);
  fVar16 = fVar13 * *(float *)(param_1 + 200);
  fVar13 = fVar13 * *(float *)(param_1 + 0xcc);
  local_68 = local_58 - fVar14;
  fStack_64 = fStack_54 - fVar15;
  fStack_60 = fStack_50 - fVar16;
  fStack_5c = fStack_4c - fVar13;
  fVar2 = fStack_64 * fStack_64 + local_68 * local_68 + fStack_60 * fStack_60;
  if (1.17549435e-36 < fVar2) {
    auVar10 = rsqrtss(ZEXT416((uint)fVar2),ZEXT416((uint)fVar2));
    fVar11 = auVar10._0_4_;
    fVar11 = fVar2 * (3.0 - fVar2 * fVar11 * fVar11) * fVar11 * 0.5;
  }
  fVar2 = (float)func_0x000140ca74e0(param_1,param_2,&local_68);
  fVar9 = *(float *)(param_2 + 0x34) * *(float *)(param_2 + 0x34) +
          *(float *)(param_2 + 0x30) * *(float *)(param_2 + 0x30) +
          *(float *)(param_2 + 0x38) * *(float *)(param_2 + 0x38);
  if (1.17549435e-36 < fVar9) {
    auVar10 = rsqrtss(ZEXT416((uint)fVar9),ZEXT416((uint)fVar9));
    fVar12 = auVar10._0_4_;
    fVar12 = fVar9 * (3.0 - fVar9 * fVar12 * fVar12) * fVar12 * 0.5;
  }
  if (fVar2 <= fVar12) {
    fVar2 = fVar12;
  }
  fVar12 = fVar11;
  if (fVar2 <= fVar11) {
    fVar12 = fVar2;
  }
  if (param_3 != '\0') {
    fVar14 = 0.0;
    fVar15 = 0.0;
    fVar16 = 0.0;
    fVar13 = 0.0;
  }
  if ((ABS(fVar11 - fVar12) <= 0.004) ||
     (fStack_64 * fStack_64 + local_68 * local_68 + fStack_60 * fStack_60 < 1.17549435e-36)) {
    if (param_3 == '\0') {
      return;
    }
    pfVar1 = &local_68;
  }
  else {
    pfVar1 = &local_48;
    fVar2 = local_68 * local_68;
    fVar11 = fStack_64 * fStack_64;
    auVar3._8_4_ = fStack_60 * fStack_60;
    auVar3._4_4_ = auVar3._8_4_;
    auVar3._0_4_ = auVar3._8_4_;
    auVar3._12_4_ = auVar3._8_4_;
    fVar5 = fVar11 + fVar2 + auVar3._8_4_;
    fVar6 = fVar11 + fVar2 + auVar3._8_4_;
    fVar7 = fVar11 + fVar2 + auVar3._8_4_;
    fVar8 = fVar11 + fVar2 + auVar3._8_4_;
    auVar10._4_4_ = fVar6;
    auVar10._0_4_ = fVar5;
    auVar10._8_4_ = fVar7;
    auVar10._12_4_ = fVar8;
    auVar10 = rsqrtps(auVar3,auVar10);
    fVar2 = auVar10._0_4_;
    fVar11 = auVar10._4_4_;
    fVar9 = auVar10._8_4_;
    fVar4 = auVar10._12_4_;
    local_68 = (3.0 - fVar2 * fVar2 * fVar5) * fVar2 * 0.5 * local_68 * fVar12;
    fStack_64 = (3.0 - fVar11 * fVar11 * fVar6) * fVar11 * 0.5 * fStack_64 * fVar12;
    fStack_60 = (3.0 - fVar9 * fVar9 * fVar7) * fVar9 * 0.5 * fStack_60 * fVar12;
    fStack_5c = (3.0 - fVar4 * fVar4 * fVar8) * fVar4 * 0.5 * fStack_5c * fVar12;
    local_48 = local_68 + fVar14;
    fStack_44 = fStack_64 + fVar15;
    fStack_40 = fStack_60 + fVar16;
    fStack_3c = fStack_5c + fVar13;
  }
  FUN_140ca2740(param_1 + 0x10d0,pfVar1);
  return;
}

