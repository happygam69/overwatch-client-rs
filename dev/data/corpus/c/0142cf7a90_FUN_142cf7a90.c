
void FUN_142cf7a90(longlong *param_1,longlong *param_2)

{
  longlong lVar1;
  undefined4 uVar2;
  undefined4 uVar3;
  longlong lVar4;
  longlong lVar5;
  longlong lVar6;
  
  lVar1 = param_2[8];
  *param_1 = lVar1;
  lVar6 = param_2[1];
  param_1[10] = *param_2;
  param_1[0xb] = lVar6;
  lVar6 = param_2[3];
  param_1[0xc] = param_2[2];
  param_1[0xd] = lVar6;
  uVar2 = *(undefined4 *)((longlong)param_2 + 0x24);
  lVar6 = param_2[5];
  uVar3 = *(undefined4 *)((longlong)param_2 + 0x2c);
  *(int *)(param_1 + 0xe) = (int)param_2[4];
  *(undefined4 *)((longlong)param_1 + 0x74) = uVar2;
  *(int *)(param_1 + 0xf) = (int)lVar6;
  *(undefined4 *)((longlong)param_1 + 0x7c) = uVar3;
  uVar2 = *(undefined4 *)((longlong)param_2 + 0x34);
  lVar6 = param_2[7];
  uVar3 = *(undefined4 *)((longlong)param_2 + 0x3c);
  *(int *)(param_1 + 0x10) = (int)param_2[6];
  *(undefined4 *)((longlong)param_1 + 0x84) = uVar2;
  *(int *)(param_1 + 0x11) = (int)lVar6;
  *(undefined4 *)((longlong)param_1 + 0x8c) = uVar3;
  lVar6 = param_2[10];
  *(int *)(param_1 + 0x18) = (int)lVar6;
  lVar4 = param_2[0xc];
  *(int *)(param_1 + 0x19) = (int)lVar4;
  lVar5 = param_2[0xe];
  *(int *)((longlong)param_1 + 0xc4) = (int)lVar5;
  lVar6 = FUN_142cee0e0(lVar1 + 0x90,((int)lVar5 + (int)lVar4 + (int)lVar6) * 4);
  param_1[0x12] = lVar6;
  lVar1 = (longlong)(int)param_1[0x18] * 4;
  param_1[0x13] = lVar1 + lVar6;
  param_1[0x14] = lVar1 + (longlong)(int)param_1[0x19] * 4 + lVar6;
                    // WARNING: Subroutine does not return
  FUN_142efe2b0(lVar6,param_2[9]);
}

