
undefined8 FUN_140cafb40(longlong *param_1,int param_2,longlong param_3)

{
  undefined4 *puVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined8 uVar7;
  int iVar8;
  uint uVar9;
  longlong lVar10;
  longlong lVar11;
  undefined8 *puVar12;
  undefined8 *puVar13;
  uint uVar14;
  ulonglong uVar15;
  longlong lVar16;
  longlong lVar17;
  
  lVar17 = (longlong)param_2;
  iVar2 = (int)param_1[1];
  iVar3 = *(int *)((longlong)param_1 + 0xc) * 2;
  iVar8 = iVar3 >> 1;
  uVar14 = iVar2 + 1;
  if (iVar8 < (int)uVar14) {
    uVar9 = uVar14;
    if ((iVar8 != 0) && (uVar9 = iVar8 + (iVar3 >> 2), (int)uVar9 < (int)uVar14)) {
      uVar9 = uVar14;
    }
    lVar11 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar9 << 6,1);
    uVar14 = 0;
    if (lVar11 == 0) {
      lVar11 = *param_1;
      uVar14 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
      uVar9 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
      if (lVar11 == 0) {
        return 0;
      }
    }
    lVar11 = func_0x000140cb05b0(lVar11,*param_1,lVar17);
    lVar17 = lVar17 * 0x40;
    *(undefined ***)(lVar17 + lVar11) = &PTR_FUN_143110100;
    *(undefined4 *)(lVar17 + 8 + lVar11) = *(undefined4 *)(param_3 + 8);
    *(undefined8 *)(lVar17 + 0x10 + lVar11) = *(undefined8 *)(param_3 + 0x10);
    *(undefined4 *)(lVar17 + 0x18 + lVar11) = *(undefined4 *)(param_3 + 0x18);
    *(undefined4 *)(lVar17 + 0x1c + lVar11) = *(undefined4 *)(param_3 + 0x1c);
    *(undefined4 *)(lVar17 + 0x20 + lVar11) = *(undefined4 *)(param_3 + 0x20);
    *(undefined ***)(lVar17 + lVar11) = &PTR_FUN_143110130;
    *(undefined4 *)(lVar17 + 0x28 + lVar11) = *(undefined4 *)(param_3 + 0x28);
    *(undefined4 *)(lVar17 + 0x2c + lVar11) = *(undefined4 *)(param_3 + 0x2c);
    uVar4 = *(undefined4 *)(param_3 + 0x34);
    uVar5 = *(undefined4 *)(param_3 + 0x38);
    uVar6 = *(undefined4 *)(param_3 + 0x3c);
    puVar1 = (undefined4 *)(lVar17 + 0x30 + lVar11);
    *puVar1 = *(undefined4 *)(param_3 + 0x30);
    puVar1[1] = uVar4;
    puVar1[2] = uVar5;
    puVar1[3] = uVar6;
    func_0x000140cb05b0(lVar17 + 0x40 + lVar11,*param_1 + lVar17,
                        (longlong)((int)param_1[1] - param_2));
    puVar12 = (undefined8 *)*param_1;
    puVar13 = puVar12 + (longlong)(int)param_1[1] * 8;
    for (; puVar12 != puVar13; puVar12 = puVar12 + 8) {
      (**(code **)*puVar12)(puVar12,0);
    }
    if (-1 < *(int *)((longlong)param_1 + 0xc)) {
      func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
    }
    *param_1 = lVar11;
    *(uint *)((longlong)param_1 + 0xc) = uVar14 << 0x1f | uVar9 & 0x7fffffff;
  }
  else {
    lVar11 = *param_1;
    lVar10 = (longlong)iVar2 * 0x40;
    if (param_2 < iVar2) {
      *(undefined4 *)(lVar10 + 8 + lVar11) = *(undefined4 *)(lVar10 + -0x38 + lVar11);
      *(undefined8 *)(lVar10 + 0x10 + lVar11) = *(undefined8 *)(lVar10 + -0x30 + lVar11);
      *(undefined4 *)(lVar10 + 0x18 + lVar11) = *(undefined4 *)(lVar10 + -0x28 + lVar11);
      *(undefined4 *)(lVar10 + 0x1c + lVar11) = *(undefined4 *)(lVar10 + -0x24 + lVar11);
      *(undefined4 *)(lVar10 + 0x20 + lVar11) = *(undefined4 *)(lVar10 + -0x20 + lVar11);
      *(undefined ***)(lVar10 + lVar11) = &PTR_FUN_143110130;
      *(undefined4 *)(lVar10 + 0x28 + lVar11) = *(undefined4 *)(lVar10 + -0x18 + lVar11);
      *(undefined4 *)(lVar10 + 0x2c + lVar11) = *(undefined4 *)(lVar10 + -0x14 + lVar11);
      puVar12 = (undefined8 *)(lVar10 + -0x10 + lVar11);
      uVar7 = puVar12[1];
      puVar13 = (undefined8 *)(lVar10 + 0x30 + lVar11);
      *puVar13 = *puVar12;
      puVar13[1] = uVar7;
      iVar2 = (int)param_1[1];
      lVar10 = (longlong)iVar2 * 0x40 + *param_1;
      uVar15 = (ulonglong)((iVar2 - param_2) + -1);
      lVar11 = (uVar15 + lVar17) * 0x40 + *param_1;
      if (lVar10 != lVar11) {
        if (3 < uVar15) {
          lVar16 = (uVar15 - 4 >> 2) + 1;
          uVar15 = uVar15 + lVar16 * -4;
          do {
            *(undefined4 *)(lVar10 + -0x38) = *(undefined4 *)(lVar11 + -0x38);
            *(undefined8 *)(lVar10 + -0x30) = *(undefined8 *)(lVar11 + -0x30);
            *(undefined4 *)(lVar10 + -0x28) = *(undefined4 *)(lVar11 + -0x28);
            *(undefined4 *)(lVar10 + -0x24) = *(undefined4 *)(lVar11 + -0x24);
            *(undefined4 *)(lVar10 + -0x20) = *(undefined4 *)(lVar11 + -0x20);
            *(undefined4 *)(lVar10 + -0x18) = *(undefined4 *)(lVar11 + -0x18);
            *(undefined4 *)(lVar10 + -0x14) = *(undefined4 *)(lVar11 + -0x14);
            uVar7 = *(undefined8 *)(lVar11 + -8);
            *(undefined8 *)(lVar10 + -0x10) = *(undefined8 *)(lVar11 + -0x10);
            *(undefined8 *)(lVar10 + -8) = uVar7;
            *(undefined4 *)(lVar10 + -0x78) = *(undefined4 *)(lVar11 + -0x78);
            *(undefined8 *)(lVar10 + -0x70) = *(undefined8 *)(lVar11 + -0x70);
            *(undefined4 *)(lVar10 + -0x68) = *(undefined4 *)(lVar11 + -0x68);
            *(undefined4 *)(lVar10 + -100) = *(undefined4 *)(lVar11 + -100);
            *(undefined4 *)(lVar10 + -0x60) = *(undefined4 *)(lVar11 + -0x60);
            *(undefined4 *)(lVar10 + -0x58) = *(undefined4 *)(lVar11 + -0x58);
            *(undefined4 *)(lVar10 + -0x54) = *(undefined4 *)(lVar11 + -0x54);
            uVar7 = *(undefined8 *)(lVar11 + -0x48);
            *(undefined8 *)(lVar10 + -0x50) = *(undefined8 *)(lVar11 + -0x50);
            *(undefined8 *)(lVar10 + -0x48) = uVar7;
            *(undefined4 *)(lVar10 + -0xb8) = *(undefined4 *)(lVar11 + -0xb8);
            *(undefined8 *)(lVar10 + -0xb0) = *(undefined8 *)(lVar11 + -0xb0);
            *(undefined4 *)(lVar10 + -0xa8) = *(undefined4 *)(lVar11 + -0xa8);
            *(undefined4 *)(lVar10 + -0xa4) = *(undefined4 *)(lVar11 + -0xa4);
            *(undefined4 *)(lVar10 + -0xa0) = *(undefined4 *)(lVar11 + -0xa0);
            *(undefined4 *)(lVar10 + -0x98) = *(undefined4 *)(lVar11 + -0x98);
            *(undefined4 *)(lVar10 + -0x94) = *(undefined4 *)(lVar11 + -0x94);
            uVar7 = *(undefined8 *)(lVar11 + -0x88);
            *(undefined8 *)(lVar10 + -0x90) = *(undefined8 *)(lVar11 + -0x90);
            *(undefined8 *)(lVar10 + -0x88) = uVar7;
            *(undefined4 *)(lVar10 + -0xf8) = *(undefined4 *)(lVar11 + -0xf8);
            *(undefined8 *)(lVar10 + -0xf0) = *(undefined8 *)(lVar11 + -0xf0);
            *(undefined4 *)(lVar10 + -0xe8) = *(undefined4 *)(lVar11 + -0xe8);
            *(undefined4 *)(lVar10 + -0xe4) = *(undefined4 *)(lVar11 + -0xe4);
            *(undefined4 *)(lVar10 + -0xe0) = *(undefined4 *)(lVar11 + -0xe0);
            *(undefined4 *)(lVar10 + -0xd8) = *(undefined4 *)(lVar11 + -0xd8);
            *(undefined4 *)(lVar10 + -0xd4) = *(undefined4 *)(lVar11 + -0xd4);
            puVar12 = (undefined8 *)(lVar11 + -0xd0);
            uVar7 = *(undefined8 *)(lVar11 + -200);
            lVar11 = lVar11 + -0x100;
            *(undefined8 *)(lVar10 + -0xd0) = *puVar12;
            *(undefined8 *)(lVar10 + -200) = uVar7;
            lVar10 = lVar10 + -0x100;
            lVar16 = lVar16 + -1;
          } while (lVar16 != 0);
        }
        if (uVar15 != 0) {
          puVar12 = (undefined8 *)(lVar11 + 0x10);
          puVar13 = (undefined8 *)(lVar10 + 0x10);
          do {
            *(undefined4 *)(puVar13 + -9) = *(undefined4 *)(puVar12 + -9);
            puVar13[-8] = puVar12[-8];
            *(undefined4 *)(puVar13 + -7) = *(undefined4 *)(puVar12 + -7);
            *(undefined4 *)((longlong)puVar13 + -0x34) = *(undefined4 *)((longlong)puVar12 + -0x34);
            *(undefined4 *)(puVar13 + -6) = *(undefined4 *)(puVar12 + -6);
            *(undefined4 *)(puVar13 + -5) = *(undefined4 *)(puVar12 + -5);
            *(undefined4 *)((longlong)puVar13 + -0x24) = *(undefined4 *)((longlong)puVar12 + -0x24);
            uVar7 = puVar12[-3];
            puVar13[-4] = puVar12[-4];
            puVar13[-3] = uVar7;
            uVar15 = uVar15 - 1;
            puVar12 = puVar12 + -8;
            puVar13 = puVar13 + -8;
          } while (uVar15 != 0);
        }
      }
      lVar11 = *param_1;
      lVar17 = lVar17 * 0x40;
      *(undefined4 *)(lVar17 + 8 + lVar11) = *(undefined4 *)(param_3 + 8);
      *(undefined8 *)(lVar17 + 0x10 + lVar11) = *(undefined8 *)(param_3 + 0x10);
      *(undefined4 *)(lVar17 + 0x18 + lVar11) = *(undefined4 *)(param_3 + 0x18);
      *(undefined4 *)(lVar17 + 0x1c + lVar11) = *(undefined4 *)(param_3 + 0x1c);
      *(undefined4 *)(lVar17 + 0x20 + lVar11) = *(undefined4 *)(param_3 + 0x20);
      *(undefined4 *)(lVar17 + 0x28 + lVar11) = *(undefined4 *)(param_3 + 0x28);
      *(undefined4 *)(lVar17 + 0x2c + lVar11) = *(undefined4 *)(param_3 + 0x2c);
      uVar7 = *(undefined8 *)(param_3 + 0x38);
      puVar12 = (undefined8 *)(lVar17 + 0x30 + lVar11);
      *puVar12 = *(undefined8 *)(param_3 + 0x30);
      puVar12[1] = uVar7;
    }
    else {
      *(undefined ***)(lVar10 + lVar11) = &PTR_FUN_143110100;
      *(undefined4 *)(lVar10 + 8 + lVar11) = *(undefined4 *)(param_3 + 8);
      *(undefined8 *)(lVar10 + 0x10 + lVar11) = *(undefined8 *)(param_3 + 0x10);
      *(undefined4 *)(lVar10 + 0x18 + lVar11) = *(undefined4 *)(param_3 + 0x18);
      *(undefined4 *)(lVar10 + 0x1c + lVar11) = *(undefined4 *)(param_3 + 0x1c);
      *(undefined4 *)(lVar10 + 0x20 + lVar11) = *(undefined4 *)(param_3 + 0x20);
      *(undefined ***)(lVar10 + lVar11) = &PTR_FUN_143110130;
      *(undefined4 *)(lVar10 + 0x28 + lVar11) = *(undefined4 *)(param_3 + 0x28);
      *(undefined4 *)(lVar10 + 0x2c + lVar11) = *(undefined4 *)(param_3 + 0x2c);
      uVar7 = *(undefined8 *)(param_3 + 0x38);
      puVar12 = (undefined8 *)(lVar10 + 0x30 + lVar11);
      *puVar12 = *(undefined8 *)(param_3 + 0x30);
      puVar12[1] = uVar7;
    }
  }
  *(int *)(param_1 + 1) = (int)param_1[1] + 1;
  return 1;
}

