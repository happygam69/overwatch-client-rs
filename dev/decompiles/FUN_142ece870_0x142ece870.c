
longlong FUN_142ece870(longlong param_1,longlong param_2)

{
  undefined8 uVar1;
  ulonglong uVar2;
  undefined8 uVar3;
  
  FUN_142e5d620();
  FUN_142e5d620(param_1 + 0xf8,param_2 + 0xf8);
  FUN_14053b270(param_1 + 0x1f0,*(undefined8 *)(param_2 + 0x1f0),*(undefined8 *)(param_2 + 0x1f8),
                0x10);
  *(undefined8 *)(param_1 + 0x218) = *(undefined8 *)(param_2 + 0x218);
  *(undefined8 *)(param_1 + 0x220) = *(undefined8 *)(param_2 + 0x220);
  *(undefined8 *)(param_1 + 0x228) = 0;
  *(undefined8 *)(param_1 + 0x230) = 0;
  *(undefined8 *)(param_1 + 0x238) = 0;
  uVar1 = *(undefined8 *)(param_2 + 0x228);
  uVar2 = *(ulonglong *)(param_2 + 0x230);
  uVar3 = func_0x000141bb6660(uVar2,1);
  *(undefined8 *)(param_1 + 0x228) = uVar3;
  *(ulonglong *)(param_1 + 0x238) = uVar2 & 0x7fffffffffffffff;
  if (uVar2 != 0) {
    FUN_142efe2b0(uVar3,uVar1,uVar2);
  }
  *(ulonglong *)(param_1 + 0x230) = uVar2;
  return param_1;
}

