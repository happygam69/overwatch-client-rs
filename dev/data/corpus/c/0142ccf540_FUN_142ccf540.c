
void FUN_142ccf540(longlong param_1,float *param_2,uint param_3)

{
  float fVar1;
  float fVar2;
  float fVar3;
  int iVar4;
  longlong lVar5;
  undefined8 uVar6;
  char cVar7;
  undefined2 uVar8;
  uint uVar9;
  int iVar10;
  uint uVar11;
  longlong lVar12;
  bool bVar13;
  float fVar14;
  float fVar15;
  float fVar16;
  float fVar17;
  float fVar18;
  float fVar19;
  float fVar20;
  
  iVar4 = *(int *)(param_1 + 4);
  lVar5 = *(longlong *)(param_1 + 0x38);
  fVar20 = *(float *)(param_1 + 8);
  uVar9 = (uint)(CONCAT44((int)param_3 >> 0x1f,(int)param_3 >> 1) / (longlong)(iVar4 + -1));
  iVar10 = (uVar9 + 1) * iVar4;
  uVar11 = ((int)param_3 >> 1) - uVar9 * (iVar4 + -1);
  lVar12 = (longlong)(int)(uVar9 * iVar4 + uVar11);
  fVar17 = (float)(int)uVar9 * fVar20;
  fVar16 = *(float *)(lVar5 + (longlong)(int)(uVar9 * iVar4 + uVar11 + 1) * 8);
  fVar1 = *(float *)(lVar5 + lVar12 * 8);
  fVar18 = (float)(int)uVar11 * fVar20;
  fVar19 = fVar17 + fVar20;
  fVar2 = *(float *)(lVar5 + (longlong)(int)(iVar10 + uVar11) * 8);
  uVar6 = *(undefined8 *)(lVar5 + lVar12 * 8);
  fVar20 = fVar18 + fVar20;
  fVar3 = *(float *)(lVar5 + (longlong)(int)(iVar10 + uVar11 + 1) * 8);
  cVar7 = (char)((ulonglong)uVar6 >> 0x38);
  if (cVar7 != '\x04') {
    *(short *)(param_2 + 0x20) = (short)((ulonglong)uVar6 >> 0x20);
    if (*(code **)(param_1 + 0x40) == (code *)0x0) {
      uVar8 = *(undefined2 *)(param_1 + 0x30);
    }
    else {
      uVar8 = (**(code **)(param_1 + 0x40))
                        (param_1,param_3,
                         *(undefined1 *)
                          (*(longlong *)(param_1 + 0x38) + 6 +
                          (longlong)(int)(uVar9 * *(int *)(param_1 + 4) + uVar11) * 8));
    }
    *(undefined2 *)((longlong)param_2 + 0x82) = uVar8;
    if (cVar7 == '\0') {
      bVar13 = (uVar9 & 1) == (uVar11 & 1);
    }
    else {
      bVar13 = cVar7 == '\x01';
    }
    fVar14 = fVar20;
    fVar15 = fVar3;
    if (bVar13) {
      *param_2 = fVar17;
      param_2[1] = fVar18;
      param_2[2] = fVar1;
      param_2[3] = 0.0;
      if ((param_3 & 1) == 0) {
        fVar14 = fVar18;
        fVar15 = fVar2;
        fVar16 = fVar3;
        fVar17 = fVar19;
      }
    }
    else if ((param_3 & 1) == 0) {
      *param_2 = fVar17;
      param_2[1] = fVar18;
      param_2[2] = fVar1;
      param_2[3] = 0.0;
      fVar14 = fVar18;
      fVar15 = fVar2;
    }
    else {
      *param_2 = fVar19;
      param_2[1] = fVar18;
      param_2[2] = fVar2;
      param_2[3] = 0.0;
    }
    param_2[8] = fVar17;
    param_2[9] = fVar20;
    param_2[10] = fVar16;
    param_2[0xb] = 0.0;
    param_2[4] = fVar19;
    param_2[5] = fVar14;
    param_2[6] = fVar15;
    param_2[7] = 0.0;
  }
  return;
}

