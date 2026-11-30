
longlong FUN_142e5cf10(undefined8 *param_1,undefined8 *param_2,longlong param_3)

{
  undefined8 *puVar1;
  ulonglong uVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 *puVar5;
  
  if (param_1 != param_2) {
    puVar5 = param_1 + 0x3f;
    do {
      FUN_142e5d620(param_3,puVar5 + -0x3f);
      FUN_142e5d620(param_3 + 0xf8,puVar5 + -0x20);
      FUN_14053b270(param_3 + 0x1f0,puVar5[-1],*puVar5,0x10);
      *(undefined8 *)(param_3 + 0x218) = puVar5[4];
      *(undefined8 *)(param_3 + 0x220) = puVar5[5];
      *(undefined8 *)(param_3 + 0x228) = 0;
      *(undefined8 *)(param_3 + 0x230) = 0;
      *(undefined8 *)(param_3 + 0x238) = 0;
      uVar2 = puVar5[7];
      uVar3 = puVar5[6];
      uVar4 = func_0x000141bb6660(uVar2,1);
      *(undefined8 *)(param_3 + 0x228) = uVar4;
      *(ulonglong *)(param_3 + 0x238) = uVar2 & 0x7fffffffffffffff;
      if (uVar2 != 0) {
        FUN_142efe2b0(uVar4,uVar3,uVar2);
      }
      *(ulonglong *)(param_3 + 0x230) = uVar2;
      param_3 = param_3 + 0x240;
      puVar1 = puVar5 + 9;
      puVar5 = puVar5 + 0x48;
    } while (puVar1 != param_2);
  }
  return param_3;
}

