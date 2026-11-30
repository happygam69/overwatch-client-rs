
undefined8 FUN_142ced620(longlong *param_1,float *param_2,int param_3,float *param_4)

{
  undefined8 uVar1;
  int iVar2;
  float fVar3;
  float fVar4;
  undefined1 uVar5;
  longlong lVar6;
  int iVar7;
  longlong lVar8;
  ulonglong uVar9;
  longlong lVar10;
  ulonglong uVar11;
  ulonglong uVar12;
  float fVar13;
  float fVar14;
  
  fVar3 = *param_4;
  fVar4 = param_4[1];
  func_0x000142cadf00(*param_1);
  func_0x000142cadf00(param_1[1]);
  *(undefined4 *)(param_1 + 3) = 0xffffffff;
  uVar9 = 0;
  *(int *)(param_1 + 2) = param_3;
  *param_1 = 0;
  param_1[1] = 0;
  *(int *)((longlong)param_1 + 0x14) = param_3;
  lVar6 = func_0x000142cadee0(param_3 << 5,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  *param_1 = lVar6;
  lVar6 = func_0x000142cadee0(param_3 * 0x28,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  param_1[1] = lVar6;
  *(undefined4 *)(param_1 + 3) = 0;
  uVar11 = uVar9;
  uVar12 = uVar9;
  if (0 < param_3) {
    do {
      lVar6 = *param_1;
      iVar2 = (int)uVar9;
      iVar7 = param_3 + 1 + iVar2;
      lVar10 = param_1[1];
      *(int *)(uVar11 + 0x18 + lVar6) = iVar2;
      *(int *)(uVar12 + lVar10) = (iVar7 + -2) % param_3;
      *(int *)(uVar12 + 8 + lVar10) = iVar2;
      *(int *)(uVar12 + 4 + lVar10) = iVar7 % param_3;
      *(undefined1 *)(uVar12 + 0x24 + lVar10) = 1;
      *(undefined8 *)(uVar12 + 0xc + lVar10) = 0xffffffffffffffff;
      fVar14 = param_2[1];
      fVar13 = (float)roundf(*param_2 * fVar3 * 1.0 * 400.0);
      *(int *)(uVar12 + 0x14 + lVar10) = (int)fVar13;
      fVar14 = (float)roundf(fVar14 * fVar4 * 1.0 * 400.0);
      uVar9 = (ulonglong)(iVar2 + 1U);
      param_2 = param_2 + 4;
      *(int *)(uVar12 + 0x18 + lVar10) = (int)fVar14;
      *(longlong *)(uVar11 + lVar6) = (longlong)*(int *)(uVar12 + 0x14 + lVar10);
      *(longlong *)(uVar11 + 8 + lVar6) = (longlong)*(int *)(uVar12 + 0x18 + lVar10);
      *(undefined8 *)(uVar11 + 0x10 + lVar6) = 1;
      *(undefined8 *)(param_1[1] + 0x1c + (longlong)*(int *)(uVar12 + lVar10) * 0x28) =
           *(undefined8 *)(uVar12 + 0x14 + lVar10);
      uVar11 = uVar11 + 0x20;
      uVar12 = uVar12 + 0x28;
    } while ((int)(iVar2 + 1U) < param_3);
    lVar10 = 0;
    lVar6 = lVar10;
    do {
      lVar8 = param_1[1] + lVar6;
      if (*(int *)(lVar8 + 0x20) < *(int *)(lVar8 + 0x18)) {
LAB_142ced80f:
        uVar5 = 1;
      }
      else {
        if (*(int *)(lVar8 + 0x20) <= *(int *)(lVar8 + 0x18)) {
          if (*(int *)(lVar8 + 0x14) < *(int *)(lVar8 + 0x1c)) goto LAB_142ced80f;
          if (*(int *)(lVar8 + 0x14) <= *(int *)(lVar8 + 0x1c)) {
            func_0x000142cadf00(*param_1);
            func_0x000142cadf00(param_1[1]);
            *param_1 = 0;
            param_1[1] = 0;
            param_1[2] = 0;
            *(undefined4 *)(param_1 + 3) = 0xffffffff;
            return 0;
          }
        }
        uVar1 = *(undefined8 *)(lVar8 + 0x14);
        *(undefined8 *)(lVar8 + 0x14) = *(undefined8 *)(lVar8 + 0x1c);
        uVar5 = 0;
        *(undefined8 *)(lVar8 + 0x1c) = uVar1;
      }
      lVar10 = lVar10 + 1;
      lVar6 = lVar6 + 0x28;
      *(undefined1 *)(lVar8 + 0x25) = uVar5;
    } while (lVar10 < param_3);
  }
  return 1;
}

