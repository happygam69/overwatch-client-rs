
void FUN_142ccbd60(undefined8 *param_1,undefined8 *param_2)

{
  int iVar1;
  int iVar2;
  int iVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined8 uVar7;
  
  uVar7 = param_2[1];
  *param_1 = *param_2;
  param_1[1] = uVar7;
  uVar4 = *(undefined4 *)((longlong)param_2 + 0x14);
  uVar5 = *(undefined4 *)(param_2 + 3);
  uVar6 = *(undefined4 *)((longlong)param_2 + 0x1c);
  *(undefined4 *)(param_1 + 2) = *(undefined4 *)(param_2 + 2);
  *(undefined4 *)((longlong)param_1 + 0x14) = uVar4;
  *(undefined4 *)(param_1 + 3) = uVar5;
  *(undefined4 *)((longlong)param_1 + 0x1c) = uVar6;
  uVar4 = *(undefined4 *)((longlong)param_2 + 0x24);
  uVar5 = *(undefined4 *)(param_2 + 5);
  uVar6 = *(undefined4 *)((longlong)param_2 + 0x2c);
  *(undefined4 *)(param_1 + 4) = *(undefined4 *)(param_2 + 4);
  *(undefined4 *)((longlong)param_1 + 0x24) = uVar4;
  *(undefined4 *)(param_1 + 5) = uVar5;
  *(undefined4 *)((longlong)param_1 + 0x2c) = uVar6;
  iVar1 = *(int *)(param_2 + 3);
  iVar2 = *(int *)((longlong)param_2 + 0x1c);
  iVar3 = *(int *)(param_2 + 4);
  uVar7 = func_0x000142cadee0(iVar1 << 5,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  *param_1 = uVar7;
  uVar7 = func_0x000142cadee0(iVar2 << 4,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  param_1[1] = uVar7;
  uVar7 = func_0x000142cadee0(iVar3 << 5,0x10,&DAT_142f7aa00,0,&DAT_142f7aa00);
  param_1[2] = uVar7;
                    // WARNING: Subroutine does not return
  FUN_142efe2b0(*param_1,*param_2,(longlong)iVar1 << 5);
}

