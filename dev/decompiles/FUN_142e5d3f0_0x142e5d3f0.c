
undefined8 * FUN_142e5d3f0(undefined8 *param_1,longlong param_2)

{
  longlong *plVar1;
  ulonglong uVar2;
  undefined8 uVar3;
  longlong lVar4;
  longlong lVar5;
  undefined8 uVar6;
  longlong lVar7;
  longlong lVar8;
  ulonglong uVar9;
  
  plVar1 = param_1 + 2;
  *param_1 = &PTR_FUN_143611930;
  *(undefined4 *)(param_1 + 1) = *(undefined4 *)(param_2 + 8);
  *plVar1 = 0;
  param_1[3] = plVar1;
  param_1[4] = plVar1;
  param_1[5] = 0;
  if ((plVar1 != (longlong *)(param_2 + 0x10)) &&
     (lVar7 = *(longlong *)(param_2 + 0x10), lVar7 != 0)) {
    lVar5 = FUN_1423038f0(plVar1,lVar7,plVar1);
    *plVar1 = lVar5;
    lVar8 = *(longlong *)(lVar5 + 8);
    lVar7 = lVar5;
    while (lVar4 = lVar8, lVar4 != 0) {
      lVar7 = lVar4;
      lVar8 = *(longlong *)(lVar4 + 8);
    }
    param_1[3] = lVar7;
    lVar7 = *(longlong *)(lVar5 + 0x10);
    while (lVar8 = lVar7, lVar8 != 0) {
      lVar5 = lVar8;
      lVar7 = *(longlong *)(lVar8 + 0x10);
    }
    param_1[4] = lVar5;
    param_1[5] = *(undefined8 *)(param_2 + 0x28);
  }
  param_1[6] = 0;
  param_1[7] = 0;
  param_1[8] = 0;
  lVar5 = *(longlong *)(param_2 + 0x30);
  lVar7 = *(longlong *)(param_2 + 0x38) * 0x240;
  lVar8 = lVar7 / 0x12 + (lVar7 >> 0x3f);
  lVar7 = lVar7 + lVar5;
  uVar9 = (lVar8 >> 5) - (lVar8 >> 0x3f);
  lVar8 = func_0x000141bb6660(uVar9 * 0x240,8);
  param_1[6] = lVar8;
  param_1[8] = uVar9 & 0x7fffffffffffffff;
  for (; lVar5 != lVar7; lVar5 = lVar5 + 0x240) {
    FUN_142e5d620(lVar8,lVar5);
    FUN_142e5d620(lVar8 + 0xf8,lVar5 + 0xf8);
    FUN_14053b270(lVar8 + 0x1f0,*(undefined8 *)(lVar5 + 0x1f0),*(undefined8 *)(lVar5 + 0x1f8),0x10);
    *(undefined8 *)(lVar8 + 0x218) = *(undefined8 *)(lVar5 + 0x218);
    *(undefined8 *)(lVar8 + 0x220) = *(undefined8 *)(lVar5 + 0x220);
    *(undefined8 *)(lVar8 + 0x228) = 0;
    *(undefined8 *)(lVar8 + 0x230) = 0;
    *(undefined8 *)(lVar8 + 0x238) = 0;
    uVar2 = *(ulonglong *)(lVar5 + 0x230);
    uVar3 = *(undefined8 *)(lVar5 + 0x228);
    uVar6 = func_0x000141bb6660(uVar2,1);
    *(undefined8 *)(lVar8 + 0x228) = uVar6;
    *(ulonglong *)(lVar8 + 0x238) = uVar2 & 0x7fffffffffffffff;
    if (uVar2 != 0) {
      FUN_142efe2b0(uVar6,uVar3,uVar2);
    }
    *(ulonglong *)(lVar8 + 0x230) = uVar2;
    lVar8 = lVar8 + 0x240;
  }
  param_1[7] = uVar9;
  return param_1;
}

