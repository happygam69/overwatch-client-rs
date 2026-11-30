
void FUN_142cec6d0(undefined8 *param_1,undefined8 *param_2,longlong param_3,code *param_4)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined8 *puVar4;
  undefined8 *puVar5;
  longlong lVar6;
  char cVar7;
  ulonglong uVar8;
  longlong lVar9;
  longlong lVar10;
  undefined8 *puVar11;
  longlong lVar12;
  undefined8 *puVar13;
  undefined8 *local_res10;
  undefined8 *local_48;
  undefined8 *puStack_40;
  
  uVar8 = (longlong)param_2 - (longlong)param_1;
  local_res10 = param_2;
  while( true ) {
    if ((longlong)(uVar8 & 0xfffffffffffffff0) < 0x201) {
      puVar13 = param_1;
      puVar11 = param_1;
      if (param_1 != param_2) {
        while (puVar11 = puVar11 + 2, puVar11 != param_2) {
          local_48 = (undefined8 *)*puVar11;
          puStack_40 = (undefined8 *)puVar11[1];
          cVar7 = (*param_4)(&local_48,param_1);
          if (cVar7 != '\0') {
                    // WARNING: Subroutine does not return
            FUN_142efe2b0(param_1 + 2,param_1);
          }
          cVar7 = (*param_4)(&local_48,puVar13);
          puVar4 = puVar11;
          puVar5 = puVar13;
          while (cVar7 != '\0') {
            uVar1 = *(undefined4 *)((longlong)puVar5 + 4);
            uVar2 = *(undefined4 *)(puVar5 + 1);
            uVar3 = *(undefined4 *)((longlong)puVar5 + 0xc);
            *(undefined4 *)puVar4 = *(undefined4 *)puVar5;
            *(undefined4 *)((longlong)puVar4 + 4) = uVar1;
            *(undefined4 *)(puVar4 + 1) = uVar2;
            *(undefined4 *)((longlong)puVar4 + 0xc) = uVar3;
            cVar7 = (*param_4)(&local_48,puVar5 + -2);
            puVar4 = puVar5;
            puVar5 = puVar5 + -2;
          }
          *puVar4 = local_48;
          puVar4[1] = puStack_40;
          puVar13 = puVar13 + 2;
        }
      }
      return;
    }
    if (param_3 < 1) break;
    FUN_142cec360(&local_48,param_1,param_2,param_4);
    puVar13 = puStack_40;
    puVar11 = local_48;
    param_3 = (param_3 >> 1) + (param_3 >> 2);
    if ((longlong)((longlong)local_48 - (longlong)param_1 & 0xfffffffffffffff0U) <
        (longlong)((longlong)param_2 - (longlong)puStack_40 & 0xfffffffffffffff0U)) {
      FUN_142cec6d0(param_1,local_48,param_3,param_4);
      param_1 = puVar13;
      puVar11 = param_2;
    }
    else {
      FUN_142cec6d0(puStack_40,param_2,param_3,param_4);
      local_res10 = puVar11;
    }
    uVar8 = (longlong)puVar11 - (longlong)param_1;
    param_2 = puVar11;
  }
  uVar8 = (longlong)param_2 - (longlong)param_1 >> 4;
  lVar12 = (longlong)param_2 - (longlong)param_1 >> 5;
  if (0 < lVar12) {
    lVar10 = (longlong)(uVar8 - 1) >> 1;
    puVar11 = param_1 + lVar12 * 2;
    do {
      local_48 = (undefined8 *)puVar11[-2];
      puStack_40 = (undefined8 *)puVar11[-1];
      lVar12 = lVar12 + -1;
      puVar11 = puVar11 + -2;
      lVar6 = lVar12;
      while (lVar6 < lVar10) {
        cVar7 = (*param_4)(param_1 + (lVar6 * 2 + 2) * 2,param_1 + (lVar6 * 2 + 2) * 2 + -2);
        lVar9 = (2 - (ulonglong)(cVar7 != '\0')) + lVar6 * 2;
        puVar13 = param_1 + lVar9 * 2;
        uVar1 = *(undefined4 *)((longlong)puVar13 + 4);
        uVar2 = *(undefined4 *)(puVar13 + 1);
        uVar3 = *(undefined4 *)((longlong)puVar13 + 0xc);
        puVar4 = param_1 + lVar6 * 2;
        *(undefined4 *)puVar4 = *(undefined4 *)puVar13;
        *(undefined4 *)((longlong)puVar4 + 4) = uVar1;
        *(undefined4 *)(puVar4 + 1) = uVar2;
        *(undefined4 *)((longlong)puVar4 + 0xc) = uVar3;
        lVar6 = lVar9;
      }
      if ((lVar6 == lVar10) && ((uVar8 & 1) == 0)) {
        puVar4 = param_1 + uVar8 * 2 + -2;
        uVar1 = *(undefined4 *)((longlong)puVar4 + 4);
        uVar2 = *(undefined4 *)(puVar4 + 1);
        uVar3 = *(undefined4 *)((longlong)puVar4 + 0xc);
        puVar13 = param_1 + lVar6 * 2;
        *(undefined4 *)puVar13 = *(undefined4 *)puVar4;
        *(undefined4 *)((longlong)puVar13 + 4) = uVar1;
        *(undefined4 *)(puVar13 + 1) = uVar2;
        *(undefined4 *)((longlong)puVar13 + 0xc) = uVar3;
        lVar6 = uVar8 - 1;
      }
      while (lVar12 < lVar6) {
        lVar9 = lVar6 + -1 >> 1;
        puVar13 = param_1 + lVar9 * 2;
        cVar7 = (*param_4)(puVar13,&local_48);
        if (cVar7 == '\0') break;
        uVar1 = *(undefined4 *)((longlong)puVar13 + 4);
        uVar2 = *(undefined4 *)(puVar13 + 1);
        uVar3 = *(undefined4 *)((longlong)puVar13 + 0xc);
        puVar4 = param_1 + lVar6 * 2;
        *(undefined4 *)puVar4 = *(undefined4 *)puVar13;
        *(undefined4 *)((longlong)puVar4 + 4) = uVar1;
        *(undefined4 *)(puVar4 + 1) = uVar2;
        *(undefined4 *)((longlong)puVar4 + 0xc) = uVar3;
        lVar6 = lVar9;
      }
      param_1[lVar6 * 2] = local_48;
      (param_1 + lVar6 * 2)[1] = puStack_40;
      param_2 = local_res10;
    } while (0 < lVar12);
  }
  if ((longlong)uVar8 < 2) {
    return;
  }
  do {
    puVar11 = param_2 + -2;
    local_48 = (undefined8 *)*puVar11;
    puStack_40 = (undefined8 *)param_2[-1];
    uVar1 = *(undefined4 *)((longlong)param_1 + 4);
    uVar2 = *(undefined4 *)(param_1 + 1);
    uVar3 = *(undefined4 *)((longlong)param_1 + 0xc);
    *(undefined4 *)puVar11 = *(undefined4 *)param_1;
    *(undefined4 *)((longlong)param_2 + -0xc) = uVar1;
    *(undefined4 *)(param_2 + -1) = uVar2;
    *(undefined4 *)((longlong)param_2 + -4) = uVar3;
    FUN_142cec5b0(param_1,0,(longlong)puVar11 - (longlong)param_1 >> 4,&local_48,param_4);
    param_2 = puVar11;
  } while (0x1f < (longlong)((longlong)puVar11 - (longlong)param_1 & 0xfffffffffffffff0U));
  return;
}

