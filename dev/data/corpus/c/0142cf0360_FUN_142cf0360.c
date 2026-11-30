
void FUN_142cf0360(longlong *param_1,longlong *param_2)

{
  undefined4 *puVar1;
  undefined4 *puVar2;
  undefined8 uVar3;
  char cVar4;
  longlong *plVar5;
  longlong lVar6;
  undefined4 uVar7;
  undefined4 uVar8;
  undefined4 uVar9;
  int iVar10;
  int iVar11;
  longlong lVar12;
  longlong lVar13;
  longlong lVar14;
  int iVar15;
  int iVar16;
  longlong lVar17;
  longlong lVar18;
  longlong lVar19;
  longlong lVar20;
  longlong lVar21;
  longlong lVar22;
  longlong lVar23;
  int local_res8;
  
  lVar12 = param_2[1];
  plVar5 = (longlong *)*param_2;
  iVar15 = (int)param_1[6] * 0x30;
  if (lVar12 == 0) {
    lVar12 = func_0x000142cadee0(iVar15,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    *param_1 = lVar12;
    lVar12 = func_0x000142cadee0((int)param_1[8] * 0x60,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    param_1[1] = lVar12;
    lVar12 = func_0x000142cadee0((int)param_1[9] << 3,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    param_1[2] = lVar12;
    lVar12 = func_0x000142cadee0((int)param_1[6] << 3,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
    param_1[3] = lVar12;
    lVar12 = func_0x000142cadee0(*(int *)((longlong)param_1 + 0x44) << 4,0x10,&DAT_142f7aa00,0,
                                 &DAT_142f7aa00);
    param_1[4] = lVar12;
    lVar12 = func_0x000142cadee0((int)param_1[9] << 3,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  }
  else {
    lVar22 = FUN_142cee0e0(lVar12,iVar15);
    *param_1 = lVar22;
    lVar22 = FUN_142cee0e0(lVar12,(int)param_1[8] * 0x60);
    param_1[1] = lVar22;
    lVar22 = FUN_142cee0e0(lVar12,(int)param_1[9] << 3);
    param_1[2] = lVar22;
    lVar22 = FUN_142cee0e0(lVar12,(int)param_1[6] << 3);
    param_1[3] = lVar22;
    lVar22 = FUN_142cee0e0(lVar12,*(int *)((longlong)param_1 + 0x44) << 4);
    param_1[4] = lVar22;
    lVar12 = FUN_142cee0e0(lVar12,(int)param_1[9] << 3);
  }
  param_1[5] = lVar12;
  iVar15 = (int)plVar5[3];
  local_res8 = 0;
  lVar12 = 0;
  do {
    iVar10 = local_res8;
    lVar19 = lVar12 * 0x30;
    lVar23 = lVar12 << 4;
    lVar17 = lVar12 * 0x60;
    lVar22 = lVar12 * 8;
    lVar21 = lVar17;
    iVar11 = iVar15;
    do {
      lVar18 = lVar12;
      lVar6 = plVar5[1];
      lVar13 = (longlong)iVar11;
      lVar20 = (longlong)local_res8;
      lVar14 = (longlong)*(int *)(lVar6 + lVar13 * 0x28);
      lVar12 = (longlong)*(int *)(lVar6 + 8 + lVar13 * 0x28) * 0x20;
      puVar1 = (undefined4 *)(lVar12 + *plVar5);
      uVar7 = puVar1[1];
      uVar8 = puVar1[2];
      uVar9 = puVar1[3];
      uVar3 = *(undefined8 *)(lVar12 + 0x10 + *plVar5);
      lVar12 = *param_1;
      puVar2 = (undefined4 *)(lVar19 + lVar12);
      *puVar2 = *puVar1;
      puVar2[1] = uVar7;
      puVar2[2] = uVar8;
      puVar2[3] = uVar9;
      *(undefined8 *)(lVar19 + 0x10 + lVar12) = uVar3;
      *(longlong *)(lVar19 + 0x20 + *param_1) = lVar20 * 0x60 + param_1[1];
      lVar12 = param_1[1];
      *(undefined8 *)(lVar21 + lVar12) = 0;
      *(undefined8 *)(lVar21 + 8 + lVar12) = 0;
      *(undefined8 *)(lVar21 + 0x10 + lVar12) = 0;
      *(undefined4 *)(lVar21 + 0x18 + lVar12) = 0;
      *(longlong *)(lVar21 + 0x38 + param_1[1]) = *param_1 + lVar20 * 0x30;
      *(undefined8 *)(lVar21 + 0x20 + param_1[1]) = 0;
      iVar11 = 0;
      if (0 < local_res8 + -1) {
        iVar11 = local_res8 + -1;
      }
      local_res8 = local_res8 + 1;
      *(longlong *)(param_1[1] + 0x28 + lVar21) = (longlong)iVar11 * 0x60 + param_1[1];
      iVar16 = *(int *)((longlong)param_1 + 0x34) + -1;
      iVar11 = local_res8;
      if (iVar16 < local_res8) {
        iVar11 = iVar16;
      }
      *(longlong *)(param_1[1] + 0x30 + lVar21) = (longlong)iVar11 * 0x60 + param_1[1];
      *(undefined8 *)(lVar21 + 0x40 + param_1[1]) = 0;
      *(longlong *)(lVar21 + 0x48 + param_1[1]) = lVar20 * 0x10 + param_1[4];
      *(undefined8 *)(lVar23 + param_1[4]) = *(undefined8 *)(lVar6 + 0x14 + lVar13 * 0x28);
      *(undefined8 *)(param_1[4] + 8 + lVar23) = *(undefined8 *)(lVar6 + 0x1c + lVar13 * 0x28);
      cVar4 = *(char *)(lVar6 + 0x25 + lVar13 * 0x28);
      if (*(char *)(lVar6 + 0x25 + lVar14 * 0x28) == '\0') {
        if (cVar4 == '\0') {
LAB_142cf06e9:
          iVar11 = 3 - (uint)(cVar4 != '\0');
        }
        else {
          iVar11 = 4;
          if (0.0 < (double)((longlong)
                             (*(int *)(lVar6 + 0x20 + lVar13 * 0x28) -
                             *(int *)(lVar6 + 0x18 + lVar13 * 0x28)) *
                             (longlong)
                             (*(int *)(lVar6 + 0x14 + lVar14 * 0x28) -
                             *(int *)(lVar6 + 0x1c + lVar14 * 0x28)) -
                            (longlong)
                            (*(int *)(lVar6 + 0x18 + lVar14 * 0x28) -
                            *(int *)(lVar6 + 0x20 + lVar14 * 0x28)) *
                            (longlong)
                            (*(int *)(lVar6 + 0x1c + lVar13 * 0x28) -
                            *(int *)(lVar6 + 0x14 + lVar13 * 0x28)))) {
            iVar11 = 0;
          }
        }
      }
      else {
        if (cVar4 != '\0') goto LAB_142cf06e9;
        iVar11 = 5;
        if (0.0 < (double)((longlong)
                           (*(int *)(lVar6 + 0x18 + lVar13 * 0x28) -
                           *(int *)(lVar6 + 0x20 + lVar13 * 0x28)) *
                           (longlong)
                           (*(int *)(lVar6 + 0x1c + lVar14 * 0x28) -
                           *(int *)(lVar6 + 0x14 + lVar14 * 0x28)) -
                          (longlong)
                          (*(int *)(lVar6 + 0x20 + lVar14 * 0x28) -
                          *(int *)(lVar6 + 0x18 + lVar14 * 0x28)) *
                          (longlong)
                          (*(int *)(lVar6 + 0x14 + lVar13 * 0x28) -
                          *(int *)(lVar6 + 0x1c + lVar13 * 0x28)))) {
          iVar11 = 1;
        }
      }
      lVar12 = lVar18 + 1;
      lVar21 = lVar21 + 0x60;
      lVar23 = lVar23 + 0x10;
      *(int *)(lVar19 + 0x28 + *param_1) = iVar11;
      lVar19 = lVar19 + 0x30;
      *(longlong *)(lVar22 + param_1[3]) = *param_1 + lVar20 * 0x30;
      lVar22 = lVar22 + 8;
      iVar11 = *(int *)(lVar6 + 4 + lVar13 * 0x28);
    } while (iVar11 != iVar15);
    *(longlong *)(param_1[1] + 0x28 + lVar17) = lVar20 * 0x60 + param_1[1];
    *(longlong *)(lVar18 * 0x60 + 0x30 + param_1[1]) = (longlong)iVar10 * 0x60 + param_1[1];
    iVar15 = *(int *)(plVar5[1] + 0x10 + (longlong)iVar15 * 0x28);
    if (iVar15 == -1) {
      FUN_142ceeb40(param_1[3],param_1[3] + (longlong)(int)param_1[6] * 8,(longlong)(int)param_1[6],
                    FUN_142ceee80);
      *(undefined4 *)((longlong)param_1 + 0x4c) = 0;
      *(int *)(param_1 + 0xb) = (int)param_2[2];
      return;
    }
  } while( true );
}

