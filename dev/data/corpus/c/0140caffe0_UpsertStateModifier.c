
// Upserts one 0x38-byte state-modifier record in the mover body's inline vector at +0x870 (count
// +0x878, capacity +0x87c). Replaces a record with the same kind/key/end, otherwise inserts in
// sorted order. Called by AddStateModifier (0x140cb4d10) and the statescript temporary-modifier
// builders.

undefined4 UpsertStateModifier(longlong *param_1,longlong param_2)

{
  undefined4 *puVar1;
  undefined4 uVar2;
  int iVar3;
  int iVar4;
  uint uVar5;
  longlong lVar6;
  undefined8 *puVar7;
  longlong lVar8;
  longlong lVar9;
  undefined8 *puVar10;
  longlong lVar11;
  uint uVar12;
  int iVar13;
  ulonglong uVar14;
  int in_stack_00000008;
  
  *(undefined4 *)(param_2 + 0x20) = 0xffffffff;
  iVar13 = (int)param_1[1] + -1;
  if (-1 < iVar13) {
    lVar11 = (longlong)iVar13;
    lVar8 = lVar11 * 0x38 + *param_1;
    do {
      if ((*(int *)(lVar8 + 8) == *(int *)(param_2 + 8)) &&
         (*(longlong *)(lVar8 + 0x10) == *(longlong *)(param_2 + 0x10))) {
        if (*(int *)(lVar8 + 0x1c) == *(int *)(param_2 + 0x1c)) {
          *(int *)(lVar8 + 8) = *(int *)(param_2 + 8);
          *(undefined8 *)(lVar8 + 0x10) = *(undefined8 *)(param_2 + 0x10);
          *(undefined4 *)(lVar8 + 0x18) = *(undefined4 *)(param_2 + 0x18);
          *(undefined4 *)(lVar8 + 0x1c) = *(undefined4 *)(param_2 + 0x1c);
          *(undefined4 *)(lVar8 + 0x20) = *(undefined4 *)(param_2 + 0x20);
          *(undefined4 *)(lVar8 + 0x28) = *(undefined4 *)(param_2 + 0x28);
          *(undefined4 *)(lVar8 + 0x2c) = *(undefined4 *)(param_2 + 0x2c);
          *(undefined4 *)(lVar8 + 0x30) = *(undefined4 *)(param_2 + 0x30);
          uVar2 = *(undefined4 *)(param_2 + 0x34);
          *(undefined4 *)(lVar8 + 0x34) = uVar2;
          return uVar2;
        }
        RemoveStateModifierRange(param_1,iVar13,1);
        break;
      }
      iVar13 = iVar13 + -1;
      lVar8 = lVar8 + -0x38;
      lVar11 = lVar11 + -1;
    } while (-1 < lVar11);
  }
  if ((int)param_1[1] == 0) {
    in_stack_00000008 = 0;
  }
  else {
    FindStateModifierSlot
              (&stack0x00000008,*param_1,(longlong)(int)param_1[1] * 0x38 + *param_1,param_2,
               &stack0x00000008);
  }
  lVar8 = (longlong)in_stack_00000008;
  iVar3 = *(int *)((longlong)param_1 + 0xc) * 2;
  iVar13 = (int)param_1[1];
  iVar4 = iVar3 >> 1;
  uVar12 = iVar13 + 1;
  if (iVar4 < (int)uVar12) {
    uVar5 = uVar12;
    if ((iVar4 != 0) && (uVar5 = iVar4 + (iVar3 >> 2), (int)uVar5 < (int)uVar12)) {
      uVar5 = uVar12;
    }
    lVar11 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar5 * 0x38,1);
    uVar12 = 0;
    if (lVar11 == 0) {
      lVar11 = *param_1;
      uVar12 = *(uint *)((longlong)param_1 + 0xc) >> 0x1f;
      uVar5 = (int)(*(uint *)((longlong)param_1 + 0xc) * 2) >> 1;
      if (lVar11 == 0) {
        return 0;
      }
    }
    lVar11 = func_0x000140cb0520(lVar11,*param_1,lVar8);
    lVar8 = lVar8 * 0x38;
    *(undefined ***)(lVar8 + lVar11) = &PTR_FUN_143110100;
    *(undefined4 *)(lVar8 + 8 + lVar11) = *(undefined4 *)(param_2 + 8);
    *(undefined8 *)(lVar8 + 0x10 + lVar11) = *(undefined8 *)(param_2 + 0x10);
    *(undefined4 *)(lVar8 + 0x18 + lVar11) = *(undefined4 *)(param_2 + 0x18);
    *(undefined4 *)(lVar8 + 0x1c + lVar11) = *(undefined4 *)(param_2 + 0x1c);
    *(undefined4 *)(lVar8 + 0x20 + lVar11) = *(undefined4 *)(param_2 + 0x20);
    *(undefined ***)(lVar8 + lVar11) = &PTR_ConstructStateModifierRecord_143110120;
    *(undefined4 *)(lVar8 + 0x28 + lVar11) = *(undefined4 *)(param_2 + 0x28);
    *(undefined4 *)(lVar8 + 0x2c + lVar11) = *(undefined4 *)(param_2 + 0x2c);
    *(undefined4 *)(lVar8 + 0x30 + lVar11) = *(undefined4 *)(param_2 + 0x30);
    *(undefined4 *)(lVar8 + 0x34 + lVar11) = *(undefined4 *)(param_2 + 0x34);
    func_0x000140cb0520(lVar8 + 0x38 + lVar11,*param_1 + lVar8,
                        (longlong)((int)param_1[1] - in_stack_00000008));
    puVar7 = (undefined8 *)*param_1;
    puVar10 = puVar7 + (longlong)(int)param_1[1] * 7;
    for (; puVar7 != puVar10; puVar7 = puVar7 + 7) {
      (**(code **)*puVar7)(puVar7,0);
    }
    if (-1 < *(int *)((longlong)param_1 + 0xc)) {
      func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
    }
    *param_1 = lVar11;
    *(uint *)((longlong)param_1 + 0xc) = uVar12 << 0x1f | uVar5 & 0x7fffffff;
  }
  else {
    lVar11 = *param_1;
    lVar6 = (longlong)iVar13 * 0x38;
    if (in_stack_00000008 < iVar13) {
      *(undefined4 *)(lVar6 + 8 + lVar11) = *(undefined4 *)(lVar6 + -0x30 + lVar11);
      *(undefined8 *)(lVar6 + 0x10 + lVar11) = *(undefined8 *)(lVar6 + -0x28 + lVar11);
      *(undefined4 *)(lVar6 + 0x18 + lVar11) = *(undefined4 *)(lVar6 + -0x20 + lVar11);
      *(undefined4 *)(lVar6 + 0x1c + lVar11) = *(undefined4 *)(lVar6 + -0x1c + lVar11);
      *(undefined4 *)(lVar6 + 0x20 + lVar11) = *(undefined4 *)(lVar6 + -0x18 + lVar11);
      *(undefined ***)(lVar6 + lVar11) = &PTR_ConstructStateModifierRecord_143110120;
      *(undefined4 *)(lVar6 + 0x28 + lVar11) = *(undefined4 *)(lVar6 + -0x10 + lVar11);
      *(undefined4 *)(lVar6 + 0x2c + lVar11) = *(undefined4 *)(lVar6 + -0xc + lVar11);
      *(undefined4 *)(lVar6 + 0x30 + lVar11) = *(undefined4 *)(lVar6 + -8 + lVar11);
      *(undefined4 *)(lVar6 + 0x34 + lVar11) = *(undefined4 *)(lVar6 + -4 + lVar11);
      iVar13 = (int)param_1[1];
      lVar6 = (longlong)iVar13 * 0x38 + *param_1;
      uVar14 = (ulonglong)((iVar13 - in_stack_00000008) + -1);
      lVar11 = (uVar14 + lVar8) * 0x38 + *param_1;
      if (lVar6 != lVar11) {
        if (3 < uVar14) {
          lVar9 = (uVar14 - 4 >> 2) + 1;
          uVar14 = uVar14 + lVar9 * -4;
          do {
            *(undefined4 *)(lVar6 + -0x30) = *(undefined4 *)(lVar11 + -0x30);
            *(undefined8 *)(lVar6 + -0x28) = *(undefined8 *)(lVar11 + -0x28);
            *(undefined4 *)(lVar6 + -0x20) = *(undefined4 *)(lVar11 + -0x20);
            *(undefined4 *)(lVar6 + -0x1c) = *(undefined4 *)(lVar11 + -0x1c);
            *(undefined4 *)(lVar6 + -0x18) = *(undefined4 *)(lVar11 + -0x18);
            *(undefined4 *)(lVar6 + -0x10) = *(undefined4 *)(lVar11 + -0x10);
            *(undefined4 *)(lVar6 + -0xc) = *(undefined4 *)(lVar11 + -0xc);
            *(undefined4 *)(lVar6 + -8) = *(undefined4 *)(lVar11 + -8);
            *(undefined4 *)(lVar6 + -4) = *(undefined4 *)(lVar11 + -4);
            *(undefined4 *)(lVar6 + -0x68) = *(undefined4 *)(lVar11 + -0x68);
            *(undefined8 *)(lVar6 + -0x60) = *(undefined8 *)(lVar11 + -0x60);
            *(undefined4 *)(lVar6 + -0x58) = *(undefined4 *)(lVar11 + -0x58);
            *(undefined4 *)(lVar6 + -0x54) = *(undefined4 *)(lVar11 + -0x54);
            *(undefined4 *)(lVar6 + -0x50) = *(undefined4 *)(lVar11 + -0x50);
            *(undefined4 *)(lVar6 + -0x48) = *(undefined4 *)(lVar11 + -0x48);
            *(undefined4 *)(lVar6 + -0x44) = *(undefined4 *)(lVar11 + -0x44);
            *(undefined4 *)(lVar6 + -0x40) = *(undefined4 *)(lVar11 + -0x40);
            *(undefined4 *)(lVar6 + -0x3c) = *(undefined4 *)(lVar11 + -0x3c);
            *(undefined4 *)(lVar6 + -0xa0) = *(undefined4 *)(lVar11 + -0xa0);
            *(undefined8 *)(lVar6 + -0x98) = *(undefined8 *)(lVar11 + -0x98);
            *(undefined4 *)(lVar6 + -0x90) = *(undefined4 *)(lVar11 + -0x90);
            *(undefined4 *)(lVar6 + -0x8c) = *(undefined4 *)(lVar11 + -0x8c);
            *(undefined4 *)(lVar6 + -0x88) = *(undefined4 *)(lVar11 + -0x88);
            *(undefined4 *)(lVar6 + -0x80) = *(undefined4 *)(lVar11 + -0x80);
            *(undefined4 *)(lVar6 + -0x7c) = *(undefined4 *)(lVar11 + -0x7c);
            *(undefined4 *)(lVar6 + -0x78) = *(undefined4 *)(lVar11 + -0x78);
            *(undefined4 *)(lVar6 + -0x74) = *(undefined4 *)(lVar11 + -0x74);
            *(undefined4 *)(lVar6 + -0xd8) = *(undefined4 *)(lVar11 + -0xd8);
            *(undefined8 *)(lVar6 + -0xd0) = *(undefined8 *)(lVar11 + -0xd0);
            *(undefined4 *)(lVar6 + -200) = *(undefined4 *)(lVar11 + -200);
            *(undefined4 *)(lVar6 + -0xc4) = *(undefined4 *)(lVar11 + -0xc4);
            *(undefined4 *)(lVar6 + -0xc0) = *(undefined4 *)(lVar11 + -0xc0);
            *(undefined4 *)(lVar6 + -0xb8) = *(undefined4 *)(lVar11 + -0xb8);
            *(undefined4 *)(lVar6 + -0xb4) = *(undefined4 *)(lVar11 + -0xb4);
            *(undefined4 *)(lVar6 + -0xb0) = *(undefined4 *)(lVar11 + -0xb0);
            puVar1 = (undefined4 *)(lVar11 + -0xac);
            lVar11 = lVar11 + -0xe0;
            *(undefined4 *)(lVar6 + -0xac) = *puVar1;
            lVar6 = lVar6 + -0xe0;
            lVar9 = lVar9 + -1;
          } while (lVar9 != 0);
        }
        if (uVar14 != 0) {
          puVar7 = (undefined8 *)(lVar11 + 0x10);
          puVar10 = (undefined8 *)(lVar6 + 0x10);
          do {
            *(undefined4 *)(puVar10 + -8) = *(undefined4 *)(puVar7 + -8);
            puVar10[-7] = puVar7[-7];
            *(undefined4 *)(puVar10 + -6) = *(undefined4 *)(puVar7 + -6);
            *(undefined4 *)((longlong)puVar10 + -0x2c) = *(undefined4 *)((longlong)puVar7 + -0x2c);
            *(undefined4 *)(puVar10 + -5) = *(undefined4 *)(puVar7 + -5);
            *(undefined4 *)(puVar10 + -4) = *(undefined4 *)(puVar7 + -4);
            *(undefined4 *)((longlong)puVar10 + -0x1c) = *(undefined4 *)((longlong)puVar7 + -0x1c);
            *(undefined4 *)(puVar10 + -3) = *(undefined4 *)(puVar7 + -3);
            *(undefined4 *)((longlong)puVar10 + -0x14) = *(undefined4 *)((longlong)puVar7 + -0x14);
            uVar14 = uVar14 - 1;
            puVar7 = puVar7 + -7;
            puVar10 = puVar10 + -7;
          } while (uVar14 != 0);
        }
      }
      lVar11 = *param_1;
      lVar8 = lVar8 * 0x38;
      *(undefined4 *)(lVar8 + 8 + lVar11) = *(undefined4 *)(param_2 + 8);
      *(undefined8 *)(lVar8 + 0x10 + lVar11) = *(undefined8 *)(param_2 + 0x10);
      *(undefined4 *)(lVar8 + 0x18 + lVar11) = *(undefined4 *)(param_2 + 0x18);
      *(undefined4 *)(lVar8 + 0x1c + lVar11) = *(undefined4 *)(param_2 + 0x1c);
      *(undefined4 *)(lVar8 + 0x20 + lVar11) = *(undefined4 *)(param_2 + 0x20);
      *(undefined4 *)(lVar8 + 0x28 + lVar11) = *(undefined4 *)(param_2 + 0x28);
      *(undefined4 *)(lVar8 + 0x2c + lVar11) = *(undefined4 *)(param_2 + 0x2c);
      *(undefined4 *)(lVar8 + 0x30 + lVar11) = *(undefined4 *)(param_2 + 0x30);
      *(undefined4 *)(lVar8 + 0x34 + lVar11) = *(undefined4 *)(param_2 + 0x34);
    }
    else {
      *(undefined ***)(lVar6 + lVar11) = &PTR_FUN_143110100;
      *(undefined4 *)(lVar6 + 8 + lVar11) = *(undefined4 *)(param_2 + 8);
      *(undefined8 *)(lVar6 + 0x10 + lVar11) = *(undefined8 *)(param_2 + 0x10);
      *(undefined4 *)(lVar6 + 0x18 + lVar11) = *(undefined4 *)(param_2 + 0x18);
      *(undefined4 *)(lVar6 + 0x1c + lVar11) = *(undefined4 *)(param_2 + 0x1c);
      *(undefined4 *)(lVar6 + 0x20 + lVar11) = *(undefined4 *)(param_2 + 0x20);
      *(undefined ***)(lVar6 + lVar11) = &PTR_ConstructStateModifierRecord_143110120;
      *(undefined4 *)(lVar6 + 0x28 + lVar11) = *(undefined4 *)(param_2 + 0x28);
      *(undefined4 *)(lVar6 + 0x2c + lVar11) = *(undefined4 *)(param_2 + 0x2c);
      *(undefined4 *)(lVar6 + 0x30 + lVar11) = *(undefined4 *)(param_2 + 0x30);
      *(undefined4 *)(lVar6 + 0x34 + lVar11) = *(undefined4 *)(param_2 + 0x34);
    }
  }
  *(int *)(param_1 + 1) = (int)param_1[1] + 1;
  return 1;
}

