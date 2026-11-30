
ulonglong FUN_142033620(longlong param_1,ulonglong param_2)

{
  uint uVar1;
  longlong *plVar2;
  longlong *plVar3;
  longlong *plVar4;
  ulonglong uVar5;
  
  uVar5 = 0;
  LOCK();
  uVar1 = *(uint *)(param_1 + 0x7e8);
  if (uVar1 == 0) {
    *(uint *)(param_1 + 0x7e8) = 0x400;
  }
  else {
    uVar5 = (ulonglong)uVar1;
  }
  UNLOCK();
  if (uVar1 != 0) {
    uVar5 = FUN_141c5c3d0(param_1 + 0x7e8);
  }
  plVar2 = *(longlong **)(param_1 + 0x7f0);
  plVar4 = (longlong *)0x0;
  while (plVar3 = plVar4, plVar4 = plVar2, plVar4 != (longlong *)0x0) {
    plVar2 = (longlong *)plVar4[1];
    uVar5 = (**(code **)(*plVar4 + 0x30))(plVar4);
    if (uVar5 == param_2) {
      if (*(longlong **)(param_1 + 0x7f0) == plVar4) {
        *(longlong **)(param_1 + 0x7f0) = plVar2;
      }
      if (*(longlong **)(param_1 + 0x7f8) == plVar4) {
        *(longlong **)(param_1 + 0x7f8) = plVar3;
      }
      if (plVar3 != (longlong *)0x0) {
        plVar3[1] = (longlong)plVar2;
      }
      uVar5 = (**(code **)(*plVar4 + 0x20))(plVar4);
      plVar4 = plVar3;
    }
  }
  LOCK();
  *(undefined4 *)(param_1 + 0x7e8) = 0;
  UNLOCK();
  return uVar5;
}

