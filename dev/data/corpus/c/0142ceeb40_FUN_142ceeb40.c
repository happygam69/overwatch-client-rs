
void FUN_142ceeb40(undefined8 *param_1,undefined8 *param_2,longlong param_3,code *param_4)

{
  longlong lVar1;
  undefined8 *puVar2;
  undefined8 *puVar3;
  longlong lVar4;
  char cVar5;
  ulonglong uVar6;
  longlong lVar7;
  undefined8 *puVar8;
  longlong lVar9;
  longlong lVar10;
  undefined8 *puVar11;
  undefined8 *puVar12;
  undefined8 local_res8;
  undefined8 *local_res10;
  undefined8 *local_48;
  undefined8 *local_40;
  
  uVar6 = (longlong)param_2 - (longlong)param_1;
  puVar8 = param_2;
  while( true ) {
    if ((longlong)(uVar6 & 0xfffffffffffffff8) < 0x101) {
      if (param_1 != puVar8) {
        puVar12 = param_1;
        for (puVar11 = param_1 + 1; puVar11 != puVar8; puVar11 = puVar11 + 1) {
          local_res10 = (undefined8 *)*puVar11;
          cVar5 = (*param_4)(&local_res10,param_1);
          if (cVar5 != '\0') {
                    // WARNING: Subroutine does not return
            FUN_142efe2b0(param_1 + 1,param_1,(longlong)puVar11 - (longlong)param_1);
          }
          cVar5 = (*param_4)(&local_res10,puVar12);
          puVar2 = puVar11;
          puVar3 = puVar12;
          while (cVar5 != '\0') {
            *puVar2 = *puVar3;
            cVar5 = (*param_4)(&local_res10,puVar3 + -1);
            puVar2 = puVar3;
            puVar3 = puVar3 + -1;
          }
          *puVar2 = local_res10;
          puVar12 = puVar12 + 1;
        }
      }
      return;
    }
    if (param_3 < 1) break;
    local_res10 = param_2;
    FUN_142cee800(&local_48,param_1,puVar8,param_4);
    puVar12 = local_40;
    puVar11 = local_48;
    param_3 = (param_3 >> 1) + (param_3 >> 2);
    if ((longlong)((longlong)local_48 - (longlong)param_1 & 0xfffffffffffffff8U) <
        (longlong)((longlong)puVar8 - (longlong)local_40 & 0xfffffffffffffff8U)) {
      FUN_142ceeb40(param_1,local_48,param_3,param_4);
      param_1 = puVar12;
      puVar11 = puVar8;
    }
    else {
      FUN_142ceeb40(local_40,puVar8,param_3,param_4);
      local_res10 = puVar11;
    }
    uVar6 = (longlong)puVar11 - (longlong)param_1;
    puVar8 = puVar11;
    param_2 = local_res10;
  }
  puVar11 = (undefined8 *)((longlong)puVar8 - (longlong)param_1 >> 3);
  lVar10 = (longlong)puVar8 - (longlong)param_1 >> 4;
  local_res10 = puVar8;
  local_48 = puVar11;
  if (0 < lVar10) {
    lVar1 = (longlong)puVar11 - 1;
    lVar9 = lVar1 >> 1;
    local_res10 = param_2;
    do {
      local_res8 = param_1[lVar10 + -1];
      lVar10 = lVar10 + -1;
      lVar4 = lVar10;
      while (lVar4 < lVar9) {
        cVar5 = (*param_4)(param_1 + lVar4 * 2 + 2,param_1 + lVar4 * 2 + 2 + -1);
        lVar7 = (2 - (ulonglong)(cVar5 != '\0')) + lVar4 * 2;
        param_1[lVar4] = param_1[lVar7];
        lVar4 = lVar7;
      }
      if ((lVar4 == lVar9) && (((ulonglong)puVar11 & 1) == 0)) {
        param_1[lVar4] = param_1[(longlong)puVar11 - 1];
        lVar4 = lVar1;
      }
      while (lVar10 < lVar4) {
        lVar7 = lVar4 + -1 >> 1;
        cVar5 = (*param_4)(param_1 + lVar7,&local_res8);
        puVar11 = local_48;
        if (cVar5 == '\0') break;
        param_1[lVar4] = param_1[lVar7];
        lVar4 = lVar7;
      }
      param_1[lVar4] = local_res8;
    } while (0 < lVar10);
  }
  if ((longlong)puVar11 < 2) {
    return;
  }
  puVar8 = local_res10 + -1;
  do {
    local_res10 = (undefined8 *)*puVar8;
    *puVar8 = *param_1;
    FUN_142ceea40(param_1,0,(longlong)puVar8 - (longlong)param_1 >> 3,&local_res10,param_4);
    puVar8 = puVar8 + -1;
  } while (0xf < (longlong)((8 - (longlong)param_1) + (longlong)puVar8 & 0xfffffffffffffff8U));
  return;
}

