
longlong * FUN_140689260(longlong *param_1,longlong *param_2)

{
  uint uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 *puVar6;
  undefined4 *puVar7;
  longlong lVar8;
  undefined4 *puVar9;
  uint uVar10;
  uint uVar11;
  uint uVar12;
  
  *param_1 = (longlong)(param_1 + 2);
  uVar10 = 0x80000003;
  uVar11 = 0;
  *(undefined4 *)(param_1 + 1) = 0;
  *(undefined4 *)((longlong)param_1 + 0xc) = 0x80000003;
  uVar1 = *(uint *)((longlong)param_2 + 0xc);
  uVar12 = *(uint *)(param_2 + 1);
  if (-1 < (int)uVar1) {
    if ((0 < (int)uVar12) || (3 < (int)(uVar1 * 2) >> 1)) {
      *(uint *)((longlong)param_1 + 0xc) = uVar1 & 0x7fffffff | 0x80000000;
      *(int *)(param_1 + 1) = (int)param_2[1];
      *param_1 = *param_2;
      *(uint *)((longlong)param_1 + 0xc) = uVar1 & 0x7fffffff;
      *(uint *)((longlong)param_2 + 0xc) = *(uint *)((longlong)param_2 + 0xc) & 0x80000000;
      *(undefined4 *)(param_2 + 1) = 0;
      *param_2 = 0;
    }
    goto LAB_140689388;
  }
  if ((int)uVar12 < 4) {
LAB_1406892e0:
    puVar7 = (undefined4 *)*param_1;
    uVar12 = (int)(uVar10 * 2) >> 1;
    uVar11 = uVar10 & 0x80000000;
  }
  else {
    puVar7 = (undefined4 *)func_0x000141c23490(&PTR_PTR_143a01d18,uVar12 << 5,1);
    if (puVar7 == (undefined4 *)0x0) {
      uVar10 = *(uint *)((longlong)param_1 + 0xc);
      goto LAB_1406892e0;
    }
  }
  lVar8 = param_2[1];
  puVar6 = (undefined4 *)*param_2;
  for (puVar9 = puVar7; puVar9 != puVar7 + (longlong)(int)lVar8 * 8; puVar9 = puVar9 + 8) {
    uVar3 = puVar6[1];
    uVar4 = puVar6[2];
    uVar5 = puVar6[3];
    *puVar9 = *puVar6;
    puVar9[1] = uVar3;
    puVar9[2] = uVar4;
    puVar9[3] = uVar5;
    puVar9[4] = puVar6[4];
    puVar6 = puVar6 + 8;
  }
  *param_1 = (longlong)puVar7;
  lVar8 = param_2[1];
  *(uint *)((longlong)param_1 + 0xc) = uVar12 & 0x7fffffff | uVar11;
  *(int *)(param_1 + 1) = (int)lVar8;
  *(undefined4 *)(param_2 + 1) = 0;
LAB_140689388:
  *(int *)(param_1 + 0xe) = (int)param_2[0xe];
  param_1[0xf] = (longlong)(param_1 + 0x11);
  *(undefined4 *)(param_1 + 0x10) = 0;
  *(undefined4 *)((longlong)param_1 + 0x84) = 0x80000003;
  uVar1 = *(uint *)((longlong)param_2 + 0x84);
  iVar2 = (int)param_2[0x10];
  if ((int)uVar1 < 0) {
    if ((iVar2 < 4) || (lVar8 = func_0x000141c23490(&PTR_PTR_143a01d18,iVar2 * 4,1), lVar8 == 0)) {
      lVar8 = param_1[0xf];
    }
                    // WARNING: Subroutine does not return
    FUN_142efe2b0(lVar8,param_2[0xf],(longlong)(int)param_2[0x10] << 2);
  }
  if ((0 < iVar2) || (3 < (int)(uVar1 * 2) >> 1)) {
    *(uint *)((longlong)param_1 + 0x84) = uVar1 & 0x7fffffff | 0x80000000;
    *(int *)(param_1 + 0x10) = (int)param_2[0x10];
    param_1[0xf] = param_2[0xf];
    *(uint *)((longlong)param_1 + 0x84) = uVar1 & 0x7fffffff;
    *(uint *)((longlong)param_2 + 0x84) = *(uint *)((longlong)param_2 + 0x84) & 0x80000000;
    param_2[0xf] = 0;
    *(undefined4 *)(param_2 + 0x10) = 0;
  }
  return param_1;
}

