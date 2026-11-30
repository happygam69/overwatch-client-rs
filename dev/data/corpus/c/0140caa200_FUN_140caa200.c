
void FUN_140caa200(longlong *param_1,uint param_2,undefined8 param_3,undefined8 param_4)

{
  int iVar1;
  longlong lVar2;
  int *piVar3;
  uint uVar4;
  ulonglong uVar5;
  longlong lVar6;
  int iVar7;
  int *piVar8;
  
  uVar4 = param_2 - 1;
  if ((param_2 == 0) || ((param_2 & uVar4) != 0)) {
    uVar4 = uVar4 >> 1 | uVar4;
    uVar4 = uVar4 >> 2 | uVar4;
    uVar4 = uVar4 >> 4 | uVar4;
    uVar4 = uVar4 >> 8 | uVar4;
    param_2 = (uVar4 >> 0x10 | uVar4) + 1;
  }
  uVar4 = param_2 * 4 + 7 & 0xfffffff8;
  iVar1 = uVar4 + param_2 * 0x10;
  lVar2 = func_0x000141c23490(&PTR_PTR_143a01d18,iVar1 + param_2 * 0x10,1);
  piVar8 = (int *)((int)uVar4 + lVar2);
  if (0 < (int)param_2) {
    FUN_142efe950(lVar2,0xffffffff,(longlong)(int)param_2 << 2,param_4,lVar2,piVar8);
  }
  iVar7 = 0;
  if ((int)param_1[3] < 1) {
    lVar6 = (longlong)(int)param_1[3];
    if (lVar6 < (int)param_2) {
      piVar3 = piVar8 + lVar6 * 4;
      lVar6 = (int)param_2 - lVar6;
      do {
        *piVar3 = -1;
        piVar3 = piVar3 + 4;
        lVar6 = lVar6 + -1;
      } while (lVar6 != 0);
    }
    piVar3 = piVar8;
    if (0 < (int)param_1[3]) {
      do {
        if (-1 < *piVar3) {
          uVar5 = (longlong)(int)param_2 - 1U & (longlong)*piVar3;
          piVar3[1] = *(int *)(lVar2 + uVar5 * 4);
          *(int *)(lVar2 + uVar5 * 4) = iVar7;
        }
        iVar7 = iVar7 + 1;
        piVar3 = piVar3 + 4;
      } while (iVar7 < (int)param_1[3]);
    }
    *param_1 = lVar2;
    param_1[1] = (longlong)piVar8;
    param_1[2] = iVar1 + lVar2;
    *(uint *)(param_1 + 3) = param_2;
    return;
  }
                    // WARNING: Subroutine does not return
  FUN_142efe2b0(piVar8,param_1[1],(longlong)(int)param_1[3] << 4);
}

