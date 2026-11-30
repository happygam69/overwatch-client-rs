
undefined8 FUN_140caefa0(longlong *param_1,int param_2,longlong param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  undefined8 *puVar5;
  longlong lVar6;
  uint uVar7;
  longlong lVar8;
  longlong lVar9;
  undefined8 *puVar10;
  ulonglong uVar11;
  longlong lVar12;
  
  lVar12 = (longlong)param_2;
  iVar2 = *(int *)((longlong)param_1 + 0xc) * 2;
  iVar1 = (int)param_1[1];
  lVar8 = (longlong)iVar1;
  iVar3 = iVar2 >> 1;
  uVar7 = iVar1 + 1;
  if (iVar3 < (int)uVar7) {
    uVar4 = uVar7;
    if ((iVar3 != 0) && (uVar4 = iVar3 + (iVar2 >> 2), (int)uVar4 < (int)uVar7)) {
      uVar4 = uVar7;
    }
    lVar8 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar4 * 0x30,1);
    uVar7 = 0;
    if (lVar8 == 0) {
      lVar8 = *param_1;
      uVar7 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
      uVar4 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
      if (lVar8 == 0) {
        return 0;
      }
    }
    lVar8 = func_0x000140cb0300(lVar8,*param_1,lVar12);
    lVar12 = lVar12 * 0x30;
    *(undefined ***)(lVar12 + lVar8) = &PTR_FUN_143110100;
    *(undefined4 *)(lVar12 + 8 + lVar8) = *(undefined4 *)(param_3 + 8);
    *(undefined8 *)(lVar12 + 0x10 + lVar8) = *(undefined8 *)(param_3 + 0x10);
    *(undefined4 *)(lVar12 + 0x18 + lVar8) = *(undefined4 *)(param_3 + 0x18);
    *(undefined4 *)(lVar12 + 0x1c + lVar8) = *(undefined4 *)(param_3 + 0x1c);
    *(undefined4 *)(lVar12 + 0x20 + lVar8) = *(undefined4 *)(param_3 + 0x20);
    *(undefined ***)(lVar12 + lVar8) = &PTR_FUN_143110110;
    *(undefined8 *)(lVar12 + 0x28 + lVar8) = *(undefined8 *)(param_3 + 0x28);
    func_0x000140cb0300(lVar12 + 0x30 + lVar8,*param_1 + lVar12,
                        (longlong)((int)param_1[1] - param_2));
    puVar5 = (undefined8 *)*param_1;
    puVar10 = puVar5 + (longlong)(int)param_1[1] * 6;
    for (; puVar5 != puVar10; puVar5 = puVar5 + 6) {
      (**(code **)*puVar5)(puVar5,0);
    }
    if (-1 < *(int *)((longlong)param_1 + 0xc)) {
      func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
    }
    *param_1 = lVar8;
    *(uint *)((longlong)param_1 + 0xc) = uVar7 << 0x1f | uVar4 & 0x7fffffff;
  }
  else {
    lVar9 = *param_1;
    if (param_2 < iVar1) {
      *(undefined4 *)(lVar9 + 8 + lVar8 * 0x30) = *(undefined4 *)(lVar9 + -0x28 + lVar8 * 0x30);
      *(undefined8 *)(lVar9 + 0x10 + lVar8 * 0x30) = *(undefined8 *)(lVar9 + -0x20 + lVar8 * 0x30);
      *(undefined4 *)(lVar9 + 0x18 + lVar8 * 0x30) = *(undefined4 *)(lVar9 + -0x18 + lVar8 * 0x30);
      *(undefined4 *)(lVar9 + 0x1c + lVar8 * 0x30) = *(undefined4 *)(lVar9 + -0x14 + lVar8 * 0x30);
      *(undefined4 *)(lVar9 + 0x20 + lVar8 * 0x30) = *(undefined4 *)(lVar9 + -0x10 + lVar8 * 0x30);
      *(undefined ***)(lVar9 + lVar8 * 0x30) = &PTR_FUN_143110110;
      *(undefined8 *)(lVar9 + 0x28 + lVar8 * 0x30) = *(undefined8 *)(lVar9 + -8 + lVar8 * 0x30);
      iVar1 = (int)param_1[1];
      uVar11 = (ulonglong)((iVar1 - param_2) + -1);
      lVar8 = (longlong)iVar1 * 0x30 + *param_1;
      lVar9 = (uVar11 + lVar12) * 0x30 + *param_1;
      if (lVar8 != lVar9) {
        if (3 < uVar11) {
          lVar6 = (uVar11 - 4 >> 2) + 1;
          uVar11 = uVar11 + lVar6 * -4;
          do {
            *(undefined4 *)(lVar8 + -0x28) = *(undefined4 *)(lVar9 + -0x28);
            *(undefined8 *)(lVar8 + -0x20) = *(undefined8 *)(lVar9 + -0x20);
            *(undefined4 *)(lVar8 + -0x18) = *(undefined4 *)(lVar9 + -0x18);
            *(undefined4 *)(lVar8 + -0x14) = *(undefined4 *)(lVar9 + -0x14);
            *(undefined4 *)(lVar8 + -0x10) = *(undefined4 *)(lVar9 + -0x10);
            *(undefined8 *)(lVar8 + -8) = *(undefined8 *)(lVar9 + -8);
            *(undefined4 *)(lVar8 + -0x58) = *(undefined4 *)(lVar9 + -0x58);
            *(undefined8 *)(lVar8 + -0x50) = *(undefined8 *)(lVar9 + -0x50);
            *(undefined4 *)(lVar8 + -0x48) = *(undefined4 *)(lVar9 + -0x48);
            *(undefined4 *)(lVar8 + -0x44) = *(undefined4 *)(lVar9 + -0x44);
            *(undefined4 *)(lVar8 + -0x40) = *(undefined4 *)(lVar9 + -0x40);
            *(undefined8 *)(lVar8 + -0x38) = *(undefined8 *)(lVar9 + -0x38);
            *(undefined4 *)(lVar8 + -0x88) = *(undefined4 *)(lVar9 + -0x88);
            *(undefined8 *)(lVar8 + -0x80) = *(undefined8 *)(lVar9 + -0x80);
            *(undefined4 *)(lVar8 + -0x78) = *(undefined4 *)(lVar9 + -0x78);
            *(undefined4 *)(lVar8 + -0x74) = *(undefined4 *)(lVar9 + -0x74);
            *(undefined4 *)(lVar8 + -0x70) = *(undefined4 *)(lVar9 + -0x70);
            *(undefined8 *)(lVar8 + -0x68) = *(undefined8 *)(lVar9 + -0x68);
            *(undefined4 *)(lVar8 + -0xb8) = *(undefined4 *)(lVar9 + -0xb8);
            *(undefined8 *)(lVar8 + -0xb0) = *(undefined8 *)(lVar9 + -0xb0);
            *(undefined4 *)(lVar8 + -0xa8) = *(undefined4 *)(lVar9 + -0xa8);
            *(undefined4 *)(lVar8 + -0xa4) = *(undefined4 *)(lVar9 + -0xa4);
            *(undefined4 *)(lVar8 + -0xa0) = *(undefined4 *)(lVar9 + -0xa0);
            puVar5 = (undefined8 *)(lVar9 + -0x98);
            lVar9 = lVar9 + -0xc0;
            *(undefined8 *)(lVar8 + -0x98) = *puVar5;
            lVar8 = lVar8 + -0xc0;
            lVar6 = lVar6 + -1;
          } while (lVar6 != 0);
        }
        if (uVar11 != 0) {
          puVar5 = (undefined8 *)(lVar8 + 0x10);
          puVar10 = (undefined8 *)(lVar9 + 0x10);
          do {
            *(undefined4 *)(puVar5 + -7) = *(undefined4 *)(puVar10 + -7);
            puVar5[-6] = puVar10[-6];
            *(undefined4 *)(puVar5 + -5) = *(undefined4 *)(puVar10 + -5);
            *(undefined4 *)((longlong)puVar5 + -0x24) = *(undefined4 *)((longlong)puVar10 + -0x24);
            *(undefined4 *)(puVar5 + -4) = *(undefined4 *)(puVar10 + -4);
            puVar5[-3] = puVar10[-3];
            uVar11 = uVar11 - 1;
            puVar5 = puVar5 + -6;
            puVar10 = puVar10 + -6;
          } while (uVar11 != 0);
        }
      }
      lVar8 = *param_1;
      *(undefined4 *)(lVar8 + 8 + lVar12 * 0x30) = *(undefined4 *)(param_3 + 8);
      *(undefined8 *)(lVar8 + 0x10 + lVar12 * 0x30) = *(undefined8 *)(param_3 + 0x10);
      *(undefined4 *)(lVar8 + 0x18 + lVar12 * 0x30) = *(undefined4 *)(param_3 + 0x18);
      *(undefined4 *)(lVar8 + 0x1c + lVar12 * 0x30) = *(undefined4 *)(param_3 + 0x1c);
      *(undefined4 *)(lVar8 + 0x20 + lVar12 * 0x30) = *(undefined4 *)(param_3 + 0x20);
      *(undefined8 *)(lVar8 + 0x28 + lVar12 * 0x30) = *(undefined8 *)(param_3 + 0x28);
    }
    else {
      *(undefined ***)(lVar9 + lVar8 * 0x30) = &PTR_FUN_143110100;
      *(undefined4 *)(lVar9 + 8 + lVar8 * 0x30) = *(undefined4 *)(param_3 + 8);
      *(undefined8 *)(lVar9 + 0x10 + lVar8 * 0x30) = *(undefined8 *)(param_3 + 0x10);
      *(undefined4 *)(lVar9 + 0x18 + lVar8 * 0x30) = *(undefined4 *)(param_3 + 0x18);
      *(undefined4 *)(lVar9 + 0x1c + lVar8 * 0x30) = *(undefined4 *)(param_3 + 0x1c);
      *(undefined4 *)(lVar9 + 0x20 + lVar8 * 0x30) = *(undefined4 *)(param_3 + 0x20);
      *(undefined ***)(lVar9 + lVar8 * 0x30) = &PTR_FUN_143110110;
      *(undefined8 *)(lVar9 + 0x28 + lVar8 * 0x30) = *(undefined8 *)(param_3 + 0x28);
    }
  }
  *(int *)(param_1 + 1) = (int)param_1[1] + 1;
  return 1;
}

