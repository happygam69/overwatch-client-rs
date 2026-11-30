
undefined8 FUN_140cb3b10(longlong param_1,float *param_2,int param_3)

{
  float fVar1;
  uint uVar2;
  int iVar3;
  longlong lVar4;
  undefined8 uVar5;
  int iVar6;
  float fVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  
  uVar2 = *(uint *)(param_1 + 0xe4);
  uVar5 = 0;
  iVar6 = 0;
  if (0 < *(int *)(param_1 + 0x968)) {
    while ((lVar4 = (longlong)iVar6 * 0x40 + *(longlong *)(param_1 + 0x960),
           uVar2 < *(uint *)(lVar4 + 0x1c) || (*(uint *)(lVar4 + 0x20) <= uVar2))) {
      iVar6 = iVar6 + 1;
      if (*(int *)(param_1 + 0x968) <= iVar6) {
        return 0;
      }
    }
    while (lVar4 != 0) {
      if (*(int *)(lVar4 + 0x28) == param_3) {
        iVar3 = *(int *)(lVar4 + 0x2c);
        fVar1 = param_2[1];
        if (iVar3 == 0) {
          fVar7 = *param_2 + *(float *)(lVar4 + 0x30);
          fVar8 = param_2[1] + *(float *)(lVar4 + 0x34);
          fVar9 = param_2[2] + *(float *)(lVar4 + 0x38);
          fVar10 = param_2[3] + *(float *)(lVar4 + 0x3c);
LAB_140cb3c7a:
          *param_2 = fVar7;
          param_2[1] = fVar8;
          param_2[2] = fVar9;
          param_2[3] = fVar10;
        }
        else {
          if (iVar3 == 1) {
            fVar7 = *param_2 * *(float *)(lVar4 + 0x30);
            fVar8 = param_2[1] * *(float *)(lVar4 + 0x34);
            fVar9 = param_2[2] * *(float *)(lVar4 + 0x38);
            fVar10 = param_2[3] * *(float *)(lVar4 + 0x3c);
            goto LAB_140cb3c7a;
          }
          if (iVar3 == 2) {
            fVar7 = *(float *)(lVar4 + 0x30);
            fVar8 = *(float *)(lVar4 + 0x34);
            fVar9 = *(float *)(lVar4 + 0x38);
            fVar10 = *(float *)(lVar4 + 0x3c);
            goto LAB_140cb3c7a;
          }
          if (iVar3 == 3) {
            fVar7 = *(float *)(lVar4 + 0x30);
            fVar8 = *(float *)(lVar4 + 0x34);
            fVar9 = *(float *)(lVar4 + 0x38);
            fVar10 = *(float *)(lVar4 + 0x3c);
            if (fVar8 * fVar8 + fVar7 * fVar7 + fVar9 * fVar9 <
                param_2[1] * param_2[1] + *param_2 * *param_2 + param_2[2] * param_2[2]) {
              *param_2 = fVar7;
              param_2[1] = fVar8;
              param_2[2] = fVar9;
              param_2[3] = fVar10;
            }
          }
          else if (iVar3 == 4) {
            fVar7 = *(float *)(lVar4 + 0x30);
            fVar8 = *(float *)(lVar4 + 0x34);
            fVar9 = *(float *)(lVar4 + 0x38);
            fVar10 = *(float *)(lVar4 + 0x3c);
            if (param_2[1] * param_2[1] + *param_2 * *param_2 + param_2[2] * param_2[2] <
                fVar8 * fVar8 + fVar7 * fVar7 + fVar9 * fVar9) {
              *param_2 = fVar7;
              param_2[1] = fVar8;
              param_2[2] = fVar9;
              param_2[3] = fVar10;
            }
          }
        }
        if (param_3 == 1) {
          param_2[1] = fVar1;
        }
        uVar5 = 1;
      }
      iVar6 = iVar6 + 1;
      if (*(int *)(param_1 + 0x968) <= iVar6) {
        return uVar5;
      }
      while ((lVar4 = (longlong)iVar6 * 0x40 + *(longlong *)(param_1 + 0x960),
             uVar2 < *(uint *)(lVar4 + 0x1c) || (*(uint *)(lVar4 + 0x20) <= uVar2))) {
        iVar6 = iVar6 + 1;
        if (*(int *)(param_1 + 0x968) <= iVar6) {
          return uVar5;
        }
      }
    }
  }
  return uVar5;
}

