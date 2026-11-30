
// Finds a covering page slot or returns the usable slot with the smallest last-use stamp

ulonglong PageSlotFind(longlong param_1,longlong param_2,longlong param_3,uint param_4,
                      undefined1 *param_5,ulonglong param_6)

{
  ulonglong uVar1;
  ulonglong uVar2;
  longlong lVar3;
  ulonglong uVar4;
  ulonglong uVar5;
  uint uVar6;
  ulonglong uVar7;
  
  uVar4 = 0;
  *param_5 = 0;
  if (*(uint *)(param_1 + 8) != 0) {
    uVar5 = uVar4;
    uVar7 = uVar4;
    do {
      uVar1 = uVar7 * 0x70 + *(longlong *)(param_1 + 0x28);
      if ((((*(char *)(uVar1 + 0x2d) == '\0') && (*(longlong *)(uVar1 + 8) == param_2)) &&
          (*(longlong *)(uVar1 + 0x10) == param_3)) &&
         ((param_4 <= *(uint *)(uVar1 + 0x28) || (*(char *)(uVar1 + 0x2e) != '\0')))) {
        *param_5 = *(char *)(uVar1 + 0x2e) == '\0';
        break;
      }
      if (((*(char *)(uVar1 + 0x2e) == '\0') && (uVar1 != param_6)) &&
         ((uVar2 = *(longlong *)(param_1 + 0x20) - *(longlong *)(uVar1 + 0x20), uVar4 < uVar2 ||
          (uVar5 == 0)))) {
        uVar4 = uVar2;
        uVar5 = uVar1;
      }
      uVar1 = uVar5;
      uVar6 = (int)uVar7 + 1;
      uVar7 = (ulonglong)uVar6;
      uVar5 = uVar1;
    } while (uVar6 < *(uint *)(param_1 + 8));
    if (uVar1 != 0) {
      lVar3 = *(longlong *)(param_1 + 0x20) + 1;
      *(longlong *)(param_1 + 0x20) = lVar3;
      *(longlong *)(uVar1 + 0x20) = lVar3;
      return uVar1;
    }
  }
  return 0;
}

