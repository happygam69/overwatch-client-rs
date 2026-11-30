
void FUN_141fe9030(longlong *param_1,longlong param_2,longlong param_3)

{
  longlong *plVar1;
  ulonglong uVar2;
  undefined8 *puVar3;
  longlong lVar4;
  longlong lVar5;
  ulonglong uVar6;
  int iVar7;
  ulonglong uVar8;
  ulonglong uVar9;
  uint uVar10;
  ulonglong uVar11;
  
  lVar5 = *param_1;
  param_1[1] = param_3;
  *(undefined8 *)((longlong)param_1 + 0x25c) = 500;
  uVar6 = 0;
  param_1[4] = param_2;
  *(undefined4 *)(param_1 + 0x4b) = 0;
  iVar7 = 100;
  lVar4 = func_0x000140608b80(lVar5 + 0x78);
  if (lVar4 != 0) {
    *(undefined4 *)((longlong)param_1 + 0x25c) = *(undefined4 *)(lVar4 + 0x14);
    iVar7 = *(int *)(lVar4 + 0x18);
  }
  if (param_3 != 0) {
    FUN_141fea840(lVar5,param_3,param_1 + 2);
    plVar1 = (longlong *)param_1[1];
    if (0 < (int)plVar1[1]) {
      lVar5 = *param_1;
      uVar9 = uVar6;
      uVar11 = uVar6;
      do {
        if (*(int *)(lVar5 + 0x174) != 0) {
          uVar2 = *(ulonglong *)(uVar11 + *plVar1);
          uVar8 = uVar2 * 0x200000 + ~uVar2;
          uVar8 = (uVar8 >> 0x18 ^ uVar8) * 0x109;
          uVar8 = (uVar8 >> 0xe ^ uVar8) * 0x15;
          uVar10 = 0;
          if (*(int *)(lVar5 + 0x170) != 0) {
            uVar10 = ((uint)(uVar8 >> 0x1c) ^ (uint)uVar8) * -0x7fffffff &
                     *(int *)(lVar5 + 0x170) - 1U;
          }
          for (puVar3 = *(undefined8 **)(*(longlong *)(lVar5 + 0x178) + (longlong)(int)uVar10 * 8);
              puVar3 != (undefined8 *)0x0; puVar3 = (undefined8 *)*puVar3) {
            if (puVar3[3] == uVar2) {
              lVar4 = puVar3[1];
              if (lVar4 != 0) {
                *(int *)((longlong)param_1 + 0x25c) =
                     *(int *)((longlong)param_1 + 0x25c) + *(int *)(lVar4 + 0x1c);
                iVar7 = iVar7 + *(int *)(lVar4 + 0x20);
              }
              break;
            }
          }
        }
        uVar10 = (int)uVar9 + 1;
        uVar9 = (ulonglong)uVar10;
        uVar11 = uVar11 + 8;
      } while ((int)uVar10 < (int)plVar1[1]);
    }
  }
  FUN_140847e10(param_1 + 8,*(undefined4 *)((longlong)param_1 + 0x25c));
  *(undefined4 *)((longlong)param_1 + 0x74) = 0;
  *(undefined2 *)(param_1 + 0xd) = 0x108;
  uVar10 = ((int)(iVar7 + 7 + (iVar7 + 7 >> 0x1f & 7U)) >> 3) - 1;
  uVar10 = uVar10 >> 1 | uVar10;
  uVar10 = uVar10 >> 2 | uVar10;
  uVar10 = uVar10 >> 4 | uVar10;
  uVar10 = uVar10 >> 8 | uVar10;
  plVar1 = param_1 + 0x12;
  param_1[0x10] = (longlong)plVar1;
  iVar7 = (uVar10 | uVar10 >> 0x10) + 1;
  if (iVar7 < 0x100) {
    iVar7 = 0x100;
  }
  *(int *)(param_1 + 0xe) = iVar7;
  lVar5 = (**(code **)(*plVar1 + 0x30))(plVar1,iVar7 * 8,1);
  param_1[0xf] = lVar5;
  if ((lVar5 != 0) && (uVar9 = uVar6, 0 < (int)param_1[0xe])) {
    do {
      uVar10 = (int)uVar6 + 1;
      uVar6 = (ulonglong)uVar10;
      *(undefined8 *)(uVar9 + param_1[0xf]) = 0;
      uVar9 = uVar9 + 8;
    } while ((int)uVar10 < (int)param_1[0xe]);
  }
  return;
}

