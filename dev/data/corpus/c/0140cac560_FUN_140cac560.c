
// WARNING: Globals starting with '_' overlap smaller symbols at the same address

uint * FUN_140cac560(longlong param_1,uint *param_2,longlong param_3,uint param_4)

{
  longlong lVar1;
  int *piVar2;
  longlong *plVar3;
  int *piVar4;
  longlong *plVar5;
  uint uVar6;
  longlong lVar7;
  
  lVar7 = 0;
  if (0 < *(int *)(param_1 + 0xa8)) {
    plVar5 = *(longlong **)(param_1 + 0xa0);
    lVar1 = lVar7;
    do {
      if ((param_3 == *plVar5) && (param_4 == *(uint *)(plVar5 + 1))) {
        if ((int)plVar5[2] != 0) {
          uVar6 = *(uint *)((longlong)plVar5 + 0xc);
          *(uint *)((longlong)plVar5 + 0xc) = uVar6 + 1;
          *(int *)(plVar5 + 2) = (int)plVar5[2] + -1;
          *param_2 = uVar6 | 0xa0000000;
          return param_2;
        }
        goto LAB_140cac603;
      }
      lVar1 = lVar1 + 1;
      plVar5 = plVar5 + 3;
    } while (lVar1 < *(int *)(param_1 + 0xa8));
  }
  piVar4 = *(int **)(param_1 + 0x90);
  piVar2 = piVar4 + 2;
  if (*(longlong *)(param_1 + 0x98) != 1) {
    piVar2 = piVar4;
  }
  if (0 < *piVar2) {
    if (*(longlong *)(param_1 + 0x98) != 1) {
      piVar4 = piVar4 + 2;
    }
    plVar5 = *(longlong **)piVar4;
    do {
      if (((param_3 == *plVar5) && (*(uint *)(plVar5 + 1) <= param_4)) &&
         (param_4 < *(uint *)((longlong)plVar5 + 0xc))) {
        uVar6 = (param_4 - *(uint *)(plVar5 + 1)) * (uint)*(byte *)((longlong)plVar5 + 0x14) +
                (int)plVar5[2];
        plVar3 = (longlong *)FUN_140796dc0(param_1 + 0xa0);
        *(uint *)((longlong)plVar3 + 0xc) = uVar6 + 1;
        *plVar3 = param_3;
        *(uint *)(plVar3 + 1) = param_4;
        *(uint *)(plVar3 + 2) = *(byte *)((longlong)plVar5 + 0x14) - 1;
        *param_2 = uVar6 | 0xa0000000;
        return param_2;
      }
      lVar7 = lVar7 + 1;
      plVar5 = plVar5 + 3;
    } while (lVar7 < *piVar2);
  }
LAB_140cac603:
  *param_2 = _DAT_1441880e8;
  return param_2;
}

