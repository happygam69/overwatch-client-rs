
// Grows and inserts one 0x38-byte state-modifier record at an index in the mover body's inline
// vector (+0x870/+0x878/+0x87c).

undefined8 InsertStateModifierAt(longlong *param_1,int param_2,longlong param_3)

{
  undefined4 *puVar1;
  int iVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  longlong lVar6;
  longlong lVar7;
  undefined8 *puVar8;
  longlong lVar9;
  undefined8 *puVar10;
  uint uVar11;
  ulonglong uVar12;
  longlong lVar13;
  
  lVar13 = (longlong)param_2;
  iVar3 = *(int *)((longlong)param_1 + 0xc) * 2;
  iVar2 = (int)param_1[1];
  iVar4 = iVar3 >> 1;
  uVar11 = iVar2 + 1;
  if (iVar4 < (int)uVar11) {
    uVar5 = uVar11;
    if ((iVar4 != 0) && (uVar5 = iVar4 + (iVar3 >> 2), (int)uVar5 < (int)uVar11)) {
      uVar5 = uVar11;
    }
    lVar7 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar5 * 0x38,1);
    uVar11 = 0;
    if (lVar7 == 0) {
      lVar7 = *param_1;
      uVar11 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
      uVar5 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
      if (lVar7 == 0) {
        return 0;
      }
    }
    lVar7 = func_0x000140cb0520(lVar7,*param_1,lVar13);
    lVar13 = lVar13 * 0x38;
    *(undefined ***)(lVar13 + lVar7) = &PTR_FUN_143110100;
    *(undefined4 *)(lVar13 + 8 + lVar7) = *(undefined4 *)(param_3 + 8);
    *(undefined8 *)(lVar13 + 0x10 + lVar7) = *(undefined8 *)(param_3 + 0x10);
    *(undefined4 *)(lVar13 + 0x18 + lVar7) = *(undefined4 *)(param_3 + 0x18);
    *(undefined4 *)(lVar13 + 0x1c + lVar7) = *(undefined4 *)(param_3 + 0x1c);
    *(undefined4 *)(lVar13 + 0x20 + lVar7) = *(undefined4 *)(param_3 + 0x20);
    *(undefined ***)(lVar13 + lVar7) = &PTR_ConstructStateModifierRecord_143110120;
    *(undefined4 *)(lVar13 + 0x28 + lVar7) = *(undefined4 *)(param_3 + 0x28);
    *(undefined4 *)(lVar13 + 0x2c + lVar7) = *(undefined4 *)(param_3 + 0x2c);
    *(undefined4 *)(lVar13 + 0x30 + lVar7) = *(undefined4 *)(param_3 + 0x30);
    *(undefined4 *)(lVar13 + 0x34 + lVar7) = *(undefined4 *)(param_3 + 0x34);
    func_0x000140cb0520(lVar13 + 0x38 + lVar7,*param_1 + lVar13,
                        (longlong)((int)param_1[1] - param_2));
    puVar8 = (undefined8 *)*param_1;
    puVar10 = puVar8 + (longlong)(int)param_1[1] * 7;
    for (; puVar8 != puVar10; puVar8 = puVar8 + 7) {
      (**(code **)*puVar8)(puVar8,0);
    }
    if (-1 < *(int *)((longlong)param_1 + 0xc)) {
      func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
    }
    *param_1 = lVar7;
    *(uint *)((longlong)param_1 + 0xc) = uVar11 << 0x1f | uVar5 & 0x7fffffff;
  }
  else {
    lVar7 = *param_1;
    lVar6 = (longlong)iVar2 * 0x38;
    if (param_2 < iVar2) {
      *(undefined4 *)(lVar6 + 8 + lVar7) = *(undefined4 *)(lVar6 + -0x30 + lVar7);
      *(undefined8 *)(lVar6 + 0x10 + lVar7) = *(undefined8 *)(lVar6 + -0x28 + lVar7);
      *(undefined4 *)(lVar6 + 0x18 + lVar7) = *(undefined4 *)(lVar6 + -0x20 + lVar7);
      *(undefined4 *)(lVar6 + 0x1c + lVar7) = *(undefined4 *)(lVar6 + -0x1c + lVar7);
      *(undefined4 *)(lVar6 + 0x20 + lVar7) = *(undefined4 *)(lVar6 + -0x18 + lVar7);
      *(undefined ***)(lVar6 + lVar7) = &PTR_ConstructStateModifierRecord_143110120;
      *(undefined4 *)(lVar6 + 0x28 + lVar7) = *(undefined4 *)(lVar6 + -0x10 + lVar7);
      *(undefined4 *)(lVar6 + 0x2c + lVar7) = *(undefined4 *)(lVar6 + -0xc + lVar7);
      *(undefined4 *)(lVar6 + 0x30 + lVar7) = *(undefined4 *)(lVar6 + -8 + lVar7);
      *(undefined4 *)(lVar6 + 0x34 + lVar7) = *(undefined4 *)(lVar6 + -4 + lVar7);
      iVar2 = (int)param_1[1];
      lVar6 = (longlong)iVar2 * 0x38 + *param_1;
      uVar12 = (ulonglong)((iVar2 - param_2) + -1);
      lVar7 = (uVar12 + lVar13) * 0x38 + *param_1;
      if (lVar6 != lVar7) {
        if (3 < uVar12) {
          lVar9 = (uVar12 - 4 >> 2) + 1;
          uVar12 = uVar12 + lVar9 * -4;
          do {
            *(undefined4 *)(lVar6 + -0x30) = *(undefined4 *)(lVar7 + -0x30);
            *(undefined8 *)(lVar6 + -0x28) = *(undefined8 *)(lVar7 + -0x28);
            *(undefined4 *)(lVar6 + -0x20) = *(undefined4 *)(lVar7 + -0x20);
            *(undefined4 *)(lVar6 + -0x1c) = *(undefined4 *)(lVar7 + -0x1c);
            *(undefined4 *)(lVar6 + -0x18) = *(undefined4 *)(lVar7 + -0x18);
            *(undefined4 *)(lVar6 + -0x10) = *(undefined4 *)(lVar7 + -0x10);
            *(undefined4 *)(lVar6 + -0xc) = *(undefined4 *)(lVar7 + -0xc);
            *(undefined4 *)(lVar6 + -8) = *(undefined4 *)(lVar7 + -8);
            *(undefined4 *)(lVar6 + -4) = *(undefined4 *)(lVar7 + -4);
            *(undefined4 *)(lVar6 + -0x68) = *(undefined4 *)(lVar7 + -0x68);
            *(undefined8 *)(lVar6 + -0x60) = *(undefined8 *)(lVar7 + -0x60);
            *(undefined4 *)(lVar6 + -0x58) = *(undefined4 *)(lVar7 + -0x58);
            *(undefined4 *)(lVar6 + -0x54) = *(undefined4 *)(lVar7 + -0x54);
            *(undefined4 *)(lVar6 + -0x50) = *(undefined4 *)(lVar7 + -0x50);
            *(undefined4 *)(lVar6 + -0x48) = *(undefined4 *)(lVar7 + -0x48);
            *(undefined4 *)(lVar6 + -0x44) = *(undefined4 *)(lVar7 + -0x44);
            *(undefined4 *)(lVar6 + -0x40) = *(undefined4 *)(lVar7 + -0x40);
            *(undefined4 *)(lVar6 + -0x3c) = *(undefined4 *)(lVar7 + -0x3c);
            *(undefined4 *)(lVar6 + -0xa0) = *(undefined4 *)(lVar7 + -0xa0);
            *(undefined8 *)(lVar6 + -0x98) = *(undefined8 *)(lVar7 + -0x98);
            *(undefined4 *)(lVar6 + -0x90) = *(undefined4 *)(lVar7 + -0x90);
            *(undefined4 *)(lVar6 + -0x8c) = *(undefined4 *)(lVar7 + -0x8c);
            *(undefined4 *)(lVar6 + -0x88) = *(undefined4 *)(lVar7 + -0x88);
            *(undefined4 *)(lVar6 + -0x80) = *(undefined4 *)(lVar7 + -0x80);
            *(undefined4 *)(lVar6 + -0x7c) = *(undefined4 *)(lVar7 + -0x7c);
            *(undefined4 *)(lVar6 + -0x78) = *(undefined4 *)(lVar7 + -0x78);
            *(undefined4 *)(lVar6 + -0x74) = *(undefined4 *)(lVar7 + -0x74);
            *(undefined4 *)(lVar6 + -0xd8) = *(undefined4 *)(lVar7 + -0xd8);
            *(undefined8 *)(lVar6 + -0xd0) = *(undefined8 *)(lVar7 + -0xd0);
            *(undefined4 *)(lVar6 + -200) = *(undefined4 *)(lVar7 + -200);
            *(undefined4 *)(lVar6 + -0xc4) = *(undefined4 *)(lVar7 + -0xc4);
            *(undefined4 *)(lVar6 + -0xc0) = *(undefined4 *)(lVar7 + -0xc0);
            *(undefined4 *)(lVar6 + -0xb8) = *(undefined4 *)(lVar7 + -0xb8);
            *(undefined4 *)(lVar6 + -0xb4) = *(undefined4 *)(lVar7 + -0xb4);
            *(undefined4 *)(lVar6 + -0xb0) = *(undefined4 *)(lVar7 + -0xb0);
            puVar1 = (undefined4 *)(lVar7 + -0xac);
            lVar7 = lVar7 + -0xe0;
            *(undefined4 *)(lVar6 + -0xac) = *puVar1;
            lVar6 = lVar6 + -0xe0;
            lVar9 = lVar9 + -1;
          } while (lVar9 != 0);
        }
        if (uVar12 != 0) {
          puVar8 = (undefined8 *)(lVar7 + 0x10);
          puVar10 = (undefined8 *)(lVar6 + 0x10);
          do {
            *(undefined4 *)(puVar10 + -8) = *(undefined4 *)(puVar8 + -8);
            puVar10[-7] = puVar8[-7];
            *(undefined4 *)(puVar10 + -6) = *(undefined4 *)(puVar8 + -6);
            *(undefined4 *)((longlong)puVar10 + -0x2c) = *(undefined4 *)((longlong)puVar8 + -0x2c);
            *(undefined4 *)(puVar10 + -5) = *(undefined4 *)(puVar8 + -5);
            *(undefined4 *)(puVar10 + -4) = *(undefined4 *)(puVar8 + -4);
            *(undefined4 *)((longlong)puVar10 + -0x1c) = *(undefined4 *)((longlong)puVar8 + -0x1c);
            *(undefined4 *)(puVar10 + -3) = *(undefined4 *)(puVar8 + -3);
            *(undefined4 *)((longlong)puVar10 + -0x14) = *(undefined4 *)((longlong)puVar8 + -0x14);
            uVar12 = uVar12 - 1;
            puVar8 = puVar8 + -7;
            puVar10 = puVar10 + -7;
          } while (uVar12 != 0);
        }
      }
      lVar7 = *param_1;
      lVar13 = lVar13 * 0x38;
      *(undefined4 *)(lVar13 + 8 + lVar7) = *(undefined4 *)(param_3 + 8);
      *(undefined8 *)(lVar13 + 0x10 + lVar7) = *(undefined8 *)(param_3 + 0x10);
      *(undefined4 *)(lVar13 + 0x18 + lVar7) = *(undefined4 *)(param_3 + 0x18);
      *(undefined4 *)(lVar13 + 0x1c + lVar7) = *(undefined4 *)(param_3 + 0x1c);
      *(undefined4 *)(lVar13 + 0x20 + lVar7) = *(undefined4 *)(param_3 + 0x20);
      *(undefined4 *)(lVar13 + 0x28 + lVar7) = *(undefined4 *)(param_3 + 0x28);
      *(undefined4 *)(lVar13 + 0x2c + lVar7) = *(undefined4 *)(param_3 + 0x2c);
      *(undefined4 *)(lVar13 + 0x30 + lVar7) = *(undefined4 *)(param_3 + 0x30);
      *(undefined4 *)(lVar13 + 0x34 + lVar7) = *(undefined4 *)(param_3 + 0x34);
    }
    else {
      *(undefined ***)(lVar6 + lVar7) = &PTR_FUN_143110100;
      *(undefined4 *)(lVar6 + 8 + lVar7) = *(undefined4 *)(param_3 + 8);
      *(undefined8 *)(lVar6 + 0x10 + lVar7) = *(undefined8 *)(param_3 + 0x10);
      *(undefined4 *)(lVar6 + 0x18 + lVar7) = *(undefined4 *)(param_3 + 0x18);
      *(undefined4 *)(lVar6 + 0x1c + lVar7) = *(undefined4 *)(param_3 + 0x1c);
      *(undefined4 *)(lVar6 + 0x20 + lVar7) = *(undefined4 *)(param_3 + 0x20);
      *(undefined ***)(lVar6 + lVar7) = &PTR_ConstructStateModifierRecord_143110120;
      *(undefined4 *)(lVar6 + 0x28 + lVar7) = *(undefined4 *)(param_3 + 0x28);
      *(undefined4 *)(lVar6 + 0x2c + lVar7) = *(undefined4 *)(param_3 + 0x2c);
      *(undefined4 *)(lVar6 + 0x30 + lVar7) = *(undefined4 *)(param_3 + 0x30);
      *(undefined4 *)(lVar6 + 0x34 + lVar7) = *(undefined4 *)(param_3 + 0x34);
    }
  }
  *(int *)(param_1 + 1) = (int)param_1[1] + 1;
  return 1;
}

