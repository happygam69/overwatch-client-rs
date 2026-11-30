
void FUN_140cae3c0(float *param_1)

{
  float fVar1;
  short sVar2;
  ushort uVar3;
  ushort uVar4;
  int iVar5;
  short sVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  
  fVar1 = param_1[2];
  fVar7 = param_1[1] * 16384.0 + 16384.5;
  iVar5 = (int)fVar7;
  fVar8 = (*param_1 + 1.0) * 0.5 * 32768.0 + 0.5;
  sVar2 = (short)iVar5;
  sVar6 = sVar2 + -1;
  if ((float)iVar5 <= fVar7) {
    sVar6 = sVar2;
  }
  uVar3 = (ushort)(int)fVar8;
  fVar9 = (float)(int)fVar8;
  fVar7 = fVar1 * 16384.0 + 16384.5;
  iVar5 = (int)fVar7;
  uVar4 = uVar3 - 1;
  if (fVar9 <= fVar8) {
    uVar4 = uVar3;
  }
  if ((uVar4 == 0x4000) && (sVar6 == 0x4000)) {
    sVar2 = (short)iVar5;
    sVar6 = sVar2 + -1;
    if ((float)iVar5 <= fVar7) {
      sVar6 = sVar2;
    }
    if (sVar6 == 0x4000) {
      return;
    }
  }
  uVar4 = uVar3 - 1;
  if (fVar9 <= fVar8) {
    uVar4 = uVar3;
  }
  fVar8 = param_1[1] * 16384.0 + 16384.5;
  iVar5 = (int)fVar8;
  uVar3 = (ushort)iVar5;
  fVar7 = (float)uVar4 * 6.1035156e-05 - 1.0;
  *param_1 = fVar7;
  uVar4 = uVar3 - 1;
  if ((float)iVar5 <= fVar8) {
    uVar4 = uVar3;
  }
  fVar8 = (float)uVar4 * 6.1035156e-05 - 1.0;
  param_1[1] = fVar8;
  fVar8 = (1.0 - fVar7 * fVar7) - fVar8 * fVar8;
  fVar7 = 0.0;
  if (0.0 <= fVar8) {
    fVar7 = fVar8;
  }
  param_1[2] = SQRT(fVar7);
  if (fVar1 < 0.0) {
    param_1[2] = -SQRT(fVar7);
  }
  return;
}

