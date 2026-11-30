
void FUN_142cec5b0(longlong param_1,longlong param_2,ulonglong param_3,undefined8 *param_4,
                  code *param_5)

{
  undefined4 *puVar1;
  undefined8 *puVar2;
  undefined4 uVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined8 uVar6;
  longlong lVar7;
  char cVar8;
  longlong lVar9;
  longlong lVar10;
  undefined4 *puVar11;
  
  lVar10 = (longlong)(param_3 - 1) >> 1;
  lVar7 = param_2;
  while (lVar7 < lVar10) {
    lVar9 = (lVar7 * 2 + 2) * 0x10 + param_1;
    cVar8 = (*param_5)(lVar9,lVar9 + -0x10);
    lVar9 = (2 - (ulonglong)(cVar8 != '\0')) + lVar7 * 2;
    puVar11 = (undefined4 *)(param_1 + lVar9 * 0x10);
    uVar3 = puVar11[1];
    uVar4 = puVar11[2];
    uVar5 = puVar11[3];
    puVar1 = (undefined4 *)(param_1 + lVar7 * 0x10);
    *puVar1 = *puVar11;
    puVar1[1] = uVar3;
    puVar1[2] = uVar4;
    puVar1[3] = uVar5;
    lVar7 = lVar9;
  }
  if ((lVar7 == lVar10) && ((param_3 & 1) == 0)) {
    puVar1 = (undefined4 *)(param_1 + -0x10 + param_3 * 0x10);
    uVar3 = puVar1[1];
    uVar4 = puVar1[2];
    uVar5 = puVar1[3];
    puVar11 = (undefined4 *)(param_1 + lVar7 * 0x10);
    *puVar11 = *puVar1;
    puVar11[1] = uVar3;
    puVar11[2] = uVar4;
    puVar11[3] = uVar5;
    lVar7 = param_3 - 1;
  }
  while (param_2 < lVar7) {
    lVar10 = lVar7 + -1 >> 1;
    puVar11 = (undefined4 *)(lVar10 * 0x10 + param_1);
    cVar8 = (*param_5)(puVar11,param_4);
    if (cVar8 == '\0') break;
    uVar3 = puVar11[1];
    uVar4 = puVar11[2];
    uVar5 = puVar11[3];
    puVar1 = (undefined4 *)(param_1 + lVar7 * 0x10);
    *puVar1 = *puVar11;
    puVar1[1] = uVar3;
    puVar1[2] = uVar4;
    puVar1[3] = uVar5;
    lVar7 = lVar10;
  }
  uVar6 = param_4[1];
  puVar2 = (undefined8 *)(param_1 + lVar7 * 0x10);
  *puVar2 = *param_4;
  puVar2[1] = uVar6;
  return;
}

