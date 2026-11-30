
void FUN_142cefe30(undefined8 param_1,longlong *param_2,longlong *param_3,longlong *param_4)

{
  longlong *plVar1;
  int iVar2;
  int iVar3;
  longlong *plVar4;
  longlong *plVar5;
  longlong *plVar6;
  longlong *plVar7;
  
  while( true ) {
    plVar4 = param_4;
    if ((int)param_3[3] == 2) {
      *(undefined4 *)(plVar4 + 3) = 2;
      *(undefined4 *)(param_3 + 3) = 1;
      if ((longlong *)plVar4[1] == param_2) {
        func_0x000142cf1060();
        param_3 = (longlong *)plVar4[2];
      }
      else {
        func_0x000142cf10a0(param_1,plVar4);
        param_3 = (longlong *)plVar4[1];
      }
    }
    plVar7 = (longlong *)param_3[1];
    iVar3 = 1;
    plVar1 = (longlong *)param_3[2];
    if (plVar7 != (longlong *)0x0) {
      iVar3 = (int)plVar7[3];
    }
    iVar2 = 1;
    if (plVar1 != (longlong *)0x0) {
      iVar2 = (int)plVar1[3];
    }
    if ((int)plVar4[3] != 1) break;
    if ((((int)param_3[3] != 1) || (iVar3 != 1)) || (iVar2 != 1)) goto LAB_142ceff11;
    *(undefined4 *)(param_3 + 3) = 2;
    param_4 = (longlong *)*plVar4;
    if (param_4 == (longlong *)0x0) {
      return;
    }
    param_3 = (longlong *)param_4[1];
    param_2 = plVar4;
    if (param_3 == plVar4) {
      param_3 = (longlong *)param_4[2];
    }
  }
  if (((((int)plVar4[3] == 2) && ((int)param_3[3] == 1)) && (iVar3 == 1)) && (iVar2 == 1)) {
    *(undefined4 *)(param_3 + 3) = 2;
    *(undefined4 *)(plVar4 + 3) = 1;
    return;
  }
LAB_142ceff11:
  if (((longlong *)plVar4[1] == param_2) && (iVar2 == 1)) {
    *(undefined4 *)(param_3 + 3) = 2;
    *(undefined4 *)(plVar7 + 3) = 1;
    func_0x000142cf10a0(param_1,param_3);
    plVar5 = param_3;
    plVar6 = plVar7;
    plVar7 = (longlong *)plVar7[1];
  }
  else {
    plVar5 = plVar1;
    plVar6 = param_3;
    if (((longlong *)plVar4[2] == param_2) && (iVar3 == 1)) {
      *(undefined4 *)(param_3 + 3) = 2;
      *(undefined4 *)(plVar1 + 3) = 1;
      func_0x000142cf1060(param_1,param_3);
      plVar5 = (longlong *)plVar1[2];
      plVar6 = plVar1;
      plVar7 = param_3;
    }
  }
  *(int *)(plVar6 + 3) = (int)plVar4[3];
  *(undefined4 *)(plVar4 + 3) = 1;
  if ((longlong *)plVar4[1] == param_2) {
    if (plVar5 != (longlong *)0x0) {
      *(undefined4 *)(plVar5 + 3) = 1;
    }
    func_0x000142cf1060(param_1,plVar4);
  }
  else {
    if (plVar7 != (longlong *)0x0) {
      *(undefined4 *)(plVar7 + 3) = 1;
    }
    func_0x000142cf10a0(param_1,plVar4);
  }
  return;
}

