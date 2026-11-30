
undefined8
FUN_140cac790(longlong param_1,longlong param_2,longlong param_3,ulonglong param_4,ulonglong param_5
             ,ulonglong param_6,ulonglong param_7,ulonglong param_8,ulonglong param_9)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  undefined1 uVar4;
  char cVar5;
  ulonglong uVar6;
  ulonglong uVar7;
  bool bVar8;
  
  if (param_1 == 0) {
    uVar7 = 0;
    uVar6 = uVar7;
  }
  else {
    uVar6 = *(longlong *)(param_1 + 8) + 0x1e2421a4798a328;
    uVar6 = (uVar6 >> 0x22 | uVar6 * 0x40000000) ^ 0xe1379e3cb308170d;
    uVar7 = uVar6 >> 0x2b | uVar6 << 0x15;
    uVar6 = *(ulonglong *)(param_1 + 0x58);
  }
  if (((param_4 & uVar6) == 0) && (param_4 != 0x3fffffff)) {
    bVar1 = false;
  }
  else {
    bVar1 = true;
  }
  if ((param_5 == 0) || ((uVar6 & param_5) == param_5)) {
    bVar2 = true;
  }
  else {
    bVar2 = false;
  }
  bVar8 = (param_6 & uVar6) != 0;
  if ((param_3 != 0) && ((param_7 != 0 || param_8 != 0) || param_9 != 0)) {
    if ((uVar6 >> 0x1c & 1) == 0) {
      cVar5 = FUN_140c6d950(param_3,param_2,0,0);
    }
    else {
      uVar4 = FUN_140c6ed50(uVar7);
      cVar5 = FUN_140c6cd00(param_3,param_2,uVar4,0);
    }
    if ((cVar5 == '\0') || (param_3 == param_2)) {
      bVar3 = true;
    }
    else {
      bVar3 = false;
    }
    if (((((param_7 & 1) != 0) && (bVar3)) || (((param_7 & 2) != 0 && (!bVar3)))) ||
       (((param_7 & 4) != 0 && (param_3 == param_2)))) {
      bVar1 = true;
    }
    if (((((param_8 & 1) != 0) && (!bVar3)) || (((param_8 & 2) != 0 && (bVar3)))) ||
       (((param_8 & 4) != 0 && (param_3 != param_2)))) {
      bVar2 = false;
    }
    if (((((param_9 & 1) != 0) && (bVar3)) || (((param_9 & 2) != 0 && (!bVar3)))) ||
       (((param_9 & 4) != 0 && (param_3 == param_2)))) {
      bVar8 = true;
    }
  }
  if (((bVar1) && (bVar2)) && (!bVar8)) {
    return 1;
  }
  return 0;
}

