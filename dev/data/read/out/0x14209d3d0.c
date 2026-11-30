// FUN_14209d3d0 undefined FUN_14209d3d0(void)
// size 16
// callers: []
// callees: []


void FUN_14209d3d0(longlong param_1,longlong param_2,int param_3)

{
  uint uVar1;
  int iVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined8 *puVar6;
  undefined8 *puVar7;
  undefined1 uVar8;
  undefined1 uVar9;
  longlong lVar10;
  undefined8 uVar11;
  undefined8 *puVar12;
  undefined8 uVar13;
  longlong *plVar14;
  int iVar15;
  uint uVar16;
  ulonglong uVar17;
  uint *puVar18;
  undefined8 *puVar19;
  uint uVar20;
  uint uVar21;
  undefined8 *puVar22;
  longlong lVar23;
  uint uStack_38;
  uint uStack_34;
  undefined4 uStack_30;
  
  if (0 < param_3) {
    puVar22 = (undefined8 *)(param_2 + 0xf8);
    lVar23 = (longlong)param_3;
    do {
      uVar1 = *(uint *)(param_1 + 0x18);
      iVar2 = *(int *)(param_1 + 0x1c) * 2;
      iVar15 = iVar2 >> 1;
      uVar20 = uVar1 + 1;
      if (iVar15 < (int)uVar20) {
        uVar16 = uVar20;
        if ((iVar15 != 0) && (uVar16 = iVar15 + (iVar2 >> 2), (int)uVar16 < (int)uVar20)) {
          uVar16 = uVar20;
        }
        lVar10 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar16 * 0x110,1);
        if (lVar10 != 0) {
          uVar20 = 0;
LAB_14209d489:
          uVar21 = *(uint *)(param_1 + 0x18);
          if ((int)uVar16 < (int)*(uint *)(param_1 + 0x18)) {
            uVar21 = uVar16;
          }
          uVar11 = FUN_142efe2b0(lVar10,*(undefined8 *)(param_1 + 0x10),
                                 (longlong)(int)uVar21 * 0x110);
          if (-1 < *(int *)(param_1 + 0x1c)) {
            func_0x000140578190(&PTR_PTR_143a01d18,*(undefined8 *)(param_1 + 0x10));
          }
          *(undefined8 *)(param_1 + 0x10) = uVar11;
          *(uint *)(param_1 + 0x1c) = uVar20 << 0x1f | uVar16 & 0x7fffffff;
          *(uint *)(param_1 + 0x18) = uVar21;
          goto LAB_14209d4da;
        }
        lVar10 = *(longlong *)(param_1 + 0x10);
        uVar20 = *(uint *)(param_1 + 0x1c) >> 0x1f;
        uVar16 = (int)(*(uint *)(param_1 + 0x1c) * 2) >> 1;
        if (lVar10 != 0) goto LAB_14209d489;
      }
      else {
LAB_14209d4da:
        lVar10 = 2;
        puVar6 = puVar22 + -0x1f;
        puVar7 = (undefined8 *)
                 ((longlong)*(int *)(param_1 + 0x18) * 0x110 + *(longlong *)(param_1 + 0x10));
        do {
          puVar19 = puVar7;
          puVar12 = puVar6;
          uVar11 = puVar12[1];
          *puVar19 = *puVar12;
          puVar19[1] = uVar11;
          uVar11 = puVar12[3];
          puVar19[2] = puVar12[2];
          puVar19[3] = uVar11;
          uVar11 = puVar12[5];
          puVar19[4] = puVar12[4];
          puVar19[5] = uVar11;
          uVar11 = puVar12[7];
          puVar19[6] = puVar12[6];
          puVar19[7] = uVar11;
          uVar11 = puVar12[9];
          puVar19[8] = puVar12[8];
          puVar19[9] = uVar11;
          uVar11 = puVar12[0xb];
          puVar19[10] = puVar12[10];
          puVar19[0xb] = uVar11;
          uVar11 = puVar12[0xd];
          puVar19[0xc] = puVar12[0xc];
          puVar19[0xd] = uVar11;
          uVar11 = puVar12[0xf];
          puVar19[0xe] = puVar12[0xe];
          puVar19[0xf] = uVar11;
          lVar10 = lVar10 + -1;
          puVar6 = puVar12 + 0x10;
          puVar7 = puVar19 + 0x10;
        } while (lVar10 != 0);
        uVar3 = *(undefined4 *)((longlong)puVar12 + 0x84);
        uVar4 = *(undefined4 *)(puVar12 + 0x11);
        uVar5 = *(undefined4 *)((longlong)puVar12 + 0x8c);
        *(undefined4 *)(puVar19 + 0x10) = *(undefined4 *)(puVar12 + 0x10);
        *(undefined4 *)((longlong)puVar19 + 0x84) = uVar3;
        *(undefined4 *)(puVar19 + 0x11) = uVar4;
        *(undefined4 *)((longlong)puVar19 + 0x8c) = uVar5;
        *(int *)(param_1 + 0x18) = *(int *)(param_1 + 0x18) + 1;
      }
      uVar11 = func_0x000142cba2a0(puVar22[-1]);
      uVar13 = func_0x000142cba2a0(*puVar22);
      plVar14 = (longlong *)func_0x000142cb49a0(uVar11);
      lVar10 = *plVar14;
      plVar14 = (longlong *)func_0x000142cb49a0(uVar13);
      if (lVar10 == 0) {
        puVar18 = (uint *)&DAT_1441880e8;
      }
      else {
        uVar17 = *(longlong *)(lVar10 + 8) + 0x1e2421a4798a328;
        uVar17 = (uVar17 >> 0x22 | uVar17 * 0x40000000) ^ 0xe1379e3cb308170d;
        puVar18 = (uint *)((uVar17 >> 0x2b | uVar17 << 0x15) + 0x138);
      }
      uStack_34 = *puVar18;
      if (*plVar14 == 0) {
        puVar18 = (uint *)&DAT_1441880e8;
      }
      else {
        uVar17 = *(longlong *)(*plVar14 + 8) + 0x1e2421a4798a328;
        uVar17 = (uVar17 >> 0x22 | uVar17 * 0x40000000) ^ 0xe1379e3cb308170d;
        puVar18 = (uint *)((uVar17 >> 0x2b | uVar17 << 0x15) + 0x138);
      }
      uVar20 = *puVar18;
      if (uStack_34 < uVar20) {
        uVar8 = func_0x000142cb4920(uVar11);
        uVar9 = func_0x000142cb4920(uVar13);
        uStack_30._0_2_ = CONCAT11(uVar9,uVar8);
        uStack_38 = uStack_34;
        uStack_34 = uVar20;
      }
      else {
        uVar8 = func_0x000142cb4920(uVar13);
        uVar9 = func_0x000142cb4920(uVar11);
        uStack_30._0_2_ = CONCAT11(uVar9,uVar8);
        func_0x000142cc3820((longlong)(int)uVar1 * 0x110 + *(longlong *)(param_1 + 0x10));
        uStack_38 = uVar20;
      }
      iVar2 = *(int *)(param_1 + 0x2c) * 2;
      iVar15 = iVar2 >> 1;
      uVar20 = *(int *)(param_1 + 0x28) + 1;
      if (iVar15 < (int)uVar20) {
        uVar16 = uVar20;
        if ((iVar15 != 0) && (uVar16 = iVar15 + (iVar2 >> 2), (int)uVar16 < (int)uVar20)) {
          uVar16 = uVar20;
        }
        lVar10 = func_0x000141c23490(&PTR_PTR_143a01d18,uVar16 << 4,1);
        if (lVar10 != 0) {
          uVar20 = 0;
LAB_14209d695:
          uVar21 = *(uint *)(param_1 + 0x28);
          if ((int)uVar16 < (int)*(uint *)(param_1 + 0x28)) {
            uVar21 = uVar16;
          }
          uVar11 = FUN_142efe2b0(lVar10,*(undefined8 *)(param_1 + 0x20),(longlong)(int)uVar21 << 4);
          if (-1 < *(int *)(param_1 + 0x2c)) {
            func_0x000140578190(&PTR_PTR_143a01d18,*(undefined8 *)(param_1 + 0x20));
          }
          *(undefined8 *)(param_1 + 0x20) = uVar11;
          *(uint *)(param_1 + 0x2c) = uVar20 << 0x1f | uVar16 & 0x7fffffff;
          *(uint *)(param_1 + 0x28) = uVar21;
          goto LAB_14209d6dc;
        }
        lVar10 = *(longlong *)(param_1 + 0x20);
        uVar20 = *(uint *)(param_1 + 0x2c) >> 0x1f;
        uVar16 = (int)(*(uint *)(param_1 + 0x2c) * 2) >> 1;
        if (lVar10 != 0) goto LAB_14209d695;
      }
      else {
LAB_14209d6dc:
        puVar18 = (uint *)(*(longlong *)(param_1 + 0x20) + (longlong)*(int *)(param_1 + 0x28) * 0x10
                          );
        *puVar18 = uStack_38;
        puVar18[1] = uStack_34;
        puVar18[2] = uStack_30;
        puVar18[3] = uVar1;
        *(int *)(param_1 + 0x28) = *(int *)(param_1 + 0x28) + 1;
      }
      puVar22 = puVar22 + 0x22;
      lVar23 = lVar23 + -1;
    } while (lVar23 != 0);
  }
  return;
}

