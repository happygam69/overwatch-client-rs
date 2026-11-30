
void FUN_142ceea40(longlong param_1,longlong param_2,ulonglong param_3,undefined8 *param_4,
                  code *param_5)

{
  undefined8 *puVar1;
  char cVar2;
  longlong lVar3;
  longlong lVar4;
  longlong lVar5;
  
  lVar5 = (longlong)(param_3 - 1) >> 1;
  lVar4 = param_2;
  while (lVar4 < lVar5) {
    lVar3 = param_1 + 0x10 + lVar4 * 0x10;
    cVar2 = (*param_5)(lVar3,lVar3 + -8);
    lVar3 = (2 - (ulonglong)(cVar2 != '\0')) + lVar4 * 2;
    *(undefined8 *)(param_1 + lVar4 * 8) = *(undefined8 *)(param_1 + lVar3 * 8);
    lVar4 = lVar3;
  }
  if ((lVar4 == lVar5) && ((param_3 & 1) == 0)) {
    *(undefined8 *)(param_1 + lVar4 * 8) = *(undefined8 *)(param_1 + -8 + param_3 * 8);
    lVar4 = param_3 - 1;
  }
  if (param_2 < lVar4) {
    do {
      lVar5 = lVar4 + -1 >> 1;
      puVar1 = (undefined8 *)(param_1 + lVar5 * 8);
      cVar2 = (*param_5)(puVar1,param_4);
      if (cVar2 == '\0') goto LAB_142ceeb20;
      *(undefined8 *)(param_1 + lVar4 * 8) = *puVar1;
      lVar4 = lVar5;
    } while (param_2 < lVar5);
    *(undefined8 *)(param_1 + lVar5 * 8) = *param_4;
  }
  else {
LAB_142ceeb20:
    *(undefined8 *)(param_1 + lVar4 * 8) = *param_4;
  }
  return;
}

