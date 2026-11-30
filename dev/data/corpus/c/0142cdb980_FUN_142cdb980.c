
void FUN_142cdb980(longlong param_1,longlong param_2,ulonglong param_3,undefined8 *param_4,
                  code *param_5)

{
  undefined8 *puVar1;
  undefined4 *puVar2;
  undefined4 *puVar3;
  undefined4 uVar4;
  undefined4 uVar5;
  undefined4 uVar6;
  undefined8 uVar7;
  char cVar8;
  longlong lVar9;
  longlong lVar10;
  longlong lVar11;
  longlong lVar12;
  undefined8 *puVar13;
  
  lVar12 = (longlong)(param_3 - 1) >> 1;
  lVar10 = param_2;
  while (lVar10 < lVar12) {
    lVar9 = (lVar10 * 2 + 2) * 0x40 + param_1;
    cVar8 = (*param_5)(lVar9,lVar9 + -0x40);
    lVar11 = lVar10 * 0x40;
    lVar10 = (2 - (ulonglong)(cVar8 != '\0')) + lVar10 * 2;
    lVar9 = lVar10 * 0x40;
    uVar7 = ((undefined8 *)(lVar9 + param_1))[1];
    *(undefined8 *)(lVar11 + param_1) = *(undefined8 *)(lVar9 + param_1);
    ((undefined8 *)(lVar11 + param_1))[1] = uVar7;
    puVar13 = (undefined8 *)(lVar9 + 0x10 + param_1);
    uVar7 = puVar13[1];
    puVar1 = (undefined8 *)(lVar11 + 0x10 + param_1);
    *puVar1 = *puVar13;
    puVar1[1] = uVar7;
    puVar2 = (undefined4 *)(lVar9 + 0x20 + param_1);
    uVar4 = puVar2[1];
    uVar5 = puVar2[2];
    uVar6 = puVar2[3];
    puVar3 = (undefined4 *)(lVar11 + 0x20 + param_1);
    *puVar3 = *puVar2;
    puVar3[1] = uVar4;
    puVar3[2] = uVar5;
    puVar3[3] = uVar6;
    puVar2 = (undefined4 *)(lVar9 + 0x30 + param_1);
    uVar4 = puVar2[1];
    uVar5 = puVar2[2];
    uVar6 = puVar2[3];
    puVar3 = (undefined4 *)(lVar11 + 0x30 + param_1);
    *puVar3 = *puVar2;
    puVar3[1] = uVar4;
    puVar3[2] = uVar5;
    puVar3[3] = uVar6;
  }
  if ((lVar10 == lVar12) && ((param_3 & 1) == 0)) {
    lVar12 = param_3 * 0x40;
    lVar10 = lVar10 * 0x40;
    puVar13 = (undefined8 *)(lVar12 + -0x40 + param_1);
    uVar7 = puVar13[1];
    *(undefined8 *)(lVar10 + param_1) = *puVar13;
    ((undefined8 *)(lVar10 + param_1))[1] = uVar7;
    puVar13 = (undefined8 *)(lVar12 + -0x30 + param_1);
    uVar7 = puVar13[1];
    puVar1 = (undefined8 *)(lVar10 + 0x10 + param_1);
    *puVar1 = *puVar13;
    puVar1[1] = uVar7;
    puVar2 = (undefined4 *)(lVar12 + -0x20 + param_1);
    uVar4 = puVar2[1];
    uVar5 = puVar2[2];
    uVar6 = puVar2[3];
    puVar3 = (undefined4 *)(lVar10 + 0x20 + param_1);
    *puVar3 = *puVar2;
    puVar3[1] = uVar4;
    puVar3[2] = uVar5;
    puVar3[3] = uVar6;
    puVar2 = (undefined4 *)(lVar12 + -0x10 + param_1);
    uVar4 = puVar2[1];
    uVar5 = puVar2[2];
    uVar6 = puVar2[3];
    puVar3 = (undefined4 *)(lVar10 + 0x30 + param_1);
    *puVar3 = *puVar2;
    puVar3[1] = uVar4;
    puVar3[2] = uVar5;
    puVar3[3] = uVar6;
    lVar10 = param_3 - 1;
  }
  while (param_2 < lVar10) {
    lVar12 = lVar10 + -1 >> 1;
    puVar13 = (undefined8 *)(lVar12 * 0x40 + param_1);
    cVar8 = (*param_5)(puVar13,param_4);
    if (cVar8 == '\0') break;
    uVar7 = puVar13[1];
    lVar10 = lVar10 * 0x40;
    *(undefined8 *)(lVar10 + param_1) = *puVar13;
    ((undefined8 *)(lVar10 + param_1))[1] = uVar7;
    uVar7 = puVar13[3];
    puVar1 = (undefined8 *)(lVar10 + 0x10 + param_1);
    *puVar1 = puVar13[2];
    puVar1[1] = uVar7;
    uVar4 = *(undefined4 *)((longlong)puVar13 + 0x24);
    uVar5 = *(undefined4 *)(puVar13 + 5);
    uVar6 = *(undefined4 *)((longlong)puVar13 + 0x2c);
    puVar2 = (undefined4 *)(lVar10 + 0x20 + param_1);
    *puVar2 = *(undefined4 *)(puVar13 + 4);
    puVar2[1] = uVar4;
    puVar2[2] = uVar5;
    puVar2[3] = uVar6;
    uVar4 = *(undefined4 *)((longlong)puVar13 + 0x34);
    uVar5 = *(undefined4 *)(puVar13 + 7);
    uVar6 = *(undefined4 *)((longlong)puVar13 + 0x3c);
    puVar2 = (undefined4 *)(lVar10 + 0x30 + param_1);
    *puVar2 = *(undefined4 *)(puVar13 + 6);
    puVar2[1] = uVar4;
    puVar2[2] = uVar5;
    puVar2[3] = uVar6;
    lVar10 = lVar12;
  }
  uVar7 = param_4[1];
  lVar10 = lVar10 * 0x40;
  *(undefined8 *)(lVar10 + param_1) = *param_4;
  ((undefined8 *)(lVar10 + param_1))[1] = uVar7;
  uVar7 = param_4[3];
  puVar13 = (undefined8 *)(lVar10 + 0x10 + param_1);
  *puVar13 = param_4[2];
  puVar13[1] = uVar7;
  uVar7 = param_4[5];
  puVar13 = (undefined8 *)(lVar10 + 0x20 + param_1);
  *puVar13 = param_4[4];
  puVar13[1] = uVar7;
  uVar7 = param_4[7];
  puVar13 = (undefined8 *)(lVar10 + 0x30 + param_1);
  *puVar13 = param_4[6];
  puVar13[1] = uVar7;
  return;
}

