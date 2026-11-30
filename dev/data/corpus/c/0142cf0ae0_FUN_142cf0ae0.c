
void FUN_142cf0ae0(longlong *param_1,longlong *param_2)

{
  longlong lVar1;
  longlong lVar2;
  longlong lVar3;
  longlong lVar4;
  longlong lVar5;
  longlong lVar6;
  undefined8 uVar7;
  int iVar8;
  longlong lVar9;
  ulonglong uVar10;
  ulonglong uVar11;
  ulonglong uVar12;
  uint uVar13;
  ulonglong uVar14;
  
  uVar10 = 0;
  uVar11 = uVar10;
  uVar12 = uVar10;
  uVar14 = uVar10;
  if (0 < (int)param_2[1]) {
    do {
      lVar1 = *param_2;
      uVar13 = (int)uVar14 + 1;
      uVar7 = ((undefined8 *)(uVar12 + *param_1))[1];
      *(undefined8 *)(uVar11 + lVar1) = *(undefined8 *)(uVar12 + *param_1);
      ((undefined8 *)(uVar11 + lVar1))[1] = uVar7;
      uVar11 = uVar11 + 0x10;
      uVar12 = uVar12 + 0x30;
      uVar14 = (ulonglong)uVar13;
    } while ((int)uVar13 < (int)param_2[1]);
  }
  lVar1 = *param_1;
  lVar2 = param_1[2];
  lVar9 = lVar2;
  uVar11 = uVar10;
  uVar12 = uVar10;
  if (0 < (int)param_2[3]) {
    do {
      lVar9 = *(longlong *)(uVar11 + lVar9);
      lVar3 = param_2[2];
      lVar4 = *(longlong *)(lVar9 + 0x20);
      lVar5 = *(longlong *)(lVar9 + 0x30);
      lVar6 = *(longlong *)(lVar9 + 0x28);
      *(int *)(lVar3 + uVar12) = (int)((*(longlong *)(lVar9 + 0x38) - lVar1) / 0x30);
      if (lVar4 == 0) {
        iVar8 = -1;
      }
      else {
        lVar9 = **(longlong **)(lVar4 + 0x40);
        iVar8 = (int)((longlong)*(longlong **)(lVar4 + 0x40) - lVar2 >> 3) * 3;
        if (lVar9 != lVar4) {
          if (*(longlong *)(lVar9 + 0x30) == lVar4) {
            iVar8 = iVar8 + 1;
          }
          else {
            iVar8 = iVar8 + 2;
          }
        }
      }
      *(int *)(lVar3 + 4 + uVar12) = iVar8;
      lVar9 = *(longlong *)(lVar5 + 0x20);
      lVar3 = param_2[2];
      *(int *)(lVar3 + 8 + uVar12) = (int)((*(longlong *)(lVar5 + 0x38) - lVar1) / 0x30);
      if (lVar9 == 0) {
        iVar8 = -1;
      }
      else {
        lVar4 = **(longlong **)(lVar9 + 0x40);
        iVar8 = (int)((longlong)*(longlong **)(lVar9 + 0x40) - lVar2 >> 3) * 3;
        if (lVar4 != lVar9) {
          if (*(longlong *)(lVar4 + 0x30) == lVar9) {
            iVar8 = iVar8 + 1;
          }
          else {
            iVar8 = iVar8 + 2;
          }
        }
      }
      *(int *)(lVar3 + 0xc + uVar12) = iVar8;
      lVar9 = *(longlong *)(lVar6 + 0x20);
      lVar3 = param_2[2];
      *(int *)(lVar3 + 0x10 + uVar12) = (int)((*(longlong *)(lVar6 + 0x38) - lVar1) / 0x30);
      if (lVar9 == 0) {
        iVar8 = -1;
      }
      else {
        lVar4 = **(longlong **)(lVar9 + 0x40);
        iVar8 = (int)((longlong)*(longlong **)(lVar9 + 0x40) - lVar2 >> 3) * 3;
        if (lVar4 != lVar9) {
          if (*(longlong *)(lVar4 + 0x30) == lVar9) {
            iVar8 = iVar8 + 1;
          }
          else {
            iVar8 = iVar8 + 2;
          }
        }
      }
      *(int *)(lVar3 + 0x14 + uVar12) = iVar8;
      uVar13 = (int)uVar10 + 1;
      uVar10 = (ulonglong)uVar13;
      lVar9 = param_1[2];
      uVar11 = uVar11 + 8;
      uVar12 = uVar12 + 0x18;
    } while ((int)uVar13 < (int)param_2[3]);
  }
  return;
}

