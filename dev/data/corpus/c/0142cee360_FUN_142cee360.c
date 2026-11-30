
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

void FUN_142cee360(longlong *param_1)

{
  longlong lVar1;
  longlong lVar2;
  longlong lVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  longlong lVar6;
  undefined4 uVar7;
  int *piVar8;
  longlong *plVar9;
  longlong lVar10;
  longlong lVar11;
  longlong lVar12;
  longlong *plVar13;
  undefined4 *puVar14;
  int iVar15;
  longlong *plVar16;
  int *piVar17;
  longlong lVar18;
  int iVar19;
  int iVar20;
  int iVar21;
  int iVar22;
  longlong lVar23;
  undefined4 *puVar24;
  int iVar25;
  longlong lVar26;
  longlong lVar27;
  int local_res10;
  longlong local_68;
  
  lVar1 = *param_1;
  iVar19 = 0;
  iVar15 = 0;
  lVar23 = (longlong)(int)param_1[5];
  piVar17 = (int *)(param_1[2] + 4);
  lVar2 = param_1[1];
  lVar6 = param_1[4];
  iVar20 = *(int *)((longlong)param_1 + 0x24);
  lVar3 = param_1[3];
  local_res10 = 0;
  piVar8 = piVar17;
  lVar12 = lVar23;
  if (0 < lVar23) {
    do {
      if (piVar8[1] != -1) {
        if (*piVar8 == -1) {
          iVar19 = iVar19 + 1;
        }
        else {
          iVar15 = iVar15 + 1;
        }
      }
      lVar12 = lVar12 + -1;
      piVar8 = piVar8 + 3;
      local_res10 = iVar19;
    } while (lVar12 != 0);
  }
  iVar15 = iVar15 + local_res10;
  plVar9 = (longlong *)func_0x000142cadee0(iVar15 * 0x28,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  if (0 < lVar23) {
    plVar16 = plVar9 + (longlong)local_res10 * 5 + 4;
    plVar13 = plVar9 + 4;
    do {
      if (piVar17[1] != -1) {
        if (*piVar17 == -1) {
          *(int *)(plVar13 + -1) = piVar17[-1];
          *(undefined4 *)plVar13 = 0xffffffff;
          plVar13 = plVar13 + 5;
        }
        else {
          *(int *)(plVar16 + -1) = piVar17[-1];
          *(int *)plVar16 = *piVar17;
          plVar16 = plVar16 + 5;
        }
      }
      piVar17 = piVar17 + 3;
      lVar23 = lVar23 + -1;
    } while (lVar23 != 0);
  }
  lVar23 = func_0x000142cadee0((iVar20 + (int)lVar6) * 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  lVar12 = (longlong)(int)lVar6 * 4;
  lVar6 = lVar12 + lVar23;
  FUN_142efe950(lVar6,0xff,(longlong)iVar20 << 2);
  local_68 = (longlong)iVar15;
  plVar13 = plVar9;
  if (0 < local_68) {
    do {
      FUN_142efe950(lVar23,0xff,lVar12);
      iVar20 = (int)plVar13[3];
      iVar19 = 0;
      iVar21 = 0;
      iVar22 = iVar20;
      do {
        piVar8 = (int *)(lVar2 + (longlong)iVar20 * 0x24);
        *(int *)(lVar6 + (longlong)iVar20 * 4) = iVar21;
        iVar21 = iVar21 + 1;
        lVar10 = (longlong)*piVar8;
        if (*(int *)(lVar23 + lVar10 * 4) == -1) {
          *(int *)(lVar23 + lVar10 * 4) = iVar19;
          iVar19 = iVar19 + 1;
        }
        iVar20 = piVar8[2];
      } while ((iVar20 != iVar22) ||
              (iVar20 = *(int *)(lVar2 + 0x18 + (longlong)iVar22 * 0x24), iVar22 = iVar20,
              iVar20 != -1));
      lVar10 = func_0x000142cadee0(iVar19 << 5,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
      *plVar13 = lVar10;
      lVar10 = func_0x000142cadee0(iVar21 * 0x28,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
      iVar20 = (int)plVar13[3];
      iVar25 = 0;
      *(int *)((longlong)plVar13 + 0x14) = iVar21;
      lVar27 = 0;
      iVar22 = 0;
      *(int *)(plVar13 + 2) = iVar19;
      lVar18 = 0;
      plVar13[1] = lVar10;
      do {
        lVar26 = lVar27 << 5;
        lVar10 = lVar18 * 0x28;
        iVar19 = iVar20;
        do {
          puVar24 = (undefined4 *)(plVar13[1] + lVar10);
          piVar8 = (int *)(lVar2 + (longlong)iVar19 * 0x24);
          puVar24[2] = *(undefined4 *)
                        (lVar23 + (longlong)*(int *)(lVar2 + (longlong)iVar19 * 0x24) * 4);
          *puVar24 = *(undefined4 *)(lVar6 + (longlong)piVar8[1] * 4);
          puVar24[1] = *(undefined4 *)(lVar6 + (longlong)piVar8[2] * 4);
          if (piVar8[5] == -1) {
            uVar7 = 0xffffffff;
          }
          else {
            uVar7 = *(undefined4 *)(lVar6 + (longlong)piVar8[5] * 4);
          }
          puVar24[3] = uVar7;
          if (piVar8[6] == -1) {
            uVar7 = 0xffffffff;
          }
          else {
            uVar7 = *(undefined4 *)(lVar6 + (longlong)piVar8[6] * 4);
          }
          puVar24[4] = uVar7;
          lVar11 = (longlong)piVar8[7];
          *(undefined8 *)(puVar24 + 5) = *(undefined8 *)(lVar3 + lVar11 * 0x14);
          *(undefined8 *)(puVar24 + 7) = *(undefined8 *)(lVar3 + 8 + lVar11 * 0x14);
          *(undefined1 *)(puVar24 + 9) = *(undefined1 *)(lVar3 + 0x10 + lVar11 * 0x14);
          *(char *)((longlong)puVar24 + 0x25) = (char)piVar8[8];
          if (*(int *)(lVar23 + (longlong)*piVar8 * 4) == iVar22) {
            iVar22 = iVar22 + 1;
            puVar14 = (undefined4 *)(*plVar13 + lVar26);
            lVar26 = lVar26 + 0x20;
            lVar27 = lVar27 + 1;
            lVar11 = (longlong)*piVar8 * 0x20;
            puVar24 = (undefined4 *)(lVar11 + lVar1);
            uVar7 = puVar24[1];
            uVar4 = puVar24[2];
            uVar5 = puVar24[3];
            *puVar14 = *puVar24;
            puVar14[1] = uVar7;
            puVar14[2] = uVar4;
            puVar14[3] = uVar5;
            *(undefined8 *)(puVar14 + 4) = *(undefined8 *)(lVar11 + 0x10 + lVar1);
            puVar14[6] = iVar25;
          }
          iVar19 = piVar8[2];
          iVar25 = iVar25 + 1;
          lVar18 = lVar18 + 1;
          lVar10 = lVar10 + 0x28;
        } while (iVar19 != iVar20);
        iVar20 = *(int *)(lVar2 + 0x18 + (longlong)iVar20 * 0x24);
      } while (iVar20 != -1);
      *(undefined4 *)(plVar13 + 3) = *(undefined4 *)(lVar6 + (longlong)(int)plVar13[3] * 4);
      local_68 = local_68 + -1;
      plVar13 = plVar13 + 5;
    } while (local_68 != 0);
  }
  *(longlong **)param_1[6] = plVar9;
  *(int *)(param_1[6] + 0xc) = iVar15;
  *(int *)(param_1[6] + 8) = local_res10;
  if (pcRam00000001442a0160 == (code *)0x0) {
    if (lVar23 == 0) {
      return;
    }
                    // WARNING: Could not recover jumptable at 0x000141baffa2. Too many branches
                    // WARNING: Treating indirect jump as call
    (**(code **)(*_DAT_144188200 + 0x40))(_DAT_144188200,lVar23);
    return;
  }
                    // WARNING: Could not recover jumptable at 0x000142cadf0c. Too many branches
                    // WARNING: Treating indirect jump as call
  (*pcRam00000001442a0160)();
  return;
}

