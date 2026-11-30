
void FUN_142cde8e0(longlong param_1,undefined1 param_2)

{
  longlong *plVar1;
  longlong lVar2;
  ulonglong uVar3;
  ulonglong uVar4;
  ulonglong uVar5;
  longlong lVar6;
  
  uVar4 = 0;
  *(undefined8 *)(param_1 + 0x10) = 0;
  func_0x000142cadf00(*(undefined8 *)(param_1 + 0x38));
  *(undefined8 *)(param_1 + 0x38) = 0;
  FUN_142d11f70(param_1 + 0x40);
  func_0x000142cadf00(*(undefined8 *)(param_1 + 0x78));
  *(undefined8 *)(param_1 + 0x78) = 0;
  if (0 < (int)*(uint *)(param_1 + 0x34)) {
    uVar5 = (ulonglong)*(uint *)(param_1 + 0x34);
    uVar3 = uVar4;
    do {
      FUN_142cc4230(*(undefined8 *)(uVar3 + *(longlong *)(param_1 + 0x28)));
      uVar3 = uVar3 + 8;
      uVar5 = uVar5 - 1;
    } while (uVar5 != 0);
  }
  func_0x000142cadf00(*(undefined8 *)(param_1 + 0x28));
  *(undefined8 *)(param_1 + 0x28) = 0;
  *(undefined8 *)(param_1 + 0x30) = 0;
  lVar6 = (longlong)*(int *)(param_1 + 0x24);
  uVar3 = uVar4;
  if (0 < lVar6) {
    do {
      plVar1 = *(longlong **)(param_1 + 0x158);
      if (plVar1 != (longlong *)0x0) {
        (**(code **)(*plVar1 + 0x10))
                  (plVar1,*(undefined8 *)(*(longlong *)(param_1 + 0x18) + 0x34 + uVar4),
                   (int)*(short *)(*(longlong *)(param_1 + 0x18) + 0x30 + uVar4));
      }
      FUN_142cc4150(*(undefined8 *)
                     ((longlong)(int)uVar3 * 0x40 + 0x34 + *(longlong *)(param_1 + 0x18)));
      uVar4 = uVar4 + 0x40;
      lVar6 = lVar6 + -1;
      uVar3 = (ulonglong)((int)uVar3 + 1);
    } while (lVar6 != 0);
  }
  func_0x000142cadf00(*(undefined8 *)(param_1 + 0x18));
  *(undefined8 *)(param_1 + 0x18) = 0;
  *(undefined8 *)(param_1 + 0x20) = 0;
  lVar6 = *(longlong *)(param_1 + 0x148);
  if (lVar6 != 0) {
    if (*(longlong *)(lVar6 + 0x140) == param_1) {
      *(undefined8 *)(lVar6 + 0x140) = *(undefined8 *)(param_1 + 0x150);
    }
    else {
      plVar1 = (longlong *)(*(longlong *)(lVar6 + 0x140) + 0x150);
      lVar6 = *plVar1;
      while (lVar6 != 0) {
        if (lVar6 == param_1) {
          *plVar1 = *(longlong *)(param_1 + 0x150);
          break;
        }
        plVar1 = (longlong *)(lVar6 + 0x150);
        lVar6 = *plVar1;
      }
    }
  }
  plVar1 = *(longlong **)(param_1 + 0x158);
  *(undefined8 *)(param_1 + 0x68) = 0xffff0000ffffffff;
  *(undefined8 *)(param_1 + 0x60) = 0xffff0000ffffffff;
  *(undefined1 *)(param_1 + 0x88) = 0;
  *(undefined4 *)(param_1 + 0x70) = 0;
  if (plVar1 != (longlong *)0x0) {
    (**(code **)(*plVar1 + 8))(plVar1,param_2);
  }
  lVar6 = *(longlong *)(param_1 + 0x140);
  while (lVar6 != 0) {
    lVar2 = *(longlong *)(lVar6 + 0x150);
    FUN_142cde8e0(lVar6,1);
    func_0x000142cadf00(lVar6);
    lVar6 = lVar2;
  }
  if ((*(longlong *)(param_1 + 0x148) == 0) && (*(short *)(param_1 + 0x58) != -1)) {
    FUN_142cc4080(*(undefined2 *)(param_1 + 0x58));
  }
  *(undefined2 *)(param_1 + 0x58) = 0xffff;
  *(undefined8 *)(param_1 + 0x140) = 0;
  *(undefined8 *)(param_1 + 0x148) = 0;
  *(undefined8 *)(param_1 + 0x150) = 0;
  *(undefined8 *)(param_1 + 0x158) = 0;
  *(undefined1 *)(param_1 + 0x160) = 0;
  return;
}

