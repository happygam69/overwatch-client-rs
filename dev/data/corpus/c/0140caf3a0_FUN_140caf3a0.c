
undefined8 FUN_140caf3a0(longlong *param_1,int param_2,longlong param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  longlong lVar5;
  uint uVar6;
  undefined1 *puVar7;
  undefined8 *puVar8;
  longlong lVar9;
  longlong lVar10;
  undefined1 *puVar11;
  undefined8 *puVar12;
  longlong lVar13;
  
  lVar13 = (longlong)param_2;
  iVar2 = *(int *)((longlong)param_1 + 0xc) * 2;
  iVar1 = (int)param_1[1];
  iVar3 = iVar2 >> 1;
  uVar6 = iVar1 + 1;
  if (iVar3 < (int)uVar6) {
    uVar4 = uVar6;
    if ((iVar3 != 0) && (uVar4 = iVar3 + (iVar2 >> 2), (int)uVar4 < (int)uVar6)) {
      uVar4 = uVar6;
    }
    lVar5 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar4 * 0x188,1);
    uVar6 = 0;
    if (lVar5 == 0) {
      lVar5 = *param_1;
      uVar6 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
      uVar4 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
      if (lVar5 == 0) {
        return 0;
      }
    }
    lVar9 = FUN_140cb0380(lVar5,*param_1,lVar13);
    lVar5 = lVar13 * 0x188 + lVar9;
    FUN_140cb0db0(lVar5,param_3);
    FUN_140cb0380(lVar5 + 0x188,*param_1 + lVar13 * 0x188,(longlong)((int)param_1[1] - param_2));
    puVar8 = (undefined8 *)*param_1;
    puVar12 = puVar8 + (longlong)(int)param_1[1] * 0x31;
    for (; puVar8 != puVar12; puVar8 = puVar8 + 0x31) {
      (**(code **)*puVar8)(puVar8,0);
    }
    if (-1 < *(int *)((longlong)param_1 + 0xc)) {
      func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
    }
    *param_1 = lVar9;
    *(uint *)((longlong)param_1 + 0xc) = uVar6 << 0x1f | uVar4 & 0x7fffffff;
  }
  else {
    lVar5 = (longlong)iVar1 * 0x188 + *param_1;
    if (param_2 < iVar1) {
      func_0x000140ca3d10(lVar5,(longlong)(iVar1 + -1) * 0x188 + *param_1);
      iVar1 = (int)param_1[1];
      lVar9 = (longlong)((iVar1 - param_2) + -1);
      lVar5 = (longlong)iVar1 * 0x188 + *param_1;
      lVar10 = (lVar13 + lVar9) * 0x188 + *param_1;
      if ((lVar5 != lVar10) && (lVar9 != 0)) {
        puVar7 = (undefined1 *)(lVar5 + 0x159);
        puVar11 = (undefined1 *)(lVar10 + 0x159);
        do {
          *(undefined4 *)(puVar7 + -0x2d9) = *(undefined4 *)(puVar11 + -0x2d9);
          *(undefined8 *)(puVar7 + -0x2d1) = *(undefined8 *)(puVar11 + -0x2d1);
          *(undefined4 *)(puVar7 + -0x2c9) = *(undefined4 *)(puVar11 + -0x2c9);
          *(undefined4 *)(puVar7 + -0x2c5) = *(undefined4 *)(puVar11 + -0x2c5);
          *(undefined4 *)(puVar7 + -0x2c1) = *(undefined4 *)(puVar11 + -0x2c1);
          CopyMoverComponentFields(puVar7 + -0x2b9,puVar11 + -0x2b9);
          puVar7[-0x189] = puVar11[-0x189];
          puVar7[-0x188] = puVar11[-0x188];
          *(undefined4 *)(puVar7 + -0x185) = *(undefined4 *)(puVar11 + -0x185);
          *(undefined4 *)(puVar7 + -0x181) = *(undefined4 *)(puVar11 + -0x181);
          *(undefined4 *)(puVar7 + -0x17d) = *(undefined4 *)(puVar11 + -0x17d);
          *(undefined4 *)(puVar7 + -0x179) = *(undefined4 *)(puVar11 + -0x179);
          *(undefined4 *)(puVar7 + -0x175) = *(undefined4 *)(puVar11 + -0x175);
          *(undefined4 *)(puVar7 + -0x171) = *(undefined4 *)(puVar11 + -0x171);
          *(undefined4 *)(puVar7 + -0x16d) = *(undefined4 *)(puVar11 + -0x16d);
          *(undefined4 *)(puVar7 + -0x169) = *(undefined4 *)(puVar11 + -0x169);
          *(undefined4 *)(puVar7 + -0x165) = *(undefined4 *)(puVar11 + -0x165);
          *(undefined4 *)(puVar7 + -0x161) = *(undefined4 *)(puVar11 + -0x161);
          lVar9 = lVar9 + -1;
          puVar7 = puVar7 + -0x188;
          puVar11 = puVar11 + -0x188;
        } while (lVar9 != 0);
      }
      lVar5 = *param_1;
      lVar13 = lVar13 * 0x188;
      *(undefined4 *)(lVar13 + 8 + lVar5) = *(undefined4 *)(param_3 + 8);
      *(undefined8 *)(lVar13 + 0x10 + lVar5) = *(undefined8 *)(param_3 + 0x10);
      *(undefined4 *)(lVar13 + 0x18 + lVar5) = *(undefined4 *)(param_3 + 0x18);
      *(undefined4 *)(lVar13 + 0x1c + lVar5) = *(undefined4 *)(param_3 + 0x1c);
      *(undefined4 *)(lVar13 + 0x20 + lVar5) = *(undefined4 *)(param_3 + 0x20);
      FUN_140ca4980(lVar5 + 0x28 + lVar13,param_3 + 0x28);
    }
    else {
      FUN_140cb0db0(lVar5,param_3);
    }
  }
  *(int *)(param_1 + 1) = (int)param_1[1] + 1;
  return 1;
}

