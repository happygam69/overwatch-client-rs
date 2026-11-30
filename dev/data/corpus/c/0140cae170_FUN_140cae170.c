
void FUN_140cae170(float *param_1)

{
  ushort uVar1;
  ushort uVar2;
  int iVar3;
  float fVar4;
  undefined1 auVar5 [16];
  float fVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  
  fVar4 = *param_1 * 16384.0 + 16384.5;
  fVar9 = 1.0;
  iVar3 = (int)fVar4;
  uVar1 = (ushort)iVar3;
  uVar2 = uVar1 - 1;
  if ((float)iVar3 <= fVar4) {
    uVar2 = uVar1;
  }
  fVar7 = (float)uVar2 * 6.1035156e-05 - 1.0;
  *param_1 = fVar7;
  fVar4 = param_1[1] * 16384.0 + 16384.5;
  iVar3 = (int)fVar4;
  uVar1 = (ushort)iVar3;
  uVar2 = uVar1 - 1;
  if ((float)iVar3 <= fVar4) {
    uVar2 = uVar1;
  }
  fVar8 = (float)uVar2 * 6.1035156e-05 - 1.0;
  param_1[1] = fVar8;
  fVar6 = 0.0;
  fVar4 = param_1[2] * 16384.0 + 16384.5;
  iVar3 = (int)fVar4;
  uVar1 = (ushort)iVar3;
  uVar2 = uVar1 - 1;
  if ((float)iVar3 <= fVar4) {
    uVar2 = uVar1;
  }
  fVar4 = (float)uVar2 * 6.1035156e-05 - 1.0;
  param_1[2] = fVar4;
  if (param_1[3] <= 0.0 && param_1[3] != 0.0) {
    fVar9 = -1.0;
  }
  fVar7 = ((1.0 - fVar7 * fVar7) - fVar8 * fVar8) - fVar4 * fVar4;
  fVar4 = 0.0;
  if (0.0 <= fVar7) {
    fVar4 = fVar7;
  }
  if (1.17549435e-36 < fVar4) {
    auVar5 = rsqrtss(ZEXT416((uint)fVar4),ZEXT416((uint)fVar4));
    fVar7 = auVar5._0_4_;
    fVar6 = fVar4 * (3.0 - fVar4 * fVar7 * fVar7) * fVar7 * 0.5;
  }
  param_1[3] = fVar6 * fVar9;
  return;
}

