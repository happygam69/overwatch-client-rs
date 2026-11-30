
void FUN_142cec2e0(undefined8 *param_1,undefined8 *param_2,undefined4 *param_3,code *param_4)

{
  undefined4 uVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined4 uVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  char cVar11;
  
  cVar11 = (*param_4)(param_2,param_1);
  if (cVar11 != '\0') {
    uVar1 = *(undefined4 *)((longlong)param_1 + 4);
    uVar2 = *(undefined4 *)(param_1 + 1);
    uVar3 = *(undefined4 *)((longlong)param_1 + 0xc);
    uVar8 = *param_2;
    uVar9 = param_2[1];
    *(undefined4 *)param_2 = *(undefined4 *)param_1;
    *(undefined4 *)((longlong)param_2 + 4) = uVar1;
    *(undefined4 *)(param_2 + 1) = uVar2;
    *(undefined4 *)((longlong)param_2 + 0xc) = uVar3;
    *param_1 = uVar8;
    param_1[1] = uVar9;
  }
  cVar11 = (*param_4)(param_3,param_2);
  if (cVar11 != '\0') {
    uVar1 = *(undefined4 *)((longlong)param_2 + 4);
    uVar2 = *(undefined4 *)(param_2 + 1);
    uVar3 = *(undefined4 *)((longlong)param_2 + 0xc);
    uVar4 = *param_3;
    uVar5 = param_3[1];
    uVar6 = param_3[2];
    uVar7 = param_3[3];
    *param_3 = *(undefined4 *)param_2;
    param_3[1] = uVar1;
    param_3[2] = uVar2;
    param_3[3] = uVar3;
    *(undefined4 *)param_2 = uVar4;
    *(undefined4 *)((longlong)param_2 + 4) = uVar5;
    *(undefined4 *)(param_2 + 1) = uVar6;
    *(undefined4 *)((longlong)param_2 + 0xc) = uVar7;
    cVar11 = (*param_4)(param_2,param_1);
    if (cVar11 != '\0') {
      uVar8 = param_1[1];
      uVar9 = *param_2;
      uVar10 = param_2[1];
      *param_2 = *param_1;
      param_2[1] = uVar8;
      *param_1 = uVar9;
      param_1[1] = uVar10;
    }
  }
  return;
}

