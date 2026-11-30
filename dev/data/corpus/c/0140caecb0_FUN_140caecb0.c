
undefined8 FUN_140caecb0(longlong param_1,undefined8 param_2,longlong param_3)

{
  longlong *plVar1;
  undefined *puVar2;
  longlong *plVar3;
  longlong lVar4;
  longlong lVar5;
  longlong *plStack_38;
  undefined4 uStack_30;
  int iStack_2c;
  longlong local_28;
  undefined1 local_20 [24];
  
  plVar3 = *(longlong **)(param_1 + 0x130);
  plVar1 = plVar3 + (longlong)*(int *)(param_1 + 0x138) * 3;
  for (; plVar3 != plVar1; plVar3 = plVar3 + 3) {
    local_28 = *plVar3;
    FUN_14193d100(local_20,plVar3 + 1);
    if (local_28 == param_3) {
      FUN_14193d100(param_2,local_20);
      FUN_140583c50(local_20);
      return param_2;
    }
    FUN_140583c50(local_20);
  }
  iStack_2c = 2;
  plStack_38 = (longlong *)0x0;
  uStack_30 = 0;
  func_0x00014193d0d0(param_2,&plStack_38);
  plVar1 = plStack_38;
  if ((iStack_2c == 5) || (iStack_2c == 0xb)) {
    if (plStack_38 == (longlong *)0x0) {
      return param_2;
    }
    if ((DAT_144137248 & 0x10) != 0) {
      func_0x000141942ec0(plStack_38);
    }
    puVar2 = &DAT_144137230;
  }
  else {
    if ((iStack_2c != 0xc) && (iStack_2c != 0xd)) {
      return param_2;
    }
    if (plStack_38 == (longlong *)0x0) {
      return param_2;
    }
    if ((DAT_144137268 & 0x10) != 0) {
      lVar4 = *plStack_38;
      if (lVar4 != 0) {
        lVar5 = (longlong)(int)plStack_38[1] * 0x20 + lVar4;
        for (; lVar4 != lVar5; lVar4 = lVar4 + 0x20) {
          FUN_140583c50(lVar4 + 0x10);
          FUN_140583c50(lVar4);
        }
        if (-1 < *(int *)((longlong)plVar1 + 0xc)) {
          func_0x000140578190(&PTR_PTR_143a01d18,*plVar1);
          *(uint *)((longlong)plVar1 + 0xc) = *(uint *)((longlong)plVar1 + 0xc) & 0x80000000;
          *plVar1 = 0;
        }
      }
      *(undefined4 *)(plVar1 + 1) = 0;
    }
    puVar2 = &DAT_144137250;
  }
  func_0x000141c4b290(puVar2,plVar1);
  return param_2;
}

