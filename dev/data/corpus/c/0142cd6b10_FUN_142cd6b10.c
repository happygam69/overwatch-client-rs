
longlong FUN_142cd6b10(longlong param_1,longlong param_2)

{
  float fVar1;
  float fVar2;
  float fVar3;
  float fVar4;
  longlong lVar5;
  longlong lVar6;
  longlong lVar7;
  longlong lVar8;
  longlong lVar9;
  longlong lVar10;
  
  lVar10 = param_2 + -0x10;
  fVar1 = *(float *)(param_1 + 4);
  lVar9 = ((param_2 - param_1 >> 4) - (param_2 - param_1 >> 0x3f) >> 1) * 0x10 + param_1;
  lVar5 = (lVar10 - param_1 >> 4) + 1;
  lVar6 = (longlong)(lVar5 + (ulonglong)((uint)(lVar5 >> 0x3f) & 7)) >> 3;
  fVar2 = *(float *)(lVar6 * 0x20 + 4 + param_1);
  lVar5 = lVar6 * 0x20 + param_1;
  lVar7 = param_1 + lVar6 * 0x10;
  fVar3 = *(float *)(lVar7 + 4);
  lVar8 = lVar7;
  fVar4 = fVar3;
  if (fVar3 < fVar1) {
    lVar8 = param_1;
    fVar4 = fVar1;
    param_1 = lVar7;
    fVar1 = fVar3;
  }
  if ((fVar1 <= fVar2) && (param_1 = lVar8, fVar2 < fVar4)) {
    param_1 = lVar5;
  }
  fVar2 = *(float *)(lVar9 + 4);
  lVar5 = lVar6 * 0x10 + lVar9;
  fVar3 = *(float *)(lVar5 + 4);
  lVar7 = lVar9 + lVar6 * -0x10;
  fVar1 = *(float *)(lVar7 + 4);
  lVar8 = lVar9;
  fVar4 = fVar2;
  if (fVar2 < fVar1) {
    lVar8 = lVar7;
    fVar4 = fVar1;
    lVar7 = lVar9;
    fVar1 = fVar2;
  }
  if ((fVar1 <= fVar3) && (lVar7 = lVar8, fVar3 < fVar4)) {
    lVar7 = lVar5;
  }
  lVar9 = lVar10 + lVar6 * -0x10;
  lVar8 = lVar10 + lVar6 * -0x20;
  fVar2 = *(float *)(lVar9 + 4);
  fVar3 = *(float *)(lVar8 + 4);
  lVar5 = lVar9;
  fVar1 = fVar2;
  if (fVar2 < fVar3) {
    lVar5 = lVar8;
    lVar8 = lVar9;
    fVar1 = fVar3;
    fVar3 = fVar2;
  }
  if ((fVar3 <= *(float *)(param_2 + -0xc)) && (lVar8 = lVar5, *(float *)(param_2 + -0xc) < fVar1))
  {
    lVar8 = lVar10;
  }
  fVar2 = *(float *)(lVar7 + 4);
  fVar3 = *(float *)(param_1 + 4);
  fVar1 = *(float *)(lVar8 + 4);
  if (fVar3 <= fVar2) {
    if (fVar3 <= fVar1) {
      if (fVar2 <= fVar1) {
        return lVar7;
      }
      return lVar8;
    }
  }
  else {
    if (fVar1 < fVar2) {
      return lVar7;
    }
    if (fVar1 < fVar3) {
      param_1 = lVar8;
    }
  }
  return param_1;
}

