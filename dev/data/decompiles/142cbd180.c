// ===== sub_142cbd180 =====

void FUN_142cbd180(longlong *param_1,undefined8 param_2)

{
  longlong lVar1;
  longlong lVar2;
  ulonglong uVar3;
  
  if (param_1 == (longlong *)0x0) {
    return;
  }
  lVar1 = *param_1;
  if ((lVar1 != 0) && (0 < (int)*(uint *)(lVar1 + 0x34))) {
    lVar2 = 0;
    uVar3 = (ulonglong)*(uint *)(lVar1 + 0x34);
    do {
      FUN_142cbaaa0(*(undefined8 *)(*(longlong *)(lVar1 + 0x28) + lVar2),param_2);
      lVar2 = lVar2 + 8;
      uVar3 = uVar3 - 1;
    } while (uVar3 != 0);
  }
  return;
}


