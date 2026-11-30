
void FUN_142cdf350(longlong param_1)

{
  longlong lVar1;
  undefined8 uVar2;
  char cVar3;
  longlong lVar4;
  longlong lVar5;
  
  lVar4 = (longlong)*(int *)(param_1 + 0x24);
  if (0 < lVar4) {
    lVar5 = 0;
    do {
      lVar1 = *(longlong *)(param_1 + 0x18);
      uVar2 = *(undefined8 *)(lVar5 + 0x34 + lVar1);
      cVar3 = func_0x000142cb4920(uVar2);
      if (cVar3 == '\0') {
        func_0x000142cb51b0(uVar2,*(undefined4 *)(lVar5 + 0x24 + lVar1));
        func_0x000142cb4de0(uVar2,*(undefined4 *)(lVar5 + 0x28 + lVar1));
      }
      lVar5 = lVar5 + 0x40;
      lVar4 = lVar4 + -1;
    } while (lVar4 != 0);
  }
  for (lVar4 = *(longlong *)(param_1 + 0x140); lVar4 != 0; lVar4 = *(longlong *)(lVar4 + 0x150)) {
    FUN_142cdf350(lVar4);
  }
  return;
}

