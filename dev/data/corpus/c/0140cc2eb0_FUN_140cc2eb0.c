
undefined8 *
FUN_140cc2eb0(undefined8 *param_1,undefined1 param_2,undefined1 param_3,undefined2 param_4,
             undefined8 param_5,undefined8 param_6)

{
  undefined8 *puVar1;
  undefined8 uVar2;
  longlong lVar3;
  undefined8 uVar4;
  undefined1 local_res10;
  
  func_0x000141c578c0();
  uVar4 = 0;
  *param_1 = &PTR_LAB_1431108a0;
  param_1[3] = param_6;
  param_1[2] = 0;
  param_1[4] = 0;
  param_1[5] = 0;
  *(undefined1 *)(param_1 + 6) = 0;
  uVar2 = func_0x000141bbe1b0();
  func_0x000141c5bd50(param_1 + 7,uVar2,0x42f00000);
  uVar2 = func_0x000141bbe1b0();
  func_0x000141c5bd50(param_1 + 10,uVar2,0x42f00000);
  uVar2 = func_0x000141bbe1b0();
  func_0x000141c5bd50(param_1 + 0xd,uVar2,0x40a00000);
  param_1[0x10] = 0;
  *(undefined2 *)(param_1 + 0x11) = param_4;
  *(undefined1 *)((longlong)param_1 + 0x8a) = param_2;
  *(undefined1 *)((longlong)param_1 + 0x8b) = param_3;
  *(undefined1 *)((longlong)param_1 + 0x8c) = 0;
  lVar3 = func_0x000141b1ab00(0xb8,local_res10,local_res10);
  if (lVar3 != 0) {
    uVar4 = FUN_1423e8010(lVar3);
  }
  puVar1 = (undefined8 *)param_1[0x10];
  param_1[0x10] = uVar4;
  if (puVar1 != (undefined8 *)0x0) {
    (**(code **)*puVar1)(puVar1,5);
  }
  return param_1;
}

