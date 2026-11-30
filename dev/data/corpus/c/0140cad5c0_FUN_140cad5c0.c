
void FUN_140cad5c0(longlong *param_1,float *param_2,float *param_3,char param_4,char param_5)

{
  uint *puVar1;
  uint uVar2;
  ulonglong uVar3;
  byte bVar4;
  uint uVar5;
  uint uVar6;
  float fVar7;
  float fVar8;
  
  puVar1 = (uint *)((longlong)param_1 + 0x1c);
  if (param_5 == '\0') {
LAB_140cad650:
    if (param_4 == '\0') {
      uVar2 = *(uint *)(param_1 + 3);
      uVar6 = *puVar1;
      if (uVar6 < uVar2) {
        uVar3 = param_1[1];
        *puVar1 = uVar6 + 1;
        uVar5 = uVar6 + 1 >> 6;
        if ((uVar6 >> 6 != uVar5) && (uVar5 < uVar2 + 0x3f >> 6)) {
          param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar5 * 8);
        }
        if ((uVar3 >> ((byte)uVar6 & 0x3f) & 1) != 0) {
          param_3[0] = 0.0;
          param_3[1] = 0.0;
          param_3[2] = 0.0;
          return;
        }
      }
    }
    fVar7 = *param_2;
    *param_3 = (*param_3 + 1.0) * 0.5;
    FUN_140cada00(param_1,(fVar7 + 1.0) * 0.5,param_3,0);
    *param_3 = (*param_3 + *param_3) - 1.0;
    fVar7 = param_2[1];
    param_3[1] = (param_3[1] + 1.0) * 0.5;
    FUN_140cada00(param_1,(fVar7 + 1.0) * 0.5,param_3 + 1,0);
    param_3[1] = (param_3[1] + param_3[1]) - 1.0;
    if (param_4 == '\0') {
      uVar2 = *(uint *)((longlong)param_1 + 0x1c);
      if (uVar2 < *(uint *)(param_1 + 3)) {
        uVar3 = param_1[1];
        *(uint *)((longlong)param_1 + 0x1c) = uVar2 + 1;
        uVar6 = uVar2 + 1 >> 6;
        if ((uVar2 >> 6 != uVar6) && (uVar6 < *(uint *)(param_1 + 3) + 0x3f >> 6)) {
          param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar6 * 8);
        }
        bVar4 = (byte)(uVar3 >> ((byte)uVar2 & 0x3f)) & 1;
      }
      else {
        bVar4 = 0;
      }
      fVar8 = (1.0 - *param_3 * *param_3) - param_3[1] * param_3[1];
      fVar7 = 0.0;
      if (0.0 <= fVar8) {
        fVar7 = fVar8;
      }
      param_3[2] = SQRT(fVar7);
      if (bVar4 != 0) {
        param_3[2] = -SQRT(fVar7);
      }
    }
    else {
      fVar7 = param_2[2];
      param_3[2] = (param_3[2] + 1.0) * 0.5;
      FUN_140cada00(param_1,(fVar7 + 1.0) * 0.5,param_3 + 2,0);
      param_3[2] = (param_3[2] + param_3[2]) - 1.0;
    }
  }
  else {
    uVar2 = *(uint *)(param_1 + 3);
    uVar6 = *puVar1;
    if (uVar6 < uVar2) {
      uVar3 = param_1[1];
      *puVar1 = uVar6 + 1;
      uVar5 = uVar6 + 1 >> 6;
      if ((uVar6 >> 6 != uVar5) && (uVar5 < uVar2 + 0x3f >> 6)) {
        param_1[1] = *(longlong *)(*param_1 + (ulonglong)uVar5 * 8);
      }
      if ((uVar3 >> ((byte)uVar6 & 0x3f) & 1) != 0) goto LAB_140cad650;
    }
    *param_3 = *param_2;
    param_3[1] = param_2[1];
    param_3[2] = param_2[2];
  }
  return;
}

