
void FUN_142cdf220(longlong param_1,undefined4 param_2)

{
  longlong lVar1;
  undefined8 uVar2;
  char cVar3;
  longlong lVar4;
  longlong lVar5;
  undefined4 uVar6;
  undefined4 uStack_48;
  undefined4 uStack_44;
  undefined4 uStack_40;
  undefined4 uStack_3c;
  undefined4 uStack_38;
  undefined4 uStack_34;
  undefined4 uStack_30;
  undefined4 uStack_2c;
  
  lVar4 = (longlong)*(int *)(param_1 + 0x24);
  if (0 < lVar4) {
    lVar5 = 0;
    do {
      lVar1 = *(longlong *)(param_1 + 0x18);
      uVar2 = *(undefined8 *)(lVar5 + 0x34 + lVar1);
      cVar3 = func_0x000142cb4920(uVar2);
      if (cVar3 != '\x02') {
        uStack_48 = 0;
        uStack_44 = 0;
        uStack_40 = 0;
        uStack_3c = 0;
        uStack_38 = 0;
        uStack_34 = 0;
        uStack_30 = 0;
        uStack_2c = 0;
        func_0x000142cb50e0(uVar2,&uStack_38,&uStack_48);
        if (cVar3 == '\0') {
          *(undefined4 *)(lVar5 + 0x20 + lVar1) = 0;
          uVar6 = func_0x000142cb40c0(uVar2);
          *(undefined4 *)(lVar5 + 0x24 + lVar1) = uVar6;
          uVar6 = func_0x000142cb3c80(uVar2);
          *(undefined4 *)(lVar5 + 0x28 + lVar1) = uVar6;
          func_0x000142cb51b0(uVar2,param_2);
          func_0x000142cb4de0(uVar2,param_2);
        }
      }
      lVar5 = lVar5 + 0x40;
      lVar4 = lVar4 + -1;
    } while (lVar4 != 0);
  }
  for (lVar4 = *(longlong *)(param_1 + 0x140); lVar4 != 0; lVar4 = *(longlong *)(lVar4 + 0x150)) {
    FUN_142cdf220(lVar4,param_2);
  }
  return;
}

