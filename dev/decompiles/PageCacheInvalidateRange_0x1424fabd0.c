
// Invalidates the page slots whose page overlaps an archive range

void PageCacheInvalidateRange
               (longlong param_1,longlong *param_2,ulonglong param_3,ulonglong param_4)

{
  longlong *plVar1;
  longlong lVar2;
  longlong lVar3;
  longlong lVar4;
  ulonglong uVar5;
  longlong lVar6;
  uint uVar7;
  ulonglong uVar8;
  
  lVar2 = *(longlong *)(param_1 + 0x30);
  if (lVar2 == 0) {
    param_2 = (longlong *)*param_2;
  }
  else {
    lVar3 = *(longlong *)(*param_2 + 0x18);
    func_0x000142694c20(lVar2 + 0x10);
    uVar8 = 0;
    if (*(int *)(lVar2 + 8) != 0) {
      do {
        lVar6 = uVar8 * 0x70;
        lVar4 = *(longlong *)(lVar2 + 0x28);
        if ((((*(char *)(lVar6 + 0x2c + lVar4) != '\0') &&
             (*(longlong *)(lVar6 + 8 + lVar4) == lVar3)) &&
            (uVar5 = *(ulonglong *)(lVar6 + 0x10 + lVar4), uVar5 < param_3 + (param_4 & 0xffffffff))
            ) && (param_3 < *(uint *)(lVar2 + 0xc) + uVar5)) {
          if (*(char *)(lVar6 + 0x2e + lVar4) == '\0') {
            *(undefined8 *)(lVar6 + 8 + lVar4) = 0;
            *(undefined8 *)(lVar6 + 0x10 + lVar4) = 0;
            *(undefined4 *)(lVar6 + 0x28 + lVar4) = 0;
            *(undefined1 *)(lVar6 + 0x2c + lVar4) = 0;
          }
          else {
            *(undefined1 *)(lVar6 + 0x2d + lVar4) = 1;
          }
        }
        uVar7 = (int)uVar8 + 1;
        uVar8 = (ulonglong)uVar7;
      } while (uVar7 < *(uint *)(lVar2 + 8));
    }
    FUN_142694c50(lVar2 + 0x10);
    param_2 = (longlong *)*param_2;
  }
  if (param_2 != (longlong *)0x0) {
    LOCK();
    plVar1 = param_2 + 1;
    lVar2 = *plVar1;
    *(int *)plVar1 = (int)*plVar1 + -1;
    UNLOCK();
    if ((int)lVar2 == 1) {
      (**(code **)(*param_2 + 8))();
    }
  }
  return;
}

