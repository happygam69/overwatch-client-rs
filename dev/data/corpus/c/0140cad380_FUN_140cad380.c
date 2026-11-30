
ulonglong FUN_140cad380(ulonglong *param_1,float *param_2,float *param_3,char param_4)

{
  uint uVar1;
  ulonglong uVar2;
  undefined8 uVar3;
  uint uVar4;
  ulonglong uVar5;
  uint uVar6;
  float fVar7;
  undefined1 auVar8 [16];
  float fVar9;
  float fVar10;
  float fVar11;
  
  if (param_4 != '\0') {
    uVar1 = *(uint *)((longlong)param_1 + 0x1c);
    uVar5 = (ulonglong)uVar1;
    if (uVar1 < (uint)param_1[3]) {
      uVar2 = param_1[1];
      *(uint *)((longlong)param_1 + 0x1c) = uVar1 + 1;
      uVar6 = uVar1 + 1 >> 6;
      uVar5 = (ulonglong)(uVar1 >> 6);
      if ((uVar1 >> 6 != uVar6) &&
         (uVar4 = (uint)param_1[3] + 0x3f >> 6, uVar5 = (ulonglong)uVar4, uVar6 < uVar4)) {
        uVar5 = *param_1;
        param_1[1] = *(ulonglong *)(uVar5 + (ulonglong)uVar6 * 8);
      }
      if ((uVar2 >> ((byte)uVar1 & 0x3f) & 1) != 0) goto LAB_140cad3ee;
    }
    uVar3 = *(undefined8 *)(param_2 + 2);
    *(undefined8 *)param_3 = *(undefined8 *)param_2;
    *(undefined8 *)(param_3 + 2) = uVar3;
    return uVar5 & 0xffffffffffffff00;
  }
LAB_140cad3ee:
  fVar10 = *param_2;
  *param_3 = (*param_3 + 1.0) * 0.5;
  FUN_140cada00(param_1,(fVar10 + 1.0) * 0.5,param_3,1);
  *param_3 = (*param_3 + *param_3) - 1.0;
  fVar10 = param_2[1];
  param_3[1] = (param_3[1] + 1.0) * 0.5;
  FUN_140cada00(param_1,(fVar10 + 1.0) * 0.5,param_3 + 1,1);
  param_3[1] = (param_3[1] + param_3[1]) - 1.0;
  fVar10 = param_2[2];
  param_3[2] = (param_3[2] + 1.0) * 0.5;
  FUN_140cada00(param_1,(fVar10 + 1.0) * 0.5,param_3 + 2,1);
  fVar10 = 1.0;
  param_3[2] = (param_3[2] + param_3[2]) - 1.0;
  uVar1 = *(uint *)((longlong)param_1 + 0x1c);
  uVar5 = (ulonglong)uVar1;
  if (uVar1 < (uint)param_1[3]) {
    uVar2 = param_1[1];
    *(uint *)((longlong)param_1 + 0x1c) = uVar1 + 1;
    uVar6 = uVar1 + 1 >> 6;
    uVar5 = (ulonglong)(uVar1 >> 6);
    if ((uVar1 >> 6 != uVar6) &&
       (uVar4 = (uint)param_1[3] + 0x3f >> 6, uVar5 = (ulonglong)uVar4, uVar6 < uVar4)) {
      uVar5 = *param_1;
      param_1[1] = *(ulonglong *)(uVar5 + (ulonglong)uVar6 * 8);
    }
    if ((uVar2 >> ((byte)uVar1 & 0x3f) & 1) != 0) {
      fVar10 = -1.0;
    }
  }
  fVar9 = 0.0;
  fVar11 = ((1.0 - *param_3 * *param_3) - param_3[1] * param_3[1]) - param_3[2] * param_3[2];
  fVar7 = 0.0;
  if (0.0 <= fVar11) {
    fVar7 = fVar11;
  }
  if (1.17549435e-36 < fVar7) {
    auVar8 = rsqrtss(ZEXT416((uint)fVar7),ZEXT416((uint)fVar7));
    fVar9 = auVar8._0_4_;
    fVar9 = fVar7 * (3.0 - fVar7 * fVar9 * fVar9) * fVar9 * 0.5;
  }
  param_3[3] = fVar9 * fVar10;
  return CONCAT71((int7)(uVar5 >> 8),1);
}

