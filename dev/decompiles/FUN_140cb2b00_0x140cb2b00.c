
void FUN_140cb2b00(longlong param_1,longlong param_2,float param_3)

{
  uint *puVar1;
  float *pfVar2;
  float fVar3;
  float fVar5;
  float fVar6;
  undefined1 auVar4 [16];
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  float fVar11;
  float fVar12;
  undefined1 auVar13 [16];
  float fVar14;
  undefined1 auStackX_8 [8];
  float local_38;
  float fStack_34;
  float fStack_30;
  float fStack_2c;
  float local_28;
  float fStack_24;
  float fStack_20;
  float fStack_1c;
  
  puVar1 = (uint *)(param_1 + 0x10d0);
  if ((*puVar1 & 0x80000c) == 0) {
    if ((1.1920929e-05 < *(float *)(param_1 + 0x61c)) ||
       (1.1920929e-05 < *(float *)(param_1 + 0x620))) {
      pfVar2 = (float *)FUN_140ca72d0(0x37480000,&local_28);
      fVar14 = 0.0;
      fVar3 = *(float *)(param_2 + 0x10) * param_3 * *pfVar2 +
              *(float *)(param_2 + 0x14) * param_3 * pfVar2[1] +
              *(float *)(param_2 + 0x18) * param_3 * pfVar2[2];
      local_28 = param_3 * *pfVar2 - fVar3 * *(float *)(param_2 + 0x10);
      fStack_24 = param_3 * pfVar2[1] - fVar3 * *(float *)(param_2 + 0x14);
      fStack_20 = param_3 * pfVar2[2] - fVar3 * *(float *)(param_2 + 0x18);
      fVar8 = fStack_24 * fStack_24 + local_28 * local_28 + fStack_20 * fStack_20;
      if (1.17549435e-36 < fVar8) {
        auVar13 = rsqrtss(ZEXT416((uint)fVar8),ZEXT416((uint)fVar8));
        fVar14 = auVar13._0_4_;
        fVar14 = fVar8 * (3.0 - fVar8 * fVar14 * fVar14) * fVar14 * 0.5;
      }
      fVar8 = *(float *)(param_1 + 0xc0) * local_28 + *(float *)(param_1 + 0xc4) * fStack_24 +
              *(float *)(param_1 + 200) * fStack_20;
      local_28 = local_28 - fVar8 * *(float *)(param_1 + 0xc0);
      fStack_24 = fStack_24 - fVar8 * *(float *)(param_1 + 0xc4);
      fStack_20 = fStack_20 - fVar8 * *(float *)(param_1 + 200);
      fVar3 = (param_3 * pfVar2[3] - fVar3 * *(float *)(param_2 + 0x1c)) -
              fVar8 * *(float *)(param_1 + 0xcc);
      if (1.17549435e-36 <= fStack_24 * fStack_24 + local_28 * local_28 + fStack_20 * fStack_20) {
        fVar8 = local_28 * local_28;
        fVar5 = fStack_24 * fStack_24;
        auVar4._8_4_ = fStack_20 * fStack_20;
        auVar4._4_4_ = auVar4._8_4_;
        auVar4._0_4_ = auVar4._8_4_;
        auVar4._12_4_ = auVar4._8_4_;
        fVar9 = fVar5 + fVar8 + auVar4._8_4_;
        fVar10 = fVar5 + fVar8 + auVar4._8_4_;
        fVar11 = fVar5 + fVar8 + auVar4._8_4_;
        fVar12 = fVar5 + fVar8 + auVar4._8_4_;
        auVar13._4_4_ = fVar10;
        auVar13._0_4_ = fVar9;
        auVar13._8_4_ = fVar11;
        auVar13._12_4_ = fVar12;
        auVar13 = rsqrtps(auVar4,auVar13);
        fVar8 = auVar13._0_4_;
        fVar5 = auVar13._4_4_;
        fVar6 = auVar13._8_4_;
        fVar7 = auVar13._12_4_;
        local_28 = local_28 * (3.0 - fVar8 * fVar8 * fVar9) * fVar8 * 0.5 * fVar14;
        fStack_24 = fStack_24 * (3.0 - fVar5 * fVar5 * fVar10) * fVar5 * 0.5 * fVar14;
        fStack_20 = fStack_20 * (3.0 - fVar6 * fVar6 * fVar11) * fVar6 * 0.5 * fVar14;
        fVar3 = fVar3 * (3.0 - fVar7 * fVar7 * fVar12) * fVar7 * 0.5 * fVar14;
      }
      FUN_140cb51b0(param_1,param_2,&local_38,auStackX_8);
      if (-1.1920929e-05 <= fStack_34 * fStack_24 + local_38 * local_28 + fStack_30 * fStack_20) {
        fStack_1c = *(float *)(param_1 + 0x61c);
      }
      else {
        fStack_1c = *(float *)(param_1 + 0x620);
      }
      local_28 = local_28 * fStack_1c;
      fStack_24 = fStack_24 * fStack_1c;
      fStack_20 = fStack_20 * fStack_1c;
      fStack_1c = fVar3 * fStack_1c;
      FUN_140c993e0(param_1 + 0x10d0,&local_28);
    }
  }
  else {
    pfVar2 = (float *)FUN_140ca72d0(param_1,&local_28);
    local_38 = param_3 * *pfVar2;
    fStack_34 = param_3 * pfVar2[1];
    fStack_30 = param_3 * pfVar2[2];
    fStack_2c = param_3 * pfVar2[3];
    *puVar1 = *puVar1 | 0x8000000;
    *(float *)(param_1 + 0x1500) = *(float *)(param_1 + 0x1500) + local_38;
    *(float *)(param_1 + 0x1504) = *(float *)(param_1 + 0x1504) + fStack_34;
    *(float *)(param_1 + 0x1508) = *(float *)(param_1 + 0x1508) + fStack_30;
    *(float *)(param_1 + 0x150c) = *(float *)(param_1 + 0x150c) + fStack_2c;
    FUN_140c993e0(puVar1,&local_38);
  }
  return;
}

