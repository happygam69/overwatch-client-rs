
void FUN_14083ccc0(longlong param_1,longlong param_2,undefined8 param_3)

{
  longlong lVar1;
  char cVar2;
  longlong lVar3;
  longlong *plVar4;
  longlong *plVar5;
  longlong lVar6;
  longlong lVar7;
  longlong lVar8;
  longlong *plVar9;
  int *piVar10;
  int *piVar11;
  int *piVar12;
  int iVar13;
  uint uVar14;
  int iVar15;
  int *piVar16;
  int iVar17;
  bool bVar18;
  int *local_38;
  undefined8 local_30;
  
  lVar3 = GetPlayerComponentByIndex();
  piVar11 = (int *)0x0;
  piVar12 = piVar11;
  piVar16 = piVar11;
  while( true ) {
    plVar9 = *(longlong **)(lVar3 + 0xe8);
    plVar5 = plVar9 + 1;
    if (*(longlong *)(lVar3 + 0xf0) != 1) {
      plVar5 = plVar9;
    }
    iVar13 = (int)piVar16;
    iVar17 = -1;
    if ((int)*plVar5 <= iVar13) break;
    if (*(longlong *)(lVar3 + 0xf0) != 1) {
      plVar9 = plVar9 + 1;
    }
    plVar9 = *(longlong **)((longlong)piVar12 + *plVar9);
    cVar2 = (**(code **)(*plVar9 + 0x18))(plVar9,&DAT_1440ac340);
    if ((cVar2 != '\0') && (iVar17 = iVar13, plVar9[5] == param_2)) break;
    piVar16 = (int *)(ulonglong)(iVar13 + 1);
    piVar12 = piVar12 + 2;
  }
  plVar5 = *(longlong **)(lVar3 + 0xf8);
  bVar18 = *(longlong *)(lVar3 + 0x100) != 1;
  local_38 = (int *)0x0;
  local_30 = 0;
  plVar9 = plVar5 + 1;
  plVar4 = plVar5;
  if (bVar18) {
    plVar4 = plVar9;
  }
  lVar3 = *plVar4;
  if (bVar18) {
    lVar8 = *plVar9;
  }
  else {
    lVar8 = *plVar5;
    plVar5 = plVar9;
  }
  for (; iVar13 = 0, piVar12 = piVar11, lVar3 != (longlong)(int)*plVar5 * 0x20 + lVar8;
      lVar3 = lVar3 + 0x20) {
    if (*(longlong *)(lVar3 + 8) == param_2) {
      plVar5 = *(longlong **)(lVar3 + 0x10);
      bVar18 = *(longlong *)(lVar3 + 0x18) != 1;
      plVar9 = plVar5 + 1;
      plVar4 = plVar5;
      if (bVar18) {
        plVar4 = plVar9;
      }
      lVar3 = *plVar4;
      if (bVar18) {
        lVar8 = *plVar9;
      }
      else {
        lVar8 = *plVar5;
        plVar5 = plVar9;
      }
      lVar1 = *plVar5;
      piVar12 = (int *)0x0;
      piVar16 = piVar11;
      iVar13 = 0;
      goto joined_r0x00014083cdf0;
    }
  }
LAB_14083ce91:
  if ((iVar17 != -1) || (iVar15 = 0, iVar13 != 0)) {
    plVar9 = (longlong *)(param_1 + 0x2a8);
    if ((*(int *)(param_1 + 0x2b0) + 1 <= *(int *)(param_1 + 0x2b4) * 2 >> 1) ||
       (cVar2 = FUN_140841de0(plVar9), cVar2 != '\0')) {
      lVar8 = (longlong)*(int *)(param_1 + 0x2b0);
      lVar3 = *plVar9;
      *(undefined8 *)(lVar3 + lVar8 * 0x18) = 0;
      *(undefined8 *)(lVar3 + 0x10 + lVar8 * 0x18) = 0;
      *(undefined4 *)(lVar3 + 0x14 + lVar8 * 0x18) = 0;
      *(undefined8 *)(lVar3 + 8 + lVar8 * 0x18) = 0;
      iVar13 = *(int *)(param_1 + 0x2b0);
      *(int *)(param_1 + 0x2b0) = iVar13 + 1;
      piVar11 = (int *)(*plVar9 + (longlong)iVar13 * 0x18);
    }
    *piVar11 = iVar17;
    FUN_1405a8a70(piVar11 + 2);
    FUN_1405adc20(piVar11 + 2,&local_38);
    FUN_14214d190(param_1,0,0x3127e067);
    piVar12 = local_38;
    iVar15 = (uint)local_30;
  }
  if (piVar12 != (int *)0x0) {
    for (piVar11 = piVar12; piVar11 != piVar12 + (longlong)iVar15 * 6; piVar11 = piVar11 + 6) {
      FUN_140583c50(piVar11 + 2);
    }
    if ((local_30 & 0x8000000000000000) == 0) {
      FUN_140578190(&PTR_PTR_143a01d18,piVar12);
    }
  }
  return;
joined_r0x00014083cdf0:
  if (lVar3 == lVar8 + (longlong)(int)lVar1 * 0x18) goto LAB_14083ce91;
  lVar6 = func_0x0001421e5480(param_3,*(undefined8 *)(lVar3 + 8));
  if (lVar6 != 0) {
    uVar14 = (uint)piVar16;
    if (local_30._4_4_ * 2 >> 1 < (int)((uint)piVar16 + 1)) {
      cVar2 = FUN_1405ad640(&local_38);
      piVar10 = piVar11;
      piVar12 = local_38;
      uVar14 = (uint)local_30;
      if (cVar2 != '\0') goto LAB_14083ce3f;
    }
    else {
LAB_14083ce3f:
      lVar7 = (longlong)(int)uVar14;
      (piVar12 + lVar7 * 6)[0] = 0;
      (piVar12 + lVar7 * 6)[1] = 0;
      (piVar12 + lVar7 * 6 + 2)[0] = 0;
      (piVar12 + lVar7 * 6 + 2)[1] = 0;
      piVar12[lVar7 * 6 + 4] = 0;
      piVar12[lVar7 * 6 + 5] = 2;
      local_30 = CONCAT44(local_30._4_4_,uVar14 + 1);
      piVar10 = piVar12 + (longlong)(int)uVar14 * 6;
      uVar14 = uVar14 + 1;
    }
    piVar16 = (int *)(ulonglong)uVar14;
    *(undefined8 *)piVar10 = *(undefined8 *)(lVar3 + 0x10);
    FUN_14193d210(piVar10 + 2,lVar6);
  }
  iVar13 = (int)piVar16;
  lVar3 = lVar3 + 0x18;
  goto joined_r0x00014083cdf0;
}

