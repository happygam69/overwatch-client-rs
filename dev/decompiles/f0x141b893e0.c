
void FUN_141b893e0(ulonglong *param_1)

{
  ulonglong uVar1;
  ulonglong uVar2;
  longlong lVar3;
  longlong lVar4;
  uint uVar5;
  ulonglong uVar6;
  
  uVar6 = 0;
  uVar1 = *param_1 + (longlong)param_1;
  if (*param_1 == 0) {
    uVar1 = uVar6;
  }
  *param_1 = uVar1;
  uVar1 = param_1[1] + (longlong)param_1;
  if (param_1[1] == 0) {
    uVar1 = uVar6;
  }
  param_1[1] = uVar1;
  uVar1 = param_1[2] + (longlong)param_1;
  if (param_1[2] == 0) {
    uVar1 = uVar6;
  }
  param_1[2] = uVar1;
  uVar1 = uVar6;
  if (*(char *)((longlong)param_1 + 0x22) != '\0') {
    do {
      lVar3 = uVar1 * 0x60 + *param_1;
      uVar2 = *(longlong *)(lVar3 + 0x10) + (longlong)param_1;
      if (*(longlong *)(lVar3 + 0x10) == 0) {
        uVar2 = uVar6;
      }
      *(ulonglong *)(lVar3 + 0x10) = uVar2;
      if ((*(byte *)(lVar3 + 0xb) & 0x10) == 0) {
        uVar2 = *(longlong *)(lVar3 + 0x50) + (longlong)param_1;
        if (*(longlong *)(lVar3 + 0x50) == 0) {
          uVar2 = uVar6;
        }
        *(ulonglong *)(lVar3 + 0x50) = uVar2;
        uVar2 = *(longlong *)(lVar3 + 0x58) + (longlong)param_1;
        if (*(longlong *)(lVar3 + 0x58) == 0) {
          uVar2 = uVar6;
        }
        *(ulonglong *)(lVar3 + 0x58) = uVar2;
      }
      uVar5 = (int)uVar1 + 1;
      uVar1 = (ulonglong)uVar5;
    } while (uVar5 < *(byte *)((longlong)param_1 + 0x22));
  }
  uVar1 = uVar6;
  if (*(char *)((longlong)param_1 + 0x23) != '\0') {
    do {
      lVar4 = uVar1 * 0x10 + param_1[1];
      lVar3 = *(longlong *)(lVar4 + 8);
      uVar2 = lVar3 + (longlong)param_1;
      if (lVar3 == 0) {
        uVar2 = uVar6;
      }
      uVar5 = (int)uVar1 + 1;
      *(ulonglong *)(lVar4 + 8) = uVar2;
      uVar1 = (ulonglong)uVar5;
    } while (uVar5 < *(byte *)((longlong)param_1 + 0x23));
  }
  return;
}

