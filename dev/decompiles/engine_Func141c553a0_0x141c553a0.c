
void FUN_141c553a0(longlong *param_1,uint param_2)

{
  longlong lVar1;
  int *piVar2;
  uint uVar3;
  ulonglong uVar4;
  undefined8 *puVar5;
  longlong lVar6;
  int iVar7;
  int *piVar8;
  longlong lVar9;
  undefined8 *puVar10;
  
  uVar3 = param_2 - 1;
  if ((param_2 == 0) || ((param_2 & uVar3) != 0)) {
    uVar3 = uVar3 >> 1 | uVar3;
    uVar3 = uVar3 >> 2 | uVar3;
    uVar3 = uVar3 >> 4 | uVar3;
    uVar3 = uVar3 >> 8 | uVar3;
    param_2 = (uVar3 >> 0x10 | uVar3) + 1;
  }
  uVar3 = param_2 * 4 + 7 & 0xfffffff8;
  iVar7 = param_2 * 0x10 + uVar3;
  lVar1 = func_0x000141c23490(&PTR_PTR_143a01d18,iVar7 + param_2 * 8);
  piVar8 = (int *)((int)uVar3 + lVar1);
  puVar10 = (undefined8 *)(iVar7 + lVar1);
  if (0 < (int)param_2) {
    FUN_142efe950(lVar1,0xffffffff);
  }
  if (0 < (int)param_1[3]) {
    FUN_142efe2b0(piVar8,param_1[1],(longlong)(int)param_1[3] << 4);
    lVar9 = (longlong)*(int *)((longlong)param_1 + 0x1c);
    lVar6 = param_1[2];
    piVar2 = (int *)param_1[1];
    if (0 < lVar9) {
      puVar5 = puVar10;
      do {
        if (*piVar2 != -1) {
          *puVar5 = *(undefined8 *)((lVar6 - (longlong)puVar10) + (longlong)puVar5);
        }
        piVar2 = piVar2 + 4;
        puVar5 = puVar5 + 1;
        lVar9 = lVar9 + -1;
      } while (lVar9 != 0);
    }
    func_0x000140578190(&PTR_PTR_143a01d18,*param_1);
  }
  lVar6 = (longlong)(int)param_1[3];
  if (lVar6 < (int)param_2) {
    piVar2 = piVar8 + lVar6 * 4;
    lVar6 = (int)param_2 - lVar6;
    do {
      *piVar2 = -1;
      piVar2 = piVar2 + 4;
      lVar6 = lVar6 + -1;
    } while (lVar6 != 0);
  }
  iVar7 = 0;
  piVar2 = piVar8;
  if (0 < (int)param_1[3]) {
    do {
      if (-1 < *piVar2) {
        uVar4 = (longlong)(int)param_2 - 1U & (longlong)*piVar2;
        piVar2[1] = *(int *)(lVar1 + uVar4 * 4);
        *(int *)(lVar1 + uVar4 * 4) = iVar7;
      }
      iVar7 = iVar7 + 1;
      piVar2 = piVar2 + 4;
    } while (iVar7 < (int)param_1[3]);
  }
  param_1[1] = (longlong)piVar8;
  *(uint *)(param_1 + 3) = param_2;
  *param_1 = lVar1;
  param_1[2] = (longlong)puVar10;
  return;
}

