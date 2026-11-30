
void FUN_140cb2010(longlong param_1,longlong param_2)

{
  undefined8 uVar1;
  longlong lVar2;
  undefined8 uVar3;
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
  undefined4 uStack_58;
  undefined4 uStack_54;
  undefined4 uStack_50;
  undefined4 uStack_4c;
  undefined1 auStack_48 [64];
  
  if ((*(uint *)(param_1 + 0x10d0) & 0x80000c) != 0) {
    FUN_140cb3cf0();
    fVar12 = 0.0;
    lVar2 = 0x614;
    if (0.0 < *(float *)(param_2 + 0x88)) {
      lVar2 = 0x618;
    }
    fVar7 = *(float *)(lVar2 + param_1);
    if (1.1920929e-05 < fVar7) {
      uStack_58 = *(undefined4 *)(param_1 + 0x1140);
      uStack_54 = *(undefined4 *)(param_1 + 0x1144);
      uStack_50 = *(undefined4 *)(param_1 + 0x1148);
      uStack_4c = *(undefined4 *)(param_1 + 0x114c);
      uVar1 = *(undefined8 *)(param_1 + 0x240);
      uVar3 = FUN_140ca7700(param_1,auStack_48,&uStack_58);
      fVar14 = *(float *)(param_1 + 0x610);
      fVar4 = (float)func_0x00014202fb00(uVar1,uVar3);
      fVar5 = -ABS(((fVar4 * fVar14) / (fVar7 * fVar7)) * *(float *)(param_2 + 0x88));
      fVar7 = *(float *)(param_2 + 0x20);
      fVar14 = *(float *)(param_2 + 0x24);
      fVar4 = *(float *)(param_2 + 0x28);
      fVar9 = *(float *)(param_2 + 0x2c);
      fVar6 = (float)func_0x000140ca72b0(param_1);
      fVar11 = 0.0;
      fVar13 = fVar6 * fVar5 * fVar7;
      fVar14 = fVar6 * fVar5 * fVar14;
      fVar4 = fVar6 * fVar5 * fVar4;
      fVar6 = fVar6 * fVar5 * fVar9;
      fVar7 = fVar14 * fVar14 + fVar13 * fVar13 + fVar4 * fVar4;
      if (1.17549435e-36 < fVar7) {
        auVar10 = rsqrtss(ZEXT416((uint)fVar7),ZEXT416((uint)fVar7));
        fVar9 = auVar10._0_4_;
        fVar11 = fVar7 * (3.0 - fVar7 * fVar9 * fVar9) * fVar9 * 0.5;
      }
      fVar7 = *(float *)(param_1 + 0x1150);
      fVar9 = *(float *)(param_1 + 0x1154);
      fVar5 = *(float *)(param_1 + 0x1158);
      fVar8 = fVar9 * fVar9 + fVar7 * fVar7 + fVar5 * fVar5;
      if (1.17549435e-36 < fVar8) {
        auVar10 = rsqrtss(ZEXT416((uint)fVar8),ZEXT416((uint)fVar8));
        fVar12 = auVar10._0_4_;
        fVar12 = fVar8 * (3.0 - fVar8 * fVar12 * fVar12) * fVar12 * 0.5;
      }
      if (fVar12 < fVar11) {
        fVar12 = fVar12 / fVar11;
        fVar13 = fVar13 * fVar12;
        fVar14 = fVar14 * fVar12;
        fVar4 = fVar4 * fVar12;
        fVar6 = fVar6 * fVar12;
      }
      *(float *)(param_1 + 0x1150) = fVar7 + fVar13;
      *(float *)(param_1 + 0x1154) = fVar9 + fVar14;
      *(float *)(param_1 + 0x1158) = fVar5 + fVar4;
      *(float *)(param_1 + 0x115c) = *(float *)(param_1 + 0x115c) + fVar6;
    }
  }
  return;
}

