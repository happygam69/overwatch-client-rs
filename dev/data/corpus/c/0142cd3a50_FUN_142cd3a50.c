
int FUN_142cd3a50(longlong param_1,float *param_2,uint param_3)

{
  byte bVar1;
  uint uVar2;
  float *pfVar3;
  int iVar4;
  int iVar5;
  int iVar6;
  longlong lVar7;
  float fVar8;
  float fVar9;
  float fVar10;
  
  iVar6 = 0;
  iVar5 = -1;
  if (0 < *(int *)(param_1 + 0x34)) {
    lVar7 = 0;
    pfVar3 = *(float **)(param_1 + 0x18);
    fVar9 = -3.4028235e+38;
    iVar4 = iVar5;
    do {
      fVar8 = param_2[1] * pfVar3[1] + *param_2 * *pfVar3 + param_2[2] * pfVar3[2];
      fVar10 = fVar9;
      iVar5 = iVar4;
      if (fVar9 < fVar8) {
        bVar1 = *(byte *)(*(longlong *)(param_1 + 0x20) + lVar7);
        uVar2 = (uint)bVar1;
        do {
          fVar10 = fVar8;
          iVar5 = iVar6;
          if (*(byte *)(*(longlong *)(param_1 + 0x28) + 1 + (ulonglong)uVar2 * 4) == param_3) break;
          uVar2 = (uint)*(byte *)(*(longlong *)(param_1 + 0x28) + 3 + (ulonglong)uVar2 * 4);
          fVar10 = fVar9;
          iVar5 = iVar4;
        } while (uVar2 != bVar1);
      }
      iVar6 = iVar6 + 1;
      lVar7 = lVar7 + 1;
      pfVar3 = pfVar3 + 4;
      fVar9 = fVar10;
      iVar4 = iVar5;
    } while (iVar6 < *(int *)(param_1 + 0x34));
  }
  return iVar5;
}

