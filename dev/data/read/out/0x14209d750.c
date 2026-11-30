// FUN_14209d750 undefined FUN_14209d750(void)
// size 254
// callers: [{"name": "GeometryRegister", "address": "14209ae30"}]
// callees: []


undefined8 FUN_14209d750(longlong *param_1,uint param_2)

{
  uint uVar1;
  longlong lVar2;
  uint uVar3;
  uint uVar4;
  longlong lVar5;
  uint uVar6;
  longlong lVar7;
  
  uVar1 = *(uint *)((longlong)param_1 + 0xc);
  uVar4 = (int)(uVar1 * 2) >> 1;
  if (uVar4 == param_2) {
    return 1;
  }
  lVar5 = 0;
  uVar3 = *(uint *)(param_1 + 1);
  if ((int)param_2 < (int)*(uint *)(param_1 + 1)) {
    uVar3 = param_2;
  }
  uVar6 = 0;
  if ((0 < (int)param_2) &&
     ((((int)uVar1 < 0 && ((int)param_2 <= (int)uVar4)) ||
      (lVar5 = func_0x000141c23490(&PTR_PTR_143a01d18,param_2 * 0x60,1), uVar6 = 0, lVar5 == 0)))) {
    uVar1 = *(uint *)((longlong)param_1 + 0xc);
    lVar5 = *param_1;
    param_2 = (int)(uVar1 * 2) >> 1;
    uVar6 = uVar1 >> 0x1f;
    if (lVar5 == 0) {
      return 0;
    }
  }
  lVar2 = *param_1;
  lVar7 = lVar5;
  if ((lVar2 != 0) && (lVar7 = lVar2, lVar2 != lVar5)) {
    if (lVar5 != 0) {
      lVar5 = func_0x00014209a4f0(lVar5,lVar2,(longlong)(int)uVar3);
    }
    lVar7 = lVar5;
    if (-1 < *(int *)((longlong)param_1 + 0xc)) {
      func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
    }
  }
  *param_1 = lVar7;
  *(uint *)((longlong)param_1 + 0xc) = uVar6 << 0x1f | param_2 & 0x7fffffff;
  *(uint *)(param_1 + 1) = uVar3;
  return 1;
}

